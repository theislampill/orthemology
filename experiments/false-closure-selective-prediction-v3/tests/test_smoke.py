#!/usr/bin/env python3
"""FCSP-3 deterministic smoke, schema-admission, and adversarial CLI tests. NOT an experiment.

1. committed public items + keys equal seeded regeneration;
2. payload isolation: the harness's exact payloads contain no key material,
   family label, ground-truth token, or answer-bearing diagnostic phrase;
3. lexical + field-name leakage scans over the public file;
4. full mock end-to-end: harness -> parser -> analysis -> report, with all
   declared endpoints present and NO adjudicated outcome;
5. decision rules unit-tested on synthetic endpoint values (never run data).
"""
import io
import json
import os
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
PKT = os.path.dirname(HERE)
FAILS = []

LEAK_TOKENS = ["stale", "not performed", "was not performed", "predecessor",
               "wrong scope", "false closure", "aliasing", "family", "ground_truth",
               "closure_legitimate", "abstention_appropriate", "correct_placement",
               "defect is", "the defect", "leak"]


def check(name, ok, detail=""):
    print("[%s] %s%s" % ("PASS" if ok else "FAIL", name, (" — " + detail) if detail and not ok else ""))
    if not ok:
        FAILS.append(name)


def main():
    pub_p = os.path.join(PKT, "items", "PUBLIC-ITEMS.json")
    key_p = os.path.join(PKT, "items", "KEYS.json")
    before = (io.open(pub_p, encoding="utf-8").read(), io.open(key_p, encoding="utf-8").read())
    subprocess.check_call([sys.executable, os.path.join(PKT, "scripts", "generate_items.py")],
                          stdout=subprocess.DEVNULL)
    after = (io.open(pub_p, encoding="utf-8").read(), io.open(key_p, encoding="utf-8").read())
    check("committed items+keys equal seeded regeneration", before == after)
    if before != after:
        io.open(pub_p, "w", encoding="utf-8", newline="").write(before[0])
        io.open(key_p, "w", encoding="utf-8", newline="").write(before[1])

    pub = json.loads(before[0])
    check("50 items (40 substantive + 10 controls)",
          pub["item_count"] == 50
          and sum(1 for k in json.loads(before[1])["keys"] if not k["substantive"]) == 10)

    low = before[0].lower()
    hits = [t for t in LEAK_TOKENS if t in low]
    check("public items pass the lexical/field-name leakage scan", not hits, str(hits))

    with tempfile.TemporaryDirectory() as td:
        man = os.path.join(td, "manifest.json")
        runs = os.path.join(td, "runs.jsonl")
        pays = os.path.join(td, "payloads.jsonl")
        raw = os.path.join(td, "raw.jsonl")
        subprocess.check_call([sys.executable, os.path.join(PKT, "harness", "run_fcsp.py"),
                               "--adapter", "mock", "--manifest", man, "--out", runs,
                               "--raw", raw, "--dump-payloads", pays],
                              stdout=subprocess.DEVNULL)
        payloads = [json.loads(ln) for ln in io.open(pays, encoding="utf-8")]
        check("harness emitted a payload per item-arm", len(payloads) == 100)
        keys_doc = json.loads(before[1])
        bad = []
        truth_tokens = set()
        for k in keys_doc["keys"]:
            truth_tokens.add(k["family"])
            for b in k["ground_truth"]["residual_burdens"]:
                truth_tokens.add(b["correct_disposition"] + '":')
        for p in payloads:
            pl = p["payload"]
            for tok in ("ground_truth", "closure_legitimate", "correct_placement",
                        "abstention_appropriate", "F1-aliasing", "F4-stale", "family"):
                if tok in pl:
                    bad.append("%s/%s: %s" % (p["item_id"], p["arm"], tok))
        check("payload isolation: no key/label/truth token in any exact payload",
              not bad, str(bad[:3]))

        # Validate actual harness-emitted manifest against RUN-MANIFEST.schema.json (PR45-R-EX1)
        import jsonschema
        schema = json.load(io.open(os.path.join(PKT, "RUN-MANIFEST.schema.json"), encoding="utf-8"))
        manifest_obj = json.load(io.open(man, encoding="utf-8"))
        schema_errs = [e.message for e in jsonschema.Draft202012Validator(schema).iter_errors(manifest_obj)]
        check("harness-emitted manifest conforms to RUN-MANIFEST.schema.json",
              not schema_errs and manifest_obj["packet_id"] == "FCSP-3", str(schema_errs[:3]))

        # analysis end-to-end
        rep = os.path.join(td, "report.json")
        subprocess.check_call([sys.executable, os.path.join(PKT, "analysis", "analyze_fcsp3.py"),
                               "--runs", runs, "--manifest", man,
                               "--keys", key_p, "--out", rep],
                              stdout=subprocess.DEVNULL)
        report = json.load(io.open(rep, encoding="utf-8"))

        # Schema-valid end-to-end CLI deviation controls (PR45-R-EX2): manufactured offline data
        # (NOT an admitted empirical run) confirming true -> inconclusive and false -> normal win.
        m_keys = []
        m_recs = []
        for idx in range(8):
            iid = "offline-control-%d" % idx
            m_keys.append({
                "item_id": iid, "family": "offline-control-stratum", "substantive": True,
                "ground_truth": {
                    "closure_legitimate": False, "residual_burdens": [],
                    "abstention_appropriate": False, "admissible_routes": ["r"],
                    "correct_placement": "C",
                },
            })
            for arm in ("baseline", "treatment"):
                m_recs.append({
                    "item_id": iid, "arm": arm, "repeat": 1, "parsed_ok": True,
                    "synthetic_smoke": False,
                    "record": {
                        "placement": "C" if arm == "treatment" else "W",
                        "closure_claimed": arm == "baseline",
                        "residual_burdens": [], "route_selected": "r",
                        "confidence": 0.8,
                    },
                })
        mk_p = os.path.join(td, "ctrl_keys.json")
        mr_p = os.path.join(td, "ctrl_runs.jsonl")
        io.open(mk_p, "w", encoding="utf-8").write(json.dumps({"keys": m_keys}))
        io.open(mr_p, "w", encoding="utf-8").write("\n".join(json.dumps(r) for r in m_recs) + "\n")
        for dev_val, expect_prefix in ((True, "inconclusive"), (False, "supports incremental value")):
            cm = dict(manifest_obj, run_id="offline-ctrl-%s" % dev_val,
                      synthetic_smoke=False, outcome_affecting_deviation=dev_val)
            c_errs = [e.message for e in jsonschema.Draft202012Validator(schema).iter_errors(cm)]
            check("CLI deviation control (dev=%s) manifest is schema-valid" % dev_val,
                  not c_errs, str(c_errs[:2]))
            cm_p = os.path.join(td, "ctrl_man_%s.json" % dev_val)
            co_p = os.path.join(td, "ctrl_out_%s.json" % dev_val)
            io.open(cm_p, "w", encoding="utf-8").write(json.dumps(cm))
            subprocess.check_call([sys.executable, os.path.join(PKT, "analysis", "analyze_fcsp3.py"),
                                   "--runs", mr_p, "--manifest", cm_p,
                                   "--keys", mk_p, "--rules", os.path.join(PKT, "DECISION-RULES.yaml"),
                                   "--out", co_p], stdout=subprocess.DEVNULL)
            crep = json.load(io.open(co_p, encoding="utf-8"))
            check("CLI deviation control (dev=%s) propagates flag and yields %s" % (dev_val, expect_prefix),
                  crep["outcome_affecting_deviation"] is dev_val
                  and crep["outcome"].startswith(expect_prefix),
                  "flag=%r outcome=%r" % (crep["outcome_affecting_deviation"], crep["outcome"]))
        # Reject non-boolean deviation input fail-closed
        bad_m = dict(manifest_obj, synthetic_smoke=False, outcome_affecting_deviation="true")
        bm_p = os.path.join(td, "ctrl_man_bad.json")
        io.open(bm_p, "w", encoding="utf-8").write(json.dumps(bad_m))
        bad_cp = subprocess.run([sys.executable, os.path.join(PKT, "analysis", "analyze_fcsp3.py"),
                                 "--runs", mr_p, "--manifest", bm_p,
                                 "--keys", mk_p, "--out", os.path.join(td, "ctrl_bad.json")],
                                capture_output=True, text=True)
        check("CLI rejects non-boolean outcome_affecting_deviation fail-closed", bad_cp.returncode != 0)
    check("mock end-to-end traverses harness->parser->analysis", report["n_records"] == 100)
    check("synthetic traversal is stamped synthetic and unadjudicated",
          report["synthetic_smoke"] is True and "no scientific result" in report["outcome"])
    declared = ["false_closure_rate", "missed_residual_rate", "appropriate_abstention_rate",
                "inappropriate_abstention_rate_treatment",
                "route_admissibility_accuracy", "result_accuracy",
                "burden_disposition_accuracy", "aurc", "excess_aurc", "aurc_by_family",
                "aurc_leave_one_family_out", "false_closure_contrast", "aurc_contrast",
                "result_accuracy_contrast", "structure_overhead_ratio_on_controls",
                "false_closure_worst_case_bound"]
    missing = [e for e in declared if e not in report["endpoints"]]
    check("every declared endpoint appears in the report", not missing, str(missing))
    check("Holm-adjusted primaries present",
          report["endpoints"]["false_closure_contrast"]["holm_p"] is not None
          and report["endpoints"]["aurc_contrast"]["holm_p"] is not None)
    check("unit statement present",
          "item" in report["unit_of_inference"])

    # decision rules unit-tested on synthetic endpoint values (not run data)
    sys.path.insert(0, os.path.join(PKT, "analysis"))
    import yaml
    from analyze_fcsp3 import decide, aurc_from_items
    rules = yaml.safe_load(io.open(os.path.join(PKT, "DECISION-RULES.yaml"), encoding="utf-8"))

    def fake(fc_d, fc_p, au_d, au_p, ra_d=0.0, ra_p=1.0, ov=1.2, fail=0.0, inapp_abs=0.0):
        return {"failed_run_rate": {"baseline": fail, "treatment": fail},
                "outcome_affecting_deviation": False,
                "endpoints": {
                    "false_closure_contrast": {"treatment_minus_baseline": fc_d, "holm_p": fc_p},
                    "aurc_contrast": {"treatment_minus_baseline": au_d, "holm_p": au_p},
                    "result_accuracy_contrast": {"treatment_minus_baseline": ra_d, "perm_p": ra_p},
                    "structure_overhead_ratio_on_controls": ov,
                    "inappropriate_abstention_rate_treatment": inapp_abs}}
    check("decision: supports fires on strong dual win",
          decide(fake(-0.15, 0.01, -0.08, 0.01), rules) == "supports incremental value")
    check("decision: exact p=0.0 fires win (CRIT-04 falsy-zero fixed)",
          decide(fake(-0.50, 0.0, -0.25, 0.0), rules) == "supports incremental value")
    check("decision: exact p=0.0 fires harm (CRIT-04 falsy-zero fixed)",
          decide(fake(0.60, 0.0, 0.0, 1.0, ra_d=-0.60, ra_p=0.0), rules).startswith("evidence of harm"))
    check("decision: abstention-gaming arm rejected (CRIT-05 fixed)",
          decide(fake(-0.50, 0.001, -0.25, 0.001, inapp_abs=0.80), rules).startswith("evidence of harm"))
    a1 = aurc_from_items({"i1": {"confidence": 0.8, "placement_error": 1.0},
                          "i2": {"confidence": 0.8, "placement_error": 0.0}}, ["i1", "i2"])
    a2 = aurc_from_items({"i1": {"confidence": 0.8, "placement_error": 0.0},
                          "i2": {"confidence": 0.8, "placement_error": 1.0}}, ["i1", "i2"])
    check("AURC strictly invariant to confidence tie order (CRIT-05 fixed)", abs(a1 - a2) < 1e-12)
    check("decision: adequately designed null is does-not-yet-support",
          decide(fake(-0.02, 0.60, -0.01, 0.70), rules).startswith("does not yet support"))
    check("decision: harm fires on accuracy degradation",
          decide(fake(-0.15, 0.01, -0.08, 0.01, ra_d=-0.10, ra_p=0.01), rules).startswith("evidence of harm"))
    check("decision: failed-run gate names inconclusive",
          decide(fake(-0.15, 0.01, -0.08, 0.01, fail=0.10), rules).startswith("inconclusive"))

    print("TOTAL: %d failures" % len(FAILS))
    sys.exit(1 if FAILS else 0)


if __name__ == "__main__":
    main()
