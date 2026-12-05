# Impredicative Encodings and PER Semantics

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · Next: [Representation Fidelity & Intensional Identity](representation-fidelity-and-intensional-identity.md) →

*Part 1 of Encodings and Witnesses: erased terms, Church numbers, pair-state compiler, generic probe, fixed scalar-fusion witness, Full-PER semantics, and homogeneous-PER countermodel.*

> **Classical Type-Theory & Realizability Ancestry (`MED-14`):** The combinatory/lambda conversion calculus, reducibility/computability predicates, partial equivalence relation (PER) / realizability semantics, intensional-vs.-extensional type-theory boundaries, and Lean meta-theory used across `studies/logic/` build on established classical literature: G. Kreisel (1959, *Interpretation of Analysis by Means of Constructive Functionals of Finite Types*); W. W. Tait (1967, *Intensional Interpretations of Functionals of Finite Type I*); A. S. Troelstra (1973, *Metamathematical Investigation of Intuitionistic Arithmetic and Analysis*); P. Martin-Löf (1975/1984, *Intuitionistic Type Theory*); H. P. Barendregt (1984, *The Lambda Calculus: Its Syntax and Semantics*); R. L. Constable et al. (1986, *Implementing Mathematics with the Nuprl Proof Development System*); T. Streicher (1991, *Semantics of Type Theory*); M. Hofmann (1995, *Extensional Concepts in Intensional Type Theory*); and M. Carneiro (2019, *The Type Theory of Lean*). Programme-specific contributions lie strictly in the bounded formal separation witnesses and audited Lean 4 models documented in these chapters.

---

## 1. Erased terms and the identity judgment

### 1.1 Application, conversion and abstraction

Application associates to the left. Raw terms are finite application trees over the combinators $`I,K,S`$ and two inert constants. The inert constants are not the Church numerals defined below. The computational rules are

```math
Iu\longrightarrow u,
\qquad Kuv\longrightarrow u,
\qquad Sfgu\longrightarrow fu(gu).
```

Reduction is closed under application on either side. Conversion, written $`u\simeq v`$, is its reflexive, symmetric and transitive closure. No unrestricted function extensionality or eta rule is part of raw conversion.

An open *polynomial* contains variables, raw-term atoms, and application. Packing an entire raw application inside an atom and writing it as an application of two atoms give different polynomial trees. The extensional calculus uses the conversion relation $`\simeq_+`$ that contains the combinatory equations, congruence, equivalence closure, and the packing equation

```math
\mathrm{atom}(uv)
\simeq_+
\mathrm{atom}(u)\mathrm{atom}(v).
```

This last equation preserves the original raw expression. It permits reifying an interpreted raw application back into the corresponding polynomial. It is not a rule identifying all semantically equivalent programs.

We write $`[x]b`$ for the actual bracket abstraction algorithm. It first checks whether $`x`$ occurs anywhere in $`b`$. If it does not, it returns $`Kb`$, with the appropriate lowering of free-variable indices. Otherwise,

```math
[x]x=I,
\qquad [x]\bigl(uv\bigr)=S([x]u)([x]v).
```

The absence test has priority over decomposition. In particular, a whole application independent of $`x`$ is kept beneath one $`K`$; it is not expanded into an eta-equivalent alternative. Structural induction proves

```math
([x]b)a\simeq_+ b[a/x].
```

The absent-variable case uses $`K`$, the variable case uses $`I`$, and the application case uses $`S`$ followed by the two induction hypotheses. All lambda notation below abbreviates this algorithm. Thus a displayed program denotes a specific polynomial, not merely a choice of extensionally equivalent implementation. The formal source proves this abstraction equation for arbitrary semantic arguments as well as source terms. [Abstraction and compiler source][compiler]

P01Polynomials supplies a stronger syntax-level compatibility for this particular compiler. Its abstraction tests whether the entire subterm omits the fresh variable before decomposing an application. The absent-variable/drop lemmas then yield literal abstraction_naturality under lifted capture-avoiding substitution, not merely equality after semantic evaluation. The separate beta theorem is a compatible reduction after application, and the applied substitution square yields conversion. These statements do not license eta contraction, normalization of an arbitrary body or conversion congruence of two un-applied abstractions. The literal equality depends on the chosen whole-subterm K-priority algorithm and its precise lift; the source explicitly labels itself uncompiled. [A750-T50-140](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c79a594c05a4a9ef0e77a7f5b539a0feac278aa20cfbd04f63d59163c8626462/P01Polynomials.lean#L56-L152) [A750-T50-140](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c79a594c05a4a9ef0e77a7f5b539a0feac278aa20cfbd04f63d59163c8626462/P01Polynomials.lean#L154-L194)

Normalizing the body first breaks that literal substitution square even in a small open example. Let p=y x, abstract x, and substitute I for the older variable y. Before substitution p is normal, so normalize-then-bracket produces S(K y)I, whose substituted result is S(K I)I. Substituting first gives I x, which normalizes to x and abstracts to I. The two resulting unapplied terms are distinct source normal forms; source confluence therefore excludes raw conversion between them. The nonnormalizing whole-subterm K-priority compiler instead yields S(K I)I along both routes. This is a newly spelled-out witness in the negative register, not recovery of its missing historical executable log. It distinguishes capture-avoiding substitution from arbitrary body conversion and does not withdraw the unchanged compiler's positive naturality theorem. [AFTER3384-SECOND25-026](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/0672cf452a452f9efd88e980ef1c77b8d750d8df54499c62c42046d32721e56b/NEGATIVE_AND_REPLACEMENT_REGISTER.md#L23-L40)

### 1.2 Types and finite derivations

Types are generated by parameters, $`\bot`$, $`\mathrm{Raw}`$, dependent products, dependent sums, identities and impredicative universal quantification:

```math
A,B ::= \alpha\mid\bot\mid\mathrm{Raw}
\mid\Pi x:A.B
\mid\Sigma x:A.B
\mid\mathrm{Id}_A(p,q)
\mid\forall\alpha.B.
```

An arrow $`A\to B`$ is a dependent product whose codomain does not depend on its argument. Contexts are finite dependent telescopes. Formation, context validity and typing are mutually defined. In particular, forming $`\mathrm{Id}_A(p,q)`$ requires derivations of both endpoints at the same formed carrier $`A`$.

Write $`\Gamma\vdash_E p:A`$ for the extensional judgment, named `HasE` in the formal source. It has twenty typing constructors. The following table states their roles; all displayed types, substitutions and contexts must satisfy the explicit formation and scope premises of the finite grammar.

| Rule | Content |
|---|---|
| Variable | Read a variable at its dependent telescope lookup type. |
| $`I`$, $`K`$, $`S`$ | The three combinators have their usual formed arrow types. |
| Finite derivation import | Import a finite derivation built from combinators, application, universal introduction/elimination and reduction, after supplying its finite list of formed type images. |
| Universal introduction | Generalize a type parameter using the correspondingly type-weakened context; the proof polynomial is unchanged. |
| Universal elimination | Instantiate at a formed type; the same erased polynomial receives the instantiated type. |
| Raw atom | Every raw-term atom has type $`\mathrm{Raw}`$. |
| Raw application | Apply two Raw polynomials at $`\mathrm{Raw}`$. |
| Dependent product introduction | From a body under $`x:A`$, construct its bracket abstraction. |
| Dependent product elimination | Apply a typed function and substitute the actual argument into its codomain. |
| Dependent sum introduction | Construct the specific combinatory pair of two appropriately typed components. |
| First projection | Read the first component at the sum's domain type. |
| Second projection | Read the second component at the fiber indexed by the actual first projection. |
| Identity introduction | From typed endpoints $`p\simeq_+q:A`$, obtain $`I:\mathrm{Id}_A(p,q)`$. |
| Proof erasure | A proof of an identity also has type $`\mathrm{Raw}`$. |
| Identity elimination | Transport along a typed identity using its actual dependent motive and proof coordinate. |
| Polynomial conversion | Replace a proof polynomial by a convertible, correctly scoped polynomial at the same formed type. |
| Product extensionality | A typed pointwise identity family yields identity of the two typed dependent functions. |
| Universal extensionality | A typed identity at an arbitrary type parameter yields identity at the universal type. |

The grouped combinator entry counts as three constructors; each other entry counts as one. The import rule does not admit arbitrary semantic truth. Its underlying finite grammar has seven constructors: $`I,K,S`$, application, universal introduction, universal elimination and reduction. All proof objects and rule applications are finite. [Complete source grammar][syntax]

We also use $`\vdash_0`$ for the original base judgment. Its relevant derivations embed in $`\vdash_E`$. It lacks the two extensionality rules and uses the original polynomial conversion relation. When a theorem below asks for an original base typing, that hypothesis is retained rather than silently replaced by semantic membership.

### 1.3 Identity elimination preserves a type dependency even when it erases computation

Fix $`x:A`$. The identity-elimination context extends the original context first by $`y:A`$ and then by $`e:\mathrm{Id}_A(x,y)`$. Let $`B(y,e)`$ be a type formed in that context. From

```math
e:\mathrm{Id}_A(x,y),
\qquad d:B(x,I),
```

with the endpoint typings and all motive instances formed, identity elimination produces

```math
J(d,y,e):B(y,e),
\qquad J(d,y,e)=K(Kd)y e.
```

Two $`K`$ contractions give $`J(d,y,e)\simeq_+d`$. The resulting *type* remains $`B(y,e)`$. Replacing this derivation by the reflexive base derivation would generally change the type back to $`B(x,I)`$. Computation can discard an argument that was essential to typing.

The telescope has two different coordinates: the varying endpoint and its identity proof. A motive may depend on either. This distinction is essential both to the Raw probe in section 3 and to scalar fusion in section 4.

Identity composition and transport of convertible endpoints are derived operations. For example, from $`r:\mathrm{Id}_A(u,v)`$ and $`s:\mathrm{Id}_A(v,w)`$, use identity elimination on $`s`$ with motive $`\mathrm{Id}_A(u,z)`$ and base proof $`r`$. If $`u'\simeq_+u`$ with both terms typed at $`A`$, identity introduction supplies $`\mathrm{Id}_A(u',u)`$, which can be composed with $`r`$. This justifies later changes between displayed beta-convertible endpoints without pretending that arbitrary type expressions themselves have an unrestricted conversion rule.

Product extensionality is equally specific. Given typed $`p,q:\Pi x:A.B(x)`$ and a typed section

```math
h:\Pi x:A.\mathrm{Id}_{B(x)}(px,qx),
```

it produces $`I:\mathrm{Id}_{\Pi x:A.B(x)}(p,q)`$. Pointwise semantic agreement alone is not its premise. Universal extensionality likewise requires an actual derivation at the fresh type parameter. These are proof rules, not semantic reflection principles.

The Raw-motive review makes a stronger boundary than a failed formation attempt. In the exact two-coordinate theta context the proof is var0 and the varying endpoint is var1, and the displayed endpoint environments are inhabited. Closed polynomial syntax is Raw-typable by structural recursion in any formed context; this does not provide an erasure or quotation rule for a bound typed variable. Consequently the review forms the exact target Id_Raw(p,q) in the inhabited assumed context [B], for the original variableExpr/redundantExpr endpoints, yet invokes the retained nonreflection theorem to exclude every HasE witness there. Formation of this fixed target and inhabitation of its context therefore do not remove the source-proof obstruction. The imported exclusion is not newly kernel-checked here. [research/t20-v6-20261012/sources/40e9fcd259f8a31a81ebb27331f09c39f6aef4fb922a28d4f3c8c3f5235de279/IndependentBoundaryChecks.lean:13–52 at ffca0abdf25079ef7639fe19776a21db60272fc4]

#### Literal binder and scope equations for extensionality

The displayed product-extensionality family uses the actual shifted application
$`p^\uparrow x=\mathrm{app}(\mathrm{pren}(\mathrm{succ},p),\mathrm{var}(0))`$.
The source's substitution operations satisfy

```math
\mathrm{inst}\bigl(\mathrm{subst}(\mathrm{pup}(\mathrm{var}\circ\mathrm{succ}),B),
                    \mathrm{var}(0)\bigr)=B,
\qquad
\mathrm{eval}(\mathrm{pren}(\mathrm{succ},p),x::\eta)
=\mathrm{eval}(p,\eta),
```

and therefore $`\mathrm{eval}(p^\uparrow x,x::\eta)=\mathrm{eval}(p,\eta)x`$.
For the first equation, compose the lifted shift with the substitution whose
head is $`\mathrm{var}(0)`$ and whose tail is the variable map. The composite is
literally the identity at both zero and every successor index. Structural
substitution composition and identity give the result. The evaluation equation
follows from polynomial renaming at the shifted environment.

If $`A`$ is type-scoped at $`n`$, $`B`$ at $`n+1`$, and both $`p,q`$ are scoped
at $`n`$, then $`p^\uparrow x,q^\uparrow x`$ are scoped at $`n+1`$. The inner
identity family is type-scoped at $`n+1`$, its product at $`n`$, and
$`\mathrm{Id}_{\Pi A.B}(p,q)`$ at $`n`$. Likewise, type scope of $`B`$ and term
scope of $`p,q`$ at $`n`$ give scope of both $`\mathrm{Id}_B(p,q)`$ and
$`\mathrm{Id}_{\forall\alpha.B}(p,q)`$ at $`n`$. These statements follow by
unfolding the respective scope clauses and the shifted-variable bound.
Type weakening maps a telescope without changing its length. These are raw
binder and scope facts; they add neither a conversion generator nor a
structural admission rule to the extended judgment. [Literal schema equations][R0002-L001]
## 2. Church numbers and the exact pair-state compiler

Define

```math
N=\forall\alpha.(\alpha\to\alpha)\to\alpha\to\alpha,
\qquad T=N\to N.
```

For a natural number $`k`$, the Church numeral $`\overline{k}`$ is the bracket abstraction $`[f][a]f^k a`$, where $`f^0a=a`$ and $`f^{k+1}a=f(f^ka)`$. Let

```math
z=\overline{0}=KI,
\qquad s=[n][f][a]f(nfa).
```

Then $`zfa\simeq a`$ and $`snfa\simeq f(nfa)`$. The source supplies original base typings of the numerals and successor at the required Church types.

Use the specific pair and projections

```math
\langle a,b\rangle=S(SI(Ka))(Kb),
\qquad \pi_1u=uK,
\qquad \pi_2u=u(KI).
```

The combinatory equations show $`\langle a,b\rangle c\simeq cab`$, hence

```math
\pi_1\langle a,b\rangle\simeq a,
\qquad \pi_2\langle a,b\rangle\simeq b.
```

Define the diagonal update, initial state and compiled function by the same bracket algorithm:

```math
\Delta=[u]\langle s(\pi_1u),s(\pi_2u)\rangle,
\qquad z_0=\langle z,z\rangle,
\qquad q=[n]\pi_2(n\Delta z_0).
```

The compiler's other endpoint is exactly $`p=I`$. These are literal source equalities: the imported compiler transport identifies $`p`$ with the compilation of $`x`$ and $`q`$ with the compilation of $`x+0`$. The theorem does not replace the latter with a simpler arithmetic implementation. Both endpoints have original base typings at $`T`$. [Exact compiler binding][transport]

Put $`s^0z=z`$ and $`s^{k+1}z=s(s^kz)`$. Induction on $`k`$ gives

```math
\Delta^kz_0\simeq\langle s^kz,s^kz\rangle,
\qquad (s^kz)fa\simeq f^ka.
```

For the state equation, the base is the definition of $`z_0`$; the induction step uses the two projection equations inside $`\Delta`$. For the scalar equation, the base uses $`z`$, and the step uses the successor equation. It follows that

```math
q\overline{k}\simeq s^kz,
\qquad \overline{k}fa\simeq(q\overline{k})fa.
```

The function-identity question is stronger than this calculation. The identity type

```math
\mathcal B=\mathrm{Id}_{N\to N}(p,q)
```

asks for a typed identity between functions on all inputs admitted by the type judgment. Arithmetic agreement on the displayed numerals is not already a proof of $`\mathcal B`$.

## 3. An inhabited generic probe

There is a real positive result for a generic Church variable, before any assumption of numeral standardness.

**Proposition 1 — the unit probe.** In the original base calculus,

```math
n:N\ \vdash_0\ I:\mathrm{Id}_{\mathrm{Raw}}(nII,I).
```

**Proof.** Form $`R=\mathrm{Id}_{\mathrm{Raw}}(I,I)`$. Identity introduction gives $`I:R`$. The ordinary identity combinator also has type $`R\to R`$. Instantiate $`n`$ at $`R`$ and apply it to these two typings of $`I`$. The resulting polynomial $`e=nII`$ has type $`R`$, hence also $`\mathrm{Raw}`$ by proof erasure.

Apply identity elimination to $`e:\mathrm{Id}_{\mathrm{Raw}}(I,I)`$. Use the motive

```math
B(y,r)=\mathrm{Id}_{\mathrm{Raw}}(r,I).
```

It is formed because its proof-coordinate variable $`r`$ has type $`\mathrm{Raw}`$ by proof erasure. The reflexive base instance is $`\mathrm{Id}_{\mathrm{Raw}}(I,I)`$, proved by $`I`$. The conclusion is $`J(I,I,e):\mathrm{Id}_{\mathrm{Raw}}(e,I)`$. Its proof polynomial converts to $`I`$ at that same type. Substituting $`e=nII`$ proves the claim. $`\square`$

**Proposition 2 — an inhabited extensional endpoint.** Let

```math
F=[n]nII=S(SI(KI))(KI),
\qquad G=[n]I=KI.
```

Both have original base typings at $`N\to\mathrm{Raw}`$, and

```math
\vdash_E I:\mathrm{Id}_{N\to\mathrm{Raw}}(F,G).
```

**Proof.** Under $`n:N`$, bracket beta gives $`Fn\simeq_+nII`$ and $`Gn\simeq_+I`$. Proposition 1 and the derived transport of convertible endpoints give a proof of $`\mathrm{Id}_{\mathrm{Raw}}(Fn,Gn)`$. Product introduction closes this family; product extensionality then gives the displayed identity. The domain is inhabited by $`\overline{0}:N`$, and the function carrier is inhabited by $`G`$. No empty-domain argument is involved. $`\square`$

These are proofs in the stated source grammars. The first already belongs to the original base calculus; the second uses its extensional extension. [Generic probe and exact witnesses][probe]

The result tests one carrier and one pair of arguments. It neither promotes Raw identity to identity at an arbitrary $`\alpha`$ nor produces $`\mathrm{Id}_{N\to N}(p,q)`$. Even different iteration counts at different carriers could satisfy a unit test, since $`I^kI=I`$ for every finite $`k`$. The proof is useful precisely because it states an inhabited positive result without claiming that this one test establishes general uniformity.

There is also an ordinary erased-lambda distinction. Expanding the combinators gives $`\lambda n.n(\lambda x.x)(\lambda x.x)`$ and $`\lambda n.\lambda x.x`$. They are distinct beta-eta normal forms, so the usual confluence theorem for untyped lambda calculus rules out beta-eta conversion between them. This observation concerns untyped conversion; it does not invalidate the typed identity just constructed. The historical probe report records this lambda analysis separately from its Lean-checked declarations. [Probe report and qualification boundary][probe-report]

<a id="t20-generic-probe-literal-witnesses"></a>

**The literal open-to-closed witnesses.** The selected probe supplies the explicit context, carrier formation, endpoint typings and scope witnesses used above. In $\Theta=\mathrm{theta}([N],\mathrm{Raw},I)$ the proof occupies index $0$ and the varying endpoint index $1$. Its motive `Id Raw (var 0) i` is formed by erasing the proof coordinate to Raw; its instances are literally $R$ and $\mathrm{Id}_{\mathrm{Raw}}(nII,I)$. The conversion $J(d,y,e)\simeq d$ is stated for **all** polynomials $d,y,e$, preserving the particular target type when used in the typing rule. [R250-235, lines 13–67][R250-235]

The closed $F$ and $G$ above have scope zero, and $C=N\to\mathrm{Raw}$ is formed in every valid telescope. Their beta-conversion equations hold for every polynomial argument $v$. In the pointwise step the literal renamed terms `leftPoint = (pren Nat.succ F) (var 0)` and `rightPoint = (pren Nat.succ G) (var 0)` equal $Fn$ and $Gn$. The left point retains type $R$ as well as Raw; the right point has Raw type. Instead of leaving the endpoint transport implicit, the source forms the motive `Id Raw (var 0) (G (var 2))` in $\Theta$. Its instances are precisely $\mathrm{Id}_{\mathrm{Raw}}(I,Gn)$ and `pointType = Id Raw leftPoint rightPoint`. The first is proved by $I$ using $G$'s beta conversion; $J$ and proof conversion give `Has [N] i pointType`. Product introduction therefore gives the **particular** closed witness `Has [] G (pi N pointType)`, since $G=[n]I$. Together with the formed function identity, formed family, endpoint typings and scope witnesses, this supplies the unchanged `piExt` rule's premises for `HasE [] i (identity C F G)`. Inhabitation is also explicit: `inputNumeral 0 : N` and $G:C$ both have original `Has` typings. [R250-235, lines 69–174][R250-235]

The file changes no inherited calculus, conversion, compiler or endpoint and explicitly does not prove the literal identity between the compilations of $x$ and $x+0$. It requests axiom listings for `raw_unit_probe`, `point_identity`, `F_has`, `G_has` and `closed_probe_identity`; reading those commands is not obtaining their output. This incorporation does not execute the source or its imported dependencies and makes no new axiom-audit or kernel-check claim. [R250-235, lines 1–7, 176–182][R250-235]

### 3.1 Three exact judgment controls

The inhabited endpoint result does not erase the distinction between a conversion premise, the original typing judgment and its extensional extension. Three short controls isolate those boundaries. In the first, the requested type is `PolyConvPlus p q`, while the supplied term is `PolyConvPlus.refl p`, whose reflexive endpoints are `p` and `p`. The expected type mismatch concerns that supplied proof term; it is not a nonderivability theorem for `PolyConvPlus p q`. [Reflexivity control](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0b5e02f6d3fe4c131085bd28a33dd0ffb2fb6eccfae2698318751fc285777f5d/ReflexivityCannotReplacePremise.lean)

The second control requests `Has [] (jPoly (.atom .i) q (.atom .i)) (.identity Q Fp Fq)` and supplies `inhabited_endpoint_identity`. The latter is an extended identity witness, not an ordinary `Has` proof. The control therefore does not license casting a theorem of the extensional judgment into the original judgment. It also does not establish that every possible ordinary derivation of the target is absent. [Judgment-cast control](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/248b5ba9b09a97396153d47c9c373720afac702cc787e69ba98e88b5b6161c30/WrongJudgmentCast.lean)

The third retains `HasE` and the same displayed proof polynomial but requests `(.identity Q Fp Fp)` instead of the exact `(.identity Q Fp Fq)` endpoint statement furnished by `inhabited_endpoint_identity`. Its expected rejection is a mismatch of that exact theorem statement, not noninhabitation of the reflexive identity: the source expressly records that the reflexive identity is derivable. These controls import the existing endpoint module without adding a derivation rule. Their expected elaboration failures are source-specified tests, not freshly observed compiler results, and none is substituted for the independent semantic separation arguments elsewhere in this work. [Exact-endpoint control](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/4105a1e224403f5dc9fecada98c0e902cd391cb402ef4781936ce2e03a6bfd88/WrongEndpointReadback.lean)

### A separate transport into an inhabited function carrier

There is a second, exact positive endpoint construction, distinct from the unit probe and from the compiled x/x+0 question. Put U=All α.α and E=U→Raw. The closed constants p=K I and q=K K are ordinarily typed at E. In context [U], instantiate its U-variable at the formed identity between p applied to that variable and q applied to it. This supplies the pointwise identity used by the extensional rule, and hence HasE(I : Id_E(p,q)). This step uses the extensional calculus, not original conversion of p and q. [S250-L482]

One can carry that identity to the inhabited carrier Q=N→N with the **literal** term H=abstract(abstract(fst(var0 I (pair(0,var1)))): in context [N,E], instantiate the Church variable at the dependent-pair type Σ N.E, start at (0,var1), and iterate the identity. Formation, ordinary typing and closedness are supplied for H, Fp=H p and Fq=H q. In the J telescope, proof remains coordinate0 and endpoint coordinate1. The motive Id_Q(Fp,H var1) substitutes to Id_Q(Fp,Fp) at the base and Id_Q(Fp,Fq) at the target. The retained J rule gives the exact HasE witness J(I,q,I) at the latter target. Q itself is ordinarily inhabited by I. This earns a positive result at an inhabited function carrier without asserting the literal compiler-pair identity. [S250-L333]

The independent readback also derives **that same J-shaped witness at the reflexive target** Id_Q(Fp,Fp), using its conversion to I. Thus rejection of an attempted wrong-endpoint cast is a mismatch of the supplied theorem statement, not a proof that the reflexive target is empty. Literal compiler readback separately identifies the variable compiler with I and the redundant-expression compiler with its retained pair-state body; neither is substituted for Fp or Fq. These are inspected source derivations and contracts, not newly executed kernel or axiom-audit results. [S250-L474] [S250-L482]

[S250-L333]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/57a4559c45f76bbb6b2a55b0ddc208350bb866bb7fe1be0f80fd4df8ffeef61f/InhabitedEndpointControl.lean
[S250-L474]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/7ebd4056c1aece159fd00270eb1f8de5239276943659f863eda71dd0ac20e90e/ReviewerReadback.lean
[S250-L482]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/7fe317d5fbc4657ecd7f793808872941a8bfdf5b3a281f87a2f11b6ea70ac7a9/UArrowAndCompilerControls.lean

## 4. A fixed witness for the exact scalar-fusion obligation

For a closed polynomial $`k`$ with an original base derivation $`\vdash_0 k:T`$, define

```math
\mathcal B(k)=\mathrm{Id}_T(I,k),
```

```math
W(k)=\Pi n:N.\forall\alpha.
\Pi f:(\alpha\to\alpha).\Pi a:\alpha.
\mathrm{Id}_{\alpha}(nfa,(kn)fa).
```

The universal quantifier over $`\alpha`$ is erased. There are exactly three term binders, so the constant proof section is the literal polynomial

```math
c_3=[n][f][a]I=K(K(KI)).
```

**Theorem 3 — four equivalent obligations.** Under the stated base typing of $`k`$, the following propositions are equivalent:

1. Some closed polynomial proves $`\mathcal B(k)`$ in $`E`$.
2. $`\vdash_E I:\mathcal B(k)`$.
3. Some closed polynomial proves $`W(k)`$ in $`E`$.
4. $`\vdash_E c_3:W(k)`$.

**Proof, identity to the fixed scalar witness.** First construct $`c_3:W(I)`$ in the original base calculus. At the scalar leaf, $`nfa\simeq_+(In)fa`$, and both endpoints have type $`\alpha`$, so identity introduction supplies $`I`$. Introduce the three term binders and the type parameter.

Now suppose $`e:\mathcal B(k)`$. Eliminate that identity with motive $`M(y,e')=W(y)`$. It does not depend on the proof coordinate. In the literal indexed syntax, the endpoint occupies coordinate 1 before the scalar binders and coordinate 4 under the three term binders; the proof coordinate is not substituted for it. The reflexive instance is exactly $`W(I)`$, and the target is exactly $`W(k)`$. Identity elimination gives $`J(c_3,k,e):W(k)`$. Its two $`K`$ contractions give $`c_3`$ at the unchanged target type. [Forward construction][fusion-forward]

**Proof, arbitrary scalar witness to identity.** Work first with a local variable $`w:W(k)`$. For arbitrary $`n:N`$, fresh $`\alpha`$, $`f:\alpha\to\alpha`$ and $`a:\alpha`$, eliminate $`w`$ to obtain

```math
wnfa:\mathrm{Id}_{\alpha}(nfa,(kn)fa).
```

Close over $`a`$ and apply product extensionality to obtain identity of $`nf`$ and $`(kn)f`$ at $`\alpha\to\alpha`$. Close over $`f`$ and apply product extensionality again. Universal extensionality then gives

```math
n:N,\ w:W(k)\ \vdash_E\ I:\mathrm{Id}_N(n,kn).
```

Transport the left endpoint from $`n`$ to the literal $`In`$, using identity introduction for $`In\simeq_+n`$ and identity elimination. Close over $`n`$ and apply product extensionality to obtain $`I:\mathcal B(k)`$ under $`w:W(k)`$.

Crucially, close over $`w`$ *before* using a supplied closed witness $`h:W(k)`$. This gives $`[w]I:\Pi w:W(k).\mathcal B(k)`$. Applying it to $`h`$ yields the desired type, and $`([w]I)h\simeq_+I`$. This proof does not presume a general weakening theorem for arbitrary supplied $`E`$ derivations. The two constructions, together with the obvious existential introductions, establish all four equivalences. $`\square`$ [Reverse construction][fusion-reverse]

Because the compiler gives the literal equality $`p=I`$ and the required original typing of $`q`$, Theorem 3 applies to $`\mathcal B=\mathcal B(q)`$ without changing either endpoint. [Literal specialization][fusion-literal]


<a id="second-cohort-scalar-fusion-source-guards"></a>

The exact reverse implementation supplies every domain/codomain formation, endpoint typing, motive formation and scope premise to its unchanged extensionality rules. It first derives the scalar leaf from the **local** variable w:W(k), then uses actual identity elimination to move the left endpoint n to In. Closing over n gives identity under w; closing over w precedes application of the supplied closed extended witness. This is the source-level reason the proof above does not presume arbitrary HasE weakening. Its `generic_four_way_iff` states equivalence of four propositions, not an inhabitant of any one. The source proof and its derived theorem map preserve the original premise Has [] k T. [S250F405]

Three compact controls expose different invalid substitutions. `RejectSemanticReflection` supplies semantic endpoint validity where `canonical_identity` requires an actual HasE derivation; the mismatch does not invalidate semantic soundness. `RejectUnconditionalIdentity` supplies `literal_reverse` without the required scalar witness. `BeforeImplementation` imports the declared observer/syntax interface and then invokes a later named Raw probe; that import-surface attempt does not itself implement or prove the probe. These are exact negative/elaboration targets. No compiler run or universal nonderivability result is inferred merely from their presence. [S250F326] [S250F401] [S250F373]

[S250F326]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/568831c8e9f6226328560c0e2d1d6803dbcab5a79341cc074ba91c1cb73b268e/RejectSemanticReflection.lean
[S250F373]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/61a7fbcb6076d71bf5d2c4fd02128cc76103acab57e53ba1af59dc0a1dd2a3ee/BeforeImplementation.lean
[S250F401]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/680346cc7b3fcaa3ca96b5818de33f673a1ae704d36c3da72b7b0d45781fe53d/RejectUnconditionalIdentity.lean
[S250F405]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6a03e72fe6e087c98b97d0f881f6f1dc7960c2a46b89f7f1351394ff3b410b65/ScalarFusionReverse.lean

### 4.1 What fixed proof syntax does and does not decide

There is also a general proof-polynomial result: if $`\vdash_E r:\mathrm{Id}_A(u,v)`$ is already supplied and closed, then

```math
\vdash_E I:\mathrm{Id}_A(u,v).
```

One proof uses soundness in an interpretation where identity evidence is represented by the conversion class of $`I`$. It obtains conversion of the *supplied proof polynomial* to $`I`$; closed conversion reflection and the source conversion rule then preserve its original type. This does not infer a source identity merely from semantic equality of $`u`$ and $`v`$. Sections 5–6 give an interpretation and reification argument sufficient for this proof. [Closed proof canonicalization][canonical]

The fixed polynomial $`c_3`$ is not a finite bound on the derivations that could assign it a type. The forward proof above can use an arbitrary identity derivation inside $`J`$ and erase its entire proof argument. Inverting the outer $`K`$ applications of $`c_3`$ as though its last rules must have been product introductions is therefore invalid. Removing the identity-elimination step leaves a derivation of $`W(I)`$, not $`W(k)`$.

A normal proof polynomial can conceal complicated type annotations and an essential dependent transport. Neither a short normal form nor finitely many failed searches bounds those annotations. [Proof-theoretic obstruction][failed-routes]

<a id="t20-scalar-contract-and-rejection-boundaries"></a>

**The literal statement and judgment boundary.** The statement and motive contracts independently spell out the same literal endpoint bindings, scalar type, threefold abstraction, coordinate-4 motive, local judgments and four equivalent obligations already displayed in §§2 and 4. Those statements are retained at that scope, without replacing either compiled endpoint or asserting that an equivalent obligation is inhabited. [R250-123, lines 7–23][R250-123] [R250-040, lines 5–18][R250-040]

The general canonicalization contract also retains two prerequisites for arbitrary telescopes: from `HasE Γ r A` one obtains both `Scoped Γ.length r` and `FormE Γ A`. For any closed identity at **any** carrier and endpoints, not just the compiler pair, the closed canonicalization statement is equivalently

```math
(\exists r,\ \vdash_E r:\mathrm{Id}_A(p,q))
\quad\Longleftrightarrow\quad
\vdash_E I:\mathrm{Id}_A(p,q).
```

The nontrivial implication consumes the supplied derivation; the reverse chooses $r=I$. This is a proof-polynomial result within $E$, not an implication from semantic equality to syntactic derivability. [R250-046, lines 3–12][R250-046]

Two deliberately restricted source attempts guard this distinction. `CanonicalizationRed.lean` imports only `ExtensionalRepairSyntax` and then invokes `ClosedProofCanonicalisation.canonical_identity` at the same general closed identity statement. Its companion positive contract instead imports `ClosedProofCanonicalisation`. `RejectCurrentLaundering.lean` attempts to use `literal_reverse` to turn `HasE [] c3 (W q)` into the **original** judgment `Has [] i literalB`, whereas the positive direction contract concludes `HasE`, not `Has`. These exact import-surface and judgment-boundary attempts are negative-control targets. The selected bodies contain no rejection logs; no compilation was performed here. A failed import or elaboration, even if separately observed, would not by itself be a mathematical counterexample or a proof that every possible original-calculus derivation is absent. The independent separation arguments elsewhere in this chapter retain their own evidence and scope. [R250-089, lines 1–5][R250-089] [R250-164, lines 1–4][R250-164]

The retained `ScalarFusionCore` is the same exact source already linked as [fusion-forward]. It forms W(k), proves the literal three-abstraction base c3, and places the endpoint at var4 beneath the three term binders. Its `forward_fixed` consumes a supplied HasE identity from i to k and transports that premise to c3 at W(k). The header leaves the literal endpoint open; this one-way reduction is not an independent proof of that missing identity. The `RejectNonliteralWitness` control asks the literal forward theorem to return a doubly abstracted witness instead. Its purpose is exact witness preservation, not an alternative positive fusion derivation. [R750A-563] [R750A-542]

`StatementContract` records a different, already explained probe: the raw-unit identity in context [N], the literal F/G functions at N→Raw, their **extended** HasE closed identity, and inhabited domain and carrier. It retains current endpoint typing separately from extended identity. Neither its repeated interface applications nor the scalar conditional erase that judgment distinction. [R750A-567]

[R750A-542]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/91c2125bd2b75af9b46dc56c47fe6385726cdf7af3d89f943ef4bb696d483dc6/RejectNonliteralWitness.lean
[R750A-563]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/975e2220158cf6b285cc994e36c408389a908c77e0f63bfa028c8cb416319618/ScalarFusionCore.lean
[R750A-567]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/9889aaea30cd558de1535a6f066435d2d3536c724c72b1239cf4db2c171da9ba/StatementContract.lean

## 5. Full-PER semantics and uniform iteration

### 5.1 Partial equivalence relations

A partial equivalence relation, or PER, is a symmetric and transitive binary relation. Its support consists of elements related to themselves. Reflexivity is required only on that support. A PER $`R`$ on an applicative carrier is *conversion-saturated* if replacing either endpoint by a convertible term preserves relatedness.

For saturated PERs $`R,S`$, define the arrow relation

```math
(R\Rightarrow S)(f,g)
\quad\Longleftrightarrow\quad
\forall a,b\,\bigl(R(a,b)\Rightarrow S(fa,gb)\bigr).
```

It compares related arguments, not merely the same argument. Symmetry and saturation follow directly from those of $`R,S`$. For transitivity, if $`f`$ is related to $`g`$, $`g`$ to $`h`$, and $`R(a,b)`$, then $`R(b,b)`$; combine $`S(fa,gb)`$ with $`S(gb,hb)`$. Thus the arrow relation is again a saturated PER.

Take the carrier $`D`$ of all finite *open* SKI terms, also containing the inert constants and countably many inert variable generators. Conversion is the ordinary combinatory congruence. Interpret

```math
\mathcal N(n,m)
\quad\Longleftrightarrow\quad
\forall R\in\mathcal P\,
((R\Rightarrow R)\Rightarrow(R\Rightarrow R))(n,m),
```

where $`\mathcal P`$ is the set of **all** conversion-saturated PERs on $`D`$. Universal quantification is intersection over this fixed universe. This is the standard PER method of interpreting erased polymorphism. The role of the chosen carrier and of the available PERs must remain explicit. Hyland, Robinson and Rosolini's analysis of algebraic types provides the relevant antecedent; its open-term argument is attributed there to Moggi. Reynolds's abstraction theorem supplies the broader relational context. Neither is imported as a blanket soundness theorem for the present dependent calculus. [Primary literature][hrr] [Reynolds][reynolds]

### 5.2 One fresh orbit forces a uniform count

**Theorem 4 — standardness in the full open-term interpretation.** For any finite open term $`n`$,

```math
\mathcal N(n,n)
\quad\Longleftrightarrow\quad
\exists k\in\mathbb N\ \forall f,a\in D,
\quad nfa\simeq f^ka.
```

The natural number $`k`$ is independent of the chosen carrier relation and of $`f,a`$.

**Proof, forward direction.** Choose two variable generators $`u,v`$ absent from $`n`$. On $`D`$, define the orbit PER

```math
O_{u,v}(x,y)
\quad\Longleftrightarrow\quad
x\simeq y\ \text{ and }\
\exists k\in\mathbb N\, x\simeq u^kv.
```

It is symmetric: reverse $`x\simeq y`$ and use the same orbit witness. It is transitive by composing conversions and retaining the first witness. It is saturated by composing with the conversions of the endpoints. The definition does not assume that different iteration counts are distinct.

The seed $`v`$ lies in its support, and $`u`$ is an endomorphism of this PER: applying $`u`$ carries an orbit witness $`k`$ to $`k+1`$ and preserves conversion. Instantiate $`\mathcal N(n,n)`$ at this one relation, endomorphism $`u`$ and seed $`v`$. It follows that

```math
nuv\simeq u^kv
```

for some $`k`$. Raw conversion is preserved by substitution. Substitute arbitrary $`f,a`$ for the fresh generators $`u,v`$. The substitution leaves $`n`$ unchanged, because neither generator occurs in it. The resulting equation is $`nfa\simeq f^ka`$, with the same $`k`$ for every $`f,a`$.

**Reverse direction.** Suppose a uniform $`k`$ is given. For any saturated PER $`R`$, related endomorphisms $`f,g`$, and $`R`$-related seeds $`a,b`$, induction on $`k`$ gives $`R(f^ka,g^kb)`$. Saturation along the two supplied conversions yields $`R(nfa,ngb)`$. This is $`\mathcal N(n,n)`$. $`\square`$ [Standardness proof][standardness] [Converse and arrow interface][per-interface]

This is an explicit semantic proof. It assumes neither a general parametricity axiom nor strong normalization of every typed expression. The fresh open generators and the availability of the orbit PER do the work. A different universe that excludes the needed relation does not automatically satisfy this theorem.

Uniform iteration also yields a supported-square transport law. For saturated PERs A and B, endomorphisms f and g, an arrow h:A→B and supported a, assume B(h(f x),g(h x)) only for supported x in A. Induction first gives B(h(f^k a),g^k(h a)); a uniform count and saturation then give B(h(n f a),n g(h a)). For related Church inputs n,m, related arrows f,f′, g,g′, h,h′ and related seeds a,a′, the left square alone suffices for B(h(n f a),m g′(h′ a′)): self-support follows from PER symmetry and transitivity, and Church relatedness supplies the second leg. No equality of separately extracted counts or heterogeneous graph-admission axiom is needed for this full-PER carrier. This is a semantic, dependency-relative result, not a source HasE derivation. [NEXT-T8-084](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2d1c5df800d77933c6d8b1564209e27606fb209da0720f96f68e8e43b420cc0e/GenericFoldTransport.lean#L7-L58)

### 5.3 The compiler is valid in this interpretation

For $`\mathcal N(n,n)`$, choose its uniform count $`k`$ by Theorem 4. The state calculation of section 2 gives

```math
qn\simeq\pi_2(\Delta^kz_0)\simeq s^kz,
```

and therefore

```math
nfa\simeq(qn)fa
```

for all $`f,a`$. This is *scalar fusion*: interpretation by a scalar iterator agrees with interpretation through the pair-state representation followed by projection.

To prove full arrow equality, let $`\mathcal N(n,m)`$. Then $`m`$ is in the support of $`\mathcal N`$. For any $`R`$, related $`f,g`$ and related $`a,b`$, the given relation gives $`R(nfa,mgb)`$. Scalar fusion for $`m`$ and saturation replace the second endpoint by $`(qm)gb`$; the $`I`$ equation replaces the first by $`(In)fa`$. Thus

```math
(\mathcal N\Rightarrow\mathcal N)(I,q).
```

This is equality of the actual compiler endpoints, including heterogeneous related inputs. It is not just equality on a list of identical test numerals.

The two source transports have different reflection guarantees. Into open SKI terms, erasing every fresh generator to the original zero is a retraction of the raw-term embedding and preserves conversion. Hence conversion of embedded original terms is equivalent to their original conversion, even though the compiler endpoints are related at the Church arrow. The Henkin transport instead folds open terms into the carrier of §8 under arbitrary valuations, preserves open conversion, and derives the original abstraction beta law there. Both bodies preserve the original bridge-extended polynomial conversion, with atom packing interpreted by reflexivity; the Henkin body also verifies the pair projections. It does not supply the open-carrier retraction or a converse conversion theorem for its larger target. These bridge results alone do not prove HasE soundness. [NEXT-T8-220](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/448e9f950a1c51a9267ca04671fe6ade3377a485692621bd8252925ae02fbdbc/ImportedCompilerTransport.lean#L11-L141) [NEXT-T8-220](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/448e9f950a1c51a9267ca04671fe6ade3377a485692621bd8252925ae02fbdbc/ImportedCompilerTransport.lean#L177-L193) [NEXT-T8-188](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3e3e4bcbea2c19c58df20cb7f83c7e5e9a41e7a4c9dcfab6085e09fc2025987a/SourceTransport.lean#L13-L117)

A separate literal Raw context makes the obstruction more explicit. Set tail=K(K(K one)), probe=K(K(pair zero tail)) and C(t)=t probe I I K. The source transports reductions of C(originalP) and C(originalQ) to the distinct inert constants zero and one back to source conversion. Any relation saturated under conversion, compatible with application and reflexive on I,K,S,zero,one therefore relates zero to one if it identifies those endpoints. This requires neither a full PER model nor reflexivity of every carrier element. The probe is separately shown not to be Church and not to have closed Joint typing at N, so the test does not contradict equality at the Church arrow. Reflection, normalization and typing boundaries remain imported dependencies, and the requested axiom listings were not executed. [AF750-Q4-167](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cc322a811064c1e53e0b53a86a9ac6836edcac7c8f57b0121e3eee31fbe896e6/SourceRawSeparator.lean#L13-L65) [AF750-Q4-167](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cc322a811064c1e53e0b53a86a9ac6836edcac7c8f57b0121e3eee31fbe896e6/SourceRawSeparator.lean#L67-L118)

### 5.4 Extending the interpretation to the whole source calculus

The above reduct becomes a sound interpretation of all twenty source rules under explicit semantic admissibility conditions. A type valuation $`\rho`$ assigns a binary relation on $`D`$ to each type parameter. It is **admissible** when every $`\rho(\alpha)`$ is a conversion-saturated PER, hence belongs to $`\mathcal P`$. A term environment $`\eta`$ assigns an element of $`D`$ to each term-variable coordinate. The recursive interpretation can be defined even for arbitrary relation valuations; the soundness conclusions below apply only to admissible valuations and the specified context environments. Interpret types by relations $`\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\eta}`$:

```math
\mathopen{\lbrack\!\lbrack}\alpha\mathclose{\rbrack\!\rbrack}_{\rho,\eta}=\rho(\alpha),
\qquad\mathopen{\lbrack\!\lbrack}\bot\mathclose{\rbrack\!\rbrack}_{\rho,\eta}=\varnothing,
\qquad\mathopen{\lbrack\!\lbrack}\mathrm{Raw}\mathclose{\rbrack\!\rbrack}_{\rho,\eta}=\simeq.
```

For a dependent family with domain relation $`A`$ and fibers $`B(a)`$, use

```math
\Pi(A,B)(f,g)
\quad\Longleftrightarrow\quad
\forall a,b\,[A(a,b)\Rightarrow B(a)(fa,gb)],
```

```math
\Sigma(A,B)(z,w)
\quad\Longleftrightarrow\quad
A(\pi_1z,\pi_1w)
\ \text{ and }\
B(\pi_1z)(\pi_2z,\pi_2w).
```

The fibers satisfy $`A(a,b)\Rightarrow B(a)=B(b)`$. This is proved for formed source families by the simultaneous soundness induction; it is not added as a new source-rule premise. Interpret identity evidence by

```math
\mathopen{\lbrack\!\lbrack}\mathrm{Id}_A(p,q)\mathclose{\rbrack\!\rbrack}_{\rho,\eta}(r,s)
\quad\Longleftrightarrow\quad
\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\eta}
  (\mathopen{\lbrack\!\lbrack} p\mathclose{\rbrack\!\rbrack}_\eta,\mathopen{\lbrack\!\lbrack} q\mathclose{\rbrack\!\rbrack}_\eta)
\ \text{ and }\ r\simeq I\ \text{ and }\ s\simeq I.
```

Interpret $`\forall\alpha.B`$ by intersection of $`\mathopen{\lbrack\!\lbrack} B\mathclose{\rbrack\!\rbrack}`$ over every PER assigned to $`\alpha`$. Terms are interpreted compositionally, independently of their types or derivations. In particular, type instantiation changes a relation, not the erased term.

We must also specify which environments satisfy a context. Fix a default environment $`\eta_*`$, the constant inert-zero environment in the formal source. Write $`\mathrm{Supp}^{\rho}_{\Gamma}(\eta)`$ for context support and $`\mathrm{Rel}^{\rho}_{\Gamma}(\eta,\xi)`$ for context relatedness. Their empty-context clauses are

```math
\mathrm{Supp}^{\rho}_{[]}(\eta)\ \Longleftrightarrow\ \eta=\eta_*,
\qquad
\mathrm{Rel}^{\rho}_{[]}(\eta,\xi)\ \Longleftrightarrow\
\eta=\eta_*\ \text{ and }\ \xi=\eta_*.
```

For a telescope extended by a type $`A`$ over its tail $`\Gamma`$, use the recursive clauses

```math
\mathrm{Supp}^{\rho}_{A::\Gamma}(a::\eta)
\ \Longleftrightarrow\
\mathrm{Supp}^{\rho}_{\Gamma}(\eta)
\ \text{ and }\ \mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\eta}(a,a),
```

```math
\mathrm{Rel}^{\rho}_{A::\Gamma}(a::\eta,b::\xi)
\ \Longleftrightarrow\
\mathrm{Rel}^{\rho}_{\Gamma}(\eta,\xi)
\ \text{ and }\ \mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\eta}(a,b).
```

Here $`a::\eta`$ adds the new head value and shifts the existing coordinates. The head type is interpreted at the left tail environment, as in the actual dependent telescope relation. No arbitrary assignment of raw values is presumed to satisfy a context.

**Theorem 5 — source soundness.** Let $`\rho`$ be admissible. For each formed source context $`\Gamma`$, the relation $`\mathrm{Rel}^{\rho}_{\Gamma}`$ is a PER whose support is exactly $`\mathrm{Supp}^{\rho}_{\Gamma}`$; in particular, related environments are both supported. If $`A`$ is formed over $`\Gamma`$ and $`\mathrm{Supp}^{\rho}_{\Gamma}(\eta)`$, then $`\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\eta}`$ is a saturated PER. If instead we have context-related $`\eta,\xi`$, their interpretations of that formed type are equal: $`\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\eta}=\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\xi}`$. Finally, if $`\Gamma\vdash_E p:A`$ and $`\mathrm{Rel}^{\rho}_{\Gamma}(\eta,\xi)`$, then

```math
\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}_{\rho,\eta}
  (\mathopen{\lbrack\!\lbrack} p\mathclose{\rbrack\!\rbrack}_\eta,\mathopen{\lbrack\!\lbrack} p\mathclose{\rbrack\!\rbrack}_\xi).
```

**Proof.** Using the stated telescope recursion, prove context PER laws and the equivalence of support with self-relatedness, type PER laws and coherence at the specified environments, and term relatedness simultaneously over the actual finite formation and typing rules. The empty telescope is supported by its fixed default environment. These are semantic premises and induction conclusions, not new formation or typing rules.

For dependent products, symmetry uses $`B(a)=B(b)`$ to reverse related arguments; transitivity inserts a middle value at a supported argument. Dependent sums use this same fiber equality to compose the second projections at the correct index. Saturation is application congruence plus fiber transport. Identities are either empty or the conversion class of $`I`$; coherence of their endpoint condition follows by composing the related interpretations of the two typed endpoints. Intersections preserve the PER laws and coherence.

Variables follow telescope lookup. The $`I,K,S`$ cases use their equations and saturation. Product introduction uses bracket beta at arbitrary related arguments; elimination uses the dependent substitution identity. Pair introduction uses the two projection equations and fiber transport; the projection cases read the two conjuncts. Universal introduction quantifies over every PER; elimination selects the PER supplied by the formation induction for the actual instantiation type. Identity introduction uses conversion soundness. Raw atoms are self-related, Raw application uses congruence, and proof erasure uses the two proof terms' conversions to $`I`$.

For identity elimination, $`e:\mathrm{Id}_A(x,y)`$ makes the two extended environments $`(x,I)`$ and $`(y,e)`$ related: their endpoint coordinates are $`A`$-related, and the proof coordinates both convert to $`I`$. Motive coherence transports the base relation from $`B(x,I)`$ to $`B(y,e)`$. The equation $`J(d,y,e)\simeq d`$ then supplies the conclusion by saturation. This checks the proof coordinate as well as the endpoint coordinate.

For product extensionality, the typed pointwise section gives $`B(a)(pa,qa)`$ at every supported $`a`$. The typing of $`q`$ supplies $`B(a)(qa,qb)`$ whenever $`A(a,b)`$. Transitivity gives $`B(a)(pa,qb)`$, the required heterogeneous arrow relation. Universal extensionality takes the endpoint component of its identity premise at each PER. Polynomial conversion uses conversion soundness at the unchanged type.

Finally, the finite-import rule is not left opaque. Induct on its seven constructors using the same PER laws, intersection and substitution. Interpret the supplied finite type-image list by its formed PERs and fill unused positions by the empty PER. This validates impredicative elimination inside the imported finite derivation as well as the outer rule.

Term substitution, type substitution and their mixed form commute with interpretation by structural induction. Under a type binder the fixed quantifier universe remains the same. These identities justify every substituted target above. The simultaneous induction therefore covers every constructor; none assumes the conclusion of its own soundness case. $`\square`$ [Full interpretation and complete source induction][full-per]

As a consequence, $`I`$ semantically inhabits $`\mathcal B`$, and $`c_3`$ semantically inhabits $`W(q)`$. At each scalar leaf its proof applications convert to $`I`$, and the endpoint relation follows from scalar fusion. These are semantic inhabitants, not source derivations. [Exact semantic endpoint application][application]

## 6. Closed source terms: canonicity and a genuine decision boundary

The full interpretation gives a positive theorem about actual source terms, stronger than agreement only for literal numerals.

### 6.1 Recovering conversion at generic variables

Reify an open semantic term by replacing each variable generator with the corresponding polynomial variable, each primitive constant with its atom, and each application with polynomial application. Induction on a semantic conversion gives polynomial conversion of the reifications. For an original raw atom that contains an application, repeated use of the packing equation yields the required reification. Consequently,

```math
\mathopen{\lbrack\!\lbrack} u\mathclose{\rbrack\!\rbrack}_{\mathrm{var}}
\simeq\mathopen{\lbrack\!\lbrack} v\mathclose{\rbrack\!\rbrack}_{\mathrm{var}}
\quad\Longrightarrow\quad u\simeq_+v.
```

This reflects **raw conversion at the generic-variable interpretation**. It does not reflect arbitrary typed semantic equality.

If $`\vdash_E n:N`$ is supplied, its polynomial is closed, so its interpretation does not depend on the term environment. Theorem 5 makes it a member of the full Church interpretation. Theorem 4 and reification therefore give a finite $`k`$ with

```math
nfa\simeq_+f^ka
```

as an open polynomial equation in generic variables $`f,a`$. The same argument and scalar fusion give

```math
nfa\simeq_+(qn)fa.
```

The original $`n`$ is retained throughout; it is not replaced in the premise by a numeral or a normal form. [Generic conversion reflection and closed instances][closed-instances]

### 6.2 Typing and identity of the closed instances

For each fixed closed derivation $`\vdash_E n:N`$, the scalar identity has a finite source proof. One can first type $`f^ka:\alpha`$ by induction on $`k`$ under $`f:\alpha\to\alpha,a:\alpha`$, then use the previous conversions to type both literal scalar endpoints. Identity introduction and the two term introductions yield

```math
\vdash_E c_2:
\forall\alpha.\Pi f:(\alpha\to\alpha).\Pi a:\alpha.
\mathrm{Id}_{\alpha}(nfa,(qn)fa),
\qquad c_2=K(KI).
```

This is exactly the body of $`W(q)`$ after substitution of the particular closed $`n`$. Since $`c_3n\simeq_+c_2`$, the original fixed witness applied to that $`n`$ has the same literal instance type.

For the stronger closed canonicity statement, the source also proves structural renaming for the entire extensional grammar. If a map of telescope variables preserves scope and dependent lookup, it transports formation and typing, including the two extensionality rules. The proof is simultaneous induction. Product and sum cases lift the variable map under one binder; identity elimination lifts it under both endpoint and proof coordinates; universal rules type-weaken the context; finite type images are mapped entry by entry. The extensionality cases retain their explicit formation and scope guards. Bracket abstraction commutes with these lifted renamings, and all eight conversion generators are stable under polynomial substitution. Taking the empty source telescope and the identity variable map therefore weakens any closed derivation into any formed telescope without changing its polynomial or its type. [Structural renaming][rename] [Closed weakening][weakening]

**Theorem 6 — closed Church identity.** Suppose actual closed typings $`\vdash_E u:N`$ and $`\vdash_E v:N`$ are supplied. Let $`j,k`$ be their generic-open iteration counts. Then

```math
\bigl(\exists r\;\vdash_E r:\mathrm{Id}_N(u,v)\bigr)
\quad\Longleftrightarrow\quad
\bigl(\vdash_E I:\mathrm{Id}_N(u,v)\bigr)
\quad\Longleftrightarrow\quad j=k.
```

In particular every supplied closed $`n:N`$ is source-identical at $`N`$ to a Church numeral.

**Proof, equal counts.** Weakening provides typings of the unchanged closed endpoints under the fresh scalar variables. Their observations $`ufa`$ and $`vfa`$ convert to the same $`f^ja`$. Identity introduction proves the scalar identity. Product extensionality first closes $`a`$, then $`f`$; universal extensionality closes $`\alpha`$. This yields $`I:\mathrm{Id}_N(u,v)`$. Applying the same construction to $`n`$ and $`\overline{k}`$ proves canonicity.

**Proof, any identity implies equal counts.** Soundness puts $`u`$ and $`v`$ in relation $`\mathcal N`$. Use a fresh orbit PER $`O_{f,a}`$. It relates their observations, so $`ufa\simeq vfa`$. Their respective count equations give $`f^ja\simeq f^ka`$. These are redex-free open terms with distinct free head and seed variables. Confluence of SKI reduction makes convertible normal forms identical, and induction on their application trees gives $`j=k`$. Thus an arbitrary, possibly noncanonical proof witness cannot identify distinct counts. $`\square`$ [Closed canonicity and identity theorem][closed-identity]

### 6.3 Extracting the count without assuming strong normalization

There is an effective procedure on this **promised input domain**: the two original polynomials and their actual closed typing derivations are supplied. Compute the generic observation $`nfa`$, repeatedly take its complete parallel development, and inspect whether the result has the literal form $`f^ka`$.

The development operation recursively develops subterms and contracts any $`I,K,S`$ redex already present at the current root. It does not repeatedly normalize a newly exposed redex in the same step. For parallel reduction $`t\Rightarrow u`$, the triangle property gives $`u\Rightarrow\mathrm{dev}(t)`$. A second use gives monotonicity $`\mathrm{dev}(t)\Rightarrow\mathrm{dev}(u)`$.

If $`z`$ has no redex, every parallel reduct of $`z`$ equals $`z`$. Monotonicity and the triangle property show that reaching $`z`$ by repeated development is invariant in both directions along a parallel step, and hence along a conversion chain. Therefore every term convertible to a redex-free $`z`$ reaches it after finitely many developments. Apply this to the conversion $`nfa\simeq f^ka`$ proved above. Structural readback recognizes the iteration tree and returns $`k`$. Its count is unique because distinct iteration normal forms are not convertible.

Each development and readback is computable. Search over the finite development count is unbounded but terminates on the supplied typed inputs. The source implementation uses natural-number search with a proved termination witness; erased typing proofs are not runtime semantic oracles. Comparing the two extracted natural numbers decides the identity proposition in Theorem 6. [Complete development and extraction][developments] [Typed identity decision][decision]

The finite scalar-certificate controls keep trace validation separate from an asserted answer. Their four written checks reject a left address into a variable leaf, an application of two variables offered as a root redex, a genuine I-step paired with the forged endpoint var17, and that same step paired with a forged count-one generic iteration. Thus an address, a step, its endpoint and the literal iteration target are separate obligations. These concrete rejection declarations use the imported stepAt and replayTo interfaces; they do not give a complete JSON parser refinement, validate arbitrary submitted traces or provide fresh axiom-readback or execution results. [SUB250-C20-025](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/52f0ae30d75225049b29280f5a2f3e05d45b6e8e3994d1ae6a54d1a26d009998/NegativeCertificateControls.lean#L6-L19)

Positive replay also does not certify the promised closed input domain. The open-certificate control explicitly takes n=K(K I)(var42), supplies separate address lists for its literal left and right scalar observations, and applies the imported replay interfaces to convert each observation to iterationPoly(0). Transitivity then gives their conversion. The right replay first expands the original Q, preserving that literal endpoint rather than substituting an unspecified equivalent program. This body supplies no closed HasE typing of n:N; an erased free-variable argument can coexist with a successful scalar conversion certificate. The conversion declarations therefore remain distinct from closedness, Church-input typing and the general typed extraction contract, and their axiom-print requests are not execution evidence. [SUB250-F28-117](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/64aa51d9042ddee3ebb17f77887d78222d5dd65708505dc427aae390c24115c2/OpenCertificateControl.lean#L4-L20)

There is nevertheless a positive source-syntactic reconstruction for a fixed scoped input. Given Scoped 0 n and conversions of both scalarLeft(n) and scalarRight(n) to the same iterationPoly(k), sourceInstanceFromConversions types both observations by conversion from the already typed iteration, introduces their identity, and abstracts the scalar variables and type parameter to obtain HasE [] c2 (scalarInstance n). Its exact companion returns c3 applied to n at the instantiated original-Q scalar leaf. This construction makes no inference of HasE [] n N and does not need that premise for this fixed instance. It must therefore remain distinct both from replay soundness alone and from the universal source proposition W(originalQ) with a bound Church input; the source conversion, scoping and expansion interfaces are still imported. [AFTER750-F50-246](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ddc7e8ad0cbb8716346530c6f2637cd20c943d7f5dbcdf7ed02726fe7e71a60e/ScalarCertificates.lean#L8-L71) [AFTER750-F50-246](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ddc7e8ad0cbb8716346530c6f2637cd20c943d7f5dbcdf7ed02726fe7e71a60e/ScalarCertificates.lean#L88-L138)

The concrete positive corpus supplies explicit left and right address lists for numerals zero through six, an atom-packed numeral three, an identity-wrapped numeral four, and the input K numeral(2) Omega. Each fixed case has written conversions to the same literal iteration polynomial, joined by transitivity with the symmetric right conversion. The right application expands the original Q, and the source-instance declaration uses the displayed scope proof and both conversions to construct the corresponding instantiated scalar identity with witness c3 applied to that input. Separate equalities bind the seven numeral inputs to inputNumeral and the erased input to erasingOmegaNumeral(2). These are dependency-relative concrete declarations, not a theorem for a bound Church variable or supplied Church typing of every input. The long address literals were statically accounted rather than replayed or semantically read in full; neither they nor the axiom-print requests supply a new kernel result. [AFTER750-F50-245](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ddb991de32a9c0357a2fce6922dffc5c28d359f281ea5285a6c71e2b53b7adb1/ConcreteScalarCertificates.lean#L5-L282)

The independent extraction review records additional literal-binding attacks behind this certificate interface. Replacing n while retaining certified counts and addresses makes the relevant Lean replay-success propositions false; changing the local Q to I and recomputing its digest can instead let Python certify a different local problem, but its emitted right-endpoint claim fails when rebound to the actual imported originalQ. Thus a successful local digest or conversion check does not identify the caller's intended input without that external binding. The deliberately failing commands are negative evidence, and their error-recovery sorryAx output is neither an accepted theorem nor an imported proof. The review also records a resource-handling repair: host recursion or memory exhaustion is inconclusive, and open conversion certificates omit a closed source-instance claim unless the actual closed-scope premise holds. These are reported bounded executions and corrections, not new Lean or Python runs. The extractor and finite source reconstruction remain distinct from general typability and the universal bound-variable judgment; the review's historical OPEN label for that latter question must not override the later two-sided independence already stated in §9. [AFTER3384-SIXTH25-145](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/0eda1bd7fa3ffbc5ce60e53ce368001b74e081f1f33f350750adf953515953b4/REVIEW.md#L13-L27) [AFTER3384-SIXTH25-145](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/0eda1bd7fa3ffbc5ce60e53ce368001b74e081f1f33f350750adf953515953b4/REVIEW.md#L29-L55)

A finite negative certificate can instead reject membership in the promised input domain. If replay takes the candidate's generic scalar observation to z, normalB certifies that z has no redex, and readIteration(z)=none, then the source derives that the candidate has no closed HasE typing at N. The argument combines imported uniform iteration for an assumed typing with uniqueness of normal endpoints, so it rejects precisely Church-input typing. Primitive literal zero provides a concrete empty-replay example. This partial rejection theorem neither refutes the scalar-instance identity target, recognizes every non-Church term, nor gives logical meaning to resource refusal or failed search. Its replay and standardness interfaces are imported, and these written certificate conditions are not a newly executed check. [SUB250-R81-247](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7d8dea161aa5c3005b746814503f79f016452f6efaf0e74524a029d14db7f9ab/NonstandardRejection.lean#L15-L61)

This does not decide whether an arbitrary polynomial has type $`N`$, general type inhabitation, or identity at every type. Nor does it establish strong normalization. For example, let $`\Omega=(SII)(SII)`$. It reduces back to itself after finitely many steps. The polynomial $`K\overline{k}\Omega`$ converts to $`\overline{k}`$ and is therefore typed at $`N`$ by the source conversion rule. It admits an infinite reduction within its discarded argument. Its generic observation nevertheless reaches the required iteration normal form by complete development. A fixed point of the development function is not, by itself, a test that a term has no redex.

Similarly $`I`$ and $`SKK`$ both have type $`N`$ and generic count 1. They are source-identical at $`N`$, although they are distinct raw normal forms and hence not raw-convertible. A proof polynomial such as $`KI\Omega`$ can witness the same identity as $`I`$ by conversion while retaining a nonterminating subexpression. These examples separate typed identity, erased proof shape and reduction behavior. [Independent closed-fragment controls][closed-controls]

The retained Raw-context boundary review extends the observation claim in a specific direction. From HasE (rawTel m) n N it gives one count k, a source identity of n with the numeral k, and the same count after every syntactic substitution and every later open-term valuation. Admissible finite environments have a literal zero tail: the untruncated generic-variable environment is not admissible, while truncation restores the needed premise. The erased term K numeral(k) var(j), with j<m, supplies nonvacuous examples at every count. This conversion preservation is not a typing-substitution theorem: substituting var100 into the one-variable opaque input preserves its observation count while taking the endpoint outside that telescope’s scope. Reflection at a single collapsed zero valuation also fails. Nor does the result extend to arbitrary typed telescopes: a Church-typed variable cannot be source-identical to any fixed numeral, as the interpretation at the next numeral separates them. These are dependency-relative theorem bodies, not new kernel or import-closure acceptance. [research/t20-v6-20261012/sources/35f8ba45b49046e8ce0ed4d0e9c07e2f40a69e220400bf4f9eb115f2aff7392f/IndependentBoundaryChecks.lean:16–155 at ffca0abdf25079ef7639fe19776a21db60272fc4]

The structured-context source extends Raw-only uniformity to a precise syntactic class. Rigid types are Raw, Bottom, identities and universal closures of rigid bodies; opaque types are Raw, products with rigid domain and opaque codomain, sums of opaque types, their universal closures, and Bottom-domain products with arbitrary codomain. Rigid interpretations force Raw conversion, while opaque interpretations admit every convertible pair, so truncating any valuation to an opaque telescope supplies its semantic admissibility. A HasE Church term over such a telescope consequently has one generic observation count, a source identity with that numeral, and the same count after every polynomial substitution and at every open-term valuation. The identity proof closes two product extensionalities and uses type weakening for universal extensionality. This establishes neither typing of arbitrary substitutions nor uniformity for unrestricted higher-order telescope entries; all semantic and structural dependencies remain imported. [NEXT-D8-141](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/36f2333919d27087ae172190ea02820b35149827ddc76e543aae5ce542ba4203/StructuredContextUniformity.lean#L16-L86) [NEXT-D8-141](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/36f2333919d27087ae172190ea02820b35149827ddc76e543aae5ce542ba4203/StructuredContextUniformity.lean#L125-L242)

The structured-context controls make that higher-order boundary concrete. The opaque telescope [Raw→Raw, Sigma Raw Raw, Raw] admits a Church term that actually uses typed application and sum projection before erasing the result; its count is one. Opaqueness also allows a product with an identity domain mentioning a free type parameter, whose literal syntax changes under type weakening, and a Bottom-domain product with arbitrary Church codomain. But Raw→Raw is not rigid: a variable and its SKI eta expansion are related pointwise there while remaining distinct raw normal forms. Consequently a generic variable at (Raw→Raw)→Raw is not self-related, and this higher type is not opaque. A Church-typed variable supplies a separate exclusion of N itself. These are dependency-relative controls for the specified syntactic class, not uniformity over arbitrary higher-order contexts or new kernel results. [NEXT250-F25-020](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8270747720fe25a7c57bf9f19bf0d7d07026988015badf20518cc4ffe5b0b502/StructuredContextControls.lean#L13-L102) [NEXT250-F25-020](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8270747720fe25a7c57bf9f19bf0d7d07026988015badf20518cc4ffe5b0b502/StructuredContextControls.lean#L104-L168)

The independent structured controls separate opacity from both formation and individual observations. The syntactically opaque product Pi (Id_Raw(var100,var100)) Raw is not formed in the empty source context. Conversely the Church variable in the nonopaque context [N] has its reflexive source identity; this supplies no fixed-numeral observation or characterization of OpaqueTel. The excluded higher type (Raw->Raw)->Raw forms a source context and has the closed inhabitant K I, even though its generic-variable environment is inadmissible. Thus the higher-order boundary is not an emptiness claim. A further rigid identity can have endpoints related in RawEnd but not raw-convertible: its rigidity concerns proof representatives. These are dependency-relative source/semantic controls, not a new formation algorithm or an executed validation. [L34-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ff78ba61a388f4911bf3c9b22fec5cfe5fae1b4906cfafff96d0168ce681298d/IndependentStructuredChecks.lean#L53-L75) [L34-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ff78ba61a388f4911bf3c9b22fec5cfe5fae1b4906cfafff96d0168ce681298d/IndependentStructuredChecks.lean#L141-L170)

## 7. Why simple separating proposals fail

The positive closed theorems do not prove $`W(q)`$ with a bound variable $`n:N`$. Conversely, finding a nonstandard operation that separates two untyped evaluations does not automatically produce a countermodel of $`E`$. The operation must preserve every relation required by its Church type, and the interpretation must validate every source rule.

### 7.1 The same program can have two carrier typings

For a formed type $`B`$, define the nondependent product and Church pair carrier

```math
P_B=\Sigma x:B.B,
\qquad C_B=(B\to B\to B)\to B.
```

These are different type expressions. Nevertheless the *same* polynomial $`\langle a,b\rangle=S(SI(Ka))(Kb)`$ has both types whenever $`a,b:B`$ are supplied in the original base judgment. The sum introduction rule gives its $`P_B`$ typing. For the $`C_B`$ typing, put $`L=B\to B\to B`$. Then $`I:L\to L`$, $`Ka:L\to B`$ and $`Kb:L\to B`$. Two instances of the typed $`S`$ rule give

```math
SI(Ka):L\to(B\to B),
\qquad S(SI(Ka))(Kb):L\to B.
```

For a generic $`n:N`$ and $`a,b:B`$, let

```math
u=\langle a,a\rangle,
\qquad d=K\langle b,b\rangle,
\qquad o=(ndu)K.
```

Instantiate $`n`$ first at $`P_B`$. The seed has that type, the step is its constant endomorphism, and applying the first projection gives $`o:B`$. Instantiate $`n`$ instead at $`C_B`$. The literal seed and step again have the required types; applying their result to the selector $`K:B\to B\to B`$ gives the **same** polynomial judgment $`o:B`$. Identity introduction therefore gives $`I:\mathrm{Id}_B(o,o)`$ with the endpoints typed through the two routes. No isomorphism between carrier types, conversion between their outer constructors, or general naturality principle was used.

The observer converts to $`a`$ when $`n=\overline{0}`$ and to $`b`$ when $`n=\overline{1}`$: the first computation returns the seed and projects its first component; the second returns the constant step value and projects its first component. Thus an interpretation that assigns a single coherent value to this judgment cannot choose zero iteration at the product carrier and one iteration at the Church pair carrier when $`a,b`$ have distinct observations. Reversing the two choices fails for the same reason. Matching zero choices or matching one choices pass. The conclusion is conditional on coherence of these two computations of this exact judgment; it is not a theorem of unrestricted naturality. [Both source typings and observer controls][cross-typing]

The cross-typing controls preserve a genuinely dependent carrier: for B=Id_α(var0,var0), the second Product component uses var1 after weakening, not the unshifted B. They type the same expanded observer through both the sum and Church routes and retain its source identity. The companion unshifted-product assertion is a contrary control, not an accepted equation. Bare unary carrier membership alone still permits incompatible observations, and a singleton value carrier hides the distinction. More sharply, this constant-step observer distinguishes zero from positive iteration but not different positive counts: iterations one and two have the same observation. Coherence of this one observer therefore does not force equality of arbitrary iteration counts or supply a whole-source model. [SUB250-C20-026](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/531d1d056f5cd5611c9716439f5a3c22214a24060419aa20aeede4c73203f640/CrossReviewControls.lean#L9-L97) [SUB250-C20-007](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4d8f77dd8383213f277300693cdf988652c769ff3690ea589d17fee4c82a8224/RejectUnshiftedProduct.lean#L1-L4)

This rules out a simple type-shape assignment. It does not rule out the later countermodel, whose term interpretation is independent of typing derivations: both literal pair seeds are function-shaped, so the same semantic iterator takes one step under either typing.

The independent typed-family controls distinguish the premises behind a related observer obstruction. Constant-body reintroduction can be compositional while failing the erased-cycle equation; identity reintroduction can satisfy the cycle while failing compositional assembly. A coherent constant contract alone is consistent: the varying zero/one candidate fails only with the separate observer-body assembly obligation and a distinguishing pair of values. An identity update or a singleton value carrier makes that variation invisible, while constant-zero and constant-one candidates assemble. The dependent typing examples separately shift outer type and term coordinates, rather than silently treating a dependent carrier as closed. [B141-014](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/0396367472a3230fbe3f4ac4d9d5590f41fd3acabd6b7361b4bb73d7eab42fac/IndependentControls.lean)

The actual source controls behind that family comparison keep the unannotated judgment fixed. With ConstantAll=All Raw, the variable at that type can be instantiated at the formed Raw type and reabstracted, returning literally the same context, polynomial and type; identity introduction compares its direct and reabstracted typings. With Discriminator=All(α→Raw), the unchanged grammar permits self-instantiation at Discriminator and types the diagonal application var0 var0 at Raw. These are formed, source-typed examples of erasure and impredicative self-application, not an untyped surrogate, a general inconsistency proof or a construction of the disputed family semantics. [NEXT-R18-225](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/4585df3f78ef14f329c1bf9fad7d5d4390915a7d6a77a15a4f7785ced8ac7262/SourceControls.lean#L8-L64)

The general typed structured observer holds an arbitrary formed source carrier B fixed by genuine type weakening. Its carrier is Σ B.(α₀→α₀), its seed pairs a with I, and its step pairs f applied to the first projection with I. Original Has typings of n:N, f:B→B and a:B yield the run at that carrier and its first projection at B. Moving to the type-weakened telescope gives that same observer at twk(B), so universal introduction yields All(twk(B)); elimination at any formed type T recovers exactly B by tinst_twk. The direct and specialized typings consequently give a same-endpoint HasE identity, without equating carrier types or assuming unrestricted naturality. The general re-abstraction cycle likewise starts from p:All(twk(B)), eliminates to B, then weakens and reintroduces. Its concrete check shifts outer parameter zero to parameter one and recovers the original parameter on specialization. Thus this is not the invalid claim that All(B) leaves a possibly dependent B fixed by definition. All typing and substitution claims remain relative to the imported original structural interfaces. [NEXT250-E25-186](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a30aeab8990230bf9502737509f8e5ee0aaf120f0cbebe83826c6cb5f9d68d88/TypedObserver.lean#L11-L72) [NEXT250-E25-186](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a30aeab8990230bf9502737509f8e5ee0aaf120f0cbebe83826c6cb5f9d68d88/TypedObserver.lean#L74-L107) [NEXT250-E25-186](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a30aeab8990230bf9502737509f8e5ee0aaf120f0cbebe83826c6cb5f9d68d88/TypedObserver.lean#L109-L123)

The associated ordinary set-family obstruction leaves a restricted model fragment intact. Reabstracting f at r gives the constant family i↦f(r), so coherence requires f(i)=f(r) for every i. Unrestricted Boolean families fail, but the coherent constant-family carrier is equivalent to R and can be nontrivial. A structured observer is uniform across instances only when its assembled result belongs to that carrier and is separately identified with the displayed observer body. A different diagonal argument restricts impredicative decoding: for ev:D→D→R and a fixed-point-free flip, x↦flip(ev(x)(x)) is outside the image of ev. Distinct values in R supply such a flip. Consequently an equivalence El(d)≃∏ᵢ(El(i)→R) is impossible, because its d-component would expose every function El(d)→R. Every set-sized Henkin decoder for this discriminator must omit some self-function. These are conditional ordinary family semantics, not a model of all HasE constructors, an axiom added to HasE, or an inconsistency proof for the source calculus. [SUB250-R17-072](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5c4055c5238d8c321e7f2695eaaad13d8ca3f2cb2b609bca571c8cf726f3d345/FamilyObstructions.lean#L9-L81) [SUB250-R17-072](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5c4055c5238d8c321e7f2695eaaad13d8ca3f2cb2b609bca571c8cf726f3d345/FamilyObstructions.lean#L85-L138)

The typed-family review supplies a concrete separating observation without pretending that Bool interprets the complete Raw algebra. In its actual term-algebra control the Raw seed is I and the Raw update is K K. The structured observer at the closed zero numeral returns I; at the closed one numeral its first projection exposes (K K)(fst seed), reducing to K. Retained raw normal-form uniqueness separates them, and the review's conversion-soundness argument says the polynomial atom/application bridge cannot identify those observations. These are two numeral environments, not one constructed nonparametric Church element. A candidate preserving I≠K and the separate assembly equations cannot assign the tested zero-like and one-like behaviors across those instances; a candidate collapsing that distinction is not excluded by this probe. The same review supplies two positive hypothesis controls: unrestricted families are coherent with a singleton index even when the result carrier has two values, and Unit is equivalent to Unit→Unit→Unit, so the full-self-product diagonal obstruction fails when its result-nontriviality premise is removed. These sharpen the conditional boundary without constructing a whole HasE model, proving full Pi/Sigma/J soundness or deciding the original universal scalar target. They are source-reported ordinary arguments and historical kernel checks, not a fresh compilation here. [After4634 eighth25 source 181, lines 33–53](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6af0c3bd7eef8395dea47ed4e772ebde901a54f711591db271b0e52740c40e43/REVIEW.md#L33-L53) [After4634 eighth25 source 181, lines 55–63](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6af0c3bd7eef8395dea47ed4e772ebde901a54f711591db271b0e52740c40e43/REVIEW.md#L55-L63)


### 7.2 Strict iterators fail a source-definable arrow test

The following failed constructions identify a real obstruction rather than merely unsuccessful search attempts. Assume one applicative carrier with ordinary combinatory equations, an absorbing element $`\perp`$ satisfying $`\perp x=\perp`$, and $`I\ne\perp`$. For this attempted interpretation, let Raw equality be genuine equality and let the reflexive identity $`R=\mathrm{Id}_{\mathrm{Raw}}(I,I)`$ have the single proof class represented by $`I`$.

Consider two operations, each using one shared application operation:

```math
\nu_1(f,a)=
\begin{cases}
\perp,&a=\perp,\\
fa,&a\ne\perp,
\end{cases}
\qquad
\nu_0(f,a)=
\begin{cases}
\perp,&f=\perp,\\
a,&f\ne\perp.
\end{cases}
```

Both pass the unit probe: $`\nu_i(I,I)=I`$. Their availability as carrier elements is generously granted for this test; the failure occurs even with that grant.

Let $`U=R\to\mathrm{Raw}`$ and $`g=[r]r\perp`$. Then $`gI=\perp`$, so $`g`$ and $`\perp`$ are related at $`U`$. Globally they differ, since $`g(KI)=I`$. Also $`I`$ belongs to $`U`$ but is not $`U`$-related to $`\perp`$, because their outputs on $`I`$ differ.

For $`\nu_1`$, take the $`U`$-endomorphism $`F=KI`$ and related seeds $`\perp,g`$. The outputs are

```math
\nu_1(F,\perp)=\perp,
\qquad \nu_1(F,g)=I,
```

which are not related at $`U`$. Thus $`\nu_1`$ fails the Church arrow relation on a carrier that the source itself can form.

For $`\nu_0`$, take endomorphisms $`F=\perp`$ and $`G=Kg`$. They are related at $`U\to U`$ because their constant outputs $`\perp,g`$ are $`U`$-related; $`G`$ is globally nonbottom. At the same seed $`I:U`$,

```math
\nu_0(F,I)=\perp,
\qquad \nu_0(G,I)=I.
```

This violates preservation of the endomorphism argument. Neither operation belongs to the proposed interpretation of $`N`$.

These candidates would have separated the compiler if they had been admissible. First, $`zII=I`$ shows $`z\ne\perp`$: an absorbing bottom would still give bottom after both applications. Since $`\pi_1z_0=z`$, the seed $`z_0`$ is also nonbottom. The step needs a separate argument. The pair-state equation gives $`\Delta z_0=\langle sz,sz\rangle`$, and $`(sz)II=I`$ shows that $`sz`$ is nonbottom. Thus $`\pi_1(\Delta z_0)=sz`$ is nonbottom. If $`\Delta=\perp`$, absorption would instead give $`\pi_1(\Delta z_0)=(\perp z_0)K=\perp`$, a contradiction.

Now $`\nu_1(\Delta,z_0)=\Delta z_0`$, so $`q\nu_1`$ behaves as Church one, while $`\nu_1(KI,\perp)=\perp`$; the compiled observation gives $`I`$. Because the step is nonbottom, $`\nu_0(\Delta,z_0)=z_0`$, so $`q\nu_0`$ behaves as Church zero, while $`\nu_0(\perp,I)=\perp`$; the compiled observation again gives $`I`$. These are conditional separation calculations for the proposed operations. Their failure is membership in the required Church relation, established above.

A global definedness tag would deny equality of $`g`$ and $`\perp`$ at $`U`$, but the extensionality premise remains inhabited. At every supported $`r:R`$, both $`gr`$ and $`\perp r`$ equal $`\perp`$ at Raw. Their identity fiber therefore has the proof class of $`I`$ as support, and the constant section $`KI`$ supplies that proof at every such argument. In a semantic context assigning the two function variables to $`g,\perp`$ and their pointwise-proof variable to $`KI`$, these values satisfy the typed pointwise identity premise. The actual product-extensionality rule then requires identity of the functions at $`U`$. A definedness tag that preserves their individual membership but rejects this conclusion invalidates that rule; ordinary pointwise agreement was not being substituted for its proof premise. No new source constant for $`\perp`$ is asserted by this semantic instance.

Collapsing $`I`$ with $`\perp`$ at Raw would instead remove the separating observation. These are diagnoses of these particular constructions, not a proof that every separating model or every refinement of a semantic relation is impossible. [Complete failed-route argument][failed-routes]

## 8. A concrete homogeneous-PER countermodel

The successful construction changes the semantic universe openly and proves all the necessary closure and soundness obligations. It uses one erased application operation and one term interpretation for every source expression.

### 8.1 A finite-term applicative carrier

Let $`D_h`$ consist of finite **closed** application trees over $`I,K,S,a_0,a_1,\nu`$. The symbols $`a_0,a_1`$ are distinct inert atoms. The new semantic combinator $`\nu`$ is not a new source constant or source conversion rule.

<a id="baseline141-finite-reachable-raw-summary"></a>

Finite terms should not be confused with a finite summary carrier. The independent raw-image source shows that a finite-valued summary of all raw terms is constant when it respects conversion and computes every application by one binary operation. Restricting to values actually denoted by terms removes any need for surjectivity onto the whole carrier: unreachable junk may remain. Its partial-application variant still collapses a finite carrier when every K-first application and every resulting constant application is defined. A nonconstant syntax-shape summary supplies the complementary control: it is compositional but does not respect conversion. Bounded or restricted syntax and summaries lacking one of these hypotheses are outside the obstruction; the imported raw-image theorem has not been recompiled here. [Exact source](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/0959e43472eeea9f704a4ed36981299e74a78ad8cf1788845ad067ad44cbe6b6/IndependentControls.lean#L10-L104)

The exact two-Raw-variable source bridge distinguishes this carrier obstruction from unary membership soundness. A compositional interpretation with total application and equality-valued soundness for typed Raw conversions makes the existing K conversion give app(app(k,x),y)=x for arbitrary carrier elements. Invoking the imported finite-K theorem then makes a finite whole Raw carrier subsingleton and a nontrivial one infinite. Bool therefore cannot be that entire carrier, although this says nothing against a Bool typed subcarrier inside an infinite Raw model. The displayed Unit interpretation satisfies this Raw-only contract; it is not a model of all HasE. These are dependency-relative source arguments, not a fresh check of the finite-K dependency. [NEXT-D8-23](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1f6f831f54f3331c3d8212ba271f5a25af838fd38ad28ba0ee9f9975a549d4b4/SourceRaw.lean#L11-L93)

The finite-K obstruction itself needs only a total application operation and app(app(k,x),y)=x. The map x↦app(k,x) is injective: apply a proposed equality to k and use the K law. If app(k,a)=k, that same law makes app(k,x)=a for every x, so injectivity collapses the whole carrier. On a finite carrier injectivity gives the required preimage of k; hence the carrier is a singleton, and every nontrivial total-K carrier is infinite. The one-point Unit model attains the finite boundary. No I or S law, extensionality, source typing, impredicative universe or full function space is used in this elementary argument; its formal finite-cardinality facts are imported, with no fresh kernel run asserted. [A750-F50-019](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b18a927e8c3584924d076b8b7107d58974504f7bae1ee4e8849ef13872677e87/FiniteK.lean#L9-L56)

The finite-Raw dependency audit distinguishes an axiom closure from a declaration-value graph. For its four finite-K and raw-denotation roots it permits only propext, Classical.choice and Quot.sound, then traverses declaration bodies with a 100000-step bound while excluding I/S reduction, the atom/application bridge, universal rules, typed extensionality and J. The RawDenotation.toTotalK root must still reach rawAtom, rawApp, var and the K conversion. A grammar appearing in a theorem type is therefore not counted as use of every rule in its proof. These are authored inspection requirements, not obtained PASS logs, proof compilation or an audit of arbitrary native dependencies. [NEXT250-S25-026](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8489fcdd1439930492a711242f144a14fe0da7aef660dd7817f2b7aa36a69a0c/DependencyAudit.lean#L7-L23) [NEXT250-S25-026](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8489fcdd1439930492a711242f144a14fe0da7aef660dd7817f2b7aa36a69a0c/DependencyAudit.lean#L25-L65)

Besides the three SKI rules, use

```math
\nu f a_0\longrightarrow a_0,
\qquad \nu f a_1\longrightarrow a_1,
```

and $`\nu f v\longrightarrow fv`$ for each of the eight function shapes

```math
v=I,\ K,\ Kx,\ S,\ Sx,\ Sxy,\ \nu,\ \nu x.
```

This is a thirteen-rule first-order rewrite system. The variables in a function shape stand for arbitrary finite terms, which may themselves contain redexes. A function shape is a weak-head shape, not an assumption of full normality.

Write $`\approx`$ for compatible conversion in this enlarged system. Define two classes:

```math
\mathrm{At}(t)\quad\Longleftrightarrow\quad
t\approx a_0\ \text{ or }\ t\approx a_1,
```

```math
\mathrm{Fn}(t)\quad\Longleftrightarrow\quad
t\approx v\ \text{for one of the eight function shapes }v.
```

**Lemma 7 — operational properties.** The enlarged reduction is confluent; $`a_0\not\approx a_1`$; the two classes are disjoint; and

```math
\mathrm{At}(ta)\ \text{or}\ \mathrm{Fn}(ta)
\quad\Longrightarrow\quad \mathrm{Fn}(t).
```

**Proof.** The root patterns are left-linear and nonoverlapping, and none has a proper nonvariable subpattern that is itself an active root. There is also a direct parallel-development proof for this specific system. Let parallel reduction reduce corresponding subterms simultaneously and optionally contract an initially present root redex. Define the complete development by the matching root rule, developing each surviving subterm; otherwise develop the application's two children.

Induction on a parallel step proves that every parallel reduct of $`t`$ reduces in parallel to this same complete development. For $`S`$, duplicated arguments use the same developed argument. For a $`\nu`$ function case, reductions inside the shape preserve its head and arity, so the same case rule remains applicable. The two atom cases remain fixed. If a root was not initially a case redex, the triangle argument may retain that root and use congruence; it need not contract a newly created case redex. Thus parallel reduction has the diamond property. Its reflexive transitive closure is confluent, and ordinary compatible reduction has the same closure. Conversion therefore implies a common reduct.

The inert atoms have no reduct other than themselves, so common-reduct existence proves their inequivalence. Every reduct of a function shape retains a function shape. Therefore an atom cannot be convertible to a function shape.

For the last assertion, join $`ta`$ with the atom or function shape to which it converts. The latter's reduct remains a value shape. In a reduction from an application to such a shape, consider the first root contraction. Its left prefix is necessarily $`I`$, $`Kx`$, $`Sxy`$ or $`\nu f`$, hence a function shape. If no root contraction occurs, the final application is itself a partial function shape, whose left prefix is again a function shape. Tracking the preceding reductions of the left child proves that the original $`t`$ converts to a function shape. This uses finite reduction and confluence; no head-normalization or standardization theorem is assumed. $`\square`$ [Concrete operational proof][case-operational]

The usual orthogonality theorem explains the rewriting pattern, but the formal source also proves the parallel-development argument rather than assuming a confluence contract. The cited literature's PVS formalization has its own stated axiomatization boundary; it is not being represented as the kernel certificate for this construction. [Orthogonal rewriting][orthogonal]

Saturation of the case equations gives

```math
\mathrm{At}(a)\Rightarrow\nu fa\approx a,
\qquad
\mathrm{Fn}(a)\Rightarrow\nu fa\approx fa.
```

### 8.2 A universe closed under the actual type constructors

Let $`\mathcal U`$ consist of every $`\approx`$-saturated PER $`R`$ on $`D_h`$ satisfying at least one of the following:

1. $`R=\top`$, the universal relation.
2. Every supported element of $`R`$ lies in $`\mathrm{At}`$.
3. Every supported element of $`R`$ lies in $`\mathrm{Fn}`$.

The empty relation is included. This is a set of all relations with the stated property, defined independently of source syntax. It is not a finite list of test types, nor a family chosen afresh for each source derivation.

**Lemma 8 — universe closure.** The universe contains empty and universal relations, identity proof relations, arbitrary intersections, dependent products, and dependent sums formed from coherent families in $`\mathcal U`$.

**Proof.** Empty and universal relations satisfy the definition directly. A proposition-guarded conversion class of $`I`$ is empty when its guard fails and function-supported when it holds. This includes the interpretation of every identity type.

An arbitrary intersection is a saturated PER. If all factors are universal, so is the intersection, including the empty intersection. Otherwise choose a nonuniversal factor. Every supported point of the intersection is supported by this factor and therefore lies in its one homogeneous class.

For products, use the relation $`\Pi(A,B)`$ of section 5. The PER laws require $`A(a,b)\Rightarrow B(a)=B(b)`$ and the PER laws of each supported fiber; their proofs are the ones already given. If every supported fiber is universal, the product is universal. Otherwise choose a supported $`a`$ whose fiber is nonuniversal. If $`\Pi(A,B)(f,f)`$, then $`B(a)(fa,fa)`$. The fiber is atom-supported or function-supported, so Lemma 7 forces $`\mathrm{Fn}(f)`$. Thus the product is function-supported.

The chosen fiber must lie over a supported argument. An empty domain gives a universal product even if every fiber away from the support is empty. With the ordinary $`K`$ equation, the characterization is exact: a universal product forces every supported fiber to be universal, because applying it to the constant functions $`Kc,Kd`$ yields $`B(a)(c,d)`$ for arbitrary $`c,d`$.

For sums, use the actual projection relation $`\Sigma(A,B)`$, with no requirement that every supported term literally have a pair constructor. If $`A`$ is nonuniversal, a supported $`z`$ has its first projection in one homogeneous class. Since $`\pi_1z=zK`$, Lemma 7 forces $`\mathrm{Fn}(z)`$. If $`A`$ is universal, coherence forces all fibers to be the same relation. If that relation is universal, the sum is universal. Otherwise its second projection lies in one homogeneous class, and $`\pi_2z=z(KI)`$ again forces $`\mathrm{Fn}(z)`$. The sum's symmetry, transitivity and saturation follow by transporting the second component along equality of fibers. $`\square`$ [General closure proof][homogeneous] [Concrete instantiation][universe]

Two finite controls show that these hypotheses are substantive. First, on $`\{0,1,2\}`$ define selectors $`\pi_1z=z0`$ and $`\pi_2z=z1`$. Let application by 1 return 1 on 0 and 0 otherwise, and let application by 0 or 2 return 2. These are arbitrary selectors for this test; no combinatory laws are imposed. Set $`\mathrm{At}=\{0\}`$, $`\mathrm{Fn}=\{1\}`$ and use equality conversion. Application has the strictness property of Lemma 7. Let the domain be universal and let the fiber at 1 be universal while the other fibers are empty. Every fiber is individually eligible, but the family is not coherent. The projection relation relates 1 to 0 and does not relate 0 to 1, so it is not a PER.

Second, on the same three-element set let application by 0 or 1 always return 0 and application by 2 always return 2. Keep equality conversion and the same two classes. Let the domain and each fiber be the singleton PER on 0. The product supports both 0 and 1 but not 2: it is neither universal nor homogeneous. Application strictness fails, since applying 0 produces an atom although 0 is not a function. These small structures test the closure lemmas' hypotheses; they are not proposed combinatory models of the source calculus. [Closure controls][closure-controls]

### 8.3 The semantic Church witness is inhabited

Interpret $`N`$ by quantifying over all of $`\mathcal U`$ using the same arrow relation as before.

**Lemma 9.** The single element $`\nu`$ belongs to this Church interpretation.

**Proof.** Let $`R\in\mathcal U`$, let $`f,g`$ be related $`R`$-endomorphisms and let $`R(a,b)`$. If $`R`$ is universal there is nothing to prove. If $`R`$ is atom-supported, both seeds lie in $`\mathrm{At}`$; the case equations give $`\nu fa\approx a`$ and $`\nu gb\approx b`$, and saturation preserves $`R(a,b)`$. If $`R`$ is function-supported, the outputs convert to $`fa,gb`$, which are related by the endomorphism hypothesis. Therefore

```math
R(\nu fa,\nu gb)
```

in every case. The same $`\nu`$ and the same application operation serve every relation. $`\square`$

This argument includes instantiations at $`N`$ itself, dependent pair types, and every other eligible formed type. Closure under arrows and intersection also proves that the Church relation itself lies in $`\mathcal U`$. There is no empty-domain surrogate for a Church witness.

### 8.4 Soundness of the whole calculus in the restricted universe

Interpret the actual source polynomials compositionally in $`D_h`$, mapping the source's inert constants to $`a_0,a_1`$. Interpret products, sums and identities exactly as in section 5, now with $`\approx`$ and universal quantification over $`\mathcal U`$. The essential change is

```math
\mathopen{\lbrack\!\lbrack}\mathrm{Raw}\mathclose{\rbrack\!\rbrack}_h=\top.
```

Here a type valuation $`\rho`$ is **admissible** exactly when $`\rho(\alpha)\in\mathcal U`$ for every type parameter. Define $`\mathrm{Supp}^{h,\rho}_{\Gamma}`$ and $`\mathrm{Rel}^{h,\rho}_{\Gamma}`$ by the same context recursion as in section 5.4, using the present interpretation $`\mathopen{\lbrack\!\lbrack}-\mathclose{\rbrack\!\rbrack}_h`$ and the constant $`a_0`$ default environment. Thus context support and relatedness concern this carrier and its eligible relations; they are not inherited from the different full-PER model.

**Theorem 10 — homogeneous source soundness.** Let $`\rho`$ be admissible for $`\mathcal U`$. For each formed source context $`\Gamma`$, $`\mathrm{Rel}^{h,\rho}_{\Gamma}`$ is a PER with support exactly $`\mathrm{Supp}^{h,\rho}_{\Gamma}`$. If $`A`$ is formed over $`\Gamma`$ and $`\mathrm{Supp}^{h,\rho}_{\Gamma}(\eta)`$, then $`\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}^h_{\rho,\eta}\in\mathcal U`$, so it is a saturated PER. At context-related $`\eta,\xi`$, the interpretations of the formed type are equal. For every actual derivation $`\Gamma\vdash_E p:A`$ and every $`\mathrm{Rel}^{h,\rho}_{\Gamma}(\eta,\xi)`$, we have

```math
\mathopen{\lbrack\!\lbrack} A\mathclose{\rbrack\!\rbrack}^h_{\rho,\eta}
  (\mathopen{\lbrack\!\lbrack} p\mathclose{\rbrack\!\rbrack}^h_\eta,\mathopen{\lbrack\!\lbrack} p\mathclose{\rbrack\!\rbrack}^h_\xi).
```

No formation, coherence or typing conclusion is asserted for valuations outside $`\mathcal U`$ or for term environments unsupported by the relevant context.

**Proof.** Repeat the simultaneous context, formation and typing induction of Theorem 5 with these admissible valuations and context relations, now adding universe membership at supported environments to the formation conclusion. Lemma 8 supplies the product, sum, intersection and identity cases. The polynomial and mixed type/term substitution identities still hold, since interpretations are compositional and the quantifier universe is fixed independently of types.

Every source constructor is covered. Variables, the three combinators, product introduction/elimination and the three sum rules use the same lookup, beta, projection and substitution arguments. The source's eight conversion generators are sound: the seven combinatory/congruence/equivalence forms use $`\approx`$, and atom packing is compositional equality. Universal introduction ranges over every eligible relation. Universal elimination uses the actual formation induction to show that its instantiated type is eligible. The finite-import proof separately covers all seven underlying finite constructors and interprets unused type-image coordinates by the empty eligible relation.

Identity introduction uses conversion soundness and typed endpoints. Identity evidence still has support in the conversion class of $`I`$, although Raw is universal. Raw atoms, Raw application and proof erasure are therefore valid. Identity elimination uses the actual two-coordinate motive context: endpoint relatedness and proof conversion to $`I`$ make the extended environments related; formation coherence transports the base fiber; the literal $`J`$ term converts to its base proof. Product extensionality combines its pointwise identity with the typing of the second function to cover heterogeneous related arguments. Universal extensionality takes the endpoint relation at every eligible type instance. Proof conversion preserves the same formed target by saturation.

The empty term context has a fixed default environment, for example the constant $`a_0`$ environment, and the empty type environment assigns the empty eligible PER to each parameter. Thus closed soundness has an actual input environment. Formation eligibility, family coherence and the fundamental theorem are conclusions of induction on the unchanged source grammar. They are not assumptions placed on a model that already presupposes the theorem. $`\square`$ [Whole homogeneous soundness proof][henkin-soundness] [Original term interpretation and transport][henkin-transport]

### 8.5 Separation of the literal compiler

Let $`R_a`$ be the discrete atom PER:

```math
R_a(x,y)\quad\Longleftrightarrow\quad
x\approx y\ \text{ and }\ \mathrm{At}(x).
```

It is a saturated, atom-supported PER. Take $`f=Ka_1`$ and $`a=a_0`$. This $`f`$ is an $`R_a`$-endomorphism, and $`a_0`$ is a supported seed.

The left scalar observation is

```math
\nu(Ka_1)a_0\approx a_0.
```

The original pair seed $`z_0=\langle z,z\rangle`$ has the function shape $`Sxy`$. Hence the same $`\nu`$ takes one step on the pair representation:

```math
\nu\Delta z_0\approx\Delta z_0
\approx\langle sz,sz\rangle.
```

The exact compiler equation then gives

```math
q\nu\approx sz,
\qquad(q\nu)(Ka_1)a_0\approx a_1.
```

The two outputs are not $`R_a`$-related, because $`a_0\not\approx a_1`$ by Lemma 7. This computation is bound to the original compiled $`q`$ by source transport, not merely to an unverified formula mirror. [Exact literal counterexample][counterexample]

**Theorem 11 — nonderivability.** For every source polynomial $`r`$,

```math
\nvdash_E r:W(q),
\qquad\nvdash_E r:\mathcal B.
```

**Proof.** If a pair of semantic proof realizers inhabited $`W(q)`$, instantiate its outer product at the actual semantic Church member $`\nu`$, its universal parameter at $`R_a`$, and its scalar arguments at $`Ka_1,a_0`$. The identity leaf would require the two displayed outputs to be $`R_a`$-related, a contradiction. Thus $`W(q)`$ has no semantic realizers in this model. Theorem 10 excludes every source derivation of that type, including one using the fixed polynomial $`c_3`$.

An arbitrary proof of $`\mathcal B`$ would yield $`c_3:W(q)`$ by Theorem 3 and the compiler's actual base typing. This contradicts the first conclusion. $`\square`$ [Universal scalar noninhabitation][noninhabitation] [Literal identity consequence][identity-negative]

This is a proof about all finite derivations of the unchanged grammar. It does not conclude nonderivability from a rejected elaboration, a changed carrier, a changed endpoint or a bounded search.

### 8.6 Why the universe restriction and Raw choice matter

The countermodel must not be described as a counterexample to full-PER standardness. Its universe excludes proper relations with mixed atom and function support.

For an explicit excluded relation, put $`j=Ka_0`$. Let one equivalence class be the union of the conversion classes of $`a_0`$ and $`I`$, and let a second be the conversion class of $`j`$. These classes are disjoint. An atom cannot be convertible to $`j`$, which is function-shaped. Also $`I\not\approx j`$: applying a hypothetical conversion to $`a_1`$ would give $`a_1\approx a_0`$. Their two-class relation $`R_m`$ is a proper saturated PER, and $`R_m(a_0,I)`$.

The constant function $`Kj`$ is an endomorphism of $`R_m`$. But

```math
\nu(Kj)a_0\approx a_0,
\qquad\nu(Kj)I\approx j,
```

and those outputs belong to different classes. Thus this ordinary mixed PER rejects $`\nu`$ as a Church member. It is unavailable in $`\mathcal U`$ for precisely the stated homogeneity reason. The restriction has mathematical force. [Mixed-PER control][mixed-control]

Raw must be universal in this universe. The source raw-atom rule supplies both $`a_0`$ and $`I`$ as supported Raw values. A relation in $`\mathcal U`$ with both supports cannot be atom-supported or function-supported, by disjointness; it must be universal. In particular ordinary conversion is not eligible, because it would then equate $`a_0`$ and $`a_1`$.

A separate faithful-Raw control rejects this particular nu even without the mixed relation above. I and SKK are related as endomaps of raw conversion, since both act as identity, although their unapplied normal forms differ. The stuck seed a0 a0 is normal and has neither the atom-value nor function-value tag. None of the nu case rules applies to that seed, so nu I (a0 a0) and nu (SKK) (a0 a0) are distinct normal forms. The imported confluence/join property therefore excludes conversion between them. Quantifying the Church contract over conversion itself would require just that conversion, and consequently excludes this nu. This is a diagnostic of the displayed operational witness, not a universal impossibility theorem for all Raw-faithful models or a new execution result. [A750-F50-042](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b6bcdd52139974a5fe592b36d41153bc9fd4cb61fa1b8a536c8a328706f73c2e/FaithfulRawControl.lean#L11-L24) [A750-F50-042](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b6bcdd52139974a5fe592b36d41153bc9fd4cb61fa1b8a536c8a328706f73c2e/FaithfulRawControl.lean#L26-L88)

This is an alternative sound interpretation for proving a source-nonderivability result. It does not replace the faithful Raw interpretation, refute scalar fusion there, or assert that every semantic Church element is denoted by a source polynomial. The extra semantic value $`\nu`$ is exactly why universal source proof is more demanding than the collection of closed source instances.

## 9. Independence, proof systems and the remaining boundaries

### 9.1 Neither the identity nor its internal negation is derivable

Define the internal negation of a type $`A`$ as $`A\to\bot`$.

**Theorem 12 — syntactic independence.** Neither $`W(q)`$ nor $`\mathcal B`$ has a closed $`E`$ inhabitant, and neither internal negation has a closed $`E`$ inhabitant.

**Proof.** The positive types are excluded by Theorem 11. In the full-PER model of section 5, $`W(q)`$ is inhabited by the interpretation of $`c_3`$ and $`\mathcal B`$ by $`I`$. If $`r:A\to\bot`$ were a closed source derivation for either type $`A`$, soundness would make its interpretation an arrow from a relation with a supported element to the empty relation. Apply that arrow to the related pair consisting of the chosen inhabitant twice. Its result would belong to the empty relation, a contradiction. $`\square`$ [Complementary no-negation control][identity-control] [Scalar no-negation proof][no-negation]

The two parts use different sound interpretations. The homogeneous interpretation refutes the positive type; the faithful full-PER interpretation refutes a derivation of its negation. The conclusion is external nonderivability in both directions. It is not an internal proof of negation, a contradiction in the calculus, or an assertion that the arithmetic equation $`x+0=x`$ is false.

### 9.2 Closed completeness does not supply universal induction

For every supplied closed $`n:N`$, section 6 gives a finite proof of the substituted scalar body of $`W(q)`$. Theorem 11 proves that no single source proof inhabits the outer product over a generic $`n:N`$. There is no conflict:

```math
\text{for each closed derivation }\vdash_E n:N,
\text{ construct a proof of }P(n)
```

is a statement in the surrounding mathematics, whereas

```math
\vdash_E h:\Pi n:N.P(n)
```

is one particular finite derivation in the source calculus. The latter must act on every semantic member of $`N`$ in every sound interpretation, including $`\nu`$ in the homogeneous model. Closed canonicity characterizes supplied source terms; it does not characterize every member of every possible Henkin interpretation.

Similarly, a graph invariant on a represented pair state does not by itself yield the scalar projection-fusion law. In the countermodel, the pair state is function-shaped and triggers one step, while the external atom seed triggers zero steps. Any proposed graph-to-scalar bridge must discharge that exact typed obligation. Passing the unit probe, preserving one state invariant, and using a single shared application operation are useful controls, but none alone establishes the missing bridge.

The retained GraphBridgeAssembly source states the conditional converse precisely. Given both typed HasE judgements stateTransport and scalarTransport in the displayed scalar context, typed J supplies observer congruence, identity composition and left-endpoint replacement. It assembles the original scalar leaf, converts its supplied identity evidence to literal I, and abstracts to the unchanged c3 at W(originalQ). Neither bridge is inhabited in that source. Converting an existing typed identity witness to I therefore does not create the missing identity premise or prove unconditional scalar fusion. [B141-067](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/0dd6090f8cde9debb2bb58b921bac52c9bd6dd058cece3d2b09fc8f501d1b8e3/GraphBridgeAssembly.lean)

The independent internal-graph controls give positive computations on the other side of that boundary. Erasing the two J evidence terms leaves the scalar update f applied to the previous scalar component; it does not erase that scalar action. The literal graph step remains typed after adding a genuinely dependent graph binder over the open iterator and seed. At input numeral zero, both state and scalar projections compute and the graph run has the displayed graph type. These zero-instance and nested-typing facts do not supply the two generic projection identities required by the assembly theorem. [research/t20-v6-20261012/sources/3a26ba10146c8375caab832b040c9b1f3d95081cda4fcd66c70712a2948009bd/IndependentControls.lean:12–85 at ffca0abdf25079ef7639fe19776a21db60272fc4]

The general internal graph construction preserves a precise dependent invariant. Graph(f,a) packages a state s:S, a separate scalar x:A and evidence of x=image(f,a,s), where image applies the second state coordinate to f and a. Its lifted step updates s by diagonalStep and x by f; source J transports the supplied identity through application congruence and identity composition, rather than replacing x by the image expression. Original formation, typing and Church instantiation then type graphRun(n,f,a) for every originally typed n:N, and its proof projection gives a HasE identity between that run's scalar and the image of that same run's state. This is a generic internal invariant, stronger than the zero-instance control but still different from either projection-transport premise connecting the run to the external state and scalar folds. It supplies neither of those missing bridges nor unconditional scalar fusion. [SUB250-R81-204](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/74ef636570ba73c227daf40d913bdba5a9c40bb83b87579f1b902f1f6a2db25e/InternalGraph.lean#L17-L359)

The two missing graph projections have separate raw-conversion countervaluations. For the state projection, interpreting the open iterator by K(K I) makes the graph run’s first projection reduce to K while the direct state run reduces to I. For the scalar projection, K(K K) makes the graph scalar reduce to K I while the direct scalar iterator reduces to K. Distinct normal forms and imported conversion soundness therefore exclude both unrestricted PolyConvPlus equations. These valuations are deliberately untyped; neither exclusion is noninhabitation of the corresponding HasE transport type. The same body forms those transport types, retains the graph’s literal dependent invariant and proves the state/scalar seed and step commutations, so those positive computations remain distinct from a generic projection-transport proof. [NEXT250-X25-136](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/99209853e5882ee3ce54d86c32cd0f33efcc43e66ef7dca934788ca5ecfd8469/ProjectionBoundary.lean#L12-L66) [NEXT250-X25-136](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/99209853e5882ee3ce54d86c32cd0f33efcc43e66ef7dca934788ca5ecfd8469/ProjectionBoundary.lean#L69-L99) [NEXT250-X25-136](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/99209853e5882ee3ce54d86c32cd0f33efcc43e66ef7dca934788ca5ecfd8469/ProjectionBoundary.lean#L101-L163)

The assembly control distinguishes two erased witnesses: the initial assembled proof converts to the retained graph-invariant projection, while an additional typed J reset produces evidence convertible to I at the same scalar leaf. Typing the scalar result still consumes the state- and scalar-transport premises. The separate SourceFoldContract makes a broader proposed source schema explicit: old Has types the iterator, two endomorphisms, comparison map and seed, and HasE supplies the commuting-square evidence; the requested conclusion is HasE evidence of fold naturality. Its actual theorem proves a full-PER I realizer under those premises, not that source schema. The encoded image observer has an old-source typing, beta/seed equations and an actual typed square, but these do not supply the missing general fold identity. The assembly dependency audit is authored checking code, not an observed successful audit. [NEXT-R18-035](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2167a1b555d9b8a1446e2fda736e6ffa7dc869d05049b3f225ff51529c2ce0eb/AssemblyControls.lean#L12-L60) [NEXT-R18-035](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2167a1b555d9b8a1446e2fda736e6ffa7dc869d05049b3f225ff51529c2ce0eb/AssemblyControls.lean#L69-L104) [NEXT-R18-177](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3cf4645641d47b036c8b7172dba3c2ead2e927c775713a186a90b6f641f5ce2a/SourceFoldContract.lean#L39-L94) [NEXT-R18-177](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3cf4645641d47b036c8b7172dba3c2ead2e927c775713a186a90b6f641f5ce2a/SourceFoldContract.lean#L96-L145)

The later graph-projection report joins those conditional source interfaces to the established original-output exclusion. If both exact HasE judgements stateTransport and scalarTransport in scalarContext=[A,End,N] had witnesses, GraphBridgeAssembly would use typed J to transport the graph invariant and return the unchanged literal judgement HasE [] c3 (W originalQ). The sound Henkin noninhabitation theorem excludes that output. Therefore there do not exist s,x simultaneously inhabiting those two bridge types. This is an external joint obstruction, stronger than merely lacking a constructed pair and different from the two untyped raw-conversion countervaluations. It neither selects which individual bridge fails nor produces an internal negation witness or a HasJ result. The positive graph, seed and single-step equations remain intact, and the intermediate witness's conversion to I still occurs only after the typed identities have been supplied. The report attributes a trust-zero Lean4.19 build of103 source dependencies and compilation of GraphBridgeNegative to its historical fresh run. That is source-reported execution evidence, not a fresh replay or new inspection of the linked modules here. [After4634 seventh25 source 169, lines 3–21](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/research-v6/type_collective/GRAPH_PROJECTION_JOINT_OBSTRUCTION.md#L3-L21)

The generic SourceNaturality schema is nevertheless sufficient for the exact original target: SourceFoldApplication applies it to the typed image map and actual commuting square, uses the image-map seed and beta equations to replace the identity endpoints, and obtains literal I at the original scalar leaf. Abstracting that leaf yields HasE [] c3 (W originalQ), retaining the original q, W and c3. This conditional route does not use the graph invariant or assume its two projection transports, but it still requires a supplied SourceNaturality proof. It therefore distinguishes an alternative sufficient source contract from the full-PER validity result above; it neither constructs that contract unconditionally nor supplies fresh kernel acceptance. [SUB250-U20-122](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6544c631ce50b3637962dca29f0d652c3e2eb26139f4e853778166a81d8e3c1a/SourceFoldApplication.lean#L15-L62)

FoldNaturality supplies a conditional source route to that contract. Keep original Ctx and Form premises and original Has typings of n:N, f:X→X, g:Y→Y, h:X→Y, a:X and b:Y. With arbitrary actual HasE evidence of Rigidity, of h(a)=b and of the commuting square h(f(x))=g(h(x)) in X::Γ, it constructs HasE evidence of h(n f a)=n g b. The proof specializes the literal internal Uniqueness proposition to Y, supplies the mapped fold's zero law and transports its square evidence under the numeral binder using actual-E weakening. Setting b=h(a) recovers the exact earlier fold-naturality conclusion with one explicit extra rigidity premise. It does not replace SourceNaturality by a premise-free theorem, upgrade the original carrier and algebra typings to arbitrary HasE inputs, or supply an inhabitant of Rigidity. [SUB250-R81-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/66abf61f2374a7a782bbdf639d8b36f3cb5ad72e1d1cdae7cd66d373a5812926/FoldNaturality.lean#L76-L316)


### 9.3 Certificate acceptance is not a translation theorem

A separate finite-certificate calculus admits an arithmetic certificate rule. It retains its own original base rules and can certify identity between compiled unary expressions when a finite check accepts the certificate. Its literal certificate grammar is distinct from $`E`$; it does not acquire the extensional rules merely because both calculi discuss identity.

For the original expressions $`x`$ and $`x+0`$, the concrete certificate is the description with coefficient list $`[0,1]`$ and an empty exception list. Coefficients are in increasing degree order, so this denotes $`n\mapsto n`$. On the constant and addition fragment, the normalizer assigns tail data $`(0,[c])`$ to a constant, $`(0,[0,1])`$ to the variable, and adds coefficient lists componentwise while taking the maximum of their tail cutoffs. Thus the variable and its sum with zero both have tail data $`(0,[0,1])`$. Building their descriptions trims trailing zero coefficients and collects exceptions below cutoff 0; it changes neither coefficient list and collects none. The certificate verifier checks that both normalized descriptions equal the supplied description, so it returns true. The original base typings form the identity target, and the certificate rule supplies a proof of the same exact type $`\mathcal B`$. This finite computation does not need the normalizer's more general theorem for nested equality tests. [Normalizer and verifier][normalizer] [Exact accepted compiler pair][certificate-pair]

Therefore there cannot be a translation taking **every** closed certificate-calculus judgment to a closed $`E`$ judgment at the same type, even if the translation is allowed to change the proof polynomial arbitrarily. Applied to this accepted certificate, such a translation would produce the inhabitant of $`\mathcal B`$ excluded by Theorem 11. This is a logical consequence of the concrete certificate and the negative theorem; it does not establish reverse inclusion or an ordering of the two calculi as strict extensions. [Certificate grammar][certificate-syntax] [Exact certificate separation][certificate-separation]

Additional induction or dependent elimination rules define further proof systems. They must be assessed using their own grammar and soundness theorems. None of the nonderivability results in this chapter licenses carrying an old negative result over to a changed calculus. Conversely, success of a proposed extension does not retrospectively supply a proof in $`E`$ or make an owner adoption decision.

The separate Joint grammar retains explicit old-E inclusion constructors while recursively allowing Joint formation and typing in its rules. Its two added constructors are syntactic: dependent sum elimination takes a formed motive over the sum, a branch under the two-entry dependent telescope and a typed sum input; natural induction takes a formed family over N with typed zero seed and dependent step, returning the literal sectionPoly witness. Neither constructor asks for semantic validity. The authored mutual soundness proof handles these new cases through the imported full-PER sum-elimination and dependent-induction interfaces and derives no closed Bottom inhabitant. Raw still denotes the same open-term conversion relation, and the original endpoints remain Raw-distinct in that interpretation. These are dependency-relative claims for the separate grammar, not adoption into E, completeness, or newly obtained kernel acceptance. [NEXT-J12-163](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3adb4dc48b40befdfaef1db6b2e586a2a171ca5e05172eb752893ad92aeeab56/JointSyntax.lean#L9-L90) [NEXT-J12-114](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/31b121c690e0ab2da1896753b8f1ab35c679a62478328ad3a7f9a9499eaa9a8a/JointSoundness.lean#L7-L60) [NEXT-J12-114](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/31b121c690e0ab2da1896753b8f1ab35c679a62478328ad3a7f9a9499eaa9a8a/JointSoundness.lean#L113-L139)

The contextual discriminator places the positive typed identity and Raw refutation in one unchanged Joint context, [NoConfusion]. Weakening transports the closed Joint compiler identity into that context, while the literal variable at index zero supplies the visible assumption to the weakened Raw-negation witness. In the faithful full-PER interpretation, Raw identity between zero and one is empty, so the NoConfusion arrow admits the explicit environment cons I zeroEnv. Joint soundness at that same environment excludes every Bottom inhabitant in the context. Thus the source states typed equality of the original endpoints, refutation of their Raw identity, and consistency together without changing contexts between the claims. The semantic realization does not produce a closed HasJ proof of NoConfusion, identify typed with Raw equality or adopt Joint rules into E; the soundness and compiler dependencies remain imported. [AFTER750-F50-234](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/dadc4691f22e1be263aa07707bd63d73d2641526c895fc76fc7aaca14c09f0bd/ContextualDiscrimination.lean#L15-L81) [AFTER750-F50-247](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/de0e0ce434634d17f8f2aed92e188b520b55e9b99a5682ebefddabd783c7f30b/FaithfulRawNoConfusion.lean#L9-L81)

A separate selective soundness port fixes the grammar flags to FormX/HasX true false: dependent sum elimination is enabled and natural induction is disabled. Its formation and typing inductions use the homogeneous Henkin interfaces for the inherited cases; the sum-elimination branch combines hereditary instantiation of the formed motive with the imported semantic elimination theorem, while the induction branch is eliminated by its impossible permission flag. The resulting fundamental theorem and formation eligibility apply at admissible parameter valuations and supported contexts of that model. This gives a dependency-relative soundness construction for the sum-only selective extension, not soundness with induction enabled, a new nonderivability theorem, or adoption of either rule into unchanged E. [NEXT250-Q25-096](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/90817a13157273e3fc81a3b64d67a5e5a1ebed3ac92d1a6c977e3c8acd03d6ad/HenkinSelectiveSoundness.lean#L9-L60) [NEXT250-Q25-096](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/90817a13157273e3fc81a3b64d67a5e5a1ebed3ac92d1a6c977e3c8acd03d6ad/HenkinSelectiveSoundness.lean#L63-L124)

The Henkin sum component supplies the semantic interfaces used by that sum-only port. Given context and type laws and a Fundamental sum input, it constructs semantic eta at Id_Sigma(z,reconstruct(z)); with a lawful dependent motive and branch it transports the branch result from the reconstructed pair back to the original input. This is eta in the displayed relation, not unrestricted raw pair conversion or an inhabitant of the unchanged source calculus. Its SemSub condition separately preserves supported environments and related environment pairs. Those two clauses transport type laws, lift under term and impredicative type binders, and preserve every hereditary component law under substitution and typed instantiation. Context laws, admissible valuations and the imported interpretation/substitution equations remain explicit dependencies, without a new model construction or compiler verification. [T33-097](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f5cc19424e01b32f0409a29b307dab83d1518f9bc9f976677d0aa736baac81c1/HenkinSigma.lean#L9-L49) [T33-097](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f5cc19424e01b32f0409a29b307dab83d1518f9bc9f976677d0aa736baac81c1/HenkinSigma.lean#L51-L93) [T33-097](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f5cc19424e01b32f0409a29b307dab83d1518f9bc9f976677d0aa736baac81c1/HenkinSigma.lean#L95-L119)

The semantic substitution port makes its preservation premises explicit. SemSub(Gamma,Delta,sigma) sends each supported Delta environment to a supported Gamma environment and each related Delta pair to a related Gamma pair after interpreting every polynomial image, for every admissible type environment. TypeLaws and all hereditary component laws then transfer. Under a term binder it uses pup(sigma) and the substituted head type; under a type binder it weakens both telescopes but retains sigma, shifting the type environment instead. Instantiation additionally needs ContextLaws for reflexivity and a Fundamental argument. These are semantic term-substitution obligations, not permission to leave a separate type-image substitution unlifted, and they do not by themselves prove a syntactic source-judgment substitution theorem. The FullPER interpretation and binder equations remain imports. [L34-114](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fbe89439147400d7e3319077dc52d9e52988f9307ec7d707f4427c879fe52e9c/JointSubstitution.lean#L7-L58) [L34-114](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fbe89439147400d7e3319077dc52d9e52988f9307ec7d707f4427c879fe52e9c/JointSubstitution.lean#L60-L73)

The Joint controls witness genuine recursive reuse of the enlarged judgments. Sum elimination first supplies a closed Eta witness excluded in unchanged E; that witness can be the seed of a Joint induction section over the constant Eta family, whose old-E inhabitant would again imply the forbidden Eta inhabitant. More strongly, identity at Eta with that new witness as endpoint forms a new motive unavailable to old E. Sum elimination is then re-entered with this newly formed motive and a newly typed branch, and its result supports another nested identity formation. Thus these rules are not merely wrappers restricted to old formation and typing inputs. The same control keeps the ghost and its pair reconstruction distinct at faithful Raw while relating them at Sigma. It establishes neither raw eta nor minimality of induction, and its boundary and soundness imports remain dependency-relative. [NEXT250-Y25-158](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9d893e52fcad6b79274fd7b98ea221b6d894913a75332d4173f095ea61915188/JointControls.lean#L30-L92) [NEXT250-Y25-158](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9d893e52fcad6b79274fd7b98ea221b6d894913a75332d4173f095ea61915188/JointControls.lean#L94-L156)

The selective completion presentation makes the two additions independently switchable: its mutually recursive context, formation and typing judgments retain old-E inclusion and the explicit inherited formation and scope obligations, while sigmaElim requires the sum flag and natInduction requires the induction flag. PositiveRigidity isolates the decisive positive direction in unchanged E first: a supplied section of EqFamily(u), with an E-formed context and E-typed u:N→N, yields literal I at ResultAt(u) by symmetry, transitivity and product extensionality. It abstracts this implication in old E and applies that old function to a newly typed selective section, so no weakening or substitution theorem for the selective extension is needed for this transfer. Full dependent induction alone, with the sum flag false, then constructs the triple abstraction of I at Rigidity and, through the supplied original-Q typing and rigidity-to-identity implication, obtains the original compiler identity. The syntax alone is not a semantic conservativity theorem, and this positive induction-only result must not be confused with the separately retained soundness of the sum-only fragment. [NEXT250-Z50-219](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a81f32e343169f596dd4a00dac141b55e59034009c64efc272e054b596334a2b/SelectiveSyntax.lean#L12-L92) [NEXT250-Z50-213](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a6e5dad22d09c7ff70a45e478949b6d3988d0ac932fe94671db844aaea28ca6e/PositiveRigidity.lean#L14-L76) [NEXT250-Z50-213](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a6e5dad22d09c7ff70a45e478949b6d3988d0ac932fe94671db844aaea28ca6e/PositiveRigidity.lean#L78-L136)

The positive transfer additionally retains the exact fixed scalar witness. A structural induction maps every selectively enabled HasX derivation into the Joint grammar, carrying its formation, lookup, scope and extensionality premises and using the matching Joint constructors for the enabled additions. In the selective grammar itself, old typing k:T together with selective evidence of Id_T(I,k) feeds the original two-coordinate J motive; erased J conversion returns precisely c3:W(k). Applying this to the induction-only original-compiler identity gives c3:W(originalQ) with the sum flag false, and the syntactic inclusion transfers that witness, rigidity and the compiler identity into Joint. The source separately retains noninhabitation of those targets in unchanged E and uses the corresponding induction-only and Joint soundness models to exclude identity between the original endpoints at faithful Raw. Thus the positive fixed-witness transfer is neither semantic reflection nor adoption into E, and its stronger typed identities do not collapse the Raw boundary. All cited structural, original-Q and separation interfaces remain imported rather than newly executed. [A1000-S33-058](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ed24f22b0c4940f9883e7f04933db7c4f0fd644393602d405b934404be3c1596/PositiveTransfer.lean#L9-L51) [A1000-S33-058](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ed24f22b0c4940f9883e7f04933db7c4f0fd644393602d405b934404be3c1596/PositiveTransfer.lean#L59-L126)

TaggedSelectiveSoundness provides the complementary model-specific port for FormX/HasX with the sum flag false and the induction flag true. Its mutually recursive formation and typing inductions retain all inherited context, substitution, extensionality and J obligations. The sum-elimination case is unavailable by its flag, while the induction case uses the supplied dependent-induction semantics together with the seed and step interpretations and hereditary Church laws. This is soundness of the induction-only selective grammar in TaggedPER, relative to the imported tagged substitution and semantic results. It is not the sum-only Henkin port, soundness of both additions at once, or a general conservativity/eta theorem for the original grammar. [A750-T50-114](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c45b616b56c0ac754a0e360acc43e1bebecf2cea8f056eac5623ee5c68522e5a/TaggedSelectiveSoundness.lean#L9-L61) [A750-T50-114](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c45b616b56c0ac754a0e360acc43e1bebecf2cea8f056eac5623ee5c68522e5a/TaggedSelectiveSoundness.lean#L63-L125)

The separate schema-separation body treats admissibility over the recursively extended judgments, not merely old-E inputs. Sum-only judgments admit their full sum schema but not even the weak full induction schema; induction-only judgments admit induction but not the weak full sum schema. The first obstruction uses the original compiler equality family and a nonstandard Church element in the homogeneous model, while the second uses the sum-eta ghost in the faithful-Raw model. Each extension separately has no closed Bottom inhabitant. These arguments deliberately use different Raw interpretations, universal in the sum model and conversion-faithful in the induction model. They are dependency-relative nonadmissibility proofs, not identification of those models, adoption of either rule into unchanged E or a new kernel check. [AF750-Q4-175](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ce09cebcb67e70619a8516cda4d902fd215d91265a9717c948ecc9602a37ee64/SchemaSeparation.lean#L18-L62) [AF750-Q4-175](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ce09cebcb67e70619a8516cda4d902fd215d91265a9717c948ecc9602a37ee64/SchemaSeparation.lean#L64-L123)

The Raw-to-top diagnostic is only a translation of type syntax: it replaces Raw by Pi Bottom Bottom, preserves parameters and Bottom, recurses through products, sums and universal types, and leaves identity endpoints unchanged. Its structural equations commute with term substitution, weakening, instantiation, type renaming and mixed substitution, mapping the type-image substitution as well. It fixes finite TypeCode images and N, and transports motive, branch and dependent-step type expressions. These exact syntax equations do not translate source derivations or establish semantic faithfulness of a rival model. [NEXT-D8-197](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/404c2103ddd8f4662137fa920c1fc2842bec1d3c9c9071d9a8d8af2b8c8000cb/RawTopTranslation.lean#L13-L126)

A separate RawTopSoundness body adds semantic soundness to that diagnostic translation. Raw is interpreted as Pi Bottom Bottom, whose relation accepts every polynomial and has the hereditary laws needed by the induction. Lookup translation retains indices. Mutual arguments transport old formation and typing, followed by an actual Joint typing induction whose sum-elimination and natural-induction cases use the corresponding semantic interfaces. The resulting fundamental judgment keeps the original proof polynomial while translating its telescope and type; formation and context laws follow as well. This does not translate derivation trees into a new source calculus or make the model faithful to Raw conversion: the source expressly calls it diagnostic. Reflection, conservativity and fresh compiler acceptance are not supplied, and FullPER, substitution and semantic-constructor imports remain dependencies. [L34-123](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe8fca25835f69e87d32721ac5425ca7d3595b3408b2182dedbbbce56f13fa67/RawTopSoundness.lean#L4-L25) [L34-123](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe8fca25835f69e87d32721ac5425ca7d3595b3408b2182dedbbbce56f13fa67/RawTopSoundness.lean#L27-L149) [L34-123](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe8fca25835f69e87d32721ac5425ca7d3595b3408b2182dedbbbce56f13fa67/RawTopSoundness.lean#L154-L255)

ExplicitRawGap uses that translation for a more specific diagnostic. Composing it with the full-PER interpretation preserves the open carrier, conversion, quantification over all PERs, projection-based sums and Church N, but makes Raw universal. Its chosen no-confusion candidate is formed in old E and valid in the faithful interpretation, while the diagnostic interprets it as empty; diagnostic soundness consequently excludes a Joint inhabitant. Faithful soundness separately excludes the opposite Raw equality. This is a source-grammar completeness gap witnessed by a deliberately Raw-unfaithful interpretation, not a rival preserving the intended meaning of Raw, an inconsistency of the faithful model or permission to add a rule. The semantic candidate facts and the two soundness interfaces remain imported premises. [A750-T50-112](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c445a2c1d5f8115c11109e8498472dec5d920a93a61c6778061aa4a6ee8fa6ea/ExplicitRawGap.lean#L16-L51) [A750-T50-112](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c445a2c1d5f8115c11109e8498472dec5d920a93a61c6778061aa4a6ee8fa6ea/ExplicitRawGap.lean#L56-L106)

The retained rigidity discriminator separates semantic validity from source derivability. In the full open-term Church PER, an endomorphism preserving zero and commuting with successor is related to identity: standardness relates each supported input to a numeral in the Church PER, and induction fixes every numeral. The source develops validity of the fixed rigidity witness from this argument, while deriving noninhabitation of Rigidity in unchanged E from the original-identity obstruction. Soundness and the valid witness exclude an E inhabitant of its internal negation as well. These two source exclusions are not a claim that every semantic interpretation is complete. [B141-012](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/031cd0c8825f45a0dbedb015e79c1de16a21b80fe90695be9ed0cb5a55eae70b/RigidityDiscriminator.lean)

The corresponding semantic uniqueness statement is more general than the identity endomorphism case. Let A be any saturated PER, f an A-endomap, a an A-supported seed, and u a related map from the Church PER to A. If u at zero is A-related to a and u at every supported successor is A-related to f applied to its predecessor value, then u(n) is A-related to n f a for every supported Church input n. Standardness first relates n to a numeral inside the Church PER; induction proves the equation for that numeral, and relatedness of u transports it back. Related inputs n and m likewise give u(n) related to m f a. The contract mentions neither q nor fusion and asserts no raw equality of unapplied numerals or source-typed rigidity witness. Its standardness and numeral-computation interfaces are supplied imports. [A750-F50-010](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/af620d83295749a696674576c33c5b521b1f721ad9db5130125152fd8022e1f4/RecursorUniqueness.lean#L7-L49)

The Joint extension has a narrower positive conservativity result. Given an actual closed Joint typing n:N, complete development of the applied generic observation nfa and structural readback return a unique iteration count. The representative is an old-E Church numeral, and all supplied source and open-carrier iterator/seed applications agree with it. The old-E extractor remains definitionally unchanged on old inputs. This is applied observational conservativity, not raw conversion of n to that numeral or normalization of every reduction of n. [B141-023](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/054cb2f484e6078430854781ceebf69917601bb374a6bb1a952cd044ec984f7d/JointNumeralExtraction.lean)

The Joint extraction has a further typed, bidirectional endpoint. With actual closed Joint typings p:N and q:N supplied, equality of their extracted generic iteration counts is equivalent to existence of a Joint identity witness at Id_N(p,q). The positive direction weakens the endpoints into the fresh scalar context, introduces identity at their converted observations, then uses Pi extensionality twice and All extensionality; in particular it yields literal I at the identity with the extracted old numeral. The converse uses Joint full-PER soundness and injectivity of open iterations, so an arbitrary identity witness cannot identify distinct counts. Comparing the extracted naturals therefore decides this promised typed-identity problem. It does not decide arbitrary typing or inhabitation, assert raw conversion of an unapplied term to a numeral, or provide a new compilation result. [NEXT250-Y25-150](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9beab51f3fe8ffde00a3838989a46bc45fcedc441986987cb6cc20bfaf49d6f1/JointTypedCanonicity.lean#L46-L123) [NEXT250-Y25-150](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9beab51f3fe8ffde00a3838989a46bc45fcedc441986987cb6cc20bfaf49d6f1/JointTypedCanonicity.lean#L125-L175)

Its dependent-section construction also keeps its premises: a formed family over N, typed seed and step, a rigidity witness and a typed numeral input. The literal output is the second projection of the numeral fold on the total space, transported from its projected index to the requested index. A separate control forms an identity family whose endpoints syntactically vary with the index and whose new carrier is not old-E formed; neither its seed nor its step is old-E typable. Joint induction supplies its section and computation equations, but this reflexive family also has a direct section. It demonstrates the enlarged input scope, not necessity or minimality of the induction rule. [B141-029](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/06c346ba09a6079cf4deedd6ab1a187d40b8d914331f91a48526b83721707a24/JointInductionSectionCorollaries.lean) [B141-016](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/03f77315e6632e5a0c0de2f9a9da99f1bd41149988f0ba885db106536962315e/JointInductionControls.lean)

For dependent sum elimination, the retained review supplies a fixed eliminator only when the stated eta identity z=reconstruct(z) is supplied. Its raw pair computation and invariance under changing the proof argument need no typing or equality-of-proofs premise. A tagged ghost counterexample separately excludes the unrestricted eta schema and hence the weak and strong elimination schemas in the stated calculus. These are dependency-relative source developments; reading them supplies no new kernel or dependency-closure verification. [B141-025](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/058b8131979e092632413f48a2d5c8afb871d45ee3364f06ce0f0d520ff2e1ee/ConstructiveReview.lean)

The constructive source makes the original-source schema equivalence explicit. With formed context, sum, motive and branch and an original Has-typed sum input, a HasE eta witness transports the branch at the reconstructed pair back to the input. Raw SKI conversion erases that transport, and at a literal pair computes to branchAt d a b independently of the supplied eta proof. Conversely, choosing the formed eta motive and its canonical I branch extracts eta even from elimination without any computation clause. Thus these original-input eta, weak-elimination and computed-elimination schemas are equivalent; this does not provide eta unconditionally or extend the premises to arbitrary HasE inputs. A typed pair-computation identity additionally checks both endpoints independently and uses the separately proved raw conversion, without UIP. [NEXT-C8-054](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/254b95f0b02765d1b3018f256299af432083ac7f2bcdd0d4d99f538e50c861c7/Constructive.lean#L16-L79) [NEXT-C8-054](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/254b95f0b02765d1b3018f256299af432083ac7f2bcdd0d4d99f538e50c861c7/Constructive.lean#L82-L107) [NEXT-C8-054](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/254b95f0b02765d1b3018f256299af432083ac7f2bcdd0d4d99f538e50c861c7/Constructive.lean#L181-L240)

The constructive review adds an important quantifier distinction to this original-input equivalence. Context Γ, dependent fibres A and B, motive P, branch d and input z are universally quantified at their original Ctx/Form/Has premises; neither closed inputs nor constant motives or fibres are required. For each such input the eta schema supplies an existential proof polynomial e, and the forward transformation then uses the fixed syntactic expression elim d z e. This is uniform construction from a supplied witness, not a definable choice of witnesses or one closed source combinator inhabiting a type that internalizes every external schema instance. The dependent branch substitution is performed in the original calculus, and actual J reverses the eta identity and transports the reconstructed branch; general HasE substitution is not assumed or earned. The reverse construction needs only typing at the genuinely dependent eta motive, so raw computation is unnecessary for necessity. Proof-independent raw pair computation does not identify the proofs themselves. The review reports a fixed-term control and tagged-model nonavailability, preserving this positive conditional interface without adopting either schema or extending the original premises to arbitrary HasE data. Its linked modules and recorded Lean replay were not newly inspected or run here. [After4634 fourth25 source 78, lines 7–15](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/64e1a95c355de255412a9d67020266c0801f84110851602c83452b8bfa9c3ddd/REVIEW.md#L7-L15) [After4634 fourth25 source 78, lines 19–35](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/64e1a95c355de255412a9d67020266c0801f84110851602c83452b8bfa9c3ddd/REVIEW.md#L19-L35)

The actual-E port removes that original-input restriction while retaining every formation and typing premise. For each CtxE telescope, formed dependent sum and HasE-typed input z, a HasE witness of z=reconstruct(z) is equivalent to dependent elimination at that input for every FormE motive and HasE branch, even when the elimination conclusion asks only for inhabitation and no computation law. The forward direction transports the branch at the reconstructed pair along the reversed eta identity; the converse specializes elimination to the formed eta motive and its canonical I branch. The same equivalences hold uniformly as external schemas, and the constructed eliminator also erases to the branch on the projections. At an actual typed pair its computation has a typed propositional identity witness, with both endpoints independently typed. These constructions supply neither eta unconditionally nor a new source rule, and their imported structural and raw-computation facts are not freshly audited. [A750-F50-046](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b7d7cec79167623c3a53093d8bcdc96fd1c882437a0faf5583f00a1331fe1b82/FullESigmaElimination.lean#L20-L60) [A750-F50-046](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b7d7cec79167623c3a53093d8bcdc96fd1c882437a0faf5583f00a1331fe1b82/FullESigmaElimination.lean#L63-L155) [A750-F50-046](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b7d7cec79167623c3a53093d8bcdc96fd1c882437a0faf5583f00a1331fe1b82/FullESigmaElimination.lean#L157-L216)

The full-E boundary keeps the rigidity hypothesis available in the same actual telescope: with S=Sigma Raw Raw and R=Rigidity, it forms Γ=[S,R], types var0:S and var1:R, and invokes the retained tagged boundary to exclude EtaAt at var0. The supplied eta/elimination equivalences then exclude both weak and strong elimination there, hence their unrestricted schemas. Its inherited two-sided source-independence statement is specifically the absence of closed HasE witnesses of R→Eta and R→(Eta→Bottom). It reuses the existing model; the external schemas are not identified with a single source type, and no new model or import verification follows. [NEXT-D8-150](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/38d6d7eab3f9453de8f89870c5fc5deff83348aa966941fec588d15cc015872f/FullESigmaBoundary.lean#L11-L60)

The reverse directional separation is also model-relative: no closed actual-E proof inhabits Eta -> Rigidity or Eta -> (Rigidity -> Bottom). For the first obstruction, the componentwise Henkin sum model validates Eta but makes the diagnostic ResultAt(originalQ), and consequently Rigidity, empty; soundness sends a proposed implication to that contradiction. For the second, FullPER supplies simultaneous semantic witnesses of Eta and Rigidity, excluding the proposed implication to Bottom. Old-Has noninhabitation follows by inclusion. The Henkin eta step retains its carrier and dependent-fibre law premises, and neither model witness supplies a source inhabitant of Eta or Rigidity, semantic completeness, or unrestricted raw eta. Soundness and discriminator interfaces remain imported. [L34-119](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fcda14a453a363f3d51a62549ea3e67f3690d29b9889179fc4f55fe3f0be7a07/CompletionSeparation.lean#L17-L53) [L34-119](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fcda14a453a363f3d51a62549ea3e67f3690d29b9889179fc4f55fe3f0be7a07/CompletionSeparation.lean#L55-L91)

The retained branch compatibility source identifies Structural.pairSub, branchType and branchAt definitionally with their SigmaCompletion counterparts. More than an equality of names is retained: from CtxE Γ, an actual HasE branch d:branchType P under B :: A :: Γ, and HasE arguments a:A and b:inst B a, the imported structural substitution theorem gives HasE Γ (branchAt d a b) (inst P (pairPoly a b)). This preserves the exact dependent result type and the existing branch syntax. It is a branch-at-a-pair substitution interface, not unrestricted elimination at an arbitrary sum input or a new eta principle; its axiom-print commands are not fresh verification results. [NEXT-C30-144](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/372e4295f748bc5907bf599d47ce7cee9daee23a8c968b2c81faadee1380a565/RetainedCompatibility.lean#L7-L23)

The positive full-E sum controls separate several enlarged-input obligations. With D=proofId and E=extId, they exhibit CtxE [D] without original Ctx [D], a motive wk D that is not originally formed over the originally formed sum Sigma Raw Raw, an E-only branch even in the original two-Raw-variable telescope, and a closed E-only input at Sigma E Raw. The combined test supplies all actual-E formation and typing premises in [D], proves eta for its literal pair input, and applies elim_of_eta to obtain the constant-motive result D. Its raw pair beta law is retained independently of that E evidence. These controls demonstrate actual-E input scope, not that eta is necessary for these canonical-pair, constant-motive instances or that an unrestricted eta schema has been obtained. [SUB250-U20-147](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6a4a17bdc76a068fc4f0b60a8219177a9ea71fe90ab592662ca5703c3d4201bd/FullESigmaScopeControls.lean#L14-L113)

In the separate Joint calculus, the full sum-elimination constructor supplies the propositional eta identity for every formed dependent sum and every Joint-typed input, rather than taking eta as an extra premise. Its canonical pair branch and formed eta motive yield literal I at Id(z,reconstruct(z)). Given a typed identity of first components, dependent pair congruence transports the second component without changing its erased polynomial; reconstruction and identity composition then give fidelity of the whole package. For a closed Joint input z:Σ n:N.P(n), the retained extractor's index identity thus yields I at the identity between z and pair(numeral(count),snd(z)). A formed dependent consumer with the correctly typed branch can consume that extracted pair while retaining its exact original result type R(z), not only R of the representative. The final erased transport preserves the branch polynomial. This uses the supplied extraction interface and source J; it implies neither raw eta nor uniqueness of identity proofs, and does not transfer the result to unchanged E. [NEXT-J12-86](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2da1e6adf781d20e9d56cc9275f6532c53955d98da1706b16c92233ead8b0e03/JointSigmaFidelity.lean#L20-L89) [NEXT-J12-86](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2da1e6adf781d20e9d56cc9275f6532c53955d98da1706b16c92233ead8b0e03/JointSigmaFidelity.lean#L91-L119) [NEXT-J12-65](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/26891775232a3b8566cee2b7f67472c0aa9059b541e0d537a9db6e7613dda84d/JointNumeralFidelity.lean#L13-L111)

Separate proof-uniqueness controls distinguish identity evidence from explicit labels. Two bound variables at the same old identity type are source-identical while remaining different under unrestricted PolyConvPlus; a Joint-only identity carrier has the analogous typed result. In Joint, any typed observer from one fixed identity type into a fixed formed carrier identifies the two proof inputs. A closed numerical observer therefore has equal counts when both stated scalar-observation conversion certificates are supplied. Provenance can instead occupy a separate data component: the source types each labelled k as a pair of numeral k and evidence in Sigma N Id_Raw(I,I), and shows that an identity between two such packages forces equality of their labels. In particular labels zero and one cannot be identified. These are conditional typed source interfaces, not raw conversion of arbitrary proof terms or identification of all labelled data; the negative and numerical arguments retain their imported soundness dependencies. [SUB250-R81-074](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5c82146fa3fe931bd0be9ddc52d10482095ae5202c38ea12b860a0b5b1e8de46/ProofUniquenessControls.lean#L15-L124)

The original extensional calculus has a direct typed proof-uniqueness construction in arbitrary formed contexts. Its actual judgments are CtxE, FormE and HasE, despite a comment calling the transport Joint. With the stated family and endpoint typings, source J transports a term and its two K contractions preserve the erased polynomial; symmetry and composition then give canonical I at any inhabited identity type. A motive depending on the proof coordinate supplies I at Id_(Id_A(x,y))(e,I). Combining the two contractions gives I at Id_(Id_A(x,y))(e,f) for any two supplied HasE witnesses at the same identity type. This is propositional identity of typed proofs, not unrestricted raw conversion of e and f or identification of separate data labels. Formation, scope and substitution facts are imported, and the axiom-print requests are not received audit results. [NEXT250-S25-042](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/86fb13ba8e541daf18c98d184f1e871e99ecf43aad9abb39eb366a6e54c2c9a7/OriginalProofUniqueness.lean#L12-L43) [NEXT250-S25-042](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/86fb13ba8e541daf18c98d184f1e871e99ecf43aad9abb39eb366a6e54c2c9a7/OriginalProofUniqueness.lean#L46-L82) [NEXT250-S25-042](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/86fb13ba8e541daf18c98d184f1e871e99ecf43aad9abb39eb366a6e54c2c9a7/OriginalProofUniqueness.lean#L84-L130)

The separate Joint proof-uniqueness construction supplies the general typed result behind those controls. In any valid Joint context, an identity witness e:Id_A(x,y) can first be replaced by the canonical I at the same type using source identity symmetry twice. A motive that also mentions the identity-proof coordinate then uses source J to produce I:Id_(Id_A(x,y))(e,I); composing these contractions identifies any two witnesses e and f at that fixed identity type. The construction retains formation and endpoint typings and permits newly Joint-formed types. It proves propositional equality inside HasJ, not unrestricted raw conversion of e and f, equality of separate provenance labels, or translation of arbitrary HasJ derivations into unchanged E. The structural, symmetry and J interfaces remain imported dependencies, and the axiom-print requests are not received verification results. [NEXT250-Q25-082](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8e877b97c15aba2d3530c48b5a4ead75ff410a111fdb9ef5f1299aaed684ab27/JointProofUniqueness.lean#L11-L33) [NEXT250-Q25-082](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8e877b97c15aba2d3530c48b5a4ead75ff410a111fdb9ef5f1299aaed684ab27/JointProofUniqueness.lean#L35-L70)

The dependent extraction control tests a fiber that genuinely constrains its index, rather than a merely reflexive family. It uses P(n)=Σ e:Id_N(n,numeral 2).newMotive, forms and inhabits the Joint package built from the supplied count-two control, and proves that P(numeral 2) is not even old-E formed. Projecting an inhabitant at numeral 1 would give a Joint identity between the distinct numeral counts 1 and 2, so that wrong fiber is uninhabited. The first projection of the concrete package has count two, extraction returns two, and the same second-projection polynomial remains typed in P(numeral 2). This witnesses both the enlarged grammar and the need to retain the dependent index. It does not turn Joint inhabitation into old-E inhabitation, and the appended evaluation and dependency commands are requests, not observed outputs. [NEXT-R18-236](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/495ed6e77340d6c93aee9dcd807859b16b371a3074fc57086ec8034ea66ee98a/JointDependentControls.lean#L16-L117)

The dependent Sigma extractor supplies the underlying general source witness, not only the later fidelity controls. From an actual closed Joint typing z:Σ n:N.P(n), it extracts a natural count from the first projection’s generic scalar observation and obtains I at Id_N(fst(z),numeral(count)). Source J transports the literal second projection into P(numeral(count)); two K contractions erase the transport back to that same polynomial, whose scope is retained. NumeralFiber stores the computational count together with its observation conversion, index identity, second-projection typing and typing of pair(numeral(count),snd(z)). Any independently supplied finite observation conversion to iteration(k) forces count=k, without identifying fibre proof terms. An actual Joint branch under [P,N] then consumes the numeral and the preserved second projection by the simultaneous substitution [snd(z),numeral(count)]. Its result type is R of that representative pair; the separate fidelity argument is still needed to recover R(z). The construction imports typed canonicity and structural substitution and introduces neither raw eta nor a new typing rule. [NEXT250-E25-197](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a49bbaca2aba6ae131d6f1e5f1ba1ebd2926ff22f099b5d8c11f0fba67443f5b/JointSigmaExtraction.lean#L15-L47) [NEXT250-E25-197](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a49bbaca2aba6ae131d6f1e5f1ba1ebd2926ff22f099b5d8c11f0fba67443f5b/JointSigmaExtraction.lean#L49-L81) [NEXT250-E25-197](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a49bbaca2aba6ae131d6f1e5f1ba1ebd2926ff22f099b5d8c11f0fba67443f5b/JointSigmaExtraction.lean#L83-L107)

The closed Joint extraction-input provider exposes how both new rules enter the count-two control rather than assuming an old-E seed. Its input type is Sigma N newMotive, which is Joint-formed but not formed, and therefore not inhabited, in unchanged E. The pair of zero with I has this type by the supplied new-motive reentry proof. Actual Sigma elimination, using var1 in the genuinely new branch context [newMotive,N], produces the seed at N. The imported old-E successor supplies the step, and actual Joint natInduction forms the section, which is finally applied to the literal numeral two. This body proves Joint typing and closure of that composite input; the numerical extraction or identity-classification conclusion belongs to the separately retained downstream control, not to a fresh evaluator run here. [NEXT250-Z50-222](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a892efeffafd8fa8606dbed06093d821b4632cf71aed0c9e1057c03a2dae54eb/JointExtractionInput.lean#L16-L40) [NEXT250-Z50-222](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a892efeffafd8fa8606dbed06093d821b4632cf71aed0c9e1057c03a2dae54eb/JointExtractionInput.lean#L42-L80)


The independent uniqueness controls keep two interfaces separate. SourceUniqueness compares u(n) with n f a at arbitrary ambient context and generic carrier A only with typed seed and successor laws and an explicit HasE rigidity witness. The Joint control instead constructs the direct section’s zero and successor identities without mentioning a canonical section; its imported uniqueness theorem then compares that section with the canonical section for the same seed and step. These are dependency-relative source proof interfaces, not an adoption of Joint rules into unchanged E or a newly checked import closure. [B141-050](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/0a878ff5456935f38614ae9b1385e9254c03fc5cbc92a9a4f61a255ae8096fb5/IndependentControls.lean) [B141-054](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/0b9091d41331bdcf4ff58d1b07ca6507a4fc62b6cf55afbe0d8ae2a7e4e05432/JointRecursorControls.lean)

The generic source-recursor review supplies the construction behind that unchanged-source interface. Its fixed output is snd(n (totalStep(recTotalStep t)) (totalSeed z)) at Id_A(u n,n f a), under arbitrary well-formed ambient Γ, original Has typings for f:A→A, a:A, u:N→A, n:N and their zero and successor law evidence z,t, and an arbitrary HasE rigidity witness. The carrier A is the original type parameter, not an asserted theorem for every source-formed carrier. The constructed family RecFamily f a u has exactly those substituted endpoints. Church-zero conversion transports the seed equation, and original J-erased transitivity and congruence combine the induction identity with the supplied successor equation and Church-successor beta. Although the step erases to t n, its typing still uses the preceding identity; erasure therefore supplies no proof uniqueness or UIP. Typed projections build the step on Σn.RecFamily(n), and the existing dependent-section theorem produces the stated witness without an extra total-space certificate. A separate original PolyConv theorem identifies the uniform section application with its pointwise body for arbitrary raw arguments. These are the received review's construction and reported trust-zero checks, not newly read or compiled modules, an inhabitant of Rigidity, or completion of the source-internal universal uniqueness formula. [After4634 sixth25 source 139, lines 7–17](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6859e066f77b25abb1aeeb30cb86b9bfa0eaec2e690abbe403c5c8ddbf89131f/REVIEW.md#L7-L17) [After4634 sixth25 source 139, lines 19–23](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6859e066f77b25abb1aeeb30cb86b9bfa0eaec2e690abbe403c5c8ddbf89131f/REVIEW.md#L19-L23)

The Joint recursor-congruence component supplies the typed transport used before any uniqueness conclusion. With a Joint context, formed domain and codomain, a typed arrow and two typed inputs, source identity evidence yields canonical I at the identity of their images; the carrier need not be old-E formed. Its successorLawFamily states the ordinary equation u(succ n)=s n (u n), with no comparison to a canonical section built into that family. Instantiation identifies the exact dependent fibers, and applying arrow congruence to the curried step gives identity of step outputs in P(succ n). Section application and application at a fresh numeral variable retain their formation and weakening premises. This file provides these congruence and substitution interfaces, not by itself recursor uniqueness, a missing successor law, or translation into unchanged E. [T33-090](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f4e9f83137f667015167eb747fea6afb0a00227213a672c098a5b08a2e3d1106/JointRecursorCongruence.lean#L13-L35) [T33-090](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f4e9f83137f667015167eb747fea6afb0a00227213a672c098a5b08a2e3d1106/JointRecursorCongruence.lean#L37-L64) [T33-090](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f4e9f83137f667015167eb747fea6afb0a00227213a672c098a5b08a2e3d1106/JointRecursorCongruence.lean#L66-L94)

The UnitTransfer construction extracts another conditional source consequence. For Unit=∀α.α→α it lifts an originally typed u:Unit to the Church input K u and applies source uniqueness to a constant recursor and identity step. Pointwise identity followed by product and universal extensionality gives Unit eta when original-Has rigidity evidence can be weakened. It then abstracts the literal double-I term at Rigidity→Πu:Unit.Id(u,I) in every original well-formed context. Applying that already formed implication admits an arbitrary HasE rigidity witness while retaining the original Has premise for u, without postulating arbitrary HasE weakening. This supplies neither an inhabitant of Rigidity nor unconditional Unit eta, and remains relative to the imported uniqueness and structural interfaces. [AF750-Q4-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cd7ea123838e58294a078b1538be8003a022da6623a7f2d8753b2001072ded82/UnitTransfer.lean#L12-L166) [AF750-Q4-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cd7ea123838e58294a078b1538be8003a022da6623a7f2d8753b2001072ded82/UnitTransfer.lean#L168-L213)

Shared zero equations alone do not give recursor uniqueness. The separate Joint control types both constantZero=K zero and ident at N→N and supplies their identities at zero, but states that no Joint identity witness relates the two functions at that type. Applying a hypothetical function identity at numeral one and using the imported count-separation interface would force 0=1. The missing successor law is therefore substantive. Soundness is used in this independent negative control; it does not become an extra source rule, supply an old-E rigidity witness or identify the Joint and old-E judgment families. [SUB250-C20-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4cf58d5bc6d15a0dbb05b8e0fe2ede970865bec2caaae935a49d3f8fec393287/ZeroOnlyControl.lean#L17-L56)

For the Joint uniqueness interface, one generic-context successor-law derivation and an existentially packaged Pi law are equivalent: abstraction packages the former, and specialization at the newest variable recovers it from the latter. No additional law-uniformity assumption is introduced. The associated controls keep the actual identity premise in arrow congruence and require the two compared section laws to use the same successor operation; endpoint typing or a law for an unrelated operation cannot replace them. The canonical uniqueness conclusion can therefore consume an ordinary generic law and remains a Joint judgment after weakening into a genuinely newly formed context. These applications retain their imported uniqueness and structural dependencies, and their fail_if_success lines are authored controls, not observed rejection. Typed identity still does not imply raw conversion. [A750-F50-047](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b84d75e6881ba2fb4d65e9463cc2d7eb7a920f1c9ef3b48f1ddaac9dc00c3e0e/IndependentControls.lean#L15-L76)

The canonical Joint recursor provider supplies the law witness consumed by uniqueness rather than postulating a family of chosen proofs. From the actual Joint context, formed family P over N, seed and dependent step, it weakens into the generic numeral context, applies the successor computation theorem there, and abstracts that one proof to a section of the successor-law family for sectionPoly(p,s). Formation of that family is built from the typed section and step. Combining this canonical law with the supplied zero and successor laws of any other Joint-typed section yields identity with the exact canonical section. The construction retains the imported induction, renaming and uniqueness interfaces; it neither turns unrelated pointwise existence into a source function nor supplies raw successor conversion or an unchanged-E induction rule. [A750-S50-063](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b9640895a24d5005b0622168a7d215bde58e504e9b5abbcdad720a3cb04e7712/JointCanonicalRecursor.lean#L13-L38) [A750-S50-063](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b9640895a24d5005b0622168a7d215bde58e504e9b5abbcdad720a3cb04e7712/JointCanonicalRecursor.lean#L40-L72)

The source computation laws also distinguish zero from successor. The literal section’s zero identity is already in Has. Its successor identity is propositional in HasE and requires an explicit typed Rigidity witness: the projected fold index is related to the input, and typed dependent action transports the comparison into P(succ n). Both endpoints are formed and typed in that fiber, including the converted left endpoint. Erased-J computation does not identify rigidity paths or establish uniqueness of identity proofs. This is the conditional source interface, separate from the Joint section and uniqueness interfaces. [B141-102](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1462a229392c9804484cdb3239af1cf417b842b0012d1e41a680dd41b4522b9f/ComputationLaws.lean)

The Joint successor law has a concrete raw-conversion boundary. Take the zero seed, step K and open numeral variable var0: the two literal endpoints sectionPoly zero K (succPoly var0) and K var0 (sectionPoly zero K var0) admit a Joint identity in context [N], yet the source states that they are not PolyConvPlus-convertible. For the latter separation it interprets the free variable by the operational element nu; applying the same observer yields distinct atoms a1 and a0. That valuation is used only to refute unrestricted raw conversion and is not asserted to realize the Joint context [N]. The typed propositional equation and the raw separation therefore have different premises and remain compatible. Both arguments retain their imported soundness and operational dependencies, without a new compilation result. [SUB250-U20-171](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6ee126a68672dde6042b3298351067bf5cb76c3224a2966857010901c45b277f/JointInductionRawBoundary.lean#L14-L75)

The Joint structural interface makes the binder bookkeeping explicit: branch substitution lifts twice in the branch term and once in its motive, while sectionPoly commutes with ordinary polynomial substitution; term-variable renaming is the corresponding variable-image specialization. Its scoped constructors retain the stated input scopes. In the separate Joint calculus, induction supplies the literal section from a formed family, seed and dependent step without an external rigidity premise; the successor identity uses rigidity already derivable there and lives in P(succ n), not raw successor conversion. The comparison motive is Id_P(u(var0),v(var0)) with both functions weakened into the numeral context. Induction and Pi extensionality identify u and v only after a zero witness and a dependent induction-step witness for that very comparison family are supplied. Algebra laws are not silently assumed to generate that step. These source interfaces retain their structural, extraction and positive-transfer imports and neither extend unchanged E nor establish fresh kernel acceptance. [NEXT250-T25-050](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/883150d231c939b6ec5b18bc4cd40f52e528c6b41842098e225b15812c563153/JointCompletionAlgebra.lean#L11-L49) [NEXT250-T25-050](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/883150d231c939b6ec5b18bc4cd40f52e528c6b41842098e225b15812c563153/JointCompletionAlgebra.lean#L51-L145) [NEXT250-T25-053](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/88fd210d38fdcd5d1b761988b5749fe6a244ecbe4457c013878c9f275827f2db/JointInductionLaws.lean#L15-L69) [NEXT250-T25-053](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/88fd210d38fdcd5d1b761988b5749fe6a244ecbe4457c013878c9f275827f2db/JointInductionLaws.lean#L71-L104)

The Joint recursor-uniqueness construction derives that comparison step from actual matching algebra laws. Given CtxJ Gamma, a family P formed over N, typed seed p and dependent step s, and two typed sections u,v:Pi N P, assume a typed zero identity from each section to p and a typed successor-law section for each using the same s. Typed congruence transports the comparison-family induction hypothesis through s, and the two successor laws identify its outputs; the zero laws supply the comparison seed. Induction extensionality then gives canonical ident at Id_(Pi N P)(u,v). Actual successor-law derivations in the generic numeral context suffice because Pi introduction packages them. Arbitrary pointwise existence or laws for unrelated operations do not suffice. The conclusion is Joint source identity, not raw conversion or a new unchanged-E induction rule, and its congruence/structural/induction dependencies remain imported. [L34-121](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe105ad62367810413ddb320d959e77e20ddda452f537f2890d6090472a3684a/JointRecursorUniqueness.lean#L15-L44) [L34-121](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe105ad62367810413ddb320d959e77e20ddda452f537f2890d6090472a3684a/JointRecursorUniqueness.lean#L48-L96) [L34-121](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe105ad62367810413ddb320d959e77e20ddda452f537f2890d6090472a3684a/JointRecursorUniqueness.lean#L101-L128)

The old-E total-space construction also packages the conditional section as one source function. Given a formed context Γ, a family P formed over N :: Γ, a seed p at P(0) and a dependent step s, weakening and abstraction give the literal term abstract(sectionPoly(pren Nat.succ p)(pren Nat.succ s)) the HasE type Rigidity → Π n:N.P(n). The scoping proof for sectionBody additionally assumes a typed input n:N; sectionPoly discharges that numeral binder internally. Both scoping arguments use the formed context and family, typed seed and dependent step without a rigidity witness. The typing proof of the section still uses that witness before abstracting it. This neither supplies a closed inhabitant of Rigidity nor adopts Joint induction into E. The result remains relative to the imported total-space and dependent-section interfaces, without a new kernel or dependency-closure check. [NEXT-U11-243](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/4aa321371591d7f6506de3ac91e8e787c296b4582b352236cc6d7a18183d2f2c/FullEUniformSection.lean)

A separate Plotkin–Abadi comparison locates a positive transport in an added logic over System F. Its equations t=_T u are formulae, not object-language identity types; definable binary relations, relational universal instantiation, logical βη/congruence and a parametricity schema for arbitrary polymorphic variables are additional resources. For a type expression T[V,W] negative in V and positive in W, u:∀Z.T[Z,Z], h:A→B and G=Graph(h), parametricity gives T[G,G](u A,u B). The elementary relations (eq_A⇒G)(id_A,h) and (G⇒eq_B)(h,id_B), applied through the Logical Relations lemma to the sign-respecting map operation, yield T[eq_A,eq_B](T[id_A,h](u A),T[h,id_B](u B)). Identity Extension then gives equality of these two values in T[A,B]; logical extensionality packages the evaluation composites. The Logical Relations lemma alone retains a premise for every free term variable and cannot supply the arbitrary u’s self-relatedness. Identity Extension’s universal-type converse itself uses the added parametricity schema. These are the received report’s typed expansion of the paper’s p.8 argument, not an axiom-free System F derivation or an unchanged-HasE inhabitant. Its citation coordinates are the sixteen-page author version’s PDF pages, not guessed proceedings pagination; no primary PDF was newly inspected here. [After4384 source 198, lines 7–112](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5c795603143517b37cf23a5014255175ba75e72c63deed0563cdb0e1b95483d4/research.md#L7-L112) [After4384 source 198, lines 114–163](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5c795603143517b37cf23a5014255175ba75e72c63deed0563cdb0e1b95483d4/research.md#L114-L163)

For N=∀X.(X→X)→X→X, the same added schema gives a shorter constructive Church argument. If h:A→B intertwines f:A→A and g:B→B, the graph relation G(a,b)⇔b=h(a) relates their steps and the bases a,h(a). Parametricity of arbitrary n:N therefore gives h(n A f a)=n B g(h a), without Identity Extension or extensionality for this pointwise equation. With zero and succ the ordinary f-first Church constructors, put reify(n)=n N succ zero. Taking h=fold(X,f,a), whose algebra laws are β equalities, gives reify(n) X f a=n X f a. Logical term/type extensionality and η then give reify(n)=_N n; this is not β reduction of an arbitrary variable. Any other h:N→X obeying h zero=a and h(succ m)=f(h m) satisfies h(reify(n))=n X f a, so the reification identity and function extensionality make it equal to fold(X,f,a). Thus the one-zero/one-successor algebra has the stated unique fold up to that logic’s equality. The report labels this a complete independent reconstruction, not an omitted Church proof recovered from Plotkin–Abadi. It supplies neither source-dependent elimination nor object-level identity without a separately proved translation or reflection; semantic transfers must admit the graph relations actually used. [After4384 source 198, lines 165–265](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5c795603143517b37cf23a5014255175ba75e72c63deed0563cdb0e1b95483d4/research.md#L165-L265) [After4384 source 198, lines 304–317](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5c795603143517b37cf23a5014255175ba75e72c63deed0563cdb0e1b95483d4/research.md#L304-L317)

The reconstruction also gives logical unary induction for this Church signature. For a well-formed predicate formula P on N with P(zero) and P(m)⇒P(succ m), the allowed relation R(u,v)⇔P(u) relates the bases and steps. Parametricity of n yields P(reify(n)); substitution along the preceding logical reification identity yields P(n). This is a positive logical theorem, not an inhabitant of Πn:N.P(n) when P is a dependent type family in another calculus, and it does not settle general unary induction for arbitrary positive type constructors. The report separately identifies a version-bound printed defect on author-PDF p.13: closure(ρ) cannot imply ∀x,y:μF.ρ(x,y) from the stated least-relation result and Identity Extension. The supported conclusion is x=y⇒ρ(x,y), equivalently ∀x.ρ(x,x). Taking ρ as equality meets closure but makes the printed off-diagonal conclusion identify all elements, including distinct Church numerals in a parametric model. The report says its visual inspection confirmed that display; this consolidation does not renew that inspection or attribute the correction to a later edition. Predicate/graph admissibility and source internalization remain explicit transfer obligations. [After4384 source 198, lines 267–317](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5c795603143517b37cf23a5014255175ba75e72c63deed0563cdb0e1b95483d4/research.md#L267-L317)

The retained ancestry note reports a bounded comparison with Krishnaswami and Dreyer’s 2013 “Internalizing Relational Parametricity in the Extensional Calculus of Constructions.” It identifies the classical total-space iterator for dependent induction in §5.3 and semantic projective Church pairs in §5.2, while keeping semantic realizability distinct from existing syntactic derivability. This is ancestry for the construction, not a new invention or a transferred HasE theorem: the compared calculus includes equality reflection and uniqueness of identity proofs, and its encoded Sigma and quasi-PER setting differ from the present primitive Sigma and explicit erased J. The note’s reading excludes appendix proofs, and the detailed total-space proof is deferred in the compared passage. No new primary-paper inspection or automatic import of its model-valid equations is claimed here. [AFTER3884-FIRST25-S18, lines 3–13](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/28d6ea70f2d6ad2fdb5bc7375a6ca23b2505fe8554220997098d72f2ba551476/NOTE.md#L3-L13)

The actual-E computation-law port keeps CtxE, FormE and HasE premises throughout, rather than restricting the family, seed and step to the old Has fragment. Erased transport retains the same proof polynomial at the changed dependent fiber; dependent action also admits a separately scoped left endpoint convertible to the original application. The literal section’s zero identity needs the formed E context and family and E-typed seed and step, but no rigidity witness. Projection back to the supplied input and the successor identity additionally require an E-typed Rigidity witness and n:N; the latter returns existential identity evidence at P(succ n). Thus the zero law and the rigidity-dependent successor law extend to the full actual-E input interface without supplying Rigidity, raw successor conversion or proof uniqueness. These are source constructions relative to imported structural and total-space lemmas. [NEXT250-F25-006](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7ee81cb46bfb8a86253844efbb68ffe170cd43e1c0862fef74d0831170b110db/FullEComputationLaws.lean#L13-L39) [NEXT250-F25-006](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7ee81cb46bfb8a86253844efbb68ffe170cd43e1c0862fef74d0831170b110db/FullEComputationLaws.lean#L118-L196) [NEXT250-F25-006](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7ee81cb46bfb8a86253844efbb68ffe170cd43e1c0862fef74d0831170b110db/FullEComputationLaws.lean#L200-L269)

The corresponding full-E section construction keeps the enlarged input interface throughout. From CtxE Gamma, FormE P over N::Gamma and an E-typed dependent step s, uncurrying gives an E-typed total-space step over total(P)::Gamma. With a seed p:P(0), such a step d, r:Rigidity and n:N, the total-space fold is typed at total(P); projected-fold identity and rigidity identify its first projection with n. Dependent transport then erases by the displayed K conversions, so the literal term snd(n (totalStep d) (totalSeed p)) itself has type P(n). Substituting uncurriedStep(s) gives the curried corollary. This supplies neither a Rigidity inhabitant nor an unconditional E induction rule, and retains the imported structural, projected-fold and transport interfaces. [L34-105](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f7d0f3e22a9ec26d3bc8ba2ff143458990b6b985df62e296cfd8f30a30093225/FullESectionCorollaries.lean#L17-L53) [L34-105](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f7d0f3e22a9ec26d3bc8ba2ff143458990b6b985df62e296cfd8f30a30093225/FullESectionCorollaries.lean#L56-L94)

The constant-family scope control makes the full-E enlargement nonvacuous without claiming rigidity is always necessary. Its family is wk(proofId), literally proofId and fixed by substitution, with seed ident and step abstract ident. The family, seed and step have actual-E derivations, while the imported original-image exclusions rule out old formation and old-Has seed or step derivations. The full-E uniform theorem therefore applies to genuinely enlarged inputs. Yet this particular constant family has the direct section abstract ident without Rigidity, and its zero law also omits that premise; only the displayed generic successor control takes r:Rigidity and n:N. The scope exclusions and computation laws remain imported, not freshly audited. [L34-132](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ff8516657b6c04b11a8f1d6d498d1bf8d603b19073a69e456dae5816bcbbed59/IndependentScopeControl.lean#L15-L59) [L34-132](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ff8516657b6c04b11a8f1d6d498d1bf8d603b19073a69e456dae5816bcbbed59/IndependentScopeControl.lean#L62-L84)

The full-E induction control makes the enlarged premise scope concrete. It takes family(n)=Id_extId(iterateAt(n),iterateAt(n)), where iterateAt(n)=n ident ident, and supplies actual-E formation, a reflexive seed and a dependent step. The zero and successor instances are literally different syntax, yet the imported no-original-image result excludes the old Form family premise and any old Has seed or step of those indicated types. The full-E theorem consequently applies outside the predecessor's original input scope and yields the conditional Rigidity→Πn:N.family(n) section. This example does not show that rigidity is necessary for that particular family: the same source constructs a direct section abstract ident without a rigidity premise. Its contribution is discrimination of input judgments and real syntactic index dependence, not a closed rigidity witness or a transfer of Joint rules into unchanged E. [R134-011](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e0443e24e078a13619c325547920e472ad884f68bddddb10cca4173ec44f9603/FullEInductionControls.lean#L15-L68) [R134-011](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e0443e24e078a13619c325547920e472ad884f68bddddb10cca4173ec44f9603/FullEInductionControls.lean#L69-L105)

The uniform-section port separately retains actual Joint premises throughout. From CtxJ Γ, a FormJ family over N::Γ and Joint-typed seed and dependent step, it obtains the shifted family by weakening the total Sigma type and forms the literal section body through its fold and projections. A supplied Joint-typed Rigidity witness then gives HasJ Γ (sectionPoly p s) (Pi N P). The scope of that same section polynomial needs no rigidity witness. Abstracting over a newly introduced rigidity variable consequently gives the exact shifted section at Rigidity→Pi N P. This is a judgment-specific total-space construction for recursively Joint-formed families and newly typed inputs, not a replacement of those premises by old E, an inhabitant of Rigidity in every context, or an unqualified raw computation law. [NEXT250-Z50-220](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a8365ff8cb9d65d00051c9dc363bbe573867ddf058a8c4e78a4935736430f2e0/JointInductionUniformSection.lean#L13-L30) [NEXT250-Z50-220](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a8365ff8cb9d65d00051c9dc363bbe573867ddf058a8c4e78a4935736430f2e0/JointInductionUniformSection.lean#L32-L62) [NEXT250-Z50-220](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a8365ff8cb9d65d00051c9dc363bbe573867ddf058a8c4e78a4935736430f2e0/JointInductionUniformSection.lean#L64-L82)

The separate section-application lemma connects that uniform polynomial to its pointwise body: for all polynomials p,s,n, raw PolyConv relates sectionPoly(p,s) applied to n to sectionBody(p,s,n). Its authored beta proof uses substitution/renaming naturality and the imported closedness of successor and zero. No typing or rigidity premise is needed for this raw equation, but it neither gives the conditional section its missing rigidity witness nor replaces the separately typed zero/successor laws. [NEXT-C8-227](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/47153681df6d0e6487871d1c63883163550f59f7e001c608892de235897efed6/SectionApplication.lean#L12-L21)

The converse controls also state two closed source implications between the unchanged Rigidity and internal Uniqueness formulas: the first uses abstract uniqueUniformProof, and the converse uses the literal fourfold abstraction of ident. The natural-number instance retains Ctx, a HasE Uniqueness witness and base Has typings of the endomorphism and its zero/successor laws; the displayed endomorphism consequence with base Has Uniqueness has the exact orientation I=u. These are supplied-evidence interfaces, not an unconditional inhabitant of either principle. The separate Rigidity controls retain arbitrary-context applications to the original compiler endpoints, invariance of the closed formulas under all polynomial substitutions into the types and the literal evidence-variable order. Their imported semantic-validity and two-sided source-independence statements remain distinct from those source implications. [research/t20-v6-20261012/sources/21453bd7719ed193a394fd377632714b815582d9fb46bc05da51d88ca0014378/IndependentControls.lean:8–32 at ffca0abdf25079ef7639fe19776a21db60272fc4] [research/t20-v6-20261012/sources/1b31327a97820d3941105a309efe151639daa1c4bc94c26c67f3d94883e44787/IndependentControls.lean:11–58 at ffca0abdf25079ef7639fe19776a21db60272fc4]

The independence transfer for internal Uniqueness uses actual source application and composition, rather than a general substitution assumption for arbitrary HasE derivations. With the carrier types formed, composeE constructs S(K f)g from the source S and K rules. Applying Uniqueness→Rigidity to a hypothetical closed Uniqueness witness contradicts the imported Rigidity noninhabitation theorem. Composing a hypothetical Uniqueness→Bottom witness with Rigidity→Uniqueness similarly contradicts the imported absence of an internal negation of Rigidity. Both sides therefore have no closed HasE witness, and the corresponding Has statements follow by inclusion. These are dependency-relative noninhabitation transfers for the exact source formulas, not an inhabitant of either principle or a newly established semantic or kernel result. [AFTER750-F50-235](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/dadf79deae58ea8b688733b162ba7976c41f7659167da12800fc007bdb136cb1/UniquenessIndependence.lean#L11-L67)

The weak-induction converse concerns an external admissibility schema, not an added source type. WeakInductionAt Γ asks only for a HasE section of every family formed over N::Γ with actual-E zero seed and dependent step; it imposes no computation law. Applying it to the equality family u(n)=n and then using actual-E product extensionality makes a supplied zero/successor-preserving endomorphism rigid. The single generic context [StepAt(var1),ZeroAt(var0),N→N] suffices to abstract a closed rigidity proof. Thus the global weak schema, its instance at that generic context and existence of a closed HasE Rigidity witness are equivalent, and the imported rigidity noninhabitation excludes both schemas. At a general formed Γ, equivalence with a Γ-rigidity witness requires weak induction at every well-formed finite telescope extension of Γ, not merely at Γ itself. These are source-relative metatheorems, not an internal negation of the schema or a new kernel result. [SUB250-R81-138](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6817015986cf36c0a36bb4affd6f608c432f22215a532e848304be88ac519684/InductionRigidityConverse.lean#L24-L276)

The polymorphic unit review fixes a different endpoint from the raw unit probe: UnitTy is All α.(α→α), and UnitEta is Πu:UnitTy.Id_UnitTy(u,I). It imports the closed double-abstraction witness for Rigidity→UnitEta, then explicitly applies that witness in any original formed context to arbitrary HasE rigidity and unit evidence, retaining FormE premises for both eliminations and the identity target. This route does not reflect HasE evidence back into original Has. The companion binder helper has its own original-evidence restriction and cannot be substituted merely because its conclusion looks similar. The source freezes these types and applications but supplies no new proof of the imported closed implication or observed axiom readback, and it does not remove the rigidity premise. [A750-S50-057](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b911e3fba82b8a49deb2fef18ff0a46b1451dee6a52183d77ff28c89f42a378b/UnitReview.lean#L6-L35) [A750-S50-084](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bde07c7af3060d1ab9ba237f8b823a912271c3464e7921b32ae841f144d9885c/UncertifiedBinderMustFail.lean#L3-L6)

### 9.4 What the result contributes

The worked example separates several obligations that are easily conflated in formal reasoning:

| Question | Result established here |
|---|---|
| Do the literal programs agree on every displayed Church numeral? | Yes, by the pair-state induction. |
| Does a generic Church variable satisfy the Raw unit probe? | Yes, by a source identity-elimination proof. |
| Can arbitrary proof-polynomial choice be removed from the compiler identity problem? | Yes: it is equivalent to the exact fixed witness $`c_3:W(q)`$. |
| Does this yield bounded or syntax-directed proof search? | No; dependent type justification can survive erased proof computation. |
| Is the literal compiler identity valid in the full open-term PER model? | Yes, with proof by a fresh orbit and exact compiler transport. |
| Can identities between supplied closed Church terms be decided? | Yes, by their computably extracted unique counts. |
| Does that procedure decide typing or arbitrary type inhabitation? | No such conclusion follows. |
| Is there a closed $`E`$ proof of the universal scalar law or function identity? | No, by a concrete inhabited whole-rule countermodel. |
| Is there a closed $`E`$ proof of either internal negation? | No, by the complementary full-PER model. |
| Does arithmetic certificate acceptance imply an endpoint-preserving translation into $`E`$? | No; the exact accepted identity is a counterexample. |

These are mathematical results about an explicit representation of proofs and programs. They show both the usefulness of extensional proof rules and the limits of deriving general witness principles from erased computation. They supply no direct theorem about metaphysical grounding, collective cognition, or an unfinished noetic-field research objective. Such applications would require a separate, explicit interpretation and its own evidence.

The received P01 literature comparison locates earlier model proposals against more specific realizability results without identifying them with this chapter's later whole-calculus PER constructions. It attributes to Pistone, On completeness and parametricity in the realizability semantics of System F, arXiv:1802.05143v5, Theorem 5.21 the implication from C-realizability to C-invariance for an adequate F-closure satisfying SU/SA/SS, any type and a closed term; that theorem has no positive-type restriction. Its Theorem 7.1(i) additionally assumes C≤βη-closure, a closed βη-normal term and a positive type, and connects realizability, βη-invariance and βη-dinaturality with a typed M₀ that η-reduces to M. The β version in 7.1(ii) uses C≤β-closure, β-normality and the specified ∀⁺_P class to conclude typing of M itself. The report also distinguishes those closure semantics from full Reynolds semantics and records Proposition 5.23's identity-extension counterexample. Its fixed-environment K example does not test universal unary interpretability, and its divergent Ω example with a rigid empty primitive does not contradict these conditional implications. No C-closure/model-transport proof was supplied by that historical comparison, and target beta equality cannot silently replace canonical raw-SKI conversion. This is an attributed, version-and-locus-qualified comparison, not a fresh reading or independent verification of Pistone's paper. [AFTER3884-FOURTH25-088](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/2e349f5bafb97c6827bbaaf148308f1e1d45f632c4d168981340097260d7c515/LITERATURE_COMPARISON.md#L3-L13)

The same comparison keeps three other transfer contracts distinct. Girard, Lafont and Taylor's Proofs and Types, chapter 14 §14.3, supplies the reported System-F normalization comparator; a port to the historical Curry-style target still needs a matching annotation/erasure bridge or Curry metatheorem, the rigid-atom extension and subject reduction. This does not withdraw the separately established normalization and nonnormalization results at their own source interfaces. Clairambault and Dybjer's definitions 3–5 require substitution-stable identity, Sigma and Pi operations, Pi beta and eta, and extensional identity types; resemblance to a dependent syntax does not supply those premises or a biequivalence. The targeted Speight–van der Weide arXiv:2602.08846v1 reading covers Proposition 4's abstraction equation, Definition 21/Theorem 22's modest-set/PER account and Example 23's Cartesian/linear universe decoders. Those relational decodings differ from the retained raw-program Code proposal, and an applicative abstraction equation does not establish either local compiler's congruence under raw conversion. The record supports these named partial comparisons, not a complete manuscript reading, a replay of its Rocq development, or automatic categorical-model adoption. All four literature comparisons are inherited source reports with their reading limits intact. [AFTER3884-FOURTH25-088](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/2e349f5bafb97c6827bbaaf148308f1e1d45f632c4d168981340097260d7c515/LITERATURE_COMPARISON.md#L15-L35)

<a id="witness-metadata-and-repair-boundaries"></a>

### 9.5 Corrected metadata is not a changed proof witness

The scalar provenance-correction guide explicitly says that preserved predecessor metadata falsely alleged a historical scalar receipt/object mismatch. It assigns those old claims a correction-evidence role and states that the original proof and review evidence remained valid and unchanged. That metadata must not be revived as a current defect in the scalar witness of §4. The guide itself does not supply the correction record or a fresh inspection of the original objects; its contribution here is the exact reported status of the allegation. [GUIDE105-G027]

A separate candidate guide distinguishes actual repair from replacement of a test surface. Its type-space proposal required a complete exact original body and a criticized-passage guard; a receipt, not the existence of a proposal, determines whether that guard succeeded. Its modal-support iterator repair belongs to a preserved interrupted attempt and still requires the original helper, tests, candidate and direct-world oracle to be reconciled. A newly written finite-model suite elsewhere cannot certify that the original helper was repaired. These are source-specific pending repair obligations, not additional theorems about the calculus or reasons to rewrite the accepted witness arguments. [GUIDE105-G006]

A later implementation-qualification report supplies a concrete source-bound reproduction for that historical modal-support obligation. For one conjunctive support mask 3 on two sources, the minimal cuts are 1 and 2. The valid absence downset {0,2} gives false with reusable set input, but iter([0,2]) gives true: searching the one-shot iterator for missing cut 1 exhausts it before cut 2 is tested. The report assigns this false necessity answer to the exact historical modal_support.py with SHA-256 08f03eaf860610bdc575761f16174536f13819c8bc5d2daa679e2bceab00421f. The supplied suite uses re-iterable sets, so its success does not cover the declared Iterable interface. This attributed reproduction was not rerun here, and no repair is thereby adopted. The contracts.py and DAG repairs have different identities; the missing R3 state remains unverified. The result neither refutes the set-theoretic theorem nor shows that a current or unreceived successor module retains the defect. [AFTER3384-FOURTH25-091](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/operational_successors/MODAL_FRONTIER_IMPLEMENTATION_SCOPE.md#L19-L27)

A different, small patch repairs the representation of dependency parents used by repeated reachability scans. The declared interface accepts Iterable parents; the added line first materializes each parent collection as a set, then performs every scan against that same map. The distinction matters for single-use iterators. In a finite dependency map visited in the order c then b, give c the one-shot parent iterator (b), b the one-shot iterator (a), and start with changed set {a}. The unmaterialized first pass consumes both iterators and adds b; the second pass sees no parents and misses c. Materialization retains b as a parent of c for the next pass, recovering {a,b,c}. This is an elementary explanation of the displayed diff under finite, stable input, not a test execution. It neither authenticates the declared dependency edges nor proves that the patch was applied to its named original, and it does not discharge the separate interrupted modal-support repair above. [AFTER1384-S8-134](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3423508f5911e2421ac1c9b2181861728a9254394b065ae578b2527224442649/ITERABLE_REPAIR.patch#L1-L14)

The narrow iterator review sharpens the affected scope of that repair. It reports that the direct affected_nodes interface accepted parent iterables and could lose a transitive descendant after consuming a one-shot iterator, but that replay_dag already materialized the parents before calling it. The ordinary replay path was therefore not exposed to this particular consumption defect. Materializing adjacency as sets preserves finite reachability because multiplicity and order do not affect that target; it does not validate the declared dependency graph or arbitrary callbacks. The review reports an independent outgoing-edge traversal comparison on all 1,024 forward-labelled four-computed-node DAGs with one primitive source, with 516 original mismatches and none after correction. It also distinguishes a genuinely optimized test process from an optimized launcher: invoking a wrapper with −O does not by itself pass −O to a child command that omits it, absent an inherited optimization environment setting. Its separate direct optimized unittest run supplies the reported 55-test evidence, with unittest assertions still active. These are the review’s source-bound findings and historical executions, not a fresh run, adoption of the patch or a blanket claim about other iterator repairs. [After4634 first25 source 19, lines 3–17](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6094f1238ebbc02421312035f1c046af3582356ce7844864ba6e273a51462683/CODE_REVIEW.md#L3-L17)

The separate iterator-review body distinguishes another observable from equality of stored values. It requires the changed top-level function/class definition names to be exactly Contract, valid_partition, as_reaches and closure_basis; that AST comparison alone does not rule out edits outside those definitions. It then requests finite old/new comparisons on reusable list and tuple inputs. Its final order probe requires the kernel dictionaries to have equal mapping values, yet requires the repaired dictionary not to preserve the supplied key iteration order while the old dictionary does. Thus the intended qualification expressly permits an observable order change; dictionary equality alone is not full behavioral compatibility for a consumer that iterates those keys. The body also captures outcomes for inner partition generators, generated closure-output rows and generated enabled-action menus without endorsing those shapes as a general Iterable API. These are source-specific review requirements, not observed behavior of the unread old or repaired implementations, evidence that the patch was applied, or a claim that every one-shot input is supported. [AFTER2384-NINTH25-203](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bec784ddd3561af019d3351eae64e7f1092ba9507da3a7db9017c106c6395b17/run_review.py#L39-L46) [AFTER2384-NINTH25-203](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bec784ddd3561af019d3351eae64e7f1092ba9507da3a7db9017c106c6395b17/run_review.py#L89-L129) [AFTER2384-NINTH25-203](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bec784ddd3561af019d3351eae64e7f1092ba9507da3a7db9017c106c6395b17/run_review.py#L131-L161)


<a id="after3134-ninth25-iterator-invariant-scope"></a>

The integration scope assessment distinguishes an accepted-input invariant failure from three defensive extensions of an underspecified iterable boundary. In its reported constructor example, a mass-one one-shot row is traversed during validation and then traversed again when frozen, so the accepted object retains an empty row rather than the validated distribution. This is a failure of the documented promise to freeze the validated mapping, even without a general promise to accept every Iterable. The same assessment reports consumed inputs at valid_partition, as_reaches and closure_basis, respectively hiding the partition's labels or kernel, exhausting reachability targets, and leaving an undersized action-generated basis. Those three interfaces did not explicitly promise arbitrary finite iterables, so their hardening should not be advertised as three additional violations of a stated API contract or as counterexamples to the finite algebraic theorems. The successor materialises the relevant finite inputs at these four boundaries; quotient and sidecar operations still require reusable partitions. This attribution is to the received scope report, not a fresh inspection or execution of either implementation. Its historical thirty-test and oracle results neither erase the old twenty-six-test success nor identify this repair with the separate fifty-two-to-fifty-five-test ancestry. Together with the preceding iteration-order qualification, the result supports a narrowly described invariant repair and compatibility extension, not blanket behavioural equivalence or unrestricted iterator support.

Source: [research/t20-v6-20261012/sources/01b1232252abaaa24a2f90914962d0ad1120528822fcb62cf15e8d0432efb2d7/INTEGRATION_SCOPE_NOTE.md](https://github.com/theislampill/orthemology/blob/345f62310fd4895c26a20acb47ffb6b978667258/research/t20-v6-20261012/sources/01b1232252abaaa24a2f90914962d0ad1120528822fcb62cf15e8d0432efb2d7/INTEGRATION_SCOPE_NOTE.md?plain=1#L7-L48), lines 7–48. SHA256 01b1232252abaaa24a2f90914962d0ad1120528822fcb62cf15e8d0432efb2d7; blob 5b3952cf3fd07419fd8ab71a169fa801ed93e7fb; bytes 8817.

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored Reference Definitions -->
[application]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6d57b65eb3c4ffc8b7c34ba66beea17b7705265dcc4fdd11e66b14d0c5702bb9/Application.lean
[canonical]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/c773b21488efd769d57b3f92ea81b5d3c1cf50de15c7cf4fb1dfd30fa8dc45d8/ClosedProofCanonicalisation.lean
[case-operational]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5575a1d8e69c8f857b0b15dc6f1358a4c3f44bd54a47bf528cf3295ae59c3708/CaseOperational.lean
[certificate-pair]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/8e943773416edcb225d1c3ed9961938bc75f82d7cc67f0bdb1aea5a98b126eac/UnaryCurrentIdentityBoundary.lean
[certificate-separation]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/0d1981d8d8a5d0c95e4649cd910698cba9410d71e63650df7eb118c125ef135c/CertificateSeparation.lean
[certificate-syntax]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5f80f464475cb12a6ad90fc89c3540912322f31470be86e26072a990222115c4/UnaryCertificateSyntax.lean
[closed-controls]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96b2ec1c9c1dd9c1c7461d3813eeac2464e27114bd7560fa5bc235208623fc9c/ClosedChurchReviewControls.lean
[closed-identity]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/0599dd8f6516179c7463897840c3078241ea0a956554b912e6110022760c5cec/ClosedChurchIdentity.lean
[closed-instances]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/57fd4fdc378db98dc7dda8ac443871a398765761b694c7135b9a20eb67349535/ClosedScalarInstances.lean
[closure-controls]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5468abd37ac6c90a831a5440e8ef61fa9c4d7ab5b16e00ceb404a5d0f391e4b6/GuardControls.lean
[compiler]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f77cd702ec5f1dd242a8e30959aab203b5215b838a3305d64c5c733ec00d01c0/FrozenCompilerMirror.lean
[counterexample]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/af219bfec917e3f083b093ffc9d1e07f54fec5d72e8f8a274915eaa030397c0c/LiteralCounterexample.lean
[cross-typing]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/10051b9df50fce7fef173bbe1cffe111cdc70529a29386753b8c872bf4789ba8/CrossTypedObserver.lean
[decision]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/26dad868c809f8cf87ac120d3d5f3627049864341e8142a5729a684582eed67b/EffectiveChurchIdentity.lean
[developments]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d7604981e4dd1746fe7cfc7bebea5040c6993a44840f80103bbae2a9a5e0e44e/OpenDevelopments.lean
[failed-routes]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/f52f7257475c5187a8cba284d596fa6a1d3e4d589721524354997d9f5bfc2f7f/NEW_PASS_RESULT.md
[full-per]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/2a0d01d92923a22c4b41f512e4c4b3524ea1c630d13478176c5c20d63afa7638/FullPER.lean
[fusion-forward]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/975e2220158cf6b285cc994e36c408389a908c77e0f63bfa028c8cb416319618/ScalarFusionCore.lean
[fusion-literal]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b3d6f9e9b235171c0b885ee40d1fb985c6efa82e1647c76a5ca98e493795af5b/LiteralScalarFusion.lean
[fusion-reverse]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6a03e72fe6e087c98b97d0f881f6f1dc7960c2a46b89f7f1351394ff3b410b65/ScalarFusionReverse.lean
[henkin-soundness]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d0c9bc80e4014f2dc7ba685af95690b96ea02e166209101966e9a9e797fbcf5f/HenkinSoundness.lean
[henkin-transport]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3e3e4bcbea2c19c58df20cb7f83c7e5e9a41e7a4c9dcfab6085e09fc2025987a/SourceTransport.lean
[homogeneous]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f06b84a8dd088a9cf82ab99dff2d476023ab50427fee0245ef5d210a8ec57f0f/HomogeneousPER.lean
[hrr]: https://www.dpmms.cam.ac.uk/~jmeh1/Research/Oldpapers/hrr90.pdf
[identity-control]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/1654c2cc234cc2eb8155d9b84590dd3b2b884cc01ce62f1a8b9779aa9d59cda9/IdentityReviewControls.lean
[identity-negative]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5ee0cbdab27fa18866d5e7b1b6b13131bbdb649b5bacab839a67c46e11619d08/OriginalIdentityNoninhabitation.lean
[mixed-control]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7d89f93d755650106be0a045abf52b926032d1d8cd29898d6c1746639768085e/MixedPERControl.lean
[no-negation]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/30fe6cffc3e9b93ea48bd20957e5ef96678fe5b227d5fc0549b9ebbf5840cd56/NoInternalNegation.lean
[noninhabitation]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b4c46829c268c37860114d5d99c08a2bc099373133a591664503ef07d8b75628/OriginalWNoninhabitation.lean
[normalizer]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a2be40ceebd2c9293ac2be158abff27ed6093c2a82325fb946b5d2b534040d9c/UnaryNormalForm.lean
[orthogonal]: https://arxiv.org/abs/1303.7335
[per-interface]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/312b60aafb9752d02e67c9cec6843c12b0419d96d86202f219b2b10a4b3032f3/PERInterface.lean
[probe]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/43e824a746ef624e8d783e89d62d3dc95108042cb311f931cd868cbe5cf76028/GenericIdentityCarrierProbe.lean
[probe-report]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ff55a678cc16fa68bee9379c9f5bc11933f53608c53437da3c00217fca23bd4c/README.md
[R0002-L001]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/00283060fbb1f8940432f4929b6062fdebe709f4d871e772a4035caafe11a2ac/ExtensionalRepairLemmas.lean
[R250-040]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/09a3eb40ec65389a7b06a2d7a829d94f76d3bdb6958476c4dc728ea01029c5f0/MotiveAndDirectionContract.lean
[R250-046]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0a87d4ddb3cba9f45ac2cdd298668cfc6403f75aa06d7e6877f774cde7dd049c/CanonicalizationContract.lean
[R250-089]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/1b83248dc6fe0975f18099558e0a30332105019bd6c282598d32fe50510efea3/CanonicalizationRed.lean
[R250-123]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/25a1623204ffb54724a7396ade2d5333c3c025f0d95c7950c84be98376b2e28f/StatementContract.lean
[R250-164]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/3238b21fe5dae7149de4e1c622e78a50ed723df0cac20ed654247cd2bcee8678/RejectCurrentLaundering.lean
[R250-235]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/43e824a746ef624e8d783e89d62d3dc95108042cb311f931cd868cbe5cf76028/GenericIdentityCarrierProbe.lean
[rename]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7f6b97124cdfc453df0eb9ad10b34caa025a5a59b3bef75654b9584b543b3ce5/HasEStructuralRename.lean
[reynolds]: https://www.cs.cmu.edu/~crary/819-f09/Reynolds83.pdf
[standardness]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d3972a5dff963d07cb1808427686dfdae3bf54bdc811bef025809ec8846a527d/OpenTermStandardness.lean
[syntax]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/dc4415c2e367c957589f1162243804cce1955f28894355a0d73a4a0b7ef66d9f/ExtensionalRepairSyntax.lean
[transport]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/448e9f950a1c51a9267ca04671fe6ade3377a485692621bd8252925ae02fbdbc/ImportedCompilerTransport.lean
[universe]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8fb9848611f88b2f2555a15469eb59c3ff98e9a831f92f701cdb0091dc2d6904/ConcreteUniverse.lean
[weakening]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5414eed802dafb25634a61136feeafeca8f1bce23074f57934c46c24b85d3edb/HasEClosedWeakening.lean

<!-- Restored PR #40 owner-work reference definitions -->
[GUIDE105-G006]: https://github.com/theislampill/orthemology/blob/561b6bffea7af95a5eed767ba2e37d9dcc34f31e/research/t20-v6-20261012/sources/0ae580e4d03d07903afe36fa936696ec62193be206be37dcf97264cf1acfb5ef/README.md
[GUIDE105-G027]: https://github.com/theislampill/orthemology/blob/561b6bffea7af95a5eed767ba2e37d9dcc34f31e/research/t20-v6-20261012/sources/50e05cfde2ff11cb8fe262b8bc85bc9f9432d3d302274fc84b8d1f5500917d7c/README.md
