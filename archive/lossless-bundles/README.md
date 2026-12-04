# Lossless Formal & Witness Archives (`archive/lossless-bundles/`)

This directory stores unmodified baseline formal Lean 4 modules and executable Python witnesses preserved from `main` (`a7ff0e33d1a299db640041c46b1af81ca70851f6`), supplementing the conventionally accessible working-tree developments under [formal/](../../formal/README.md).

## Bundles

1. **`lean-theorems-16433.tar.gz`** (`2,544` regular `.lean` members, `~4.20 MB` compressed)
   - Preserves unmodified baseline `.lean` modules covering all `17,782 / 17,782` regex-extracted `(namespace, theorem/lemma)` pairs (including indented and attribute-prefixed declarations such as `@[simp] theorem` in `JoinOperations.lean`) **plus** `190` provider modules recovered from the earlier `NON_THEOREM_LEAN_WRAPPER` screen (definition-bearing providers such as `SourceChecker`, `NativeDecoder`, and `NativeProofGrammar`, along with modules like `FiniteLists.lean` and `JoinOperations.lean` whose attribute-prefixed theorems were missed by the earlier regex).
   - Pure `lakefile.lean` / non-definition wrapper/audit stubs remain in Git history at `a7ff0e33`.
2. **`python-witnesses-1492.tar.gz`** (`1,492` regular `.py` members)
   - Preserves unmodified baseline scientific Python witness scripts from `a7ff0e33`.

## Verification Scope

`python -B scripts/verify_lossless_ledger.py` verifies exact member existence and Git blob SHA-1 equality against `a7ff0e33` for every archived row in `docs/CONSOLIDATION-LEDGER.tsv.gz`. Archive-byte identity establishes exact preservation of included members; it does **not** by itself establish Lean/Lake compilation or universal dependency completeness outside verified families.
