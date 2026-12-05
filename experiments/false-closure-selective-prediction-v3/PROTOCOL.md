# FCSP-3 — False-Closure / Selective-Prediction Benchmark: Protocol (v3)

**Packet:** `FCSP-3` (supersedes historical `FCSP-2` [analyzer/adjudication defects `CRIT-04`/`CRIT-05`] and R6 `FCSP-1` [Decision 0020]) · **Status:** `DETERMINISTICALLY_VALIDATED` (`STATUS.yaml` / `../experiment-status.yaml`; **NOT operationally `READY_TO_RUN`**) · **No run has occurred; nothing is externally registered** (a Git freeze is not a preregistration; Decision 0018).

## 1. Question and estimand

Does the manuscript §§5/7 machinery (explicit live-alternative maintenance, evidence scope/currentness checking, identity/version checking, admissible routing, per-burden closure) reduce false closure and improve selective-prediction behaviour over a matched ordinary baseline, at matched information and budget? **Unit of inference: the ITEM, paired across arms**; repeats are within-item technical replicates averaged before inference (temperature-0 reruns add no independent information — DESIGN.yaml). Primary estimands: paired item-level contrasts in false-closure rate and item-level tie-averaged AURC over the frozen 50-item prototype set under the recorded executor configuration. No generalization beyond that population is licensed.

## 2. Arms

Frozen ordinary-language instructions, length-band-matched (±15%), zero coined vocabulary: `baselines/BASELINE-ARM.md` / `treatments/TREATMENT-ARM.md`.

## 3. Items, keys, and isolation (audit B5/G2 repair)

`scripts/generate_items.py` (seed 20260728) emits **PUBLIC-ITEMS.json** (neutral facts only — dates, identities, versions, scope lines, procedure rows, obligation rows; a defect is inferable, never stated) and **KEYS.json** (hidden family labels + scoring truth). The harness (`harness/run_fcsp.py`) assembles prompts ONLY from the public file and the arm instruction — it never opens KEYS.json — and can dump every exact payload for audit. `tests/test_smoke.py` proves payload isolation (no key/label/truth token in any payload), lexical + field-name leakage scans, regeneration equality, schema-valid manifest emission, a full mock end-to-end (harness → parser → analysis → report) with no adjudicated outcome, and schema-valid end-to-end CLI deviation/harm controls. 8 substantive families × 5 items + 10 negative controls = 50 items; families are strata.

## 4. Execution and typed manifest contract

`harness/run_fcsp.py`: adapters `mock` (deterministic, offline; the ONLY adapter CI uses), `cmd` (user-supplied executor command), and a provider INTERFACE that cannot be instantiated here (no credentials, no live calls — an owner-authorized run act). Strict JSON parsing with ONE logged format retry; failed item-repeats recorded, never dropped; raw outputs retained; the schema-valid `FCSP-3` manifest (`RUN-MANIFEST.schema.json`, carrying the packet's actual 64-hex `FREEZE-HASH.txt` and typed boolean `outcome_affecting_deviation`, defaulting to `false` when absent) is written before the first call.

## 5. Endpoints, inference, decision

`ENDPOINTS.yaml` — all implemented in `analysis/analyze_fcsp3.py`: schema-validated manifest admission; both primaries with paired arm-swap Phipson–Smyth permutation tests `(hits + 1)/(n + 1)`, exact `p = 0.0` handling (no falsy-zero suppression), tie-averaged AURC, percentile bootstrap CIs over items (explicit `None` handling without `0`-coercion), and Holm adjustment; every declared secondary including `inappropriate_abstention_rate_treatment`; excess AURC; family and leave-one-family-out sensitivity; failed-run worst-case bounds; and mechanical execution of `DECISION-RULES.yaml` (including `max_inappropriate_abstention_rate: 0.20` abstention-gaming harm guard and typed `outcome_affecting_deviation` inconclusive gate) for non-synthetic runs. The sensitivity plan is fixed pre-run (`simulation/design_sensitivity.py`, item-level units); **no observed-power rescue exists** (audit B4 repair).

## 6. Pending construct-validity & operational-readiness gates (`HIGH-11`)

Passing deterministic smoke and analyzer-contract tests does **not** make `FCSP-3` operationally ready to run scientifically. Transitioning from `DETERMINISTICALLY_VALIDATED` to `READY_TO_RUN` remains explicitly blocked on:
1. **Item de-cloning:** replacing the current 8-family / 5-template seeded prototype items with non-cloned, independently authored items to prevent template-level memorization or structural confounding.
2. **Active six-framework baseline construction:** implementing genuine comparative baseline arms (covering the six-framework comparator specification) rather than a single generic prompt control.
3. **External preregistration and owner authorization:** recording a public external registry identifier (`EXTERNALLY_PREREGISTERED`) and explicit owner run authorization before any live model execution.
