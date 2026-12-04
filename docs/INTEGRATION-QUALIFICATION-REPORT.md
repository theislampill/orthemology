# R-0002 Integration Qualification Report (Issue #38)

- **Candidate Branch:** `refactor/clean-consolidation-20261201` (preserving `e0aaf69e` / tag `r0002-candidate-e0aaf69e`, `45fb33c7`, `987eae70`, `9a2a616b`, and `81975ccf`)
- **Published Review Branch:** `refactor/r-0002-clean-review-20261204` (linear fast-forward updates on `1e053750` → `73f94f1a` → `ecf70afb` → `3b56aa36` → current commit)
- **Original Baseline (`main`):** `a7ff0e33d1a299db640041c46b1af81ca70851f6` (`16,103` tracked files, `9,527` directories, `310,686,293` logical bytes)
- **PR #40 Reference:** `6be7b96e8248b86b12d3cc6213495246f2adafad` (`12,762` tracked files)
- **Status:** **REPAIR DELTA ACCEPTED (`B1`–`B6` CLOSED) — WHOLE-CANDIDATE INTEGRATION & ISSUE #38 CLOSURE WITHHELD PENDING REMAINING QUALIFICATION & OWNER DECISIONS**

---

## 1. Closed Repair Delta (`45fb33c7` → `3b56aa36` → Current)

Four rounds of independent adversarial review closed all identified mathematical, citation, formal-path, active-omission, and publication-consumer defects (`R1`–`R7`, `B1`–`B6`, and separation-proof precision):

- **Scientific fidelity (`R1`–`R3`, `B6`, proof precision):** Closed. Original unchanged-`HasE` noninhabitation and internal-negation exclusion, exact fixed-codebook values ($V_{\mathrm{fixed}}(11,5,2)=3/8$, $V_{\mathrm{fixed}}(9,4,3)=1/4$), fixed-row private-sampling scope, guarded separation inequality ($\operatorname{sep}_0 \le |S_{\text{surviving}}| \le |S|-f$), and `T352` semantic error-exhaustiveness premise are verified closed.
- **Citations & PR #40 apparatus (`R4`–`R5`, `B1`–`B3`):** Closed, including the final `B3` shared CPCT scope/location preamble paragraph in `studies/mathematics/information-and-inquiry-attribution.md` linking the pinned PR #40 `6be7b96e` apparatus sections without copying prohibited historical directory names into active prose. `4,504` source-matched citation occurrences (`0` unresolved) and `4,908` baseline-pinned URLs (`0` broken).
- **Formal/executable & verifier hardening (`R6`–`R7`, `B4`–`B5`):** Closed. `formal/lean-core/` (`256` distinct flat modules / `257` files including `dependencies/StatisticalRepair.lean`) has `0` unresolved qualified local imports and `100%` path-bound baseline-blob identity; `formal/witnesses/check_certificate.py` enforces all `4` original `INPUT_BINDINGS.json` digests; all `7/7` destructive contrary controls reject (`exit 1`).
- **Hosted CI (`validate` run `741`, [47335553022](https://github.com/theislampill/orthemology/actions/runs/47335553022)):** **GREEN (`success`)** on Ubuntu 24.04 / Python 3.11.9 at exact commit `cd9ddddf`, including both current-state checks, promoted Python witnesses (`10/10`, `28/28`, parity), link/ledger checks, registry/schema validators, and `6/6` twice-to-clean PDF builds (`62` pages total, `TOTAL: 0 failures`).
- **Cold-review `F01`–`F06` & `R2-F01` / `R2-F06` remediations:**
  - `F01` / `R2-F01`: Updated `scripts/verify_lossless_ledger.py` to recognize attribute-prefixed declarations (`@[...] theorem/lemma`, bringing coverage to `17,782 / 17,782` pairs); recovered all `190` definition/attribute-theorem provider modules (including `SourceChecker`, `NativeDecoder`, `NativeProofGrammar`, and `JoinOperations.lean`) into `archive/lossless-bundles/lean-theorems-16433.tar.gz` (`2,544` members); reclassified `Probe.lean` to `SUBSUMED_BY_DOMINATING_LEAN` (`formal/lean-core/StepCode.lean`); and reconciled `archive/lossless-bundles/README.md`, `formal/README.md`, and `docs/CONSOLIDATION-PROOF.md`.
  - `F02` (closed): Eliminated dual-resolver fallback between `formal/witnesses/check_certificate.py` and `compute_hidden_bound.py` (strictly local `HERE / relative`, verifying `hidden['source_sha256'] == bindings['countermodel.py']`) and replaced hash/binding `assert` statements with explicit exceptions so `python -O` cannot disable them.
  - `F03`–`F05` (closed): Fixed calibration-tolerance vs. sampling-order wording (`codebook-bounds-and-continuation-viability.md:284`), finite anchor-cover hypotheses (`fibre-factorization-synthesis-and-challenges.md:74–75,107`), and four-state `U09` wording (`formal-proof-audits-and-type-boundaries.md:82,376,382`).
  - `F06` / `R2-F06`: Regenerated `docs/current-state.yaml` and `docs/provenance/RELEASE-MANIFEST.sha256` (`983` tracked entries, `0` `__pycache__` entries; twice-to-clean converged); added `--check` mode to `scripts/make_manifest.py` and wired `python scripts/make_manifest.py --check` into `.github/workflows/validate.yml` and `CONTRIBUTING.md`; hardened `scripts/check_consolidated_links.py` to require every declared mandatory root to exist and be non-empty and narrowed its anchor wording to same-document `#anchors` in `studies/`.

---

## 2. Original Issue #38 Acceptance Matrix (`A01–A12`)

| Gate | Original Issue #38 Requirement | Current Status | Concrete Evidence & Remaining Boundary |
|---|---|---|---|
| **A01** | Intellectual **and** physical consolidation of all 16,103 original paths, later deltas, 448 coverage entries, and discovered contributions | **PARTIAL / REPAIRED DEFECTS CLOSED** | `984` tracked files (`93.89%` reduction), `16,103/16,103` baseline paths accounted for, all `R1`–`R5`/`B1`–`B3`/`B6` repairs closed. Complete contribution/coverage reconciliation remains unqualified. |
| **A02** | Exact independent empty-destination restoration, every byte length/SHA-256/blob/mode/tree and required history/dependency closure | **BASELINE VERIFIED / WIDER CLOSURE UNRECEIVED** | Baseline materialization and exact archive-byte equality verified (`2,544` Lean + `1,492` Python members); wider Profile A history/supplement closure remains unreceived. |
| **A03** | Actual custody/eligibility in designated private GitHub archive, including holds | **BLOCKED_OWNER_REQUIRED** | Designated private-destination recovery receipt remains outside this public workspace. |
| **A04** | Every affected consumer/scientific contract, original denominator, CI, identity/status/evidence contracts | **NAMED FAILURES CLOSED / OBLIGATION MAPPING PENDING** | `B1`–`B4`, `R6`–`R7`, `F01`–`F06`, `R2-F01`, and `R2-F06` (`make_manifest.py --check`) repaired; hosted CI run `741` passes. Complete original-obligation dispositions remain pending. |
| **A05** | Eight fixed reproducibility selections and every additionally affected family, with exact dependency/identity carry or execution | **PARTIAL (Python + 6 PDFs PASS / Lean NOT_RUN)** | Finite Python witnesses and `6` publication chains pass under Python `3.11.9`. Complete inherited A05 dependency carry or required changed-closure Lean/Lake execution remains unreceived. |
| **A06** | Scientific comprehension across all twelve avenues in at least three independent cold sessions, with source-keyed adjudication | **BLOCKED / UNSCORED (OWNER/ADJUDICATOR REQUIRED)** | Segregated in owner/adjudicator custody. |
| **A07** | Frozen anti-rediscovery questions: 15 base + 2 held-outs, score threshold, misses/retests, no status promotion | **CONTENT DEFECTS CLOSED / INSTRUMENT UNSCORED** | Identified content/status contradictions (`R1`, `B6`, `F03`–`F05`) closed; frozen 15+2 scoring remains in owner/adjudicator custody. |
| **A08** | Complete, legible, directly readable actual scholarship and required companions | **REPAIR DELTA CLOSED / WHOLE-CORPUS QUALIFICATION PENDING** | `47` non-README study docs (`max 342 KB <= 350 KB`), `8/8` byte-identical PDFs, `B1`–`B3` (including CPCT preamble), `B6`, and `F03`–`F05` closed. |
| **A09** | Four maintainability scenarios and actual subsequent contributions | **NOT_RUN** | Four disposable maintainability scenarios remain outstanding qualification work. |
| **A10** | Applicable failure/rollback adversarial classes and positive liveness | **VERIFIER & BINDING CONTROLS QUALIFIED / ROLLBACK PENDING** | Positive liveness passes and all tested destructive controls (ledger, active-omission, dual-fallback/`-O` witness, manifest-drift, and missing-root link checks) reject (`exit 1`). Full applicable recovery/rollback evidence remains unreceived. |
| **A11** | Every retained generator/publication chain, twice-to-clean convergence, exact old publications/new provenance and rendering | **PASS FOR CONFIGURED 6-PUBLICATION + STATE/MANIFEST ROUTES (RUN 741)** | Hosted run `741` (`47335553022`) verified twice-to-clean convergence on all `6` generated PDFs (`62` pages, `TOTAL: 0 failures`) plus current-state checks; `make_manifest.py --check` added for manifest drift. Broader retired-consumer reconciliation remains pending. |
| **A12** | Whole-candidate independent mathematical/philosophical/engineering qualification, A01–A11 joins, tested rollback and authorized integrated receiving | **WITHHELD (OWNER & QUALIFICATION BOUNDARY)** | Integration and Issue #38 closure remain withheld pending complete A01–A11 joins, naming resolution, tested rollback, and explicit owner authorization. |

---

## 3. Prohibited Historical-Label Audit & Owner Amendment Request

Issue #38 §3.3 currently requires literal zero case-insensitive occurrences across tracked paths and contents and disallows an archival exception without an explicit owner amendment.

Observed census on the current tree (including the `2,544`-member Lean archive):
- **Tracked paths:** `0` hits.
- **Raw tracked content:** `453` occurrences across `23` files:
  1. `424` immutable pinned baseline GitHub URLs pointing to `a7ff0e33`.
  2. `4` explicitly quoted historical path strings in restored PR #40 apparatus (`studies/foundations/interventions-intrinsic-reasons-and-rivals.md` and `studies/foundations/received-actuality-references.md`).
  3. `25` occurrences across three byte-identical historical lineage files under `theory/lineages/`.
- **Decoded ledger:** `3,987` occurrences (`docs/CONSOLIDATION-LEDGER.tsv.gz`).
- **Compressed archives:** Lean archive (`10` matching member names; `40` body occurrences in `11` members); Python archive (`129` matching member names; `31` body occurrences in `20` members).

**Requested Owner Decision:** Either issue a narrow explicit Issue #38 amendment enumerating these exact immutable provenance surfaces (while preserving zero active organizational naming and zero tracked-path hits), or direct full migration to edited successors with designated private archival custody for the originals.
