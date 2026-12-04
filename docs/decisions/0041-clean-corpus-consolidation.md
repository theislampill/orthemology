# Decision 0041: Clean Corpus Consolidation and Reader-First Working Tree

- **Status:** Accepted (branch `refactor/clean-consolidation-20261201`)
- **Date:** 2026-12-01
- **Pre-consolidation baseline:** `a7ff0e33d1a299db640041c46b1af81ca70851f6` (`main`)

## Context

Over successive research tranches (v5 consolidation, v5 continuations, v5 successors T07–T20, T20 live checkpoints, T20 v6, and Restoration-Programme V11), the repository working tree grew to **16,103 files (~296 MB)**. Over 95% of those files were hash-addressed `source-store` copies, checkpoint snapshots, closure ledgers, and tranche-custody test scripts, making the repository opaque to human readers and researchers.

An earlier consolidation attempt (`refactor/r-0002-scholarly-consolidation-20261025`) left 12,762 files in the working tree because it attempted to keep tranche-custody validators satisfied via binary receiver blobs and multi-hundred-kilobyte identity-binding ledgers, while producing monolithic 1.3 MB Markdown files.

## Decision

1. **Git history is the immutable raw archive.** All 16,103 pre-consolidation files remain permanently retrievable at commit `a7ff0e33d1a299db640041c46b1af81ca70851f6` (documented in [docs/ARCHIVE-PROVENANCE.md](../ARCHIVE-PROVENANCE.md)).
2. **Core works remain intact.** `manuscript/`, `theory/`, `companion/`, `applications/`, `examples/`, `schemas/`, `terminology/`, `references/`, `artifacts/`, and `publication/` are preserved untouched.
3. **Substantive later research is organized into modular `studies/` and deduplicated `formal/`.** Later mathematical, foundational, epistemological, logical, and Restoration-Programme scholarship is consolidated into readable Markdown chapters under `studies/` and deduplicated Lean 4 modules under `formal/`.
4. **Raw tranche dumps and tranche-custody CI tests are retired from the working tree.** CI (`.github/workflows/validate.yml`) validates the active consolidated repository: core framework semantics, schemas, companion firewall, experiment readiness, PDF consistency, and internal Markdown link integrity.

## Consequences

- Working-tree file count drops from **16,103** to roughly **450–550 files** (~97% reduction).
- Every scholarly work is directly readable on GitHub with no broken internal links and no custom retrieval tooling.
- No scientific status, proof scope, firewall boundary, or non-adoption honesty note is weakened.
