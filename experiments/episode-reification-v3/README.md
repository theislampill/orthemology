# ER-3 — Episode-Reification Incremental-Value Test v3 (packet, NOT a run)

Corrected current packet (`CRIT-04`/`CRIT-05`/`HIGH-11` dual-review convergence; supersedes
historical `ER-2`, preserved byte-frozen at
[`../episode-reification-v2/`](../episode-reification-v2/), and historical R6 `ER-1`,
preserved byte-frozen at [`../episode-reification/`](../episode-reification/)).
**Status is `DETERMINISTICALLY_VALIDATED` (NOT operationally `READY_TO_RUN`): no run has occurred; no result exists; nothing is externally registered.**
Canonical state: [`STATUS.yaml`](STATUS.yaml) /
[`../experiment-status.yaml`](../experiment-status.yaml).

- Protocol [`PROTOCOL.md`](PROTOCOL.md) · archetypes
  [`E1-E5-SPEC.yaml`](E1-E5-SPEC.yaml) · arm contract
  [`BASELINE-TREATMENT-CONTRACT.md`](BASELINE-TREATMENT-CONTRACT.md) · rubric
  [`SCORING-RUBRIC.md`](SCORING-RUBRIC.md) · decision rules
  [`DECISION-RULES.yaml`](DECISION-RULES.yaml) · manifest schema
  [`RUN-MANIFEST.schema.json`](RUN-MANIFEST.schema.json)
- **Fixtures + hidden keys:** `fixtures/<case>/` (baseline log + treatment
  record from one canonical fact list) and `fixtures/KEYS.json` (scoring
  truth; never in a payload) from
  [`scripts/generate_cases.py`](scripts/generate_cases.py) — 5 archetypes × 4
  neutral variants = 20 prototype cases
- **Run harness:** [`harness/run_er.py`](harness/run_er.py) — mock/cmd
  adapters, schema-valid `ER-3` manifest with actual 64-hex freeze hash and
  typed boolean `outcome_affecting_deviation`, strict parser, one logged format
  retry, raw retention, payload audit; CI uses only the mock adapter
- **Corrected frozen analysis:**
  [`analysis/analyze_er3.py`](analysis/analyze_er3.py) — schema-validated
  manifest admission, exact `p=0.0` handling, Phipson–Smyth permutation tests,
  EQUALITY completion scoring, non-diluted `None` FP exclusion on non-legit cases,
  strict boolean & `remedy_category` E5 check, semantic traceability, Holm,
  harm rules, typed deviation gate, mechanical decision execution (non-synthetic only)
- Smoke & adversarial CLI tests (produce no result): [`tests/test_smoke.py`](tests/test_smoke.py)
- Freeze: [`FREEZE-HASH.txt`](FREEZE-HASH.txt)
