# A02 / A03 — Exact Historical-Object Reachability, Mandatory Private Custody, and Attributable Recovery Receipt

## 1. Local & Private-Bundle Git-Object Reachability Audit (`A02` / `U02L`)

| Historical Object | Commit SHA | Verified Tree SHA | Supplied File-Count Predicate |
|---|---|---|---|
| Audited public baseline (`main`) | `a7ff0e33d1a299db640041c46b1af81ca70851f6` | `9cd3f787299b774513f68837112d5f138b093dbd` | `16,103` files (`310,686,293` B; empty-destination restoration verified, `0` mismatches) |
| PR #40 scholarly consolidation reference | `6be7b96e8248b86b12d3cc6213495246f2adafad` | `d33048176b5dd2d9255c2ba1872215f0592ac3d9` | `12,762` files |
| Pre-Option-B full-archive review checkpoint | `58868dc7512dddf56f6ac6b1fb32338242cdd4d8` | `2ed43d7fa295cdcddc869f57f1956a85bda87135` | `984` files (contains retired Lean/Python `.tar.gz` bundles + raw-path ledger) |
| Protected historical root (Issue #38 §5) | `7efc6217c090b92d65f2c4cb8b011c18eb96bf7c` | `906b592fb2591ed918c5f0caf485ef79dca513ab` | Tree identity verified (no file-count predicate in manifest) |
| Successor denominator baseline (Issue #38 §5) | `19de267cd41d2a5eeeb3eaf0b91562f706e2a916` | `08a6452e50e8e4791d02410d1c1732875e520f2e` | Tree identity verified (no file-count predicate in manifest) |
| PR #39 superseded predecessor (Issue #38 §1) | `207a15fc12dd345c4a462e0d1d000d8e56ed044c` | `65bc176267f4bec54320605fd7baeac15bcd0b4b` | Tree identity verified (no file-count predicate in manifest) |
| Reviewed Option B candidate (`1f4dd30e`) | `1f4dd30e14a1ca8762833f0b28d1962faeacdd14` | `5431eb49bb70dd0cabea78a8250f47d826138452` | `1,025` files |

*(Precision note: `restore_and_verify.py` verifies all `7` commit/tree identities and the `4` supplied file-count predicates above.)*

## 2. Mandatory Private Archival Custody & Attributable Fresh-Clone Recovery Receipt (`A03` / `U02D`)

Under Issue #38 Profile A (D3/U02D), custody and recoverability of required Git history and indispensable non-Git evidence in `theislampill/orthemology-research-private/legacy-provenance-and-research-archival/` are **mandatory** (encryption, separate offline backups, and additional destinations are waived; protected access restrictions remain enforced).

- **Designated Private Repository:** `https://github.com/theislampill/orthemology-research-private.git`
- **Archival Directory Population (`71` total files at live `main` commit `90e9231a`):**
  1. **`57` preceding archival files** preserved byte-identically (`20` archive transports + `37` metadata/support files, including `r0002/2026-11-02-published2446-663f/evidence-supplement.tar.gz`).
  2. **`7` complete public Git history bundle files** (`r0002/2026-12-04-complete-git-bundle/`, committed at `37988756f8aa06589c41615dbb9b92a407d8e7f1`):
     - `r0002-complete-public-history.bundle` (`118,603,463` bytes, SHA-256 `8d7d6267e5b2fb428fcbbf501ed5562bb0952bc605d19ac8de1c6823fa4829d9`, stored as 3 plain `<= 45 MiB` byte-slices `.part01`–`.part03`), preserving all `7` required commits (including `58868dc7`'s `lean-theorems-16433.tar.gz` SHA-256 `7e4cf7bd...` and `python-witnesses-1492.tar.gz` SHA-256 `f9eb6a3e...`).
  3. **`6` indispensable non-Git evidence files** (`r0002/2026-12-04-non-git-evidence/`, committed at `f8a2d548ea8cfb9dfad56c85c74bed3fce119263`):
     - **`E1` (`Orthemology_Audit_Evidence_2026-10-24.zip`):** `59,013,965` bytes, SHA-256 `9d6a9e9d42f15403535881d1dd35eea1056af0176a5b4b8d3a98bc7f552b76ad`, `231` ZIP members (`230` data + manifest: `E2` `file-dispositions.jsonl`, `E3` `work-review.jsonl`, `E5` engineering contracts, `E6` scientific/reader ledgers), stored as 2 plain `<= 45 MiB` byte-slices (`.part01`, `.part02`).
     - **`CP8` (`Orthemology_R0002_Implementation_Evidence_2026-10-24.zip`):** `46,159,573` bytes, SHA-256 `680a492730a3d120f9d474e6a55c199570845722a1da929bb69b6a4e1067d918`, `354` ZIP members (all 8 fixed A05 artifact ZIPs & 368 command-log receipts), stored verbatim.
  4. **`1` attributable private-origin recovery receipt** (`r0002/2026-12-04-RECOVERY-RECEIPT.json`, committed at **`90e9231a`**):
     - Records exact fresh-clone execution (`git clone --depth 1 https://github.com/theislampill/orthemology-research-private.git <empty_temp_dir>`) at private commit `f8a2d548ea8cfb9dfad56c85c74bed3fce119263` (tree `ad374749b1a21d3347518597e018cda493148a5e`), executing both `2026-12-04-complete-git-bundle/restore_and_verify.py` (`7` trees + `4` file counts verified, `exit 0`, `ALL A03 RECOVERY CHECKS PASSED!`) and `2026-12-04-non-git-evidence/restore_and_verify.py` (`E1` `231` ZIP members CRC OK + `CP8` `354` ZIP members CRC OK, `exit 0`, `ALL A03 NON-GIT RECOVERY CHECKS PASSED!`), followed by clean removal of the temporary clone.

## 3. Protected Role Segregation Boundary
- The owner's protected **A07 scoring-custody archive** (frozen 15+2 answer keys and rubrics) is intentionally **excluded** from ordinary repository access and retained exclusively by the owner/segregated adjudicator per Issue #38 security restrictions.
