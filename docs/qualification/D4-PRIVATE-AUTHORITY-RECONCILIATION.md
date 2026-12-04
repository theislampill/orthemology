# D4 — Private Scholarly Authority & Public/Private Boundary Reconciliation

This dossier reconciles the private research branches in `theislampill/orthemology-research-private` against the consolidated public candidate (`1f4dd30e`, tree `5431eb49bb70dd0cabea78a8250f47d826138452`) while strictly preserving private confidentiality (no private manuscript prose, unpublished drafts, or protected keys are copied into this public repository).

## 1. Private Repository Inventory Reconciled (`theislampill/orthemology-research-private`)

| Private Branch / Surface | Exact Commit SHA | Population | Public Blob Overlap (`1f4dd30e`) | Authority & Reconciliation Finding |
|---|---|---|---|---|
| `main` (`legacy-provenance-and-research-archival/`) | `37988756f8aa06589c41615dbb9b92a407d8e7f1` | `64` archival files (`57` prior + `7` complete Git bundle files) | N/A (archival storage) | Verified A03 custody and fresh-clone recovery for all `7` required public Git commits (see [A02-A03-PRESERVATION-AND-CUSTODY.md](A02-A03-PRESERVATION-AND-CUSTODY.md)). |
| `research/paper11-candidate002` | `d9192ccdd7c2323c61c5df1e5f6d8b2a4d44fda2` | `8,765` files (`7,777` unique blobs) | **`0` shared exact blobs** | **Zero unauthorized public disclosure.** Per private `checkpoint/CHECKPOINT_SCOPE.md` and `checkpoint/QUALIFICATION_CUT.md`, Paper 11 candidate002 remains **unfinished** (24-hour principal research mandate open; no assembled manuscript at root; frozen receiving cut §§273–280 / 447 minutes). Public constructive-correction companions remain cleanly separated and never claim Paper 11 completion or adoption. |
| `research/meniscus-wave-20261021` | `742d21e241042896541c3f13420f5cd45f7b5bc0` | `5,798` files (`5,479` unique blobs) | **`19` shared exact blobs** (all `19` are public baseline files vendored *into* private `sources/`/`vendor/`) | **Zero unauthorized public disclosure.** All `19` shared blobs are public repository sources (`theory/orthemic-core-formalization.md`, `docs/decisions/0033-*.md`, `formal/lean-core/*.lean`, `formal/type-theory/*.lean`, `tests/noetic-application-fixtures.yaml`, `applications/daee-epistemics/*.md/*.yaml`) referenced as inputs inside the private research waves. |

## 2. Accepted Papers 1–10 & Paper 11 Candidate001 Boundary

Direct inspection of `theislampill/orthemology-research-private` (`README.md`, `checkpoint/CHECKPOINT_SCOPE.md`, `checkpoint/QUALIFICATION_CUT.md`) establishes that:
1. **Accepted Papers 1–10** and **Paper 11 candidate001** are **not stored** in either `theislampill/orthemology` or `theislampill/orthemology-research-private` (*"The candidate001 manuscript and accepted P1–P10 are external inherited dependencies, not new candidate002 discoveries or export targets... Papers 1–10 remain owner-accepted and untouched. Paper11 candidate001 is internally qualified, with owner acceptance pending."*).
2. **No silent alteration, omission, or unauthorized publication:** The public candidate (`1f4dd30e`) makes zero claim of modifying, superseding, or incorporating Accepted Papers 1–10 or Paper 11 candidate001/candidate002, and passes `scripts/validate_evidence_boundary.py` (`0` private-evidence vocabulary leaks).
3. **No scientific authority conflict detected** between the consolidated public `studies/` corpus and the accessible private branches (`research/paper11-candidate002` and `research/meniscus-wave-20261021`).

## 3. Narrow Remaining Owner Receiving Action (D4)

Because the full manuscript bodies and controlling reviews of Accepted Papers 1–10 and Paper 11 candidate001 are held exclusively outside both repositories:
- **Option 1 (Full text-level D4 reconciliation):** Stage the Accepted Papers 1–10 and Paper 11 candidate001 manuscripts + controlling reviews in a protected branch/directory of `theislampill/orthemology-research-private` so an entitled reconciliation pass can compare them directly against `studies/`.
- **Option 2 (Owner confirmation of external-dependency boundary):** Confirm that verified zero leakage + preserved external-dependency authority for Papers 1–10 and Paper 11 candidate001, together with the completed reconciliation of `research/paper11-candidate002` and `research/meniscus-wave-20261021`, satisfies D4 without staging Papers 1–10 into GitHub.
