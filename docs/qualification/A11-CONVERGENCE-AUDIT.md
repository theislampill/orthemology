# A11 — Generator and Publication Convergence Audit

All retained durable generator chains and governed publication artifacts are audited below:

| Chain | Disposition | Convergence & Verification Evidence |
|---|---|---|
| `scripts/generate_latex_sources.py --check` & `scripts/validate_latex_sources.py` (`6` standalone `publication/latex/*/main.tex` outputs) | **RETAINED & PASS** | Freshly executed against the consolidated Markdown + tracked-path population (`[PASS] generated LaTeX tree matches authoritative sources`, `[PASS] generated LaTeX source ownership and policy`, `TOTAL: 0 failures`); wired into `.github/workflows/validate.yml` alongside `build_pdfs.py --check`. |
| `scripts/build_pdfs.py --check` (`6` generated PDFs, `62` pages) | **RETAINED & PASS** | Exact-head hosted CI (`validate.yml`) verifies pinned source inputs, two independent clean builds per artifact, PDF/bibliography equality, structural QA, committed-byte equality, and `R7E-SOL-ARXIV-COMPATIBILITY.md` (`TOTAL: 0 failures`). |
| `artifacts/*.pdf` (`2` lineage PDFs) | **PRESERVED_VERBATIM** | Byte-identical to both `a7ff0e33` and PR #40 `6be7b96e` (`8/8` PDFs preserved). |
| `scripts/generate_current_state.py` → `docs/current-state.yaml` | **RETAINED & PASS** | Twice-to-clean convergence verified; enforced in CI via `--check` and `validate_current_state.py`. |
| `scripts/make_manifest.py` → `docs/provenance/RELEASE-MANIFEST.sha256` | **RETAINED & PASS** | Twice-to-clean convergence verified (`0` `__pycache__` entries); enforced in CI via `--check`. |
| `scripts/generate_from_registry.py --check` | **RETAINED & PASS** | Twice-to-clean convergence verified; enforced in `.github/workflows/validate.yml`. |
| `scripts/generate_argument_map.py` & `scripts/generate_sham_primer.py` | **RETAINED & PASS** | Stable twice-to-clean outputs verified across repeated runs. |
| `scripts/freeze_pilot0.py --check` (`v1` & `v2`) | **RETAINED & PASS** | Enforced in `.github/workflows/validate.yml`. |
| Frozen legacy experimental generators (`a7ff0e33`) | **FROZEN_HISTORICAL_SCOPE** | Exact whole-packet identity with `a7ff0e33` retained within historical scope; legacy tranche/packet/reader-census generators retired per Issue #38 §5 & Decision 0041. |
