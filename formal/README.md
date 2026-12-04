# Formal Developments (Lean 4 & Executable Witnesses)

Conventionally accessible Lean 4 modules and runnable Python countermodels/checkers supporting the [Logic](../studies/logic/README.md), [Mathematics](../studies/mathematics/README.md), and [Restoration](../studies/restoration/README.md) studies.

## Conventionally Accessible Working-Tree Code

- **`formal/type-theory/`** (39 Lean modules, byte-identical to PR #40) — Impredicative encodings, dependent core (`P01DependentCore.lean`), PER semantics (`P01PER.lean`), reflection/universe/Hurkens boundaries, operational kernel, finite couplings, and audit witnesses (`P01Audit.lean`).
- **`formal/certificate-frontier/`** (8 files, byte-identical to PR #40) — Certificate frontier formalization (`CertificateFrontier.lean`), controls, scope checks, mutation controls, and check runners.
- **`formal/lean-core/`** (256 transitively import-closed Lean modules) — The 15 flagship modules (`FullPER`, `TaggedPER`, `HenkinSoundness`, `CaseOperational`, `JointFiniteInterpretation`, `ConcreteScalarCertificates`, `RuleBounds`, `RuleImageRule`, `AllStructural`, `AllMixedAlgebra`, `RulePremisesCode`, `RuleSideCode`, `GeneratedConfidenceCertificates`, `HiddenIdenticalOracleProbes`, `SingletonOracleProbes`) together with all **241** transitive local dependencies (`0` unresolved local imports), including `ConcreteUniverse.lean`, `GlobalParitySufficiency.lean`, the `≤` edition of `RationalRepairCertificate.lean` (`9d069a77...`) matching `GeneratedConfidenceCertificates.lean`, and the `- (u-l)/2*e^2` edition of `RobustBinaryRepair.lean` (`f2493eb8...`) matching `rationalReport_cast`.
- **`formal/witnesses/`** (11 runnable stdlib Python witnesses) — Directly inspectable and executable certificate checkers, parity checkers, and countermodels: `certificate_checker.py`, `test_certificate_checker.py` (`10/10` unit tests passing), `check_certificate.py` + `compute_hidden_bound.py` (`28/28` exact rational checks passing), `check_parity.py`, `countermodel.py`, `deep_bv_challenger_countermodels.py`, `private_coin_exposure_countermodel.py`, `test_guard_countermodels.py`, `pmr007_deep_h_abductive_parity_check.py`, and `make_certificates.py`.
  - *Path-adaptation note:* `test_certificate_checker.py`, `check_parity.py`, `check_certificate.py`, and `compute_hidden_bound.py` include minimal working-directory path adaptations so they execute directly from `formal/witnesses/`; their exact unmodified baseline bytes are preserved intact in `archive/lossless-bundles/python-witnesses-1492.tar.gz`.

## Complete Historical Formal Code Archives

Historical/remaining iterations across `2,354` unmodified `.lean` files (`16,609 / 16,609` `(namespace, theorem/lemma)` pairs, including all indented declarations and alternate editions) and `1,492` unmodified scientific Python scripts remain preserved intact in:
- [archive/lossless-bundles/lean-theorems-16433.tar.gz](../archive/lossless-bundles/README.md)
- [archive/lossless-bundles/python-witnesses-1492.tar.gz](../archive/lossless-bundles/README.md)

> **Scope & execution note:** All promoted Python witnesses in `formal/witnesses/` were executed locally on Python 3.11 and verified passing (`exit 0`). `lean` / `lake` toolchains are not installed in this local environment, so Lean kernel compilation was **not** executed locally; `formal/lean-core/` was verified statically for exact baseline SHA-1 identity, `0` mid-file imports, `0` injected `sorry`/`admit`, and `0` unresolved local imports. Formal verification of a finite model or calculus theorem does not confer empirical validation or metaphysical proof.
