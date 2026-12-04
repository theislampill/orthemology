# Lossless Consolidation Proof (16,103 / 16,103 Files Accounted For)

This document records the complete, machine-verified accounting of all **16,103 files** from pre-consolidation `main` ([`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6)) following the full 6-wave Issue #38 intellectual consolidation and second-pass cross-document deduplication.

## Automated CI Invariants

Run `python scripts/verify_lossless_ledger.py` and `python scripts/check_consolidated_links.py` to verify:

1. **100.00% Path & SHA-1 Coverage (`16,103 / 16,103`):** Every file in `a7ff0e33` has an exact row in [docs/CONSOLIDATION-LEDGER.tsv.gz](CONSOLIDATION-LEDGER.tsv.gz).
2. **100.00% Prose Consolidation (Zero Unread Prose Archives):** All `3,195` previously unread prose/TeX/note files were read across Waves 1–5 (`55/55` batches) and second-pass deduplicated into **9 authoritative subject chapters** under [studies/](../studies/README.md), joining the 35 existing curated chapters (`44` chapters total, every chapter `≤ 350 KB`). `prose-and-notes.tar.gz` has been retired from the active repository.
3. **100.00% Lean `(namespace, theorem)` Pair Coverage (`16,433 / 16,433`):** Verified across standalone [formal/](../formal/README.md) projects and all `1,612` unmodified dominating `.lean` modules in [archive/lossless-bundles/lean-theorems-16433.tar.gz](../archive/lossless-bundles/README.md), with `0` syntax-invalid concatenated `.lean` files.
4. **100.00% Scientific Python Witnesses (`1,492 / 1,492`):** Preserved as individual runnable scripts in [archive/lossless-bundles/python-witnesses-1492.tar.gz](../archive/lossless-bundles/README.md).
5. **All `8/8` PDFs & Clean Reader Links:** Every PDF is surfaced in [README.md](../README.md); **0 broken relative links**, **0 broken `#anchor` links**, and **0 oversized (>350 KB) curated study chapters**.

## Per-File Disposition Breakdown (`16,103` Total)

| Disposition | Files |
|---|---:|
| `NON_SCHOLARLY_METADATA_OR_RECEIPT` | 3,382 |
| `SYNTHESIZED_SECOND_PASS_ISSUE38` | 3,195 |
| `PRESERVED_INTACT_LEAN_BUNDLE` | 1,612 |
| `EXACT_DUPLICATE_OF_ACCOUNTED` | 1,578 |
| `PRESERVED_INTACT_PYTHON_BUNDLE` | 1,492 |
| `NON_THEOREM_LEAN_WRAPPER` | 1,180 |
| `INCORPORATED_IN_STUDIES` | 1,015 |
| `NON_SCHOLARLY_CUSTODY_SCRIPT` | 591 |
| `RETAINED_VERBATIM` | 574 |
| `SUBSUMED_BY_DOMINATING_LEAN` | 376 |
| `NON_SCHOLARLY_BOILERPLATE_OR_INDEX` | 356 |
| `NON_SCHOLARLY_LOG_OR_CHECKSUM` | 265 |
| `NON_SCHOLARLY_BUILD_OR_SHELL_ARTIFACT` | 240 |
| `RETIRED_TRANCHE_CUSTODY_CODE` | 124 |
| `MOVED_VERBATIM` | 103 |
| `RESCUED_VERBATIM_REGISTRY` | 14 |
| `RETAINED_WITH_LINK_UPDATES` | 6 |
| **Total** | **16,103** |
