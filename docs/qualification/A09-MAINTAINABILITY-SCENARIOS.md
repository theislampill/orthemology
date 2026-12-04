# A09 — Maintainability Scenarios Execution Record (Four Disposable Drills)

All four Issue #38 A09 maintainability scenarios were executed in an isolated disposable copy of the candidate repository (`scratch/a09_disposable_drill_v2`, removed immediately after verification; primary workspace remained untouched with zero temporary files committed).

- **Line-ending & digest convention:** All before/after SHA-256 digests and unified diffs below are computed over **LF (`\n`) encoded UTF-8 bytes**, matching Git blob storage on Linux CI.

## Summary

| Scenario | Touched Owner Surface | Result | Verification Summary |
|---|---|---|---|
| **S1:** Add a scientific result to its proper scholarly home | `studies/mathematics/codebook-bounds-and-continuation-viability.md` | **PASS** | Valid zero-error corollary at $(u,b,M)=(4,1,2)$; `check_consolidated_links.py` (0), `validate_evidence_boundary.py` (0), `generate_current_state.py` (0), `validate_current_state.py` (0) |
| **S2:** Correct an attribution | `references/orthemology.bib` (`raju2024space` / `LAT-3`) | **PASS** | Concrete erroneous attribution (`Rajeev V. Raju`) rejected by `validate_claim_sources.py` (`exit 1`); exact correction to `Vasudeva Raju, Rajkumar` (DOI `10.1126/sciadv.adm8470`) passes all 4 sourcing/link validators (`exit 0`) |
| **S3:** Produce a reviewed successor to an accepted result preserving predecessor authority | `manuscript/orthemma-ortheme-systems-revised-draft.md` (untouched) + `studies/restoration/reviewed-successor-drill.md` (disposable) | **PASS** | Proves Proposition S3.1 (two-axis transport separation for Definitions 5–7) with two finite countermodels and source-keyed technical review; `predecessor_sha_unchanged=True`, `check_consolidated_links.py` (0), `validate_evidence_boundary.py` (0) |
| **S4:** Prepare a governed manuscript publication | `publication/latex/*/main.tex`, `docs/publication-profile.yaml`, `artifacts/*.pdf` | **PASS** | `generate_latex_sources.py --check` (0), `validate_latex_sources.py` (0), `validate_publication_profile.py` (0), `validate_arxiv_source_package.py` (0) *(preparation only; confers no release or adoption authority)* |

---

## Scenario S1 — Add a Scientific Result to Its Proper Scholarly Home

- **Target:** `studies/mathematics/codebook-bounds-and-continuation-viability.md`
- **Before SHA-256 (LF):** `471658d6d9a7b518f72ddc364359201995db171585a56ff16d334ce99d015857`
- **After SHA-256 (LF):** `3aadee19b347ff3777220b84024945054005d3df362ad310281f375f0201b06c`
- **Scientific effect:** Appends a verified zero-error corollary at $(u,b,M)=(4,1,2)$ under the chapter's informed cooperative sender model, consistent with Theorem 2.1(4) and the Lean zero-error boundary ($|\mathrm{im}(d)|=2>1=b$).
- **Unified diff:**
```diff
--- a/studies/mathematics/codebook-bounds-and-continuation-viability.md
+++ b/studies/mathematics/codebook-bounds-and-continuation-viability.md
@@ -495,2 +495,4 @@
 
 This chapter is a second-pass intellectual consolidation (Issue #38) synthesizing 709 original files from pre-consolidation `main` ([`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6)). All original raw files remain permanently recoverable in Git history; see [docs/CONSOLIDATION-PROOF.md](../../docs/CONSOLIDATION-PROOF.md) and [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md).
+
+**Disposable Drill Corollary (Zero-Error Specialization at $(u,b,M)=(4,1,2)$).** When $u=4$, $b=1$, and $M=2 = b+1$, any fixed deterministic decoder with two distinct outputs $d(1) \neq d(2) \in U$ achieves $V_{\mathrm{fixed}}(4,1,2) = V_{\mathrm{shared}}(4,1,2) = 0$, consistent with Theorem 2.1(4) and the Lean zero-error boundary ($|\mathrm{im}(d)| = 2 > 1 = b$).
```
- **Verification readback:**
  - `python -B scripts/check_consolidated_links.py` → `exit 0` (`OK: 0 broken relative file links, 0 broken same-document #anchors in studies/, 0 oversized (>350 KB) files, 0 broken pinned a7ff0e33 URLs, and 0 unresolved explicit/collapsed reference links across 65 Markdown files.`)
  - `python -B scripts/validate_evidence_boundary.py` → `exit 0` (`TOTAL: 0 failures`)
  - `python -B scripts/generate_current_state.py` → `exit 0` (`wrote docs/current-state.yaml (41 decisions, 30 schemas, 47 validators)`)
  - `python -B scripts/validate_current_state.py` → `exit 0` (`TOTAL: 0 failures`)

---

## Scenario S2 — Correct an Attribution

- **Target:** `references/orthemology.bib` (entry `@article{raju2024space}`, Crossref DOI `10.1126/sciadv.adm8470`, registered in `references/source-status.yaml` row `LAT-3`)
- **Identified erroneous attribution (disposable pre-correction state):** First author listed as `Rajeev V. Raju` (a documented historical conflation with Rajeev V. Rikhye of `george2021clone`).
  - **Erroneous-state SHA-256 (LF):** `1477970fbbd6e9df2490236ff5144dfaf7a1e1fa574d538e5d591dfa8efdec52`
  - **Pre-correction validator rejection:** `python -B scripts/validate_claim_sources.py` → `exit 1` (`[FAIL] the corrected first author of raju2024space is used; [FAIL] no bib author field carries the erroneous 'Rajeev V. Raju' form | TOTAL: 2 failures`)
- **Supported attribution correction:** Restores the publisher-verified first author `Vasudeva Raju, Rajkumar` per Crossref DOI `10.1126/sciadv.adm8470` (`LAT-3` in `references/source-status.yaml`, without asserting blanket registry coverage outside declared families).
  - **Corrected-state SHA-256 (LF):** `ef6fdfe6bf8d2e6b0c88dbe157f3aa26a783c7d57285ffc133004eaac7a11893`
- **Unified diff (erroneous → corrected):**
```diff
--- a/references/orthemology.bib (erroneous-attribution-state)
+++ b/references/orthemology.bib (corrected-attribution-state)
@@ -639,5 +639,5 @@
 
 @article{raju2024space,
-  author  = {Rajeev V. Raju and Guntupalli, J. Swaroop and Zhou, Guangyao and
+  author  = {Vasudeva Raju, Rajkumar and Guntupalli, J. Swaroop and Zhou, Guangyao and
              Wendelken, Carter and L{\'a}zaro-Gredilla, Miguel and George, Dileep},
   title   = {Space is a latent sequence: A theory of the hippocampus},
```
- **Post-correction verification readback:**
  - `python -B scripts/validate_claim_sources.py` → `exit 0` (`TOTAL: 0 failures`)
  - `python -B scripts/validate_source_status.py` → `exit 0` (`TOTAL: 0 failures`)
  - `python -B scripts/validate_sourcing_state.py` → `exit 0` (`TOTAL: 0 failures`)
  - `python -B scripts/check_consolidated_links.py` → `exit 0` (`OK: 0 broken relative file links, 0 broken same-document #anchors in studies/, 0 oversized (>350 KB) files, 0 broken pinned a7ff0e33 URLs, and 0 unresolved explicit/collapsed reference links across 65 Markdown files.`)

---

## Scenario S3 — Produce a Reviewed Successor to an Accepted Result Preserving Predecessor Authority

- **Accepted Predecessor:** `manuscript/orthemma-ortheme-systems-revised-draft.md` (§§2.5–2.7, Definitions 5–7 and Occurrence/Analysis Transport Principles)
  - **Before SHA-256 (LF):** `4243bd98e13f23e305088f99f6649a2fbe598d619721704cfdcd907a7e3ebfdd`
  - **After SHA-256 (LF):** `4243bd98e13f23e305088f99f6649a2fbe598d619721704cfdcd907a7e3ebfdd` (`unchanged = True`)
- **Disposable Successor:** `studies/restoration/reviewed-successor-drill.md` (SHA-256 LF: `3bff8c0a1902f0a2fb5647ec093ec15f601558e34bce9abeba4a6afdd58d0e44`)
- **Substantive scientific contribution & review:** Formulates and proves Proposition S3.1 establishing two-axis independence of placement/contrast transport across occurrence version ($v \to v'$) and analysis tolerance ($\epsilon_{A_1} = 1/2 \to \epsilon_{A_2} = 1/4$ around merger gap $\Delta_A = 1/3$), with an embedded source-keyed technical review verifying predecessor fidelity, numerical/logical soundness, scope ceiling, and zero predecessor mutation.
- **Unified diff:**
```diff
--- /dev/null
+++ b/studies/restoration/reviewed-successor-drill.md
@@ -0,0 +1,25 @@
+# Reviewed Successor Drill — Two-Axis Transport Separation for Definitions 5–7
+
+- **Accepted Predecessor:** [`manuscript/orthemma-ortheme-systems-revised-draft.md`](../../manuscript/orthemma-ortheme-systems-revised-draft.md) (SHA-256 `4243bd98e13f23e305088f99f6649a2fbe598d619721704cfdcd907a7e3ebfdd`), specifically **§2.5 Definitions 5–6 and the Occurrence Transport Principle** (lines 165–182), **§2.6 Analysis-Version Transport** (lines 186–196), and **§2.7 Definition 7 (Orthemic Contrast / Merger Gap)** (lines 204–218).
+- **Predecessor Preservation:** Predecessor file bytes remain strictly unmodified (`SHA-256` before == after == `4243bd98e13f23e305088f99f6649a2fbe598d619721704cfdcd907a7e3ebfdd`).
+- **Authority Ceiling:** This disposable successor note supplies a bounded formal clarification of the two transport axes declared in §§2.5–2.6. It does not modify, supersede, or adopt the authoritative manuscript and asserts no empirical validation.
+
+## 1. Successor Contribution
+
+**Proposition S3.1 (Two-Axis Independence of Placement and Contrast Transport).**
+*Fix an occurrence identity key $\kappa = \operatorname{id}(m)$ and a declared analysis family $A$ in the sense of §§2.5–2.7. Validity of a placement or contrast verdict established at the joint index $((\kappa, v), \operatorname{ver}(A))$ fails to transport under either axis independently:*
+1. **Occurrence-version axis ($v \to v'$ at fixed $\operatorname{ver}(A)$):** *There exist two versions $(\kappa, v)$ and $(\kappa, v')$ of the same identity key $\kappa$ under an identical fixed analysis $A$ such that $(\kappa, v)$ satisfies all governance obligations of $A$ while $(\kappa, v')$ fails them.*
+2. **Analysis-version axis ($\operatorname{ver}(A_1) \to \operatorname{ver}(A_2)$ at fixed $(\kappa, v)$):** *There exist a single immutable occurrence $(\kappa, v)$ and two analysis versions $A_1, A_2$ differing solely in tolerance $\epsilon_{A_1} \neq \epsilon_{A_2}$ such that two candidate types $o_1, o_2$ are merged under $A_1$ ($o_1 \equiv_{A_1} o_2$) yet strictly separated under $A_2$ ($o_1 \not\equiv_{A_2} o_2$).*
+
+**Proof.**
+1. *Fixed $A$, changed $v \to v'$:* Take $A$ to be the repository's cross-record governance analysis (`docs/governance-requirements.yaml`, `scripts/validate_cross_record_semantics.py`) and $\kappa$ to be the episode bundle `examples/defective-binding.json`. At version $v$ (committed edition), `ep-B9-verify-1` declares `EVIDENCE_SUPPORT` in `required_path` and passes (`0` issues). Under the successor edit $a$ removing `EVIDENCE_SUPPORT` from `required_path` and claim projections (producing $v' \in \operatorname{Succ}_a(v)$ per Definition 6), the same analysis $A$ rejects $(\kappa, v')$ (`required_path omits unconditional governance requirement(s) ['EVIDENCE_SUPPORT']`). Hence validity at $((\kappa, v), \operatorname{ver}(A))$ does not transport across $v \to v'$.
+2. *Fixed $(\kappa, v)$, changed $\operatorname{ver}(A_1) \to \operatorname{ver}(A_2)$:* Hold $(\kappa, v)$ and all components of $A$ fixed except tolerance $\epsilon_A$, and fix a finite binary classification task where merging $o_1, o_2$ incurs an exact risk penalty $\Delta_A(o_1, o_2) = \inf_{\chi \in \operatorname{Rep}_A^{1=2}} L_A^*(\chi) - \inf_{\chi \in \operatorname{Rep}_A} L_A^*(\chi) = 1/3$ (e.g., two equiprobable classes with $0$-$1$ loss where an unrestricted representation achieves risk $1/6$ and a merged representation achieves risk $1/2$, so $\Delta_A = 1/2 - 1/6 = 1/3$). Under $A_1$ with $\epsilon_{A_1} = 1/2$, $\Delta_{A_1}(o_1, o_2) = 1/3 \le 1/2 = \epsilon_{A_1}$, so Definition 7 yields $o_1 \equiv_{A_1} o_2$. Tightening tolerance to $\epsilon_{A_2} = 1/4$ yields a new analysis version $A_2$ (§2.6) for which $\Delta_{A_2}(o_1, o_2) = 1/3 > 1/4 = \epsilon_{A_2}$, forcing $o_1 \not\equiv_{A_2} o_2$. Hence contrast equivalence does not transport across $\operatorname{ver}(A_1) \to \operatorname{ver}(A_2)$ even when $(\kappa, v)$ is byte-identical. $\square$
+
+## 2. Source-Keyed Technical Review Record
+
+| Review Criterion | Verification Result |
+|---|---|
+| **Predecessor fidelity** | Definitions 5–7 and the §§2.5–2.6 transport rules are cited at their exact committed locations in `manuscript/orthemma-ortheme-systems-revised-draft.md` (`4243bd98e13f23e305088f99f6649a2fbe598d619721704cfdcd907a7e3ebfdd`) without altering any hypothesis. |
+| **Mathematical & logical check** | Part (1) is witnessed directly by the executable `validate_cross_record_semantics.py` control; Part (2) satisfies Definition 7's exact threshold condition ($1/4 < 1/3 \le 1/2$) with concrete finite risk values ($1/2 - 1/6 = 1/3$). |
+| **Scope & authority ceiling** | Bounded to finite occurrence/analysis transport separation; asserts no new general calculus, no empirical validation, and no adoption or supersession of `manuscript/orthemma-ortheme-systems-revised-draft.md`. |
+| **Predecessor non-modification** | Verified byte-exact: predecessor SHA-256 before == after (`4243bd98e13f23e305088f99f6649a2fbe598d619721704cfdcd907a7e3ebfdd`). |
```
- **Verification readback:**
  - `python -B scripts/check_consolidated_links.py` → `exit 0` (`OK: 0 broken relative file links, 0 broken same-document #anchors in studies/, 0 oversized (>350 KB) files, 0 broken pinned a7ff0e33 URLs, and 0 unresolved explicit/collapsed reference links across 66 Markdown files.`)
  - `python -B scripts/validate_evidence_boundary.py` → `exit 0` (`TOTAL: 0 failures`)

---

## Scenario S4 — Prepare a Governed Manuscript Publication

- **Boundary statement:** Publication preparation verifies deterministic Markdown-to-LaTeX regeneration, ownership policy, publication profile, and arXiv package compatibility; it confers **no** release, external publication, or scientific adoption authority.
- **Verification readback:**
  - `python -B scripts/generate_latex_sources.py --check` → `exit 0` (`TOTAL: 0 failures`)
  - `python -B scripts/validate_latex_sources.py` → `exit 0` (`TOTAL: 0 failures`)
  - `python -B scripts/validate_publication_profile.py` → `exit 0` (`TOTAL: 0 failures`)
  - `python -B scripts/validate_arxiv_source_package.py` → `exit 0` (`TOTAL: 0 failures`)
- **Verified generated LaTeX outputs (`6/6`, LF SHA-256):**
  - `publication/latex/dynamic-orthing-noetic-learning-orthability-draft/main.tex`: SHA-256 `859ad8a7dd12ecd30e04dda7c613cdff1da1b4056f0f3cc1b9409ee8379fbd3d`
  - `publication/latex/notation-gallery/main.tex`: SHA-256 `2f0d1cc08ffcebfc7f30c6569e6465129648b1816440125f60b9a025ddd1290a`
  - `publication/latex/orthability-divine-speech-athari-draft/main.tex`: SHA-256 `3789cd2c7f0012edb38d43648fe7c9a0572f5b106a353ad2f0957b128cf7f3a1`
  - `publication/latex/orthability-ground-of-intelligibility-draft/main.tex`: SHA-256 `10c1cb7a08a0875e63276137550be0bb14c9528f3ca452d5c363207045a70880`
  - `publication/latex/orthemic-core-reference-draft/main.tex`: SHA-256 `9ca2ab8513ab000fa161065921f98ef0de1ac37c8be7c6035a1493487e0e29a9`
  - `publication/latex/orthemma-ortheme-systems-draft/main.tex`: SHA-256 `b78c99340a451c3481699b47d8cfd53f7206aec0ab12205a4462e17c1c8aa626`

---

## Finite Disposition of Temporary Evidence
- Disposable directory `scratch/a09_disposable_drill_v2` was deleted immediately after verification (`exists() == False`); zero temporary drill files remain in the active repository.
