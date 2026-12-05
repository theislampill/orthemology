# FCSP-3 — False-Closure / Selective-Prediction Benchmark v3 (packet, NOT a run)

Corrected current packet (`CRIT-04`/`CRIT-05`/`HIGH-11` dual-review convergence; supersedes
historical `FCSP-2`, preserved byte-frozen at
[`../false-closure-selective-prediction-v2/`](../false-closure-selective-prediction-v2/), and
historical R6 `FCSP-1`, preserved byte-frozen at
[`../false-closure-selective-prediction/`](../false-closure-selective-prediction/)).
**Status is `DETERMINISTICALLY_VALIDATED` (NOT operationally `READY_TO_RUN`): no run has occurred; no result exists; nothing is externally registered.**
Canonical state: [`STATUS.yaml`](STATUS.yaml) /
[`../experiment-status.yaml`](../experiment-status.yaml).

- Protocol [`PROTOCOL.md`](PROTOCOL.md) · design [`DESIGN.yaml`](DESIGN.yaml) ·
  endpoints [`ENDPOINTS.yaml`](ENDPOINTS.yaml) · decision rules
  [`DECISION-RULES.yaml`](DECISION-RULES.yaml) · manifest schema
  [`RUN-MANIFEST.schema.json`](RUN-MANIFEST.schema.json)
- **Neutral items + hidden keys:** `items/PUBLIC-ITEMS.json` (runner-visible
  facts only) and `items/KEYS.json` (scoring truth; never in a payload), both
  from the seeded generator
  [`scripts/generate_items.py`](scripts/generate_items.py)
- **Run harness:** [`harness/run_fcsp.py`](harness/run_fcsp.py) — mock/cmd
  adapters (provider interface cannot be instantiated here), schema-valid `FCSP-3`
  manifest with actual 64-hex freeze hash and typed boolean `outcome_affecting_deviation`,
  strict parser, one logged format retry, raw retention, payload audit dump; CI uses only
  the mock adapter
- **Complete frozen analysis:**
  [`analysis/analyze_fcsp3.py`](analysis/analyze_fcsp3.py) — schema-validated manifest
  admission, every declared endpoint (including `inappropriate_abstention_rate_treatment`),
  exact `p=0.0` handling, tie-averaged AURC, paired Phipson–Smyth permutation + bootstrap CIs +
  Holm, harm rules (including abstention-gaming guard), typed deviation gate, mechanical
  decision execution (non-synthetic runs only)
- Pre-run sensitivity plan:
  [`simulation/design_sensitivity.py`](simulation/design_sensitivity.py)
- Smoke & adversarial CLI tests (produce no result): [`tests/test_smoke.py`](tests/test_smoke.py)
- Freeze: [`FREEZE-HASH.txt`](FREEZE-HASH.txt)
