# Historical Formal & Witness Preservation (`archive/lossless-bundles/`)

Under the Owner Option B Directive (Issue #38 §3.3 literal-zero historical-label rule), historical-only compressed `.tar.gz` bundles containing legacy path names or body tokens have been moved **out of the active tracked repository**, while all necessary current formal and executable code remains conventionally accessible under [formal/](../../formal/README.md) (`302` Lean files including `257` core modules + `11` executable Python witnesses + `4` bound companion inputs).

## Preserved Historical Bundles (Git History & Profile A Private Archive)

Both historical-only bundles remain permanently preserved verbatim in Git history (commit `a7ff0e33d1a299db640041c46b1af81ca70851f6` for all `16,103` original files, and pre-Option-B review checkpoint `58868dc7512dddf56f6ac6b1fb32338242cdd4d8` for the assembled bundles) and are staged for custody in the designated private GitHub archive (`theislampill/orthemology-research-private/legacy-provenance-and-research-archival/`):

1. **Historical Lean Archive (`lean-theorems-16433.tar.gz` at `58868dc7`):**
   - SHA-256: `7e4cf7bdde10359708a3eed95062fa16c055d36d66ce04508cb535e9d323aef0` (`2,544` regular `.lean` members, `4,201,288` compressed bytes).
   - Carrier breakdown (`P3-D01`): `17,650` recognized `(namespace, theorem/lemma)` pairs in the historical archive alone, `4,097` in active `formal/` alone, and **`17,782`** in their combined union (including `132` pairs present conventionally in `formal/` and not duplicated in the archive).
2. **Historical Python Witness Archive (`python-witnesses-1492.tar.gz` at `58868dc7`):**
   - SHA-256: `f9eb6a3eecd1f8158882cfa78ff444fc25d80f652d3c646a865887f6b770a324` (`1,492` regular `.py` members).

## Verification Scope

`python -B scripts/verify_lossless_ledger.py` verifies `16,103 / 16,103` baseline path-hash, Git blob SHA-1, and byte-length integrity against `a7ff0e33`, exact disk SHA-1 for every `*_VERBATIM` active file, and `100%` path-bound baseline-blob identity + qualified local import closure across all `257` `formal/lean-core/` modules.
