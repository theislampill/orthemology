# R-0002 Integration Qualification Report (Issue #38)

- **Candidate Branch:** `refactor/clean-consolidation-20261201` (preserving baseline `e0aaf69e`, tagged `r0002-candidate-e0aaf69e`, and review checkpoints `45fb33c7` and `987eae70`)
- **Published Review Branch:** `refactor/r-0002-clean-review-20261204` (linear fast-forward updates on `1e053750` → `73f94f1a` → current commit)
- **Original Baseline (`main`):** `a7ff0e33d1a299db640041c46b1af81ca70851f6` (`16,103` tracked files, `9,527` directories, `310,686,293` logical bytes)
- **PR #40 Reference:** `6be7b96e8248b86b12d3cc6213495246f2adafad` (`12,762` tracked files)
- **Status:** **READY FOR INDEPENDENT RE-REVIEW OF REPAIRED DEFECTS — NOT AUTHORIZED FOR MERGE OR ISSUE #38 CLOSURE**

---

## 1. Summary of Remediation Following Independent Re-Review of `73f94f1a`

This update retains all verified repairs from `45fb33c7` → `73f94f1a` and resolves the concrete blocking findings (`R1`–`R7`, active-artifact omission, and CI runner provisioning) identified in `R0002-Independent-Rereview-73f94f1a.md`:

1. **`R1` — Closed remaining scientific status contradictions:**
   - `studies/epistemology/epistemic-tuples-warrant-and-daee-formalism.md`: Reconciled L198 (`HasE [] c3 (W originalQ)` settled negatively), L227 ($V_{\mathrm{fixed}}(11,5,2)=3/8$ and $V_{\mathrm{fixed}}(9,4,3)=1/4$ exact via the general fixed-codebook theorem), L319 (internal negation also settled negatively in unchanged `HasE` via `NoInternalNegation.lean`), and L322 (retired stale open-question prompt).
   - `studies/mathematics/collective-restoration-and-operational-histories.md` L248: Removed "internal negation" from open questions for unchanged `HasE` and specified that open extensions require an explicitly changed calculus or target.
   - `studies/mathematics/information-geometry-and-bregman-dynamics.md` L327: Clarified that private receiver sampling from arbitrary real rows is already covered by the completed fixed-row theorem, scoping open extensions to explicitly changed timing/adaptive-channel or information contracts.
2. **`R2` — Repaired separation inequality with sufficient hypotheses and proof:**
   - `studies/restoration/fibre-factorization-synthesis-and-challenges.md` L139: Scoped $\operatorname{sep}_f \ge \operatorname{sep}_0 + f$ to all four sufficient conditions (nonempty target-critical pairs, unit costs, damageable-resource dependence of every selectable test, and arbitrary damage of $\le f$ resources), recording the constant-target $\operatorname{sep}_0=\operatorname{sep}_1=0$ counterexample and giving the explicit deletion proof.
3. **`R3` — Stated T352's exact semantic error-exhaustiveness premise:**
   - `studies/restoration/adversarial-audit-and-methodological-lessons.md` L104 & `studies/restoration/fibre-factorization-synthesis-and-challenges.md` L127: Replaced the inaccurate `/ non-edgeless correction` wording with the explicit semantic condition (*every remaining target error in every admitted post-intervention state has a surviving registered error-effective route*) and its contrapositive sufficiency proof.
4. **PR #40 recognition apparatus, `R4` wrong bindings, `R5` shortcut citations, and footer cleanup:**
   - Replaced the mistaken 60-line duplicate in `studies/epistemology/recognition-warrant-and-restoration.md` with the actual late PR #40 acquisition/basing/empirical source apparatus (Dretske 1993 abstract-only vs. 2004, Baker, Reppert targeted reading, scan/printing limits, and all `SC-*` definitions).
   - Fixed all `6` cross-work binding collisions (`[s1]`, `[s2]`, `[s3]`, `[transport]`, `[N250-154]`, `[N250-155]`) strictly against each chapter's owning PR #40 work.
   - Restored `1,013` owner-work reference definitions across `28` study files covering explicit `[text][label]`, collapsed `[label][]`, and shortcut `[label]` citations; split attribution appendices from `reporting-clocks-and-root-queries.md` and `stateful-continuation-and-viability.md` so all `47` study files stay `<= 350 KB`; fixed all `37` pathname-free `/blob/<sha>` footer URLs to `/tree/<sha>`; and added the direct bibliography link in `original-productive-unity.md`.
5. **`R6` qualified Lean module paths & `R7` complete 4-entry Python source bindings:**
   - Placed `formal/lean-core/dependencies/StatisticalRepair.lean` (exact baseline bytes) so `HellingerTree.lean`'s `import dependencies.StatisticalRepair` resolves by exact qualified module path; updated `scripts/verify_lossless_ledger.py` to enforce exact qualified paths (`mod.replace('.', '/') + '.lean'`).
   - Promoted all 3 bound companion proof/result files into `formal/witnesses/inputs/`, wrote the complete 4-entry `formal/witnesses/INPUT_BINDINGS.json`, and hardened `formal/witnesses/check_certificate.py` to fail closed on missing, empty, or incomplete binding inventories.
6. **Active-artifact omission protection & CI runner repair:**
   - Bound all `256` active `formal/lean-core/` modules (including `GeneratedConfidenceCertificates.lean` and the other 14 flagship files) in `docs/CONSOLIDATION-LEDGER.tsv.gz` AND enforced 100% baseline-blob identity for every `.lean` file in `formal/lean-core/` inside `scripts/verify_lossless_ledger.py`. All **6/6** destructive contrary controls (the 4 original + active `GeneratedConfidenceCertificates.lean` dummy replacement + empty `INPUT_BINDINGS.json` with tampered `countermodel.py`) now **FAIL (exit 1)**.
   - Pinned `.github/workflows/validate.yml` to `ubuntu-24.04` (resolving the Ubuntu 26.04 Python 3.11.9 provisioning failure) and added promoted Python witness execution. *(Note: `.github/workflows/validate.yml` does not yet include Lean/Lake kernel compilation.)*

---

## 2. Original Issue #38 Acceptance Matrix (`A01–A12`)

This matrix binds the **exact original Issue #38 `A01–A12` gate definitions** honestly without overclaiming closure on unexecuted or owner-controlled gates.

| Gate | Original Issue #38 Requirement | Current Status | Concrete Evidence & Remaining Boundary |
|---|---|---|---|
| **A01** | Intellectual **and** physical consolidation of all 16,103 original paths, later deltas, 448 coverage entries, and discovered contributions | **PARTIAL / READY FOR RE-REVIEW** | `16,103 / 16,103` baseline paths accounted for; `R1`–`R5` and PR #40 recognition apparatus repaired. Independent semantic re-review required. |
| **A02** | Exact independent empty-destination restoration, every byte length/SHA-256/blob/mode/tree and required history/dependency closure | **BASELINE VERIFIED / WIDER CLOSURE UNRECEIVED** | `a7ff0e33` empty-destination materialization and archive-byte equality verified; wider Profile A supplement closure remains unreceived. |
| **A03** | Actual custody/eligibility in designated private GitHub archive, including holds | **BLOCKED_OWNER_REQUIRED** | Private archive custody/recovery cannot be verified from this public workspace. |
| **A04** | Every affected consumer/scientific contract, original denominator, CI, identity/status/evidence contracts | **PARTIAL / WORKFLOW_MAPPING_PENDING** | `R4`–`R7` repaired (`0` broken relative/anchor/pinned/bare-blob links across `65` Markdown files; qualified Lean paths; 4-entry Python bindings). Complete obligation mapping of baseline workflow contracts remains pending. |
| **A05** | Eight fixed reproducibility selections and every additionally affected family, with exact dependency/identity carry or execution | **PARTIAL (Python PASS / Lean NOT_RUN)** | All promoted Python witnesses pass (`exit 0`) with 4-entry `INPUT_BINDINGS.json`; `formal/lean-core/` (`257` files) has `0` unresolved qualified imports. Lean/Mathlib kernel execution (`lean`/`lake`) has **not** been run. |
| **A06** | Scientific comprehension across all twelve avenues in at least three independent cold sessions, with source-keyed adjudication | **NOT_RUN (OWNER/ADJUDICATOR REQUIRED)** | Segregated in owner/adjudicator custody. |
| **A07** | Frozen anti-rediscovery questions: 15 base + 2 held-outs, score threshold, misses/retests, no status promotion | **CONTENT REPAIRED / INSTRUMENT UNSCORED** | `R1` live open-status contradictions reconciled; frozen 15+2 instrument remains in owner/adjudicator custody. |
| **A08** | Complete, legible, directly readable actual scholarship and required companions | **LOCAL_PASS / READY FOR RE-REVIEW** | `47` readable study files (`<= 350 KB`), `8/8` byte-identical PDFs, PR #40 recognition & bibliography apparatus restored, `R1`–`R5` repaired. Independent re-review required. |
| **A09** | Four maintainability scenarios and actual subsequent contributions | **NOT_RUN** | Disposable four-scenario maintainability exercises remain to be executed. |
| **A10** | Applicable failure/rollback adversarial classes and positive liveness | **PARTIAL (6/6 VERIFIER CONTROLS PASS / ROLLBACK DRILL PENDING)** | `verify_lossless_ledger.py` + `check_certificate.py` reject `6/6` destructive contrary controls (including active-artifact omission and empty bindings). Full rollback drill remains pending. |
| **A11** | Every retained generator/publication chain, twice-to-clean convergence, exact old publications/new provenance and rendering | **HOSTED CI FIXED / CONVERGENCE PENDING RUN** | `8/8` PDFs byte-identical; `.github/workflows/validate.yml` fixed to `ubuntu-24.04` so hosted `build_pdfs.py --check` can execute. |
| **A12** | Whole-candidate independent mathematical/philosophical/engineering qualification, A01–A11 joins, tested rollback and authorized integrated receiving | **BLOCKED_OWNER_REQUIRED** | Withheld pending independent re-review, hosted CI run, Lean qualification/carry, A09/A10 drills, owner custody/reader gates, and §3.3 ¶3 label ruling. |

---

## 3. Prohibited Historical-Label Audit & Owner Provenance-Exception Request

In this candidate:
- **Zero** tracked filenames or directory paths contain the deprecated label.
- **Zero** occurrences remain in active organizational naming or authorial programme labels.
- **Residual occurrences exist strictly in immutable provenance surfaces** requiring an explicit Issue #38 §3.3 ¶3 owner ruling:
  1. Immutable pinned baseline GitHub URLs pointing to `a7ff0e33` (413 occurrences across tracked Markdown).
  2. Four explicitly quoted historical path strings in restored PR #40 apparatus (`studies/foundations/interventions-intrinsic-reasons-and-rivals.md` and `studies/foundations/received-actuality-references.md`).
  3. Three byte-identical historical lineage files under `theory/lineages/` (25 occurrences).
  4. Hash-bound historical baseline inventories (`docs/CONSOLIDATION-LEDGER.tsv.gz`, `docs/provenance/RELEASE-MANIFEST.sha256`) and compressed archive member names and preserved body text inside `archive/lossless-bundles/{lean-theorems-16433,python-witnesses-1492}.tar.gz`.

**Requested Owner Ruling:** Grant a narrow Issue #38 §3.3 ¶3 provenance exception for these enumerated immutable surfaces (or direct edited successors with designated private archival custody for the originals).
