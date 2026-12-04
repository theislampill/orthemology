# A02 / A03 — Exact Historical-Object Reachability & Profile A Custody Manifest

## 1. Local Git-Object Reachability Audit (`A02` / `U02L`)

| Historical Object | Commit SHA | Local Git Status | Exact Tree SHA |
|---|---|---|---|
| Audited public baseline (`main`) | `a7ff0e33d1a299db640041c46b1af81ca70851f6` | `REACHABLE_LOCAL_GIT` | `9cd3f787299b774513f68837112d5f138b093dbd` |
| PR #40 scholarly consolidation reference | `6be7b96e8248b86b12d3cc6213495246f2adafad` | `REACHABLE_LOCAL_GIT` | `d33048176b5dd2d9255c2ba1872215f0592ac3d9` |
| Pre-Option-B full-archive review checkpoint | `58868dc7512dddf56f6ac6b1fb32338242cdd4d8` | `REACHABLE_LOCAL_GIT` | `2ed43d7fa295cdcddc869f57f1956a85bda87135` |
| Protected historical root (Issue #38 §5) | `7efc6217c090b92d65f2c4cb8b011c18eb96bf7c` | `REACHABLE_LOCAL_GIT` | `906b592fb2591ed918c5f0caf485ef79dca513ab` |
| Successor denominator baseline (Issue #38 §5) | `19de267cd41d2a5eeeb3eaf0b91562f706e2a916` | `REACHABLE_LOCAL_GIT` | `08a6452e50e8e4791d02410d1c1732875e520f2e` |
| PR #39 superseded predecessor (Issue #38 §1) | `207a15fc12dd345c4a462e0d1d000d8e56ed044c` | `REACHABLE_LOCAL_GIT` | `65bc176267f4bec54320605fd7baeac15bcd0b4b` |

- **Empty-destination baseline restoration (`a7ff0e33`):** Independently verified in cold review — all `16,103` files (`310,686,293` bytes, `14,469` distinct blobs, all modes `100644`) materialized into an empty directory reproducing tree `9cd3f787299b774513f68837112d5f138b093dbd` with `0` SHA-256 mismatches.

## 2. Option B Retired Historical-Only Archives (Staged for Profile A Private Archive)

Under the Owner Option B Directive (Issue #38 §3.3 literal-zero rule), the following historical-only compressed files were moved out of the active public tree while remaining permanently recoverable from Git commit `58868dc7` and baseline `a7ff0e33`:

| Historical Artifact (at `58868dc7`) | Members / Scope | Exact SHA-256 | Target Private Custody Destination |
|---|---|---|---|
| `archive/lossless-bundles/lean-theorems-16433.tar.gz` | `2,544` regular `.lean` files (`17,650` archive pairs; `17,782` combined union with active `formal/`) | `7e4cf7bdde10359708a3eed95062fa16c055d36d66ce04508cb535e9d323aef0` | `theislampill/orthemology-research-private/legacy-provenance-and-research-archival/` |
| `archive/lossless-bundles/python-witnesses-1492.tar.gz` | `1,492` regular `.py` files | `f9eb6a3eecd1f8158882cfa78ff444fc25d80f652d3c646a865887f6b770a324` | `theislampill/orthemology-research-private/legacy-provenance-and-research-archival/` |
| Raw-path `docs/CONSOLIDATION-LEDGER.tsv.gz` (at `58868dc7`) | `16,103` raw baseline paths (replaced in active tree by `base_path_sha256` bijection) | Recoverable from `git show 58868dc7:docs/CONSOLIDATION-LEDGER.tsv.gz` | `theislampill/orthemology-research-private/legacy-provenance-and-research-archival/` |

## 3. Remaining Owner / Custodian Action (`A03` / `U02D`)

- Push/verify the complete public Git bundle (covering `a7ff0e33`, `6be7b96e`, `58868dc7`, and the final integrated commit) plus the indispensable non-Git evidence ZIPs (`E1`, CP8/CP12 packages, protected reader custody ZIPs) in `theislampill/orthemology-research-private/legacy-provenance-and-research-archival/` and record the independent recovery receipt. No encryption or separate offline backup is required per Issue #38 D3.
