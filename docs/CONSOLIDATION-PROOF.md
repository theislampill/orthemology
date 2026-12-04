# Lossless Consolidation Accounting & Automated Invariants (16,103 / 16,103 Baseline Files)

This document records the machine-verified path, hash, archive, and link accounting of all **16,103 baseline files** from pre-consolidation `main` ([`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6)).

> **Scope limit (honest verification boundary):** Automated scripts verify path completeness, byte lengths, Git blob SHA-1 equality on disk and inside compressed bundles, regular-file targets, qualified local Lean import closure, and Markdown link integrity. **No finite script establishes semantic prose equivalence, scientific completeness, Lean kernel compilation (which requires `lean`/`lake`), private-archive custody, or cold reader comprehension.** Those remain separate independent-review and owner-qualification gates recorded in [INTEGRATION-QUALIFICATION-REPORT.md](INTEGRATION-QUALIFICATION-REPORT.md).

## Automated CI Invariants

Run `python scripts/verify_lossless_ledger.py` and `python scripts/check_consolidated_links.py` to verify:

1. **100.00% Unique Path, Git Blob SHA-1, Byte-Length, and Allowlist Integrity (`16,103 / 16,103`):** Every baseline file in `a7ff0e33` has exactly one row in [docs/CONSOLIDATION-LEDGER.tsv.gz](CONSOLIDATION-LEDGER.tsv.gz) with verified baseline SHA-1, byte length, allowlisted disposition/method, and regular-file `target_in_head`.
2. **Exact Disk & Archive Member SHA-1 Verification:** Every `*_VERBATIM` row is verified byte-for-byte against its working-tree file; every archived row is verified byte-for-byte inside [lean-theorems-16433.tar.gz](../archive/lossless-bundles/README.md) (`2,354` members) and [python-witnesses-1492.tar.gz](../archive/lossless-bundles/README.md) (`1,492` members). Seven destructive contrary controls (arbitrary accounting, duplicate row, deleted Python archive replaced by a directory, `False := by sorry` Lean stub substitution, active flagship erasure, empty `INPUT_BINDINGS.json` with tampered `countermodel.py`, and wrong-authentic-source substitution on `dependencies/StatisticalRepair.lean`) all fail with exit code `1`.
3. **Formal Lean Closure & Indented-Declaration Coverage (`16,609 / 16,609`):** `256` distinct flat modules (`257` files/module paths including the qualified alias `dependencies/StatisticalRepair.lean`) in [formal/lean-core/](../formal/README.md) (`0` unresolved qualified local imports, `0` mid-file imports, `0` injected `sorry`/`admit`), plus `16,609 / 16,609` Lean `(namespace, theorem/lemma)` pairs (including indented declarations) preserved across `formal/` and `lean-theorems-16433.tar.gz`.
4. **Reader-Facing Markdown Integrity:** `0` broken relative links, `0` broken internal `#anchor` links, `0` curated `studies/` files exceeding `350 KB`, `0` broken pinned `a7ff0e33` GitHub URLs, `0` bare `/blob/<sha>` URLs, and `0` unresolved explicit/collapsed reference links across all `65` reader-facing Markdown files (`47` non-README study documents under `studies/`: `44` chapters + `3` bibliography companions).

## Per-File Disposition Breakdown (`16,103` Total)

| Disposition | Files |
|---|---:|
| `NON_SCHOLARLY_METADATA_OR_RECEIPT` | 3,382 |
| `SYNTHESIZED_SECOND_PASS_ISSUE38` | 3,194 |
| `PRESERVED_INTACT_PYTHON_BUNDLE` | 1,492 |
| `EXACT_DUPLICATE_OF_ACCOUNTED` | 1,487 |
| `PRESERVED_INTACT_LEAN_BUNDLE` | 1,485 |
| `NON_THEOREM_LEAN_WRAPPER` | 1,155 |
| `INCORPORATED_IN_STUDIES` | 1,015 |
| `NON_SCHOLARLY_CUSTODY_SCRIPT` | 591 |
| `RETAINED_VERBATIM` | 565 |
| `SUBSUMED_BY_DOMINATING_LEAN` | 373 |
| `NON_SCHOLARLY_BOILERPLATE_OR_INDEX` | 356 |
| `NON_SCHOLARLY_LOG_OR_CHECKSUM` | 265 |
| `PROMOTED_VERBATIM` | 256 |
| `NON_SCHOLARLY_BUILD_OR_SHELL_ARTIFACT` | 240 |
| `RETIRED_TRANCHE_CUSTODY_CODE` | 124 |
| `MOVED_VERBATIM` | 77 |
| `EDITED_SUCCESSOR` | 14 |
| `ARCHIVED_VERBATIM_LEAN` | 12 |
| `MIGRATED_SUBJECT_REGISTRY` | 9 |
| `RETAINED_WITH_LINK_UPDATES` | 6 |
| `RESCUED_VERBATIM_REGISTRY` | 5 |
| **Total** | **16,103** |
