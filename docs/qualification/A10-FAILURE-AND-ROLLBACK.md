# A10 — Failure, Recovery, and Live Rollback Rehearsal Record

All drills were executed in isolated disposable clones/copies without modifying the candidate repository or remote branches.

| Control / Rehearsal | Outcome | Observed Evidence |
|---|---|---|
| Live Git rollback target: baseline `a7ff0e33` | **PASS** | tree=`9cd3f787299b774513f68837112d5f138b093dbd`, files=16103 |
| Live Git rollback target: PR #40 `6be7b96e` | **PASS** | tree=`d33048176b5dd2d9255c2ba1872215f0592ac3d9`, files=12762 |
| Disposable empty-destination rollback extraction (`PR #40 formal/type-theory`) | **PASS** | extracted=39/39 files |
| Option B wrong-authentic-source alias substitution (`LiteralSourceQ` -> `dependencies/StatisticalRepair`) | **PASS (REJECTED)** | exit=1 |
| Optimized-Python (`-O`) tampered `countermodel.py` control | **PASS (REJECTED)** | exit=1 |
| Missing mandatory root (`README.md`) link-checker control | **PASS (REJECTED)** | exit=1 |

### Carried Prior A10 Controls (Verified on Unchanged Branches)
- Empty-destination restoration of all `16,103` baseline files (`a7ff0e33` -> tree `9cd3f787...`, `0` SHA-256 mismatches) plus omission, byte-corruption, and mode-change rejection.
- Manifest drift rejection (`make_manifest.py --check` rejects wrong digest, missing/extra/duplicate entry, empty/absent manifest, and modified tracked source).
- Witness binding rejection (`check_certificate.py` rejects dual-fallback mismatch, missing/empty/incomplete `INPUT_BINDINGS.json`, and wrong helper digest).
