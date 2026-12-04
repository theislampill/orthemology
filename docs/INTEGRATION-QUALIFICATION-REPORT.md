# R-0002 Integration Qualification Report (Issue #38)

- **Candidate Branch:** `refactor/clean-consolidation-20261201` (preserving baseline `e0aaf69e`, tagged `r0002-candidate-e0aaf69e`, and review checkpoint `45fb33c7`)
- **Original Baseline (`main`):** `a7ff0e33d1a299db640041c46b1af81ca70851f6` (`16,103` tracked files, `9,527` directories, `310,686,293` logical bytes)
- **PR #40 Reference:** `6be7b96e8248b86b12d3cc6213495246f2adafad` (`12,762` tracked files)
- **Status:** **READY FOR INDEPENDENT RE-REVIEW — NOT AUTHORIZED FOR MERGE OR ISSUE #38 CLOSURE**

---

## 1. Summary of Remediation Following Independent Review of `45fb33c7`

An independent audit of candidate `45fb33c7` returned **REJECT** with six blocking defect classes. All locally actionable defects have been remediated in this candidate without discarding `e0aaf69e` or `45fb33c7`:

1. **Mathematical distortions and unreconciled corrections (all 7 + 7 fixed):**
   - `studies/restoration/compositional-interface-proposals-and-countermodels.md`: Restored $A \models C$ premise in Theorem 1.2; applied `RC21` (at most 320 admissible intended assignments of 512 raw bit-vectors).
   - `studies/mathematics/information-geometry-and-bregman-dynamics.md`: Fixed Theorem 2.13(2) general dimension ceiling $2^{|W||X|}-1$ vs. binary-label case $2^{2|W|}-1$; fixed second derivative at $v=1$ from $165/2$ to $165$; retired stale "open" fixed-codebook remark.
   - `studies/mathematics/collective-restoration-and-operational-histories.md`: Restored complete all-subsets threshold-family hypothesis $\mathcal{F}=\binom{[m]}{q}, \mathcal{G}=\binom{[m]}{r}$; retired stale "open" `HasE [] c3 (W originalQ)`.
   - `studies/mathematics/codebook-bounds-and-continuation-viability.md`: Restored normalized power weights $w_i = a_i^p / \sum_j a_j^p$ in Theorem 6.3; separated arbitrary-prior divergence from `ConcreteSparsePrior` finite-endpoint nonconvexity in Theorem 6.4(3).
   - `studies/logic/formal-proof-audits-and-type-boundaries.md`: Fixed sign error $a_r \ge 0, a_r' = -a_{r+1} \le 0$; retired stale "open" `HasE [] c3 (W q)` at both locations.
   - `studies/restoration/fibre-factorization-synthesis-and-challenges.md`: Applied off-range extension guard to `SPA-R9`, `RC08` error-exhaustiveness guard to `T352`, and `RC10` unit-cost guard to $\operatorname{sep}_f \ge \operatorname{sep}_0 + f$.
   - `studies/restoration/adversarial-audit-and-methodological-lessons.md`: Applied `RC08` guard to `T352` and `RC01` complete-history conditioning clarification (including prior auxiliary signals $D_{<t}$) to `T133`.
   - `studies/epistemology/epistemic-tuples-warrant-and-daee-formalism.md`: Retired stale "open" `HasE [] c3 (W originalQ)`.
2. **PR #40 source-critical apparatus, reference links, and pinned baseline URLs:**
   - Restored all four lost PR #40 bibliography/source-identity blocks (`interventions-intrinsic-reasons-and-rivals.md`, `recognition-warrant-and-restoration.md`, `sovereignty-conformance-and-edition-scope.md` -> companion `received-actuality-references.md` to stay under `350 KB`, and `source-context-and-reacquisition.md`).
   - Restored `427` missing CommonMark reference-link definitions (`0` unresolved `[text][label]` links across `studies/`).
   - Fixed all `407` broken pinned `a7ff0e33` GitHub URLs (`0` broken pinned URLs across all `63` reader-facing Markdown files).
3. **Formal Lean transitive closure and executable Python witnesses:**
   - Promoted all `241` transitive local Lean dependencies into `formal/lean-core/` (`256` total modules, `0` unresolved local imports), selecting the exact `≤` edition of `RationalRepairCertificate.lean` (`9d069a77...`) and `- (u-l)/2*e^2` edition of `RobustBinaryRepair.lean` (`f2493eb8...`) verified against `GeneratedConfidenceCertificates.lean`.
   - Fixed indented-theorem detection in `scripts/verify_lossless_ledger.py` and rebuilt `archive/lossless-bundles/lean-theorems-16433.tar.gz` (`2,354` members, `16,609 / 16,609` `(namespace, theorem/lemma)` pairs, recovering `ConcreteUniverse.lean` and all 14 indented-theorem files).
   - Fixed all three failing Python witnesses (`test_certificate_checker.py`, `check_certificate.py` + `compute_hidden_bound.py`, `check_parity.py`); all promoted Python witnesses execute locally with exit code `0`.
4. **Hardened verifiers and honest ledger dispositions:**
   - Reclassified all `23` edited active/registry files from false `*_VERBATIM` claims to `EDITED_SUCCESSOR` (`14`) and `MIGRATED_SUBJECT_REGISTRY` (`9`).
   - Hardened `scripts/verify_lossless_ledger.py` to enforce unique 16,103-row completeness, exact baseline byte lengths, allowlisted dispositions/methods, regular-file targets, disk Git blob SHA-1 equality for all verbatim rows, exact archive member Git blob SHA-1 equality inside **both** Lean and Python `.tar.gz` bundles, and `formal/lean-core/` import closure. All **4/4** destructive contrary controls (`arbitrary-accounting`, `duplicate-row`, `python-witnesses-removed`, `theorem-bodies-replaced`) now **FAIL (exit 1)**.
   - Hardened `scripts/check_consolidated_links.py` to verify pinned `a7ff0e33` GitHub URLs against `git ls-tree -r a7ff0e33` and CommonMark `[text][label]` reference links.

---

## 2. Original Issue #38 Acceptance Matrix (`A01–A12`)

This matrix uses the **exact original Issue #38 `A01–A12` gate definitions** (no gate substitutions). Local technical passes are separated strictly from gates that remain `NOT_RUN` or `BLOCKED_OWNER_REQUIRED`.

| Gate | Original Issue #38 Requirement | Current Status | Concrete Evidence & Remaining Boundary |
|---|---|---|---|
| **A01** | Intellectual **and** physical consolidation of all 16,103 original paths, later deltas, 448 coverage entries, and discovered contributions | **PARTIAL / READY FOR RE-REVIEW** | `16,103 / 16,103` baseline paths accounted for in `docs/CONSOLIDATION-LEDGER.tsv.gz`; all `3,195` unread prose/notes synthesized into `45` study files (`<= 350 KB`); all 7 review math distortions and 7 unreconciled corrections repaired; PR #40 apparatus restored. Independent semantic re-review of the repaired corpus is required to close A01. |
| **A02** | Exact independent empty-destination restoration, every byte length/SHA-256/blob/mode/tree and required history/dependency closure | **LOCAL_TECHNICAL_PASS (Git) / INDEPENDENT_RECEIVER_REQUIRED** | `a7ff0e33` remains reachable verbatim in Git history (`16,103` files); independent review already verified full empty-destination materialization of `a7ff0e33` from Git. Independent re-verification of Profile A supplement closure remains outside local CI. |
| **A03** | Actual custody/eligibility in designated private GitHub archive (`theislampill/orthemology-research-private/legacy-provenance-and-research-archival/`), including holds | **BLOCKED_OWNER_REQUIRED** | Private archive custody and recovery cannot be verified from this public workspace; requires owner/entitled custodian verification. |
| **A04** | Every affected consumer/scientific contract, original denominator, CI, identity/status/evidence contracts | **PARTIAL / WORKFLOW_MAPPING_REQUIRED** | `0` broken relative links, `0` broken `#anchor`s, `0` broken pinned `a7ff0e33` URLs, `0` unresolved `[text][label]` references across `63` Markdown files; core validators pass locally. Full line-by-line obligation mapping of all `71` baseline workflow run blocks (`.github/workflows/validate.yml`) vs. current CI requires owner/engineering sign-off. |
| **A05** | Eight fixed reproducibility selections and every additionally affected family, with exact dependency/identity carry or execution | **PARTIAL (Python PASS / Lean NOT_RUN locally)** | `formal/lean-core/` (`256` modules) is transitively import-closed (`0` unresolved local imports); `formal/type-theory/` (`39`) and `formal/certificate-frontier/` (`8`) match PR #40 byte-for-byte; all promoted `formal/witnesses/` Python scripts pass locally (`exit 0`). Lean/Mathlib kernel compilation (`lean`/`lake`) was **not** executed locally and requires hosted/toolchain execution or verified unchanged-dependency carry. |
| **A06** | Scientific comprehension across all twelve avenues in at least three independent cold sessions, with source-keyed adjudication | **NOT_RUN (OWNER/ADJUDICATOR REQUIRED)** | Protected reader sessions and source-keyed adjudication are segregated in owner/adjudicator custody and cannot be self-run by the consolidation author. |
| **A07** | Frozen anti-rediscovery questions: 15 base + 2 held-outs, score threshold, misses/retests, no status promotion | **NOT_RUN (OWNER/ADJUDICATOR REQUIRED)** | Frozen scoring instrument and answer keys remain in owner/adjudicator custody (`orthemology-r0002-scoring-custody-OWNER-ADJUDICATOR-ONLY`). |
| **A08** | Complete, legible, directly readable actual scholarship and required companions | **LOCAL_TECHNICAL_PASS / READY FOR RE-REVIEW** | `45` readable study files (`max 344 KB <= 350 KB`), `8/8` PDFs byte-identical to baseline and PR #40, `0` broken links or unresolved references, PR #40 bibliographies restored, and all `45fb33c7` mathematical defects repaired. Independent scholarly re-review required. |
| **A09** | Four maintainability scenarios and actual subsequent contributions | **NOT_RUN** | Maintainability scenario exercises have not yet been executed on this candidate. |
| **A10** | Applicable failure/rollback adversarial classes and positive liveness | **LOCAL_PASS (Verifiers) / ROLLBACK_EXERCISE_PENDING** | Hardened `scripts/verify_lossless_ledger.py` passes positive control (`exit 0`) and rejects **4/4** destructive contrary controls (`arbitrary-accounting`, `duplicate-row`, `python-witnesses-removed`, `theorem-bodies-replaced`, all `exit 1`). Full live branch rollback drill remains separate. |
| **A11** | Every retained generator/publication chain, twice-to-clean convergence, exact old publications/new provenance and rendering | **NOT_RUN (HOSTED CI REQUIRED)** | All `8/8` PDFs remain byte-identical to baseline and PR #40; hosted CI Typst/PDF twice-to-clean rebuild and rendering verification require GitHub Actions execution. |
| **A12** | Whole-candidate independent mathematical/philosophical/engineering qualification, A01–A11 joins, tested rollback and authorized integrated receiving | **BLOCKED_OWNER_REQUIRED** | Pending independent re-review of this remediated candidate, hosted CI, owner custody/reader gates (`A03`, `A06`, `A07`, `A09`, `A11`), prohibited-label provenance ruling below, and explicit owner authorization. |

---

## 3. Prohibited Historical-Label Cleanup & Owner Provenance-Exception Request

Issue #38 §3.3 requires zero case-insensitive occurrences of the deprecated historical programme label in the final tracked tree, while §3.3 ¶3 explicitly forbids silently altering accepted immutable editions or discarding proof/citation integrity when a verified conflict arises.

In this candidate:
- **Zero** tracked filenames or directory paths contain the deprecated label (all legacy registry files were migrated to subject-based paths under `docs/registries/`).
- **Zero** occurrences remain in active scholarly prose or in this qualification report.
- **Residual occurrences exist strictly in immutable provenance surfaces** that cannot be mechanically scrubbed without breaking link or byte integrity:
  1. Immutable pinned baseline GitHub URLs pointing to `a7ff0e33` (where mechanical renaming previously broke 343 links).
  2. Three byte-identical historical lineage files under `theory/lineages/`.
  3. Hash-bound historical baseline path columns in `docs/CONSOLIDATION-LEDGER.tsv.gz`, `docs/provenance/RELEASE-MANIFEST.sha256`, and compressed archive member paths.

**Requested Owner Ruling:** Confirm whether immutable pinned `a7ff0e33` provenance URLs, `theory/lineages/`, and hash-bound baseline inventories receive an explicit Issue #38 §3.3 ¶3 provenance exception, or whether the owner directs an alternative handling for those immutable records.

---

## 4. Recommended Next Steps

1. Run independent re-review against the updated review branch (`refactor/r-0002-clean-review-20261204`) to confirm closure of all `45fb33c7` mathematical, citation, formal-closure, and verifier findings.
2. Execute hosted CI (including Lean/Mathlib and Typst/PDF rebuilds for `A05`/`A11`).
3. Complete owner-controlled gates (`A03` private archive custody, `A06`/`A07` cold reader adjudication, `A09` maintainability scenarios, and the §3.3 ¶3 provenance ruling) before any PR #40 integration or Issue #38 closure.
