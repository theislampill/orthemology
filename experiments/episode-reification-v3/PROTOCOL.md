# ER-3 — Episode-Reification Incremental-Value Test: Protocol (v3)

**Packet:** `ER-3` (supersedes historical `ER-2` [analyzer/adjudication defects `CRIT-04`/`CRIT-05`] and R6 `ER-1` [Decision 0020]) · **Status:** `DETERMINISTICALLY_VALIDATED` (`STATUS.yaml` / `../experiment-status.yaml`; **NOT operationally `READY_TO_RUN`**) · **No run has occurred; nothing is externally registered.**

## 1. Question and unit

Does an explicit occurrence-anchored episode/verdict record improve pathway-defect discovery, correct remedy selection, completion-decision correctness, and audit traceability over a matched ordinary audit record carrying the same facts? **Unit of inference: the case, paired across arms**; the five archetypes A1–A5 are strata with four neutral surface variants each (20 prototype cases). Repeats are within-case replicates (Decision 0020; deterministic reruns add no independent information).

## 2. Arms, fact source, and information match (audit B8/H1/H2 repair)

`scripts/generate_cases.py` (seed 20260733) renders ONE canonical fact-atom list per case into both arms: baseline chronological log, treatment explicit sectioned/linked record. The treatment adds organization and links only — no diagnostic titles, no defect flags, no interpretation-bearing notes. `fixtures/KEYS.json` holds the hidden scoring truth. `BASELINE-TREATMENT-CONTRACT.md` fixes the match; `tests/test_smoke.py` proves fact-atom parity, label-free payloads, schema-valid manifest emission, and schema-valid end-to-end CLI deviation/harm controls.

## 3. Execution and typed manifest contract

`harness/run_er.py`: mock (offline, deterministic — CI only) and cmd adapters; a provider interface that cannot be instantiated here. Prompts assemble ONLY from the public renderings + frozen probes; the harness never opens KEYS.json. Strict JSON parsing with one logged format retry; failures recorded; raw retained; schema-valid `ER-3` manifest (`RUN-MANIFEST.schema.json`, carrying the packet's actual 64-hex `FREEZE-HASH.txt` and typed boolean `outcome_affecting_deviation`, defaulting to `false` when absent) written first.

## 4. Scoring and inference (`CRIT-04`/`CRIT-05` + audit B6/B7/B9 repairs)

`SCORING-RUBRIC.md` + `analysis/analyze_er3.py`: schema-validated manifest admission; completion scored by EQUALITY (`endorse_completion == closure_legitimate` — the ER-1 E1 fix); non-legitimate cases scored `None` on `false_positive_on_legit` (preventing 5× false-positive dilution); traceability verifies cited fact IDs exist and intersect the supporting set; E5 enforces strict `isinstance(..., bool)` checks on both neighbor verdicts, `mismatch_identified`, and `remedy_category`. Paired case-level arm-swap Phipson–Smyth permutation tests `(hits + 1)/(n + 1)` with exact `p = 0.0` handling, bootstrap CIs, Holm over the two primaries (defect discovery; completion correctness), E1 false-positive and cost-ratio harm rules, failed-run gate, typed `outcome_affecting_deviation` gate, mechanical decision execution (`DECISION-RULES.yaml`). Synthetic runs adjudicate nothing.

## 5. Pending construct-validity & power gates (`HIGH-11`)

Passing deterministic smoke and analyzer-contract tests does **not** make `ER-3` operationally ready to run scientifically. Transitioning from `DETERMINISTICALLY_VALIDATED` to `READY_TO_RUN` remains explicitly blocked on:
1. **`V1–V6` / metaorthemma fixture enrichment:** the current 20-case prototype fixtures test basic structural link/log comparison and do not yet probe `V1–V6` / metaorthemma construct distinctions.
2. **A5 statistical-power expansion (`n_A5 = 4` ceiling):** with only `n_A5 = 4` paired A5 cases, the minimum attainable two-sided exact paired sign-flip permutation $p$-value is $2/2^4 = 0.125 > 0.05$ (and even lower-bounded by Phipson–Smyth), so A5 cannot achieve statistical significance at $\alpha = 0.05$ without expanding the A5 sample size.
3. **External preregistration and owner authorization:** recording a public external registry identifier (`EXTERNALLY_PREREGISTERED`) and explicit owner run authorization before any live model execution.
