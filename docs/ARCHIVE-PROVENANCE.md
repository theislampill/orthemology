# Archive Provenance and Raw Historical Corpus

This repository was consolidated from **16,103 raw working-tree files** into a readable, topic-organized research structure so that human readers and researchers can navigate the programme directly on GitHub.

## Exact Pre-Consolidation Snapshot

Every raw research tranche, checkpoint snapshot, hash-addressed `source-store` file, closure ledger, and sanitized Restoration-Programme proposal packet remains **permanently preserved in Git history**:

- **Pre-consolidation commit (`main`):** [`a7ff0e33d1a299db640041c46b1af81ca70851f6`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6)
- **Decision record:** [Decision 0041 — Clean Corpus Consolidation](decisions/0041-clean-corpus-consolidation.md)

### Retrieving Any Historical File Locally

```bash
# View a specific historical file without changing your working tree
git show a7ff0e33d1a299db640041c46b1af81ca70851f6:<path/to/file>

# Inspect the full historical directory tree
git ls-tree -r --name-only a7ff0e33d1a299db640041c46b1af81ca70851f6
```

## Mapping of Retired Raw Directories

| Retired directory (at `a7ff0e33`) | Files retired | Where substantive content now lives |
|---|---:|---|
| `research/` (`t20-v6-20261012`, `t20-live-20261009`, `source-fidelity`) | 8,433 | [studies/](../studies/README.md) (`mathematics/`, `foundations/`, `epistemology/`, `logic/`) and [formal/](../formal/README.md) |
| `experiments/orthemology-v5-successors/`, `orthemology-v5-continuations/`, `orthemology-v5/` | 3,541 | [studies/](../studies/README.md), [formal/](../formal/README.md), [theory/lineages/](../theory/lineages/h-ics-v5/README.md), and [artifacts/](../artifacts/) |
| `docs/project-closure/` (`ar8r-v11` [sanitized as `restoration-v11` in historical summaries], `r3`, `r4`, `r7e-sol`, `reader-refactor-issue-35`, etc.) | 2,896 | [studies/restoration/](../studies/restoration/README.md) and [docs/decisions/](decisions/) |
| `docs/provenance/v5-*/` (raw tranche manifests and JSON ledgers) | 423 | Git history at `a7ff0e33d1a299db640041c46b1af81ca70851f6` |

## Epistemic Boundary

Consolidation improves readability and repository hygiene; it does **not** alter the scientific standing of any work, confer peer review or empirical validation, adopt candidate terminology, or silently amend accepted papers or private-source boundaries.
