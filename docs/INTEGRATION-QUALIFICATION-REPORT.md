# R-0002 Integration Qualification Report (Issue #38)

- **Candidate Branch:** `refactor/clean-consolidation-20261201` (preserving `e0aaf69e` / tag `r0002-candidate-e0aaf69e`, `45fb33c7`, `987eae70`, and `9a2a616b`)
- **Published Review Branch:** `refactor/r-0002-clean-review-20261204` (linear fast-forward updates on `1e053750` → `73f94f1a` → `ecf70afb` → current commit)
- **Original Baseline (`main`):** `a7ff0e33d1a299db640041c46b1af81ca70851f6` (`16,103` tracked files, `9,527` directories, `310,686,293` logical bytes)
- **PR #40 Reference:** `6be7b96e8248b86b12d3cc6213495246f2adafad` (`12,762` tracked files)
- **Status:** **READY FOR INDEPENDENT RE-REVIEW OF REPAIRED DEFECTS — NOT AUTHORIZED FOR MERGE OR ISSUE #38 CLOSURE**

---

## 1. Summary of Bounded Remediation Following Third-Round Review of `ecf70afb`

All verified repairs from `45fb33c7` → `73f94f1a` → `ecf70afb` are retained, and all six concrete blockers (`B1`–`B6`) plus the nonblocking proof-precision edit from `R0002-Independent-Review-ecf70afb.md` have been repaired:

1. **`B1` — Restored exact Lean targets for `N250-154` and `N250-155` in self-knowledge:**
   - `studies/foundations/self-knowledge-and-comprehensive-perfection.md`: Rebound `[N250-154]` and `[N250-155]` back to their exact Lean proof files (`76b7f9d4...lean` and `95832d98...lean`, proving `connected_control_is_constant` and the diagonal/three-edge controls), leaving `sovereignty-conformance-and-edition-scope.md`'s care/authority bindings untouched.
2. **`B2` — Restored all 48 local reference definitions across the two split chapters:**
   - Copied the `38` missing local definitions back into `studies/mathematics/reporting-clocks-and-root-queries.md` (`~261 KB <= 350 KB`) and the `10` missing local definitions back into `studies/mathematics/stateful-continuation-and-viability.md` (`~339 KB <= 350 KB`), resolving all `68` split-induced shortcut regressions. Updated `scripts/check_consolidated_links.py` to check collapsed `[label][]` forms alongside explicit `[text][label]` and narrowed its output wording accurately.
3. **`B3` — Restored all four PR #40 `CPCT` source apparatus blocks (`13` Git identities):**
   - Restored the exact `CPCT-CQ`, `CPCT-CR`, `CPCT-CS`, and `CPCT-CT` source blocks and edition notes from PR #40 `6be7b96e` into `studies/mathematics/information-and-inquiry-attribution.md` with stable `#cpct-cq`, `#cpct-cr`, `#cpct-cs`, and `#cpct-ct` anchors, and updated `[CPCT-CQ]`, `[CPCT-CR]`, `[CPCT-CS]`, and `[CPCT-CT]` in `certificate-selection-and-completion-costs.md` and `interventions-intrinsic-reasons-and-rivals.md` to target those exact anchors.
4. **`B4` — Satisfied the retained publication compatibility consumer:**
   - Restored the exact `5,494`-byte `docs/project-closure/r7e-sol/R7E-SOL-ARXIV-COMPATIBILITY.md` (Git blob `f60720ae4c106f36c62730fa48eecc89c869e50c`) consumed by `scripts/build_pdfs.py`, updated its ledger row in `docs/CONSOLIDATION-LEDGER.tsv.gz` to `RETAINED_VERBATIM`, and verified `build_pdfs.compatibility_report_table_issues()` returns `[]` (`0` issues). (Hosted run `47321155001` on `ecf70afb` already established fresh twice-to-clean convergence for all `6` generated PDFs totaling `62` pages before hitting the missing compatibility report.)
5. **`B5` — Bound `formal/lean-core/dependencies/StatisticalRepair.lean` strictly:**
   - Hardened `scripts/verify_lossless_ledger.py` to require exact byte-equality between `formal/lean-core/dependencies/StatisticalRepair.lean` and the path-bound `formal/lean-core/StatisticalRepair.lean` (Git blob `7fd4a9c0f6f36167dfde34ef44084bde270d0c00`), verified to reject substitution with authentic `LiteralSourceQ.lean` (`exit 1`).
6. **`B6` & nonblocking proof precision:**
   - Scoped `studies/logic/formal-proof-audits-and-type-boundaries.md:381` (internal negation already excluded in unchanged `HasE`; live questions require an explicitly changed calculus or target) and `studies/mathematics/codebook-bounds-and-continuation-viability.md:41,415,483` (literal `x` vs. `x+0` iteration fusion already settled negatively in unchanged `HasE`; live extensions require an explicitly restricted domain or changed calculus/target).
   - Updated `studies/restoration/fibre-factorization-synthesis-and-challenges.md:139` from "leaves $|S|-f$ surviving tests" to "leaves at most $|S|-f$ surviving tests" (accounting for shared resources).

---

## 2. Original Issue #38 Acceptance Matrix (`A01–A12`)

| Gate | Original Issue #38 Requirement | Current Status | Concrete Evidence & Remaining Boundary |
|---|---|---|---|
| **A01** | Intellectual **and** physical consolidation of all 16,103 original paths, later deltas, 448 coverage entries, and discovered contributions | **PARTIAL / READY FOR RE-REVIEW** | `16,103 / 16,103` baseline paths accounted for; `B1`–`B3` and `B6` repaired. Full contribution/coverage reconciliation and independent semantic re-review remain required. |
| **A02** | Exact independent empty-destination restoration, every byte length/SHA-256/blob/mode/tree and required history/dependency closure | **BASELINE VERIFIED / WIDER CLOSURE UNRECEIVED** | Prior baseline materialization and current archive-byte equality verified (`2,354` Lean + `1,492` Python members); wider Profile A history/supplement closure remains unreceived. |
| **A03** | Actual custody/eligibility in designated private GitHub archive, including holds | **BLOCKED_OWNER_REQUIRED** | No designated-private-destination recovery receipt supplied from this public workspace. |
| **A04** | Every affected consumer/scientific contract, original denominator, CI, identity/status/evidence contracts | **PARTIAL / REPAIRED FOR B1–B4; OBLIGATION MAPPING PENDING** | `B1`–`B4` and `R6`–`R7` repaired; `build_pdfs.compatibility_report_table_issues()` returns `[]`. Complete obligation dispositions across all original workflow consumers remain pending. |
| **A05** | Eight fixed reproducibility selections and every additionally affected family, with exact dependency/identity carry or execution | **PARTIAL (Python + 6 PDFs PASS / Lean NOT_RUN)** | Promoted Python witnesses (`10/10`, `28/28`, parity) and `6` publication build chains pass under Python `3.11.9`; `formal/lean-core/` (`257` files) has `0` unresolved qualified imports. Lean/Lake kernel compilation and exact inherited A05 dependency carry remain unreceived. |
| **A06** | Scientific comprehension across all twelve avenues in at least three independent cold sessions, with source-keyed adjudication | **BLOCKED / UNSCORED (OWNER/ADJUDICATOR REQUIRED)** | Segregated in owner/adjudicator custody. |
| **A07** | Frozen anti-rediscovery questions: 15 base + 2 held-outs, score threshold, misses/retests, no status promotion | **CONTENT REPAIRED / INSTRUMENT UNSCORED** | Named `R1` and residual `B6` status contradictions reconciled; frozen 15+2 instrument remains in owner/adjudicator custody. |
| **A08** | Complete, legible, directly readable actual scholarship and required companions | **LOCAL_REPAIRED / READY FOR RE-REVIEW** | `47` non-README study files (`<= 350 KB`), `8/8` byte-identical PDFs, `B1`–`B3` & `B6` repaired. Independent scholarly re-review required. |
| **A09** | Four maintainability scenarios and actual subsequent contributions | **NOT_RUN** | Four disposable maintainability scenarios remain outstanding qualification work. |
| **A10** | Applicable failure/rollback adversarial classes and positive liveness | **PARTIAL (7/7 VERIFIER CONTROLS PASS / ROLLBACK PENDING)** | All `7/7` destructive contrary controls (4 original + active flagship omission + empty `INPUT_BINDINGS.json` + `B5` wrong-authentic-source alias substitution) reject (`exit 1`). Full rollback drill remains unreceived. |
| **A11** | Every retained generator/publication chain, twice-to-clean convergence, exact old publications/new provenance and rendering | **6/6 PDF CHAINS PASS; COMPATIBILITY FIX PENDING HOSTED RUN** | Run `47321155001` verified twice-to-clean convergence on all `6` generated PDFs (`62` pages); `B4` compatibility report restored and verified locally; full green hosted run pending on this commit. |
| **A12** | Whole-candidate independent mathematical/philosophical/engineering qualification, A01–A11 joins, tested rollback and authorized integrated receiving | **BLOCKED_OWNER_REQUIRED** | Withheld pending independent re-review, green hosted CI run, A05/A09/A10 completion, entitled A02/A03/A06/A07 evidence, §3.3 ¶3 naming ruling, and explicit owner authorization. |

---

## 3. Prohibited Historical-Label Audit & Owner Amendment Request

Issue #38 §3.3 currently requires literal zero case-insensitive occurrences across tracked paths and contents and disallows an archival exception without an explicit owner amendment.

In this candidate:
- **Tracked paths:** `0` hits.
- **Raw tracked content:** residual occurrences appear strictly in immutable provenance surfaces:
  1. Immutable pinned baseline GitHub URLs pointing to `a7ff0e33` (`421` occurrences observed at `ecf70afb`, plus any URLs inside the restored `CPCT` apparatus blocks).
  2. Four explicitly quoted historical path strings in restored PR #40 apparatus (`studies/foundations/interventions-intrinsic-reasons-and-rivals.md` and `studies/foundations/received-actuality-references.md`).
  3. Three byte-identical historical lineage files under `theory/lineages/` (`25` occurrences).
  4. Hash-bound historical baseline inventories (`docs/CONSOLIDATION-LEDGER.tsv.gz`, `docs/provenance/RELEASE-MANIFEST.sha256`) and compressed archive member names and preserved body text inside `archive/lossless-bundles/{lean-theorems-16433,python-witnesses-1492}.tar.gz`.

**Requested Owner Decision:** Either issue a narrow explicit Issue #38 amendment enumerating these exact immutable provenance surfaces (while keeping zero active organizational naming and zero tracked-path hits), or direct full migration to edited successors with designated private archival custody for the originals.
