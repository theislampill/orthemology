# Formal Developments (Lean 4 & Executable Witnesses)

Conventionally accessible Lean 4 modules and runnable Python countermodels/checkers supporting the [Logic](../studies/logic/README.md), [Mathematics](../studies/mathematics/README.md), and [Restoration](../studies/restoration/README.md) studies.

## Conventionally Accessible Working-Tree Code

- **`formal/type-theory/`** (39 Lean modules) — Impredicative encodings, dependent core (`P01DependentCore.lean`), PER semantics (`P01PER.lean`), reflection/universe/Hurkens boundaries, operational kernel, finite couplings, and audit witnesses (`P01Audit.lean`).
- **`formal/certificate-frontier/`** (8 files) — Certificate frontier formalization (`CertificateFrontier.lean`), controls, scope checks, mutation controls, and check runners.
- **`formal/lean-core/`** (15 flagship Lean modules) — Directly readable standalone modules covering `FullPER`, `TaggedPER`, `HenkinSoundness`, `CaseOperational`, `JointFiniteInterpretation`, `ConcreteScalarCertificates`, `RuleBounds`, `RuleImageRule`, `AllStructural`, `AllMixedAlgebra`, `RulePremisesCode`, `RuleSideCode`, `GeneratedConfidenceCertificates`, `HiddenIdenticalOracleProbes`, and `SingletonOracleProbes`.
- **`formal/witnesses/`** (10 runnable stdlib Python witnesses) — Directly inspectable and executable certificate checkers, parity checkers, and countermodels (`certificate_checker.py`, `check_parity.py`, `countermodel.py`, `deep_bv_challenger_countermodels.py`, `private_coin_exposure_countermodel.py`, `test_certificate_checker.py`, `test_guard_countermodels.py`, etc.).

## Complete Historical Formal Code Archives

Historical/remaining iterations across all `1,612` dominating `.lean` files (`16,433 / 16,433` `(namespace, theorem)` pairs) and `1,492` scientific Python scripts remain preserved intact in:
- [archive/lossless-bundles/lean-theorems-16433.tar.gz](../archive/lossless-bundles/README.md)
- [archive/lossless-bundles/python-witnesses-1492.tar.gz](../archive/lossless-bundles/README.md)

> **Scope note:** These files formalize specific stated theorems and countermodels within their declared calculi. Formal verification of a finite model or calculus theorem does not confer empirical validation or metaphysical proof.
