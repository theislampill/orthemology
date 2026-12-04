# A11 — Generator and Publication Convergence Audit

| Chain | Disposition | Convergence & Verification Evidence |
|---|---|---|
| `scripts/build_pdfs.py --check` (`6` generated PDFs, `62` pages) | **RETAINED & PASS** | Hosted CI run `742` (`47339597620`) verified two independent clean builds per artifact, PDF/bibliography equality, structural QA, committed-byte equality, and `R7E-SOL-ARXIV-COMPATIBILITY.md` (`TOTAL: 0 failures`). |
| `artifacts/*.pdf` (`2` lineage PDFs) | **PRESERVED_VERBATIM** | Byte-identical to both `a7ff0e33` and PR #40 `6be7b96e` (`8/8` PDFs preserved). |
| `scripts/generate_current_state.py` → `docs/current-state.yaml` | **RETAINED & PASS** | Twice-to-clean convergence verified; enforced in CI via `--check` and `validate_current_state.py`. |
| `scripts/make_manifest.py` → `docs/provenance/RELEASE-MANIFEST.sha256` | **RETAINED & PASS** | Twice-to-clean convergence verified (`0` `__pycache__` entries); enforced in CI via `--check`. |
| `scripts/generate_from_registry.py --check` | **RETAINED & PASS** | Enforced in `.github/workflows/validate.yml` (passing in hosted run `742`). |
| `scripts/freeze_pilot0.py --check` (`v1` & `v2`) | **RETAINED & PASS** | Enforced in `.github/workflows/validate.yml` (passing in hosted run `742`). |
| Legacy tranche/packet/reader-census generators (`a7ff0e33`) | **JUSTIFIED_RETIRED** | Retired per Issue #38 §5 & Decision 0041; originals preserved verbatim in Git `a7ff0e33`. |
