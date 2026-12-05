# Lossless Consolidation Accounting & Automated Invariants (16,103 / 16,103 Baseline Files)

This document records the machine-verified path-hash, blob SHA-1, byte-length, and link accounting of all **16,103 baseline files** from pre-consolidation `main` ([`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6)) under the Owner Option B Directive (Issue #38 §3.3 literal-zero historical-label rule).

> **Scope limit (honest verification boundary):** Automated scripts verify path-hash bijection, byte lengths, Git blob SHA-1 equality on disk, regular-file targets, qualified local Lean import closure, and Markdown link integrity. **No finite script establishes semantic prose equivalence, scientific completeness, Lean kernel compilation (which requires `lean`/`lake`), private-archive custody, or cold reader comprehension.** Those are tracked separately in [INTEGRATION-QUALIFICATION-REPORT.md](INTEGRATION-QUALIFICATION-REPORT.md) and [docs/qualification/](qualification/A01-PR40-RECONCILIATION.md).

## Automated CI Invariants

Run `python -B scripts/verify_lossless_ledger.py`, `python -B scripts/check_consolidated_links.py`, `python -B scripts/generate_current_state.py --check`, `python -B scripts/validate_current_state.py`, and `python -B scripts/make_manifest.py --check` to verify:

1. **100.00% Unique `base_path_sha256`, Git Blob SHA-1, Byte-Length, and Allowlist Integrity (`16,103 / 16,103`):** Every baseline file in `a7ff0e33` has exactly one row in [docs/CONSOLIDATION-LEDGER.tsv.gz](CONSOLIDATION-LEDGER.tsv.gz) with verified `base_path_sha256`, baseline `blob_sha`, byte length, allowlisted disposition/method, and regular-file `target_in_head` (with zero prohibited historical labels even when decompressed).
2. **Exact Disk SHA-1 & Duplicate-Reference Verification:** Every `*_VERBATIM` row is verified byte-for-byte against its working-tree file, and every `byte_identical_duplicate_of_sha256` row is verified against `a7ff0e33` for exact blob equality. Historical-only compressed bundles (`2,544` Lean + `1,492` Python files) are retired from the active tree under Option B and preserved permanently in Git history (`a7ff0e33` / `58868dc7`) and staged for the Profile A private archive; see [archive/lossless-bundles/README.md](../archive/lossless-bundles/README.md).
3. **Formal Lean Closure & Carrier Breakdown (`P3-D01`, `DOC-03` corrected, extended by Option P2-B and PR #45):** Active [formal/](../formal/README.md) exposes `372` ordinary Lean files (`291` distinct flat core modules + `2` qualified subpath modules = `293` files in `formal/lean-core/`, `39` in `formal/type-theory/`, `6` in `formal/certificate-frontier/`, plus `34` post-R-0002 modules: `13` in `formal/post-r0002-typed-continuity/` with full 6-module transitive `Joint*` closure and `21` in `formal/post-r0002-ground-handoff/`; `0` undocumented unresolved local imports across all five `formal/` roots with the single disclosed external boundary `SelectedOutputControls`, `0` mid-file imports across all `372` files, `0` injected `sorry`/`admit`, `4,875` recognized active declaration pairs, and canonical `RobustBinaryRepair.lean` blob `a827644950b275dc6bd29b8accfce14cde0f7b21` pinned by SHA-256 and algebraic markers). Combined with the historical `2,544`-member Lean archive (`17,650` pairs at `58868dc7`), the baseline R-0002 union covers `17,782 / 17,782` recognized baseline `(namespace, theorem/lemma)` pairs, extended by the post-R-0002 modules.
4. **Reader-Facing Markdown & Designated YAML Integrity:** Every declared mandatory target root present and non-empty, `0` broken relative file links, `0` broken same-document `#anchor` links in `studies/`, `0` curated `studies/` files exceeding `350 KB`, `0` broken pinned `a7ff0e33` GitHub URLs, `0` bare `/blob/<sha>` URLs, `0` stale JSON publication-profile pointers (canonical owner: `docs/publication-profile.yaml`), `0` unresolved explicit/collapsed reference links across all declared Markdown surfaces (`55` non-README study documents under `studies/`: `52` chapters including 8 post-R-0002 Option P2 / P2-B / distributed-estate chapters + `3` bibliography companions), and `100%` live-disk / exact-`a7ff0e33` / explicit custody-unavailable reconciliation across the six designated YAML state/registry surfaces.

## Per-File Disposition Breakdown (`16,103` Total)

| Disposition | Files |
|---|---:|
| `NON_SCHOLARLY_METADATA_OR_RECEIPT` | 3,382 |
| `SYNTHESIZED_SECOND_PASS_ISSUE38` | 3,194 |
| `PRESERVED_IN_GIT_HISTORY_LEAN` | 1,570 |
| `PRESERVED_IN_GIT_HISTORY_PYTHON` | 1,492 |
| `EXACT_DUPLICATE_OF_ACCOUNTED` | 1,487 |
| `INCORPORATED_IN_STUDIES` | 1,015 |
| `NON_THEOREM_LEAN_WRAPPER` | 964 |
| `NON_SCHOLARLY_CUSTODY_SCRIPT` | 591 |
| `RETAINED_VERBATIM` | 523 |
| `PROMOTED_VERBATIM` | 374 |
| `SUBSUMED_BY_DOMINATING_LEAN` | 373 |
| `NON_SCHOLARLY_BOILERPLATE_OR_INDEX` | 356 |
| `NON_SCHOLARLY_LOG_OR_CHECKSUM` | 265 |
| `NON_SCHOLARLY_BUILD_OR_SHELL_ARTIFACT` | 240 |
| `RETIRED_TRANCHE_CUSTODY_CODE` | 124 |
| `MOVED_VERBATIM` | 75 |
| `EDITED_SUCCESSOR` | 52 |
| `RETAINED_WITH_LINK_UPDATES` | 15 |
| `MIGRATED_SUBJECT_REGISTRY` | 9 |
| `RESCUED_VERBATIM_REGISTRY` | 2 |
| **Total** | **16,103** |
