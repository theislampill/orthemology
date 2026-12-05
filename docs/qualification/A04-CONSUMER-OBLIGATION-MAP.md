# A04 — Complete Baseline Workflow & Consumer Obligation Map (`71` Run Blocks)

Complete function-by-function disposition of all **71 run blocks** in the baseline `.github/workflows/validate.yml` (`a7ff0e33`), classifying every obligation as `PRESERVED`, `EQUIVALENT_MIGRATED`, `HISTORICAL_ONLY`, or `JUSTIFIED_RETIRED` per Issue #38 §5.

## Disposition Summary

| Disposition | Baseline Run Blocks |
|---|---:|
| `EQUIVALENT_MIGRATED` | 6 |
| `JUSTIFIED_RETIRED` | 13 |
| `PRESERVED` | 52 |
| **Total Baseline Run Blocks** | **71** |

## Complete 71-Block Obligation Table

| # | Job | Baseline Step | Disposition | Current Owner / Justification |
|---:|---|---|---|---|
| 1 | `validate` | Provision and verify exact PDF infrastructure | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/provision_ci_infrastructure.py`) |
| 2 | `validate` | Install exact version-locked dependencies (requirements-ci.lock.txt; no live web checks anywhere in CI) | `PRESERVED` | Active in `.github/workflows/validate.yml` (Ubuntu 24.04 / Python 3.11.9) |
| 3 | `validate` | Dependency lock consistency | `PRESERVED` | Active in `.github/workflows/validate.yml` (`tests/test_dependency_lock.py, scripts/validate_dependency_lock.py`) |
| 4 | `validate` | Repository hygiene + honesty checks | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 5 | `validate` | Reader pilot source, edition and navigation controls (not semantic acceptance) | `EQUIVALENT_MIGRATED` | Replaced by `scripts/check_consolidated_links.py` (65 Markdown files, mandatory roots, pinned URLs, explicit/collapsed refs) and `scripts/verify_lossless_ledger.py` |
| 6 | `validate` | T20 v6 independent public projection and source boundaries | `JUSTIFIED_RETIRED` | Obsolete pre-consolidation tranche/packet bookkeeping retired per Issue #38 §5 & Decision 0041; original scripts preserved in Git `a7ff0e33` |
| 7 | `validate` | Epistemic Tuples source-reading fidelity | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 8 | `validate` | Fable R1 claim-language and source-relation gates | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 9 | `validate` | legacy-programme V8 recovery provenance and payload hashes | `JUSTIFIED_RETIRED` | Obsolete pre-consolidation tranche/packet bookkeeping retired per Issue #38 §5 & Decision 0041; original scripts preserved in Git `a7ff0e33` |
| 10 | `validate` | legacy-programme V11 campaign reconciliation and publication boundary | `JUSTIFIED_RETIRED` | Obsolete pre-consolidation tranche/packet bookkeeping retired per Issue #38 §5 & Decision 0041; original scripts preserved in Git `a7ff0e33` |
| 11 | `validate` | Generated project state — drift check (R4, Decision 0014) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/generate_current_state.py`) |
| 12 | `validate` | v5 continuation source isolation and evidence boundaries (Decision 0037) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 13 | `validate` | Sixth-final preservation and isolated controls (Decision 0038) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 14 | `validate` | State-contract convergence proof (commit boundary + tamper controls) | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 15 | `validate` | Public state surfaces agree with the generated state | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_current_state.py`) |
| 16 | `validate` | Review-state contract + historical supersession (R5, Decision 0016) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 17 | `validate` | R7E Sol independent-review control plane (Decision 0034) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 18 | `validate` | Complete R7 candidate-topology contract (Decision 0034) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 19 | `validate` | R7E provenance and immutable candidate-ledger contract (Decision 0034) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 20 | `validate` | Bounded waking/somnic contracts and residual-recurrence fixtures (Decision 0035) | `EQUIVALENT_MIGRATED` | Core checks active (`scripts/validate_somnic_orthing.py`); retired tranche/legacy sub-checks mapped to Decision 0041 |
| 21 | `validate` | Generated candidate-state overlay — drift check | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 22 | `validate` | Public/private evidence boundary (R5, Decision 0017) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_evidence_boundary.py`; contrary control injecting `casebook` / `observational support` into `theory/orthemic-multi-actor-conflict-note.md` rejected with `exit 1`) |
| 23 | `validate` | Source-status registry + prose agreement (R4, Decision 0013) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_source_status.py`, `scripts/validate_claim_sources.py`, `scripts/validate_sourcing_state.py`; contrary control setting `ATH-1` `wording_directly_checked: false` under `PRIMARY_TEXT_EXACT` rejected with `exit 1`) |
| 24 | `validate` | Verdict semantics (registry-driven fixtures) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_verdict_semantics.py`) |
| 25 | `validate` | Notation registry | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_notation.py`) |
| 26 | `validate` | Type/token semantic roles + orthability senses | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_type_token_semantics.py`) |
| 27 | `validate` | Concrete/sound-reason fixtures | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_reason_fixtures.py`) |
| 28 | `validate` | Claim-relative reasoning paths CR-9..CR-15 + omission attack (Decision 0011) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_claim_reasoning_paths.py`) |
| 29 | `validate` | Decision status / supersession registry (0009 -> 0011 machine-checked) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_decision_dependencies.py`) |
| 30 | `validate` | Latent-state boundary fixtures LS-1..LS-7 (R4, Decision 0015) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_latent_state_fixtures.py`) |
| 31 | `validate` | JSON schemas + machine-readable examples | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_schemas.py`) |
| 32 | `validate` | Cross-record semantics | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_cross_record_semantics.py`) |
| 33 | `validate` | Negative fixtures + invalid-record corpus | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_negative_fixtures.py`) |
| 34 | `validate` | Recursive path-aware mutation testing (per-family scope printed) | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 35 | `validate` | Task 14 adversarial inventory, runner, and report contract | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 36 | `validate` | ReqPath governance derivation (incl. omission attack) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/derive_reqpath.py`) |
| 37 | `validate` | Registry-generated surfaces are current (no drift) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/generate_from_registry.py`) |
| 38 | `validate` | Qurʾān locus registry consistency (offline) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_quran_loci.py`) |
| 39 | `validate` | Citation/source-ledger completeness (field presence only) | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 40 | `validate` | Cross-document consistency | `JUSTIFIED_RETIRED` | Pre-consolidation legacy layout validator superseded by consolidated CI (`verify_lossless_ledger.py`, `check_consolidated_links.py`, `validate_current_state.py`, `make_manifest.py --check`); original preserved in Git `a7ff0e33` |
| 41 | `validate` | Internal references resolve (no ghost script/fixture citations) | `EQUIVALENT_MIGRATED` | Replaced by `scripts/check_consolidated_links.py` (65 Markdown files, mandatory roots, pinned URLs, explicit/collapsed refs) and `scripts/verify_lossless_ledger.py` |
| 42 | `validate` | Experiment-packet readiness + no-run guard (R6, Decision 0018) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_experiment_readiness.py`) |
| 43 | `validate` | Sourcing-state classification + navigation (R6, Decision 0019) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 44 | `validate` | Companion references resolve (R6) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_companion_references.py`) |
| 45 | `validate` | daee crosswalk + notation firewall (R7, Decision 0021) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_daee_crosswalk.py`) |
| 46 | `validate` | Current DAEE runtime crosswalk (R7D, Phase G) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_daee_current_crosswalk.py`) |
| 47 | `validate` | Noetic-application fixtures + example (R7, Decision 0021) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_noetic_application.py`) |
| 48 | `validate` | Experiment methods / READY_TO_RUN gate (R7, Decision 0022) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_experiment_methods.py`) |
| 49 | `validate` | Math source discipline + notation-gallery drift (R7B, Decision 0023) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 50 | `validate` | Math pipeline unit tests (R7B, Decision 0023) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 51 | `validate` | PDF math-glyph regression gate (R7B, Decision 0023) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/build_pdfs.py --check`, 6/6 PDFs PASS) |
| 52 | `validate` | Dynamic orthing / latent-state learning (R7B, Decision 0024) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_dynamic_orthing.py`) |
| 53 | `validate` | Meta-noetic memetics + sound descent adjudication (R7B, Decision 0025) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_meta_noetic_memetics.py`) |
| 54 | `validate` | Project layer map + firewall (R7B, Phase H) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_layer_map.py`) |
| 55 | `validate` | Candidate-state / pre-merge decision status (R7C 0026; R7D 0029 live-head gate) | `PRESERVED` | Active in `.github/workflows/validate.yml` (core verdict, notation, schema, companion, and noetic validators) |
| 56 | `validate` | Public experiment-readiness conformance (R7D, Decision 0029) | `PRESERVED` | Active in `.github/workflows/validate.yml` (experiment readiness, smoke tests, pilot0-v1/v2 freeze, terminology audit) |
| 57 | `validate` | Semantic decision references (R7D, Decision 0029) | `EQUIVALENT_MIGRATED` | Replaced by `scripts/check_consolidated_links.py` (65 Markdown files, mandatory roots, pinned URLs, explicit/collapsed refs) and `scripts/verify_lossless_ledger.py` |
| 58 | `validate` | Multi-target noetic orthing + claim bearers (R7C, Decision 0027) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_noetic_targets.py`) |
| 59 | `validate` | Evidence-bound multi-target noetic claims (R7D, Decision 0030) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_noetic_claims.py`) |
| 60 | `validate` | Represented standards + memetic ecology (R7C, Decision 0028) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_memetic_ecology.py`) |
| 61 | `validate` | Governed corrective search + transition witness (R7D, Decision 0033) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_corrective_transition.py`) |
| 62 | `validate` | Typed DAEE semantic-operator contract (R7E Task 6) | `EQUIVALENT_MIGRATED` | Core checks active (`scripts/validate_semantic_operator_contract.py`); retired tranche/legacy sub-checks mapped to Decision 0041 |
| 63 | `validate` | Dynamic-orthability argument map (R7D, Phase J) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/validate_argument_map.py`) |
| 64 | `validate` | FCSP-2 packet smoke tests (deterministic; no result) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`experiments/false-closure-selective-prediction-v2/tests/test_smoke.py`) |
| 65 | `validate` | ER-2 packet smoke tests (deterministic; no result) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`experiments/episode-reification-v2/tests/test_smoke.py`) |
| 66 | `validate` | Historical R6 packet smoke tests (still deterministic; no result) | `JUSTIFIED_RETIRED` | Obsolete pre-consolidation tranche/packet bookkeeping retired per Issue #38 §5 & Decision 0041; original scripts preserved in Git `a7ff0e33` |
| 67 | `validate` | Terminology packet freeze hashes (v1 immutable + v2) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/freeze_pilot0.py, scripts/freeze_pilot0.py`) |
| 68 | `validate` | Terminology matching audit (pilot0-v2) | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/audit_terminology_matching.py`) |
| 69 | `validate` | Release manifest matches tree | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/make_manifest.py`) |
| 70 | `validate` | PDF clean rebuild, byte-equality with committed artifacts, text-structure QA | `PRESERVED` | Active in `.github/workflows/validate.yml` (`scripts/build_pdfs.py`) |
| 71 | `validate` | Seventh-Twentieth successor source and status integrity | `EQUIVALENT_MIGRATED` | Replaced by `scripts/check_consolidated_links.py` (65 Markdown files, mandatory roots, pinned URLs, explicit/collapsed refs) and `scripts/verify_lossless_ledger.py` |
