# A02 / A03 — Exact Historical-Object Reachability, Private Archival Custody, and Live Recovery Receipt

## 1. Local Git-Object Reachability Audit (`A02` / `U02L`)

| Historical Object | Commit SHA | Local & Private-Bundle Status | Exact Tree SHA |
|---|---|---|---|
| Audited public baseline (`main`) | `a7ff0e33d1a299db640041c46b1af81ca70851f6` | `VERIFIED_RECOVERED` (`16,103` files) | `9cd3f787299b774513f68837112d5f138b093dbd` |
| PR #40 scholarly consolidation reference | `6be7b96e8248b86b12d3cc6213495246f2adafad` | `VERIFIED_RECOVERED` (`12,762` files) | `d33048176b5dd2d9255c2ba1872215f0592ac3d9` |
| Pre-Option-B full-archive review checkpoint | `58868dc7512dddf56f6ac6b1fb32338242cdd4d8` | `VERIFIED_RECOVERED` (`984` files) | `2ed43d7fa295cdcddc869f57f1956a85bda87135` |
| Protected historical root (Issue #38 §5) | `7efc6217c090b92d65f2c4cb8b011c18eb96bf7c` | `VERIFIED_RECOVERED` | `906b592fb2591ed918c5f0caf485ef79dca513ab` |
| Successor denominator baseline (Issue #38 §5) | `19de267cd41d2a5eeeb3eaf0b91562f706e2a916` | `VERIFIED_RECOVERED` | `08a6452e50e8e4791d02410d1c1732875e520f2e` |
| PR #39 superseded predecessor (Issue #38 §1) | `207a15fc12dd345c4a462e0d1d000d8e56ed044c` | `VERIFIED_RECOVERED` | `65bc176267f4bec54320605fd7baeac15bcd0b4b` |
| Reviewed Option B candidate (`1f4dd30e`) | `1f4dd30e14a1ca8762833f0b28d1962faeacdd14` | `VERIFIED_RECOVERED` (`1,025` files) | `5431eb49bb70dd0cabea78a8250f47d826138452` |

- **Empty-destination baseline restoration (`a7ff0e33`):** Independently verified — all `16,103` files (`310,686,293` bytes, `14,469` distinct blobs, all modes `100644`) materialized into an empty directory reproducing tree `9cd3f787299b774513f68837112d5f138b093dbd` with `0` SHA-256 mismatches.

## 2. Live Private Archival Transfer & Independent Recovery Receipt (`A03` / `U02D`)

- **Designated Private Repository:** `theislampill/orthemology-research-private`
- **Archival Directory:** `legacy-provenance-and-research-archival/` (`64` total archival files preserved at commit `37988756f8aa06589c41615dbb9b92a407d8e7f1`, tree `b2256ad8fb19584c7dc6f728a815862f3aa92458` — all `57` pre-existing cohort/supplement files preserved untouched + `7` newly uploaded bundle/manifest/recovery files under `r0002/2026-12-04-complete-git-bundle/`).
- **Complete Public Git History Bundle:**
  - **Bundle filename:** `r0002-complete-public-history.bundle` (stored as 3 plain `<= 45 MiB` byte-slices `.part01`–`.part03`, reassembled via `cat` with zero custom format or encryption per Issue #38 D3)
  - **Exact bundle size:** `118,603,463` bytes
  - **Exact bundle SHA-256:** `8d7d6267e5b2fb428fcbbf501ed5562bb0952bc605d19ac8de1c6823fa4829d9`
  - **Option B retired archives preserved inside `58868dc7` within the bundle:**
    - `archive/lossless-bundles/lean-theorems-16433.tar.gz` (`2,544` regular `.lean` files, SHA-256 `7e4cf7bdde10359708a3eed95062fa16c055d36d66ce04508cb535e9d323aef0`)
    - `archive/lossless-bundles/python-witnesses-1492.tar.gz` (`1,492` regular `.py` files, SHA-256 `f9eb6a3eecd1f8158882cfa78ff444fc25d80f652d3c646a865887f6b770a324`)
    - Raw-path `docs/CONSOLIDATION-LEDGER.tsv.gz` (`16,103` raw baseline paths)
- **Independent Fresh-Clone Recovery Verification (Executed 2026-12-04):**
  - Cloned a fresh copy of `https://github.com/theislampill/orthemology-research-private.git` (`37988756`) into an empty temporary directory and executed `restore_and_verify.py`:
    - Reassembled `118,603,463` bytes matching SHA-256 `8d7d6267e5b2fb428fcbbf501ed5562bb0952bc605d19ac8de1c6823fa4829d9`
    - Cloned `--mirror` from the reassembled bundle into an empty directory
    - Verified exact tree SHAs and file counts for all `7/7` required commits (`a7ff0e33`, `6be7b96e`, `58868dc7`, `7efc6217`, `19de267c`, `207a15fc`, `1f4dd30e`) → **`ALL A03 RECOVERY CHECKS PASSED!`**
    - Temporary clone directory removed after verification.

## 3. Narrow Remaining Owner-Held Non-Git Supplements

All required public Git history (`a7ff0e33`, `6be7b96e`, `58868dc7`, `7efc6217`, `19de267c`, `207a15fc`, `1f4dd30e`) and the `57` pre-existing cohort/supplement archives are now live and verified in `theislampill/orthemology-research-private/legacy-provenance-and-research-archival/`. The only remaining non-Git packages not present in either repository (and therefore held exclusively by the owner/custodian) are:
1. Original E1 audit package (`59,013,965` bytes, SHA-256 `9d6a9e9d42f15403535881d1dd35eea1056af0176a5b4b8d3a98bc7f552b76ad`)
2. Original CP8 implementation evidence package (`46,159,573` bytes, SHA-256 `680a492730a3d120f9d474e6a55c199570845722a1da929bb69b6a4e1067d918`)
3. Protected A06/A07 frozen reader instruments and answer-key custody ZIPs

If the owner wishes those three non-Git ZIPs co-located alongside the Git bundle in `legacy-provenance-and-research-archival/`, uploading them is the sole remaining custodian action under A03. No encryption, separate offline backup, or new destination is required per Issue #38 D3.
