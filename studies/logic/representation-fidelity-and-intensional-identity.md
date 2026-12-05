# Representation Fidelity and the Intensional Identity Boundary

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · ← Previous: [Impredicative Encodings & PER Semantics](impredicative-encodings-and-per-semantics.md) · Next: [Finite Certification & Effective Observations](finite-certification-and-effective-observations.md) →

*Part 2 of Encodings and Witnesses: whole-label replacement, full-rule separation, extensional repairs, typed telescopes, and proof-checking vs. inhabitation.*

---

## 10. Representation fidelity and the intensional identity boundary

The distinction between a supplied program representation and the existence of any proof is already visible before extensionality is added. This section reconstructs that boundary in the original calculus, shows exactly what the atom/application bridge changes, and proves the older intensional identity theorem against which the positive extensional results must be compared. The proofs come from the complete opaque-atom, bridge, residual-identity and intensional-separation sources. Here F/G names the original unary and heterogeneous predicates, whose full universal-type conditions are used in section 10.5. Their order here is explanatory: the residual source's stopped argument is followed by the later argument that resolves it. It is not a newly open problem. [Opaque representation][opaque-source] [Bridge][bridge-source] [Historical residual question][residual-source] [Full-rule resolution][intensional-source]

### 10.1 Three judgments on the same expressions

Write $`\vdash_0`$ for the original judgment already used above, $`\vdash_+`$ for its bridge-only extension, and $`\vdash_E`$ for the extensional judgment of sections 1–9. These are three different finite inductive judgments on the same raw terms, polynomials, types and telescopes.

| Judgment | Exact source name | Context / formation / typing constructors | Polynomial conversion |
|---|---|---:|---|
| $`\vdash_0`$ | P01AC.Has | 2 / 7 / 18 | The seven original constructors |
| $`\vdash_+`$ | P01AC.Intensional.Plus.HasPlus | 2 / 7 / 18 | Those seven constructors and the atom/application bridge |
| $`\vdash_E`$ | P01AC.ExtensionalRepair.HasE | 2 / 7 / 20 | The same bridge relation as $`\vdash_+`$ |

The seven original conversion constructors are reflexivity, symmetry, transitivity, application congruence and the exposed polynomial $`I,K,S`$ contractions. The bridge is

```math
\mathrm{atom}(rs)\simeq_+
\mathrm{app}(\mathrm{atom}(r),\mathrm{atom}(s)).
```

In moving from $`\vdash_0`$ to $`\vdash_+`$, only the conversion premises of identity introduction and proof-polynomial conversion are changed. Every formation premise, endpoint typing, finite image table, scope condition and dependent motive remains. The bridge is one additional conversion generator, not a nineteenth typing rule. Moving from $`\vdash_+`$ to $`\vdash_E`$ retains all eighteen typing rules and adds precisely the product and universal extensionality rules stated in section 1. [Original declarations][original-syntax] [Exact bridge declarations][bridge-definitions] [Extensional declarations][syntax]

Mutual induction on context, formation and typing derivations gives inclusions into the next system. The inclusion of conversion certificates is an induction on their generators. Thus these inclusions preserve the literal context, polynomial and type:

```math
\Gamma\vdash_0 p:C
\quad\Longrightarrow\quad
\Gamma\vdash_+ p:C
\quad\Longrightarrow\quad
\Gamma\vdash_E p:C.
```

They preserve positive derivations. They do not carry a negative theorem into the larger system. Nor is a theorem requiring a $`\vdash_+`$ derivation a theorem about an arbitrary $`\vdash_E`$ derivation.

We will use $`\zeta`$ for the constant inert-zero term environment. A polynomial is *scope-zero* when it contains no free term-variable node. Type parameters are a different sort: a type over the empty term telescope may still have free type parameters. The closed-identity theorem below retains that possibility and states all its formation, typing and term-scope premises explicitly.

### 10.2 Whole-label replacement in the original calculus

Let $`\mathrm{Finite}(a,C)`$ denote the actual seven-constructor finite derivation judgment of section 1, and define

```math
\mathrm{NoFinite}(a)
\quad\Longleftrightarrow\quad
\forall C\;\neg\mathrm{Finite}(a,C).
```

The finite grammar is unchanged throughout this comparison. Each of $`I,K,S`$ has a finite type, so $`\mathrm{NoFinite}(a)`$ implies that $`a`$ is different from those three primitive labels.

Fix raw terms $`a,b`$. Define $`M=M_{a,b}`$ on polynomials by replacing the **whole label** of the atom $`a`$ by $`b`$, fixing other whole atom labels, fixing variables, and commuting with polynomial application:

```math
M(\mathrm{var}(n))=\mathrm{var}(n),\qquad
M(\mathrm{atom}(r))=
\begin{cases}
\mathrm{atom}(b),&r=a,\\
\mathrm{atom}(r),&r\ne a,
\end{cases}
```

```math
M(\mathrm{app}(p,q))=\mathrm{app}(Mp,Mq).
```

In particular, if another atom's raw label contains $`a`$ as a proper subterm, that label is left intact. Extend $`M`$ structurally to types by mapping identity-endpoint polynomials, and entrywise to telescopes and finite type-image lists.

**Proposition 13 — whole-label preservation.** If $`\mathrm{NoFinite}(a)`$, then $`M_{a,b}`$ preserves every original context, formation and typing derivation:

```math
\mathrm{Ctx}_0(\Gamma)\Rightarrow\mathrm{Ctx}_0(M\Gamma),
\qquad
\Gamma\vdash_0 C\ \mathrm{type}
\Rightarrow M\Gamma\vdash_0 MC\ \mathrm{type},
```

```math
\Gamma\vdash_0 p:C
\quad\Longrightarrow\quad
M\Gamma\vdash_0 Mp:MC.
```

There is no normalization or finite-typability condition on the replacement $`b`$. [Whole-label proof][opaque-source]

**Proof.** The map fixes the primitive atoms $`I,K,S`$. Structural induction gives its exact commuting laws with polynomial renaming and substitution, including the lifted substitution under a binder. It therefore commutes with type term-substitution, weakening, instantiation and the two-coordinate operation $`\mathrm{motiveAt}`$. Type-parameter renaming does not touch polynomial atoms. Structural induction through the mixed substitution consequently gives commutation with type renaming, type weakening, type instantiation and the type-weakened telescope. The finite-code translation $`\mathrm{fin}(C)`$ contains no identity-endpoint polynomials and is fixed.

The map preserves free-variable tests and scope. The actual bracket compiler first tests absence of the bound variable and only then decomposes the polynomial. Since $`M`$ preserves that test, the absent-variable branch remains the same $`K`$ branch; the present variable and application branches use the same fixed $`I,S`$ atoms. Thus

```math
M([x]p)=[x]\bigl(Mp\bigr).
```

This is equality for this particular syntactic map and compiler. It is not a congruence theorem for arbitrary conversion between abstraction bodies. The displayed definitions of pairing, both projections and $`J`$ also commute with $`M`$ because they use only their polynomial arguments, application and the three fixed primitive atoms.

Both lookup constructors are preserved: each changes its target by the actual term weakening, which commutes with $`M`$. Likewise the exact motive telescope
$`\mathrm{Id}_{\mathrm{wk}(C)}(\mathrm{pren}(\mathrm{succ},x),\mathrm{var}(0))::C::\Gamma`$
is mapped to the same construction on the mapped arguments. Bottom-default finite type tables obey

```math
M(\mathrm{typeImages}(\tau,n))
=\mathrm{typeImages}(M\tau,n).
```

Their lengths and finite-code support bounds are unchanged.

Induction over the seven original polynomial-conversion constructors preserves conversion. The equivalence and application cases are immediate; the three contraction cases use the fixed primitive atoms. In a transitivity proof, **every intermediate polynomial** is mapped. No provenance extraction or additional scope restriction on intermediates is required.

Now perform simultaneous induction on the original mutual derivations. The two context cases use the mapped tail and formation premises. In formation, parameters, Bottom and Raw retain the context; products and sums retain the mapped domain and bound body; universal formation uses the mapped type-weakened context; identity formation retains the mapped carrier and both mapped endpoint typings. The eighteen typing cases are as follows.

| Original rule or group | Preservation argument |
|---|---|
| Variable | Map its formed type and its exact weakened lookup. |
| $`I,K,S`$ — three cases | Map every formation premise; the primitive proof atom is fixed and arrows commute with $`M`$. |
| Finite import | Its unchanged certificate $`\mathrm{Finite}(r,C)`$ forces $`r\ne a`$. Reuse that certificate and support bound, map the finite type-image list and all formation premises, and use the commuting law for type substitution. |
| Universal introduction | Map body typing in the type-weakened telescope; the erased polynomial remains the mapped one. |
| Universal elimination | Map the universal type, replacement type, explicit result formation and typing; type instantiation commutes with $`M`$. |
| Raw atom | The original rule admits the replacement raw atom, including when its label changes. |
| Raw application | Map the two Raw typings and the Raw formation premise. |
| Product introduction | Map the bound body and product formation, preserve the scope check, and use the literal bracket-compiler equality. |
| Product elimination | Map both typings, product formation and explicit result formation; term instantiation commutes. |
| Sum introduction | Map both component typings and formation premises; pairing and instantiation commute. |
| First projection | Map the sum typing and both required formations; the projection commutes. |
| Second projection | Map the sum typing and explicit indexed result formation; projection and instantiation commute. |
| Identity introduction | Map the carrier identity formation, both endpoint typings and the complete original polynomial-conversion certificate; the proof atom $`I`$ is fixed. |
| Proof erasure | Map the identity, its proof and Raw formation, then use the same rule. |
| Identity elimination | Map all nine formation/typing premises, including the motive telescope, both motive instances, both endpoints, identity proof and base proof. The endpoint and proof coordinates both commute with $`M`$. |
| Proof-polynomial conversion | Map the formed target, supplied typing, complete conversion certificate and conclusion scope. |

The finite-import step is decisive: the proof does not attempt to transform a finite certificate for the forbidden atom. Such a certificate is excluded by $`\mathrm{NoFinite}(a)`$. These cases exhaust the declared rule populations and prove the proposition. $`\square`$

No raw-algebra homomorphism property of $`r\mapsto M(\mathrm{atom}(r))`$ has been used. The map need not preserve raw application, raw reduction or raw conversion. The original typing and polynomial-conversion rules simply do not inspect a nonprimitive opaque label through those operations.

### 10.3 Equal evaluation need not preserve a supplied typing

Let

```math
D=SII,\qquad \Omega=DD,\qquad
t=SK(K\Omega),\qquad
A_{\mathrm{id}}=\forall\alpha.(\alpha\to\alpha).
```

Write $`w_t`$ for the exposed polynomial

```math
\mathrm{app}(\mathrm{app}(\mathrm{atom}(S),\mathrm{atom}(K)),
\mathrm{app}(\mathrm{atom}(K),\mathrm{atom}(\Omega))).
```

Its evaluation is literally $`t`$ at every term environment.

The inherited normalization boundary supplies

```math
[]\vdash_0 w_t:A_{\mathrm{id}},
\qquad
\mathrm{Finite}(I,\mathrm{identityCode}),
\qquad
\neg\exists u,C\;
\bigl(\mathrm{Finite}(u,C)\land t\simeq u\bigr).
```

The first typing can also be read directly. At a free type parameter $`\alpha`$, Raw admits $`\Omega`$; $`K\Omega:\alpha\to\mathrm{Raw}`$ and $`K:\alpha\to\mathrm{Raw}\to\alpha`$ have the required types for $`S`$. Their exposed application has type $`\alpha\to\alpha`$, and universal introduction closes the type parameter. The target is therefore already inhabited independently by $`I`$.

The stronger last statement is an inherited source-normalization theorem, not a result of a failed search. Every reduct of $`SK(Ku)`$ retains that wrapper and reduces only inside $`u`$; the source's $`\Omega`$ has no normal reduct. Hence $`t`$ has no normal reduct. A finite-typed $`u`$ has a normal reduct, and source confluence would turn $`t\simeq u`$ into a normal reduct of $`t`$, a contradiction. In particular $`\mathrm{NoFinite}(t)`$ holds. The inherited finite-normalization and confluence premises keep their own source and verification roles. [Exact normalization boundary][normalization-boundary]

**Theorem 14 — prescribed representation failure.** The two scope-zero polynomials $`w_t`$ and $`\mathrm{atom}(t)`$ have the same evaluation at every environment, and $`w_t`$ is originally typed at $`A_{\mathrm{id}}`$, but

```math
[]\nvdash_0\mathrm{atom}(t):A_{\mathrm{id}}.
```

Nevertheless $`\mathrm{atom}(t)`$ satisfies both the original unary and full heterogeneous semantic predicates at that type. [Complete opaque-atom argument][opaque-source]

**Proof.** Apply Proposition 13 with $`a=t`$ and $`b=K`$. The carrier $`A_{\mathrm{id}}`$ has no identity-endpoint polynomials, so it is fixed. An alleged typing of $`\mathrm{atom}(t)`$ would therefore give
$`[]\vdash_0\mathrm{atom}(K):A_{\mathrm{id}}`$.

Define the lawful PER consisting of the single conversion class of $`I`$:

```math
P_I(x,y)\quad\Longleftrightarrow\quad
x\simeq I\ \land\ y\simeq I.
```

It is symmetric and transitive, and saturation follows from symmetry and transitivity of raw conversion. Original unary soundness applied to the alleged polymorphic typing of $`K`$, and then instantiated at $`P_I`$, says that $`K`$ preserves this relation. Taking the related inputs $`I,I`$ gives $`KI\simeq I`$. But $`KI`$ and $`I`$ are distinct raw normal forms: the former does not yet have the second argument needed for a $`K`$ contraction. Confluence rules out their conversion. This proves nonderivability.

For semantic validity, apply the original heterogeneous fundamental theorem to the actual typing of $`w_t`$ at the empty telescope's zero-padded environment. Replace its evaluated value by the literally equal evaluation of $`\mathrm{atom}(t)`$. The unary argument is identical. The same supplied representation therefore satisfies the full original semantic conditions while having no original typing at this type. $`\square`$

Using Raw alone would not give the rejection of $`K`$: the raw-conversion arrow relation is too weak. The singleton-class PER is the required test. Also, $`\mathrm{atom}(t)`$ still has type Raw by the original raw-atom rule.

Consequently universal closed packing
$`p\mapsto\mathrm{atom}(\mathrm{eval}(p,\zeta))`$
does not preserve original typings at fixed types. The result concerns a prescribed representation. It does not show that the same raw program has no well-typed representation: $`w_t`$ is one. It does not refute completeness that permits choosing another representation, or finite representability up to a separately specified PER equality.

The argument has a useful general form. Suppose $`\mathrm{NoFinite}(a)`$,
$`[]\vdash_0 C\ \mathrm{type}`$,
$`[]\vdash_0\mathrm{atom}(a):C`$, and, for the chosen $`b`$,

```math
M_{a,b}(C)=C.
```

Then Proposition 13 gives $`[]\vdash_0\mathrm{atom}(b):C`$. This **exact type-fixity equation** is the relevant condition. A convenient sufficient condition, uniform in $`b`$, is that no identity-endpoint polynomial in $`C`$ contains the whole atom $`a`$. Avoidance is tested structurally through the type and polynomial constructors; proper raw subterms hidden inside another atom label are not examined. Avoidance is sufficient, not necessary for the exact equation. Every finite-code type satisfies it.

If some lawful original interpretation rejects some $`b`$ at $`C`$, unary soundness now forbids the original opaque typing of a nonfinite $`a`$ whenever this fixity condition holds. In ordinary classical mathematics, a resulting necessary condition is

```math
[]\vdash_0\mathrm{atom}(a):C
\quad\Longrightarrow\quad
\exists B\;\mathrm{Finite}(a,B),
```

provided the stated formation, avoidance and semantic-rejection hypotheses hold. The finite code $`B`$ need not be $`C`$ or its finite-code antecedent. This is neither a sufficient condition nor an extraction algorithm from a typing proof. Its existence formulation uses the classical passage from failure of $`\mathrm{NoFinite}(a)`$ to a finite certificate. At Raw every raw term is self-related, so the required semantic rejection is unavailable.

A second witness makes the conversion boundary sharper. Put

```math
d=(KI)\Omega.
```

There is a root contraction $`d\longrightarrow I`$, so $`d`$ has a finite-typed representative at exactly the desired code $`\mathrm{identityCode}`$. But the three-step cycle of $`\Omega`$ can also be reduced inside the discarded argument, giving a cycle of $`d`$. Thus $`d`$ is weakly normalizing and not strongly normalizing. The inherited finite-typing normalization theorem implies $`\mathrm{NoFinite}(d)`$. Applying the same replacement argument and the same rejecting PER gives

```math
\exists v\;
\bigl(\mathrm{Finite}(v,\mathrm{identityCode})\land d\simeq v\bigr),
\qquad
[]\nvdash_0\mathrm{atom}(d):A_{\mathrm{id}}.
```

The witness on the left is $`v=I`$. This defeats transport from a finite representative even when its finite code exactly matches the target. It is a failure of backward expansion or conversion transport between supplied opaque atoms. It is not a counterexample to forward subject reduction.

The exposed polynomial $`K\,I\,\mathrm{atom}(\Omega)`$ remains originally typed at $`A_{\mathrm{id}}`$: its original polynomial $`K`$ contraction gives conversion to the already typed atom $`I`$, and the conversion rule can be used in reverse with the scope-zero check. It evaluates to $`d`$. This second example therefore also preserves existence of a different representation. The cycle and finite-normalization premise are inherited source facts; the conclusion about the supplied opaque atom is the whole-label consequence. [Discarded-loop argument and limits][opaque-source] [Literal cycle][discarded-loop-source]

#### Operational identity and the reviewed normalization boundary

Applying the first witness to an argument helps locate its exact negative claim. For every raw $`a`$,

```math
(SK(K\Omega))a\longrightarrow
Ka\bigl((K\Omega)a\bigr)\longrightarrow a.
```

This finite reduction establishes the displayed behavior after application. It neither supplies a normal reduct of the unapplied $`t`$ nor identifies $`t`$ with $`I`$ by raw conversion. In the unapplied wrapper $`SK(Kq)`$, the outer $`S`$ has only two arguments and the inner $`K`$ only one, so neither is a head redex. With the full compatible reduction relation, every step is inside $`q`$ and preserves the wrapper. Conversely every step of $`q`$ lifts through it. The wrapper is normal exactly when $`q`$ is normal. Combined with the inherited all-reduct obstruction for $`\Omega`$, this gives the no-normal-reduct premise used above; it is not an argument from failure of one evaluation strategy. [R18-G060, §§“Exact negative result”, “Independent discriminators”][R18-G060]

The independent review checks the stronger quantification over **every** finite-typed raw $`u`$ at **any** finite code, not just rejection of the identity code for $`t`$. A finite-typed $`u`$ has a normal reduct; conversion and Church–Rosser would join it with $`t`$, forcing a normal reduct of $`t`$ and giving the contradiction. The discarded-loop $`KI\Omega`$ is the necessary contrasting control: it reduces to $`I`$ despite lacking strong normalization, and therefore cannot supply this stronger no-convertible-finite-representative conclusion. The distinction from equivalence under a separately declared PER also remains essential. These are qualifications of the already proved boundary in this subsection, not another normalization theorem or a new calculus. [R18-G060, §§“Exact negative result”–“Ownership and interpretation”][R18-G060]

The review's positive certificate concerns the literal exposed application polynomial and its closed old polymorphic identity typing, with Raw used for the $`\Omega`$ premise. It does not replace that polynomial by the opaque atom with the same evaluation. Its recorded formal assessment used a selected 48-source closure, including the audit support, and retained the inherited normalization and confluence premises. Those are historical, bounded automated-review claims. This exposition has not rerun that closure, rebuilt its dependencies or promoted its verdict to external human peer review. The mathematical arguments and the source's reported execution remain separate evidence. [R18-G060, §§“Contract and source binding”, “Literal positive result”, “Reproduction and evidence”][R18-G060]


### 10.4 What the bridge repairs

The prior dependent-All design had already identified the mismatch between an application of two atom polynomials and the single atom of their raw application, and explicitly excluded the bridge from the retained calculus. The bridge source records that design choice and assesses a hypothetical reconsideration of it. The following result inherits that assessment; it does not discover a previously unrecognized option or authorize an implementation migration. [Prior design and hypothetical scope][bridge-source]

**Theorem 15 — closed conversion and typing transfer.** For scope-zero polynomials $`p,q`$,

```math
p\simeq_+q
\quad\Longleftrightarrow\quad
\mathrm{eval}(p,\zeta)\simeq\mathrm{eval}(q,\zeta).
```

Consequently, if
$`[]\vdash_+ C\ \mathrm{type}`$,
$`[]\vdash_+p:C`$,
$`p,q`$ are scope-zero, and their evaluated raw terms are convertible, then
$`[]\vdash_+q:C`$.
The type is the same literal $`C`$; it may have free type parameters. [Bridge theorem][bridge-source]

**Proof.** Induction on the eight conversion generators proves evaluation soundness at every environment. The seven old cases use raw equivalence, application congruence and the source contractions. In the bridge case both sides evaluate to the same raw application, so reflexivity suffices.

For packing, induct on a scope-zero polynomial $`p`$. The variable case is impossible. An atom packs by reflexivity. In an application, pack each subpolynomial by induction, apply congruence and then the reverse bridge. This gives

```math
p\simeq_+\mathrm{atom}(\mathrm{eval}(p,\zeta)).
```

The same induction proves that its evaluation is independent of the environment.

Next lift any raw one-step reduction to conversion between its two atoms. For the $`I,K,S`$ contractions, expose respectively one, two or three application nodes by the bridge and apply the corresponding polynomial contraction. In the $`S`$ case, repack the two inner applications and then the outer one. For a compatible left or right step, expose the outer application, use the induction conversion in the appropriate child and repack. These are all five source-step cases. Induction on raw conversion then proves

```math
r\simeq s
\quad\Longrightarrow\quad
\mathrm{atom}(r)\simeq_+\mathrm{atom}(s).
```

The reverse implication follows from evaluation soundness. Composing packing, raw-to-atom conversion and reverse packing proves the displayed closed-polynomial equivalence. The original scoped conversion rule of $`\vdash_+`$ then gives the typing consequence. $`\square`$

This also repairs closed typing transport under literal evaluation equality, since equality supplies raw conversion. In particular, the embedded typing of $`w_t`$ now packs to $`\mathrm{atom}(t)`$ at $`A_{\mathrm{id}}`$. The exposed discarded-loop polynomial similarly packs to $`\mathrm{atom}(d)`$. Neither raw term acquires a direct finite derivation: the finite grammar and its normalization theorem have not changed.

The failure of the old replacement invariant is visible in one bridge instance:

```math
\mathrm{atom}(d)\simeq_+
\mathrm{app}(\mathrm{atom}(KI),\mathrm{atom}(\Omega)).
```

Replace only the whole label $`d`$ by $`K`$. The left evaluation becomes $`K`$ while the right stays $`d`$. If this transformed pair were still convertible, evaluation soundness and $`d\simeq I`$ would imply $`K\simeq I`$, contrary to normal-form uniqueness. The bridge exposes precisely the raw application structure that the old invariant was allowed to ignore.

Original F/G soundness is preserved by a fresh mutual proof for the bridge judgment. Context and formation cases use their own smaller semantic induction conclusions; they are not assumed to have old formation certificates. All unchanged typing cases use the same semantic-rule arguments. For proof conversion, evaluation soundness supplies a raw conversion at each of the two environments, and two-sided saturation transfers the relation at the fixed type. For identity introduction, the old helper's literal signature requires old polynomial conversion and cannot simply be applied. Its mathematical proof needs only the two evaluation-conversion facts: typed endpoint membership and raw saturation supply carrier equality, while the introduced proof $`I`$ satisfies the proof clauses. Reproving that helper with the new conversion soundness supplies the remaining case. This is a new induction over the fresh grammar, not a reinterpretation of an old theorem's argument type. [Bridge soundness argument][bridge-source] [Original simultaneous induction][original-soundness] [Identity helper][original-term-lemmas]

Scope-zero remains substantive. An open variable cannot pack into one fixed raw atom with its valuation-dependent value. A proposed conversion $`\mathrm{var}(0)\simeq_+\mathrm{atom}(r)`$, evaluated at environments giving that variable $`I`$ and $`K`$, would force $`I\simeq K`$. This excludes that fixed-atom proposal; it does not exclude a separately specified environment representation or translation between open syntaxes. The bridge theorem neither decides raw conversion nor identifies equality in an arbitrary PER with raw conversion. It transfers a supplied typing across the displayed raw relation and does not supply full semantic completeness.


The exact bridge supplement establishes this fixed-type transfer by a new mutual proof for the copied context, formation and typing rules; its closed packing theorem still requires scope-zero polynomial endpoints. It neither extends the seven-rule `FiniteDerives` relation nor authorizes replacing a whole opaque label inside an old derivation. Those distinctions are the substantive content retained above, not a declaration that the hypothetical calculus has been adopted. [Q250A-006]

### 10.5 The identity question that packing leaves open

Set

```math
k_{\mathrm{id}}=SKK,\qquad
u=\mathrm{atom}(I),\qquad
v=\mathrm{atom}(k_{\mathrm{id}}),\qquad
B_{\mathrm{id}}=\mathrm{Id}_{A_{\mathrm{id}}}(u,v).
```

Both endpoints have original finite polymorphic identity typings. For $`I`$ the certificate is universal introduction over its usual arrow typing. For $`SKK`$, at a type variable $`X`$, instantiate the finite $`S`$ rule with types $`X`$, $`X\to X`$, $`X`$, then apply $`K:X\to(X\to X)\to X`$ and $`K:X\to X\to X`$. This yields $`SKK:X\to X`$, and finite universal introduction gives the required closed code. The original finite-import and formation rules therefore form $`B_{\mathrm{id}}`$ and type both endpoints at $`A_{\mathrm{id}}`$. These derivations embed into $`\vdash_+`$.

To state the old semantic witness precisely, let $`F`$ and $`G`$ denote the original unary and heterogeneous predicates, respectively. They include the source's recursive uniformity conditions for universal types, not just an unqualified intersection of unary carriers. The actual endpoint typings supply each endpoint's own universal uniformity conjuncts. For every lawful PER $`P`$ and $`P`$-related inputs $`x,y`$,

```math
Ix\simeq x,\qquad k_{\mathrm{id}}y\simeq y
\quad\Longrightarrow\quad P(Ix,k_{\mathrm{id}}y).
```

Saturation gives the last relation. Together with those inherited uniformity conjuncts, this proves

```math
F(A_{\mathrm{id}},\rho,\zeta,I,k_{\mathrm{id}})
```

for every lawful object environment $`\rho`$. It is the full inherited polymorphic witness, unpacked at this carrier.

The old identity clauses are

```math
F(B_{\mathrm{id}},\rho,\zeta,r,s)
\quad\Longleftrightarrow\quad
F(A_{\mathrm{id}},\rho,\zeta,I,k_{\mathrm{id}})
\land r\simeq I\land s\simeq I,
```

and

```math
G(B_{\mathrm{id}},R,\zeta,\zeta,r,s)
\quad\Longleftrightarrow\quad
F(A_{\mathrm{id}},R_{\mathrm{left}},\zeta,I,k_{\mathrm{id}})
\land F(A_{\mathrm{id}},R_{\mathrm{right}},\zeta,I,k_{\mathrm{id}})
\land r\simeq I\land s\simeq I.
```

Thus the single scope-zero polynomial $`\mathrm{atom}(I)`$ satisfies both full predicates at the formed closed type $`B_{\mathrm{id}}`$. In particular this does not replace heterogeneous validity by a unary surrogate. [Original predicate definitions][original-predicates] [Residual semantic witness][residual-source]

On the other hand, $`I`$ and $`SKK`$ are distinct normal forms of the unchanged raw calculus. The $`S`$ expression has only two arguments. Confluence gives $`I\not\simeq SKK`$, so Theorem 15 excludes $`u\simeq_+v`$. This blocks direct identity introduction at $`B_{\mathrm{id}}`$.

That observation alone was the precise stopping point of the residual source. An identity conclusion can also arise through $`J`$, application, universal elimination or conversion of an existing proof polynomial. Excluding one possible last rule is not a proof that every derivation is absent. The fact that old semantic proof witnesses convert to $`I`$ constrains the **proof source**; it does not force raw conversion of the **identity endpoints**. An earlier raw-index identity-admission theorem belongs to a different type grammar and supplies no unproved reverse translation of these derivations. The accepted legacy and nucleus comparisons also run into the original calculus; they do not supply an inverse translation of arbitrary bridge-only derivations. The whole-label argument also cannot fill the gap: both $`I`$ and $`SKK`$ have finite certificates, and its preservation step has already failed for the bridge.

A tempting alternate interpretation fails for a concrete reason. Keep the old type and context relations, but strengthen the identity predicate by requiring raw conversion of its endpoints. In the original formed context $`[A_{\mathrm{id}}]`$, consider the formed family

```math
T(x)=\mathrm{Id}_{A_{\mathrm{id}}}(x,\mathrm{atom}(I)).
```

The variable and constant endpoints have the required original typings; a finite import supplies the constant in this formed context. The old context relation relates $`I::\zeta`$ and $`SKK::\zeta`$, because the head values are related at $`A_{\mathrm{id}}`$. Yet the strengthened fiber admits the proof source $`I`$ at the first environment and rejects it at the second. The endpoint memberships themselves still hold; raw endpoint conversion is what changes.

Consequently that isolated modification violates the hereditary transport law for a formed family along the retained context relation. Dependent product, sum and $`J`$ soundness cannot be assumed for it. This counterexample does not exclude every intensional interpretation. It says that the rest of the type and context equalities must be changed coherently and the whole rule system then validated. The following construction does that. [Failed shortcut and exact stopped obligation][residual-source]

### 10.6 A coherent interpretation of all eighteen rules

The construction uses all raw-conversion-saturated subsets of the raw term set $`\mathbb T`$:

```math
\mathfrak S=
\{X\subseteq\mathbb T:
r\simeq s\Rightarrow(r\in X\Longleftrightarrow s\in X)\}.
```

Empty, the full raw set and every individual conversion class belong to $`\mathfrak S`$. This is an ordinary subset of a powerset. Saturation is also equivalent to the inherited unary Code's stability in both directions along each step: induct over conversion for one implication and restrict to a step for the other. The construction is not a new universe of arbitrary functions decoded as source programs. The intensional source explicitly credits the earlier P01 U11 study *Contextual dependence, J and the abstraction-congruence obstruction*, especially sections 1–3 and 5–7, for conversion-coherent unary codes and telescopes, dependent products and represented pairs, the identity predicate with both endpoint memberships and proof conversion to $`I`$, two-coordinate based $`J`$, and intersection All. That earlier study stopped before the full finite-syntax soundness theorem and retained the abstraction-congruence obstruction. The later source supplies the exact eighteen-rule proof reconstructed here. This preserves its attribution; it does not claim a fresh complete reading or revalidation of U11. [Full written construction and provenance][intensional-source]

For $`\rho:\mathbb N\to\mathfrak S`$ and a total raw term environment $`\eta`$, define sets $`\lvert C\rvert_{\rho,\eta}`$ by structural recursion:

```math
\lvert\alpha_n\rvert_{\rho,\eta}=\rho(n),\qquad
\lvert\bot\rvert_{\rho,\eta}=\varnothing,\qquad
\lvert\mathrm{Raw}\rvert_{\rho,\eta}=\mathbb T,
```

```math
f\in\lvert\Pi x:C.D\rvert_{\rho,\eta}
\quad\Longleftrightarrow\quad
\forall a\in\lvert C\rvert_{\rho,\eta},\
fa\in\lvert D\rvert_{\rho,a::\eta},
```

```math
z\in\lvert\Sigma x:C.D\rvert_{\rho,\eta}
\quad\Longleftrightarrow\quad
\exists a,b,\
a\in\lvert C\rvert_{\rho,\eta}
\land b\in\lvert D\rvert_{\rho,a::\eta}
\land z\simeq\langle a,b\rangle,
```

```math
r\in\lvert\mathrm{Id}_C(p,q)\rvert_{\rho,\eta}
\quad\Longleftrightarrow\quad
\mathrm{eval}(p,\eta)\in\lvert C\rvert_{\rho,\eta}
\land\mathrm{eval}(q,\eta)\in\lvert C\rvert_{\rho,\eta}
\land\mathrm{eval}(p,\eta)\simeq\mathrm{eval}(q,\eta)
\land r\simeq I,
```

```math
\lvert\forall\alpha.D\rvert_{\rho,\eta}
=\bigcap_{X\in\mathfrak S}\lvert D\rvert_{X::\rho,\eta}.
```

Both endpoint memberships and the proof-source condition are present in the identity clause. The sum predicate uses an actual represented pair up to conversion. The universal clause is an intersection of sets obtained by recursion on the **smaller type expression** $`D`$; its quantifier over all saturated sets does not change that recursion.

#### Saturation and coherence

Every raw type, whether formed or not, denotes a member of $`\mathfrak S`$. Parameters use their assigned saturation, and Bottom and Raw are immediate. In a product, $`f\simeq g`$ implies $`fa\simeq ga`$ for each argument, so the body's saturation transfers membership. In a sum, keep the same witnesses and compose the represented-pair conversion. In an identity, endpoint conditions are independent of the witness and $`r\simeq I`$ is invariant under conversion of $`r`$. An intersection of saturated sets is saturated. These are all seven type cases.

Write $`\eta\simeq\xi`$ when the environments are pointwise raw-convertible. A second structural induction proves

```math
\eta\simeq\xi
\quad\Longrightarrow\quad
\lvert C\rvert_{\rho,\eta}=\lvert C\rvert_{\rho,\xi}.
\tag{10.1}
```

For products, the domain sets agree and, at each fixed argument $`a`$, the body environments $`a::\eta`$ and $`a::\xi`$ are pointwise convertible. The same argument retains the sum's witnesses. For an identity, structural induction on polynomials gives conversion of each evaluated endpoint across the two environments. Carrier coherence and saturation transfer both endpoint memberships, and equivalence of raw conversion transfers their mutual-conversion condition. Universal types use the body equality for each $`X::\rho`$. The other cases are independent of the term environment.

The induced binary type relation is

```math
R_C^{\rho,\eta}(r,s)
\quad\Longleftrightarrow\quad
r\in\lvert C\rvert_{\rho,\eta}
\land s\in\lvert C\rvert_{\rho,\eta}
\land r\simeq s.
```

It is a saturated PER with the displayed set as support, and (10.1) makes it coherent. Crucially, **every** such relation refines raw conversion, including the product and universal relations. Both $`I`$ and $`SKK`$ can have product membership without being related by this binary relation. This coherently differs from the old extensional/parametric carrier relations; it is not a projection preserving all their equalities or heterogeneous links.

#### The actual substitutions

For a polynomial substitution $`\sigma`$, put $`\eta_\sigma(n)=\mathrm{eval}(\sigma(n),\eta)`$. Direct structural induction gives

```math
\mathrm{eval}(\mathrm{psub}(\sigma,p),\eta)
=\mathrm{eval}(p,\eta_\sigma).
\tag{10.2}
```

The variable case selects an image, the atom case leaves its raw label intact, and application uses the two induction equalities. The lifted substitution satisfies the literal image equation
$`\mathrm{images}(\mathrm{pup}(\sigma),a::\eta)=a::\eta_\sigma`$.
Induction over all seven type constructors therefore gives

```math
\lvert\mathrm{subst}(\sigma,C)\rvert_{\rho,\eta}
=\lvert C\rvert_{\rho,\eta_\sigma}.
\tag{10.3}
```

In an identity use (10.2) for both endpoints. Under a product or sum use the lifted image equation at each argument; All leaves the term substitution unchanged. In particular,

```math
\lvert\mathrm{wk}(C)\rvert_{\rho,a::\eta}
=\lvert C\rvert_{\rho,\eta},\qquad
\lvert\mathrm{inst}(D,p)\rvert_{\rho,\eta}
=\lvert D\rvert_{\rho,\mathrm{eval}(p,\eta)::\eta},
```

```math
\lvert\mathrm{motiveAt}(D,y,e)\rvert_{\rho,\eta}
=\lvert D\rvert_{\rho,\mathrm{eval}(e,\eta)::\mathrm{eval}(y,\eta)::\eta}.
\tag{10.4}
```

Proof is coordinate zero and endpoint is coordinate one. The source arrow is $`\Pi C.\mathrm{wk}(D)`$, so its interpretation is the set of raw terms taking arguments from $`\lvert C\rvert_{\rho,\eta}`$ into the **outer** set $`\lvert D\rvert_{\rho,\eta}`$; its codomain is not reevaluated at the introduced argument.

Type renaming satisfies

```math
\lvert\mathrm{trename}(r,C)\rvert_{\rho,\eta}
=\lvert C\rvert_{\rho\circ r,\eta}.
\tag{10.5}
```

The identity endpoints are literally unchanged. In the All case, the lifted renaming fixes the fresh head and applies $`r`$ only to the tail. Hence
$`\lvert\mathrm{twk}(C)\rvert_{X::\rho,\eta}=\lvert C\rvert_{\rho,\eta}`$.

For simultaneous term/type substitution, evaluate the replacement type images in the original term environment:

```math
\mu(n)=\lvert\tau(n)\rvert_{\rho,\eta}.
```

Each is saturated by the preceding induction, even if $`\tau(n)`$ is term-dependent. The exact mixed law is

```math
\lvert\mathrm{mixed}(\sigma,\tau,C)\rvert_{\rho,\eta}
=\lvert C\rvert_{\mu,\eta_\sigma}.
\tag{10.6}
```

Here $`\mu`$ is evaluated at $`\eta`$, not at $`\eta_\sigma`$ or at a newly bound argument. The parameter case is its definition. The identity case uses the carrier induction and (10.2). Under a product or sum, the source lifts $`\sigma`$ and replaces each type image by $`\mathrm{wk}(\tau(n))`$. At $`a::\eta`$ the latter still interprets as $`\mu(n)`$ by (10.3), while the lifted term images are $`a::\eta_\sigma`$. Thus the body induction has exactly the required unchanged $`\mu`$. Under All, the source's lifted type images have a fresh parameter at zero and type-weakened old images afterwards. Equation (10.5) makes their interpretations exactly $`X::\mu`$, with the same term-image environment. Intersecting the body equality over $`X`$ completes the proof. Bottom and Raw are immediate.

Taking the identity term substitution gives

```math
\lvert\mathrm{tsubst}(\tau,C)\rvert_{\rho,\eta}
=\lvert C\rvert_{n\mapsto\lvert\tau(n)\rvert_{\rho,\eta},\eta},
\qquad
\lvert\mathrm{tinst}(D,C)\rvert_{\rho,\eta}
=\lvert D\rvert_{\lvert C\rvert_{\rho,\eta}::\rho,\eta}.
\tag{10.7}
```

These equations cover arbitrary source replacement types, including dependent types and nested universal types. They do not invoke an old F/G substitution theorem with unverified premises. [Literal type operations][original-syntax] [Polynomial operations and compiler][original-polynomials]

#### Zero-padded contexts and both motive coordinates

Define telescope membership by

```math
V_{[]}(\rho,\eta)\Longleftrightarrow\eta=\zeta,\qquad
V_{C::\Gamma}(\rho,a::\eta)
\Longleftrightarrow
V_\Gamma(\rho,\eta)\land a\in\lvert C\rvert_{\rho,\eta}.
```

A declaration is interpreted at the tail environment before its binder is entered. No nonemptiness of a telescope is inferred from its formation.

Define context relatedness recursively by requiring the two zero environments at the empty telescope and, at an extension, related tails and $`R_C`$-related heads in the left tail fiber. Induction on the telescope, using (10.1), shows that this is exactly

```math
V_\Gamma(\rho,\eta)\land V_\Gamma(\rho,\xi)\land\eta\simeq\xi.
```

It is therefore a PER on the admitted zero-padded environments. This is not a claim that arbitrary pointwise-convertible total environments preserve literal zero-padding; both displayed membership conditions are retained.

The exact lookup lemma follows from its two constructors. At zero, the declaration's head membership is initially at the tail environment, and the result type is $`\mathrm{wk}(C)`$; (10.3) identifies that set at the extended environment. At successor, apply the lookup induction to the tail and then the same weakening equality. Thus

```math
\mathrm{Lookup}(\Gamma,n,C)\land V_\Gamma(\rho,\eta)
\quad\Longrightarrow\quad
\eta(n)\in\lvert C\rvert_{\rho,\eta}.
\tag{10.8}
```

Lookup is not unshifted list access. Induction on the telescope also gives the precise All-context equation

```math
V_{\mathrm{twkTel}(\Gamma)}(X::\rho,\eta)
\quad\Longleftrightarrow\quad
V_\Gamma(\rho,\eta).
\tag{10.9}
```

At an extension, use (10.5) for its type-weakened declaration; at the empty telescope both sides require $`\eta=\zeta`$. This is the context shift that prevents generalizing a fixed type-dependent term assumption.

For $`J`$, put $`x_0=\mathrm{eval}(x,\eta)`$, $`y_0=\mathrm{eval}(y,\eta)`$ and $`e_0=\mathrm{eval}(e,\eta)`$. Unfold the actual motive telescope from section 10.2 and use weakening. Its membership condition at $`e_0::y_0::\eta`$ is exactly

```math
V_\Gamma(\rho,\eta)\land
x_0,y_0\in\lvert C\rvert_{\rho,\eta}\land
x_0\simeq y_0\land e_0\simeq I.
\tag{10.10}
```

When this holds, both $`I::x_0::\eta`$ and $`e_0::y_0::\eta`$ are admitted motive environments and are pointwise convertible. The comparison uses the endpoint and proof coordinates separately. This is the transport fact used in the full typing proof.

#### Finite import with the literal image table

For a finite type code $`C`$, define $`J_\rho(C)`$ using $`\rho(n)`$ at a variable, the empty set at Bottom, the raw-term arrow at an arrow code, and intersection over all $`X\in\mathfrak S`$ at a universal code. Structural induction gives saturation and

```math
\lvert\mathrm{fin}(C)\rvert_{\rho,\eta}=J_\rho(C).
\tag{10.11}
```

Finite-code renaming and substitution commute with $`J`$. At a type binder the lifted renaming fixes the fresh head; the lifted substitution supplies that fresh parameter and renames each old image under it. The finite instantiation equation is consequently

```math
J_\rho(\mathrm{instantiateType}(C,D))
=J_{J_\rho(D)::\rho}(C).
\tag{10.12}
```

The selected P01DependentSubstitution body violates the old-image part of that binder contract. Its liftTypes maps the fresh parameter to param 0 but maps successor n directly to σ n; the All interpretation argument requires the latter image to be renamed beneath the new type binder. For σ 0=param 0, the written successor image remains param 0 rather than param 1. The separate term-index lift under Pi and Sigma does not prevent this type-parameter capture. The declared interpretation, instantiation and relation transfers therefore retain this unresolved exact-definition obligation. This is a syntactic mismatch in the supplied variant, not a newly observed typechecker failure or a criticism of the finite-code lift stated above. [A750-T50-115](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c47660fa966b32286b445a42f9c4c04436e3fe33dcd23b8a93299796fa5fdf75/P01DependentSubstitution.lean#L68-L96) [A750-T50-115](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c47660fa966b32286b445a42f9c4c04436e3fe33dcd23b8a93299796fa5fdf75/P01DependentSubstitution.lean#L114-L170)

**Finite soundness for this interpretation** follows by induction on all seven finite constructors, universally quantified over $`\rho`$.

1. For $`I:C\to C`$, use $`Ia\simeq a`$ and saturation.
2. For $`K:C\to D\to C`$, use $`Kab\simeq a`$ and saturation of the outer result set.
3. For $`S`$, if $`f\in X\Rightarrow(Y\Rightarrow Z)`$, $`g\in X\Rightarrow Y`$ and $`a\in X`$, then $`fa(ga)\in Z`$; $`Sfga\simeq fa(ga)`$ gives the required membership.
4. Application applies the function induction conclusion to the argument conclusion in the same environment.
5. Universal introduction uses the single premise's induction conclusion at every $`X::\rho`$. The finite grammar has no term context to be improperly generalized.
6. Universal elimination selects the saturated set $`J_\rho(D)`$ and uses (10.12). The code $`D`$ may itself contain a universal type.
7. Reduction uses its actual finite reduction certificate, hence raw conversion, and saturation.

For the outer typing rule, retain its literal finite list $`\tau`$, support bound, formed images, formed result and finite certificate. Let $`\bar\tau=\mathrm{typeImages}(\tau)`$ and
$`\mu(n)=\lvert\bar\tau(n)\rvert_{\rho,\eta}`$.
Out-of-range images are Bottom and therefore interpret as the empty set. Equations (10.7) and (10.11) give

```math
\lvert\mathrm{tsubst}(\bar\tau,\mathrm{fin}(C))\rvert_{\rho,\eta}
=J_\mu(C).
```

The finite soundness induction supplies the imported raw term in exactly this set. Although the semantic argument works for arbitrary such saturated images, the syntactic rule still requires its original finite table, support bound and formation premises. A stronger semantic lemma is not authorization to remove them. [Seven-constructor finite grammar][finite-grammar]

The retained generated export slices separate certificate acceptance, exact erasure and semantic soundness. Each constructs a Checked value from check 0, states its literal term and type by decide, then obtains acceptance for every interpretation environment by rewriting checked_sound with those two equalities. In Exports001 the nested identity applications remain in the stated erased terms, whereas Exports004 uses explicit one-, two- and three-step certificates whose erasure is I. Exports002 supplies K/S instances, and Exports007 retains seven distinct seven-binder identity types selecting variables 0 through 6 despite their common erasure I. These are concrete consumers of the imported checker/soundness interface, not additional proofs of that interface. Every slice explicitly marks the generated text UNCOMPILED; JSON-digest comments and theorem-shaped declarations are not compiler-acceptance receipts. [source 230](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/47b3355312f02f1eee8a6b57e7c8012a4fe190b1ddff4243eee57f1fc5c547fe/Exports001.lean#L1-L166) [source 102](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/30a998496379d5ff20f9f32b60d02ca9ccab08ca495635830c6e19adbed58fc0/Exports002.lean#L1-L166) [source 16](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1e7f5125b90cdf2d18c1c999dae426b681affaea89d64179e92fd286380f285d/Exports004.lean#L1-L166) [source 22](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1f361994b99f881086b02b4b34cf2d8530a67f93aba34ab56f310d4b6df2e301/Exports007.lean#L1-L76)

#### All typing constructors

**Theorem 16 — intensional soundness.** If $`\Gamma\vdash_+p:C`$, then for every $`\rho:\mathbb N\to\mathfrak S`$ and every $`V_\Gamma(\rho,\eta)`$,

```math
\mathrm{eval}(p,\eta)\in\lvert C\rvert_{\rho,\eta}.
```

The same result holds for original $`\vdash_0`$ derivations by inclusion. [Full eighteen-rule proof][intensional-source]

**Proof.** Use simultaneous induction on the actual mutual context, formation and typing derivations, with the typing conclusion quantified over both environments. The two context cases use the stated empty environment and extension. The seven formation cases use the already proved saturation and coherence for the corresponding raw constructors; All additionally uses (10.9), and identity retains its four-conjunct predicate and both endpoint typings. They assert no inhabitedness of an arbitrary formed context.

For typing, the eighteen cases have the following proofs.

1. **Variable.** Apply the actual lookup lemma (10.8); evaluation selects that coordinate.

2. **$`I`$.** The arrow interpretation has the same domain and codomain set. For an argument in it, $`Ia\simeq a`$ and saturation prove membership.

3. **$`K`$.** At the outer environment the source's weakened arrows interpret as $`X\Rightarrow(Y\Rightarrow X)`$. For $`a\in X,b\in Y`$, use $`Kab\simeq a`$. The weakenings keep $`X,Y`$ at that outer environment.

4. **$`S`$.** At the same outer environment, its type interprets as
$`(X\Rightarrow(Y\Rightarrow Z))\Rightarrow((X\Rightarrow Y)\Rightarrow(X\Rightarrow Z))`$.
The memberships of $`f,g,a`$ put $`fa(ga)`$ in $`Z`$; its conversion from $`Sfga`$ finishes the case.

5. **Finite import.** Apply the preceding seven-case finite proof with the actual finite image list and the mixed-substitution equation. No old semantic soundness theorem is substituted for this new interpretation.

6. **Universal introduction.** For each saturated $`X`$, equation (10.9) makes the unchanged term environment admissible for the smaller derivation in the type-weakened telescope. Its induction conclusion puts the same evaluated polynomial in the body at $`X::\rho`$. Intersect over $`X`$.

7. **Universal elimination.** The smaller derivation belongs to every body instance. Choose $`X=\lvert A\rvert_{\rho,\eta}`$ for the actual formed replacement type $`A`$; it is saturated. Equation (10.7) identifies the exact instantiated result, including term-dependent replacement types.

8. **Raw atom.** Its evaluated raw label belongs to the full raw set.

9. **Raw application.** Its evaluation is also a raw term. Both smaller Raw typings remain source-rule premises.

10. **Product introduction.** For $`a`$ in the domain, telescope extension admits $`a::\eta`$. The body induction gives its evaluated body in the corresponding fiber. The exact bracket compiler satisfies
$`\mathrm{eval}([x]b,\eta)a\longrightarrow^*\mathrm{eval}(b,a::\eta)`$:
the absent-variable branch is one $`K`$ contraction, the variable branch is $`I`$, and the application branch is $`S`$ followed by the two compatible induction reductions. Saturation of that fiber proves function membership. The source scope condition remains, and no abstraction-congruence principle is used.

11. **Product elimination.** Apply function membership to the evaluated typed argument. Equation (10.4) for instantiation makes the resulting fiber exactly the conclusion type.

12. **Sum introduction.** The two smaller typings and instantiation equation give witnesses $`a,b`$ in the required domain and fiber. The literal pair polynomial evaluates to their represented pair.

13. **First projection.** Choose witnesses $`a,b`$ from the sum induction conclusion. Conversion to their pair and the pair projection equation give $`\pi_1z\simeq a`$. Domain saturation proves the first projection typing.

14. **Second projection.** The same witnesses give $`\pi_1z\simeq a`$ and $`\pi_2z\simeq b`$. Saturation puts $`\pi_2z`$ in the body fiber at $`a::\eta`$; coherence (10.1) changes it to the fiber at $`\pi_1z::\eta`$. The instantiation equation identifies the actual indexed target.

15. **Identity introduction.** The endpoint induction conclusions give both memberships. Soundness of the actual eight-generator conversion certificate gives their raw conversion. The introduced witness is $`I\simeq I`$, completing all four conjuncts.

16. **Proof erasure.** The evaluated proof is a raw term and hence lies in the Raw set. This does not manufacture an identity between endpoints at another carrier.

17. **Identity elimination.** The identity-proof induction conclusion gives $`x_0,y_0`$ in the carrier, $`x_0\simeq y_0`$ and $`e_0\simeq I`$. The base-proof induction and (10.4) put its value $`d_0`$ in the motive fiber at $`I::x_0::\eta`$. Equation (10.10) admits both this environment and $`e_0::y_0::\eta`$; coherence (10.1), in **both coordinates**, transports $`d_0`$ to the latter fiber. This is precisely the target motive instance. The literal $`J`$ polynomial reduces by two $`K`$ contractions to $`d_0`$, so saturation of that target fiber proves the conclusion. Arbitrary syntactic proof dependence of the motive is covered because coherence was proved for every raw type.

18. **Proof-polynomial conversion.** The supplied typing gives membership of the first evaluation. Eight-generator evaluation soundness gives raw conversion to the second evaluation, and saturation transfers membership at the unchanged formed target. The conclusion's original scope premise is retained.

All cases are covered. The additional bridge has already been handled inside conversion soundness and creates no extra typing case. $`\square`$

The relational consequence uses the newly defined context relation: apply the theorem to both admitted environments, use (10.1) to identify their type sets, and use polynomial evaluation's compatibility with pointwise raw conversion. This gives $`R_C`$-related evaluations. It does not claim arbitrary heterogeneous links between different type valuations, or preserve every equality of the old F/G model.


### 10.7 Full-rule separation and the exact closed criterion

Theorem 16 immediately reflects raw endpoint conversion from **any** identity derivation at an admitted environment:

```math
\Gamma\vdash_+r:\mathrm{Id}_C(p,q),\quad
V_\Gamma(\rho,\eta)
\quad\Longrightarrow\quad
\mathrm{eval}(p,\eta)\simeq\mathrm{eval}(q,\eta).
\tag{10.13}
```

For an empty term telescope, $`\eta=\zeta`$ is admitted. There is also an actual saturated type valuation, for example the constant empty-set valuation. Thus no hidden assumption of an inhabited arbitrary context is needed for closed reflection.

Apply (10.13) to $`B_{\mathrm{id}}`$. Its endpoint atoms evaluate to $`I`$ and $`SKK`$, whose raw conversion is impossible. Therefore

```math
\neg\exists r\;[]\vdash_+r:B_{\mathrm{id}},
\qquad
\neg\exists r\;[]\vdash_0r:B_{\mathrm{id}}.
```

The second statement follows from the exact inclusion. The argument places no restriction on the chosen proof polynomial, its final rule or its use of $`J`$, finite import and other eliminations. Together with section 10.5's original F/G witness, this disproves the particular completeness implication from a formed closed type with a fully semantically valid closed polynomial to existence of some bridge-only syntactic inhabitant. It also disproves the stronger implication requiring that same polynomial as proof. Soundness of the original semantics is fully compatible with this failure of its converse.

The inherited positive open-$`J`$ example remains intact. Its context includes an assumed identity between its endpoint variables. The old F/G context relation can admit a valuation assigning them $`I`$ and $`SKK`$. The new identity membership condition would require raw conversion of those values, so that particular valuation is not admitted by the new context. Theorem 16 still validates the open derivation at every environment the new context does admit. The old example supplies no closed inhabitant of its assumed identity. This is a difference between two sound interpretations' context domains, not a contradictory treatment of the same admitted input.

**Theorem 17 — closed typed-identity criterion.** Retain exactly these five hypotheses in the bridge-only system:

```math
[]\vdash_+ C\ \mathrm{type},\qquad
[]\vdash_+p:C,\qquad
[]\vdash_+q:C,\qquad
\mathrm{Scoped}(0,p),\qquad
\mathrm{Scoped}(0,q).
```

Then the following are equivalent:

```math
\exists r\;[]\vdash_+r:\mathrm{Id}_C(p,q),
```

```math
[]\vdash_+\mathrm{atom}(I):\mathrm{Id}_C(p,q),
```

```math
\mathrm{eval}(p,\zeta)\simeq\mathrm{eval}(q,\zeta).
```

The carrier may have free type parameters. [Written criterion][intensional-source] [Exact formal theorem statements][intensional-theorems]

**Proof.** From any inhabitant, Theorem 16 at the admitted empty-context environment gives the third statement. Conversely, the two scope-zero premises and Theorem 15 turn the third statement into the actual bridge conversion certificate $`p\simeq_+q`$. The supplied carrier formation and endpoint typings form their identity type; the actual identity-introduction constructor gives the second statement with witness $`\mathrm{atom}(I)`$. That specific witness implies existence. $`\square`$

This is a criterion with supplied typings and the specified raw-conversion proposition. It does not decide that proposition, arbitrary typing or general inhabitation. The converse proof uses the bridge, and is not asserted for unchanged $`\vdash_0`$, arbitrary open endpoints or a richer identity theory. Nor does the fixed witness bound the derivations that might type it: proof normalization and the size of type justification remain separate, as in section 4.1.

The criterion concerns endpoint conversion. The extensional proof-canonicalization result of section 4.1 concerns conversion of a **supplied identity proof** to $`I`$ at its existing type. They are different statements. Conflating them would incorrectly import (10.13) into the extensional calculus.

### 10.8 The same identity is positive in the extensional calculus

The current twenty-rule system has an explicit proof of the **same** type $`B_{\mathrm{id}}`$, with the same carrier and endpoint atoms:

```math
[]\vdash_E\mathrm{atom}(I):B_{\mathrm{id}}.
\tag{10.14}
```

Here is the finite construction. At a free type parameter $`\alpha`$, the original finite imports supply both $`I`$ and $`SKK`$ at $`\alpha\to\alpha`$, in the empty telescope and in the formed telescope $`x:\alpha`$. These are actual original derivations, not an assumed weakening theorem for arbitrary extensional proofs. Application gives both scalar endpoints at $`\alpha`$.

Expose the closed atom $`SKK`$ by two bridge instances. Applying it to the still-open variable $`x`$, the polynomial $`S`$ and $`K`$ contractions give

```math
\mathrm{atom}(I)x\simeq_+x,
\qquad
\mathrm{atom}(SKK)x
\simeq_+Kx(Kx)
\simeq_+x.
```

No closed-packing converse is applied to the open variable. Identity introduction therefore proves the scalar identity with proof atom $`I`$. Product introduction abstracts this proof to the literal polynomial $`KI`$, because the actual compiler's absent-variable branch has priority. The resulting typed section is

```math
[]\vdash_E KI:
\Pi x:\alpha.\mathrm{Id}_\alpha
\bigl(\mathrm{atom}(I)x,\mathrm{atom}(SKK)x\bigr).
```

One product-extensionality instance, with the endpoint typings and all formed/scoped family premises, gives

```math
[]\vdash_E I:
\mathrm{Id}_{\alpha\to\alpha}
\bigl(\mathrm{atom}(I),\mathrm{atom}(SKK)\bigr).
```

The two original finite polymorphic typings supply the outer endpoint premises at $`A_{\mathrm{id}}`$. The body proof is over the fresh type parameter, and the type-weakened empty telescope is still empty. One universal-extensionality instance gives (10.14). All endpoint and proof polynomials are scope-zero, and the arrow body has the required type scope. This is exactly one product and one universal extensionality application. [Literal finite witness with every guard][extensional-identity-witness]

Raw conversion has not changed. The raw-indexed identity
$`\mathrm{Id}_{\mathrm{Raw}}(\mathrm{atom}(I),\mathrm{atom}(SKK))`$
is formed in $`E`$ but has no inhabitant: Theorem 5's faithful Raw interpretation would turn any such closed derivation into raw conversion between the two distinct normal forms. Proof erasure sends the proof of (10.14) to Raw; it does not move its endpoints to a new identity carrier. Thus (10.14) is increased typed identity power, not a new raw equation. [Exact distinction and retained older negatives][extensional-identity-consequences]

This also exhibits the failure of the saturated-set interpretation to validate the added extensionality rules. Its product membership admits the endpoint functions and the pointwise identity section: at each argument their applications convert. Its product **relation**, however, additionally requires raw conversion of the function sources themselves. That requirement rejects $`I`$ and $`SKK`$. The eighteen-rule soundness theorem therefore has no unnoticed two-case extension to $`E`$.

Section 6's identity between $`I`$ and $`SKK`$ at the Church carrier $`N`$ is another positive extensional result. The carrier there is different from $`A_{\mathrm{id}}`$. Construction (10.14) removes any need to explain the older separation merely by changing carriers: at the very same $`A_{\mathrm{id}}`$ and endpoints, the bridge-only and extensional proof systems give different inhabitation answers.

<a id="third-cohort-b-extensional-soundness"></a>

The direct repaired-soundness provider explains why the added rules are sound in the original paired full-PER F/G interpretation, without extending the separating saturated-set interpretation just discussed. For Pi extensionality, take related arguments x and y. The supplied pointwise identity section gives p(x) related to q(x) in the fiber at x. The endpoint typing of q gives q(x) related to q(y) for the related argument pair. The fiber PER's transitivity composes them. This is the full cross-argument obligation; equality tested only at identical arguments would not establish it without q's membership and the formed fiber laws. [T750B655]

For All extensionality, the two endpoint typings supply their separate uniformity clauses. The identity section in the type-weakened telescope supplies equality at each unary PER, since extending the type environment preserves the required context relation. These three components build the All relation. The final identity witness is I, with both endpoint relations and reflexive proof conversion. Identity introduction under the bridge likewise uses the imported conversion soundness theorem and the unchanged raw saturation law rather than adding a semantic equality oracle. Mutual induction then derives context, formation and term soundness for every constructor of the repaired syntax.

The accompanying audit checks the distinct signatures: original Has and bridge-only HasPlus each have eighteen typing constructors, while the repaired HasE has twenty. Its declaration and axiom checks are source programs, not newly observed successful runs. The `MissingAllScope` probe deliberately supplies the All rule without its scope obligations and is an expected interface rejection, not a noninhabitation theorem. This exact soundness source describes an isolated, unadopted candidate. Its positive mathematical claims therefore supply no additional canonical-adoption receipt merely because the chapter uses the extensional judgment as a comparison language. [T750B589] [T750B603] [T750B655]

[T750B589]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/9ce227a5337b05e70ce8da58ad0f0a290f07c72beae27f8386e45cd0e755ae25/MissingAllScope.lean
[T750B603]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a2b12f0df76d8ca0973ea4d6c34cc6892324e0a0fdb89f414c6628e40974651a/ExtensionalRepairAudit.lean
[T750B655]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b0d879f3ac11bc29f56887c0f56cc7e59e677150357da7304b783b3aefb0cda5/ExtensionalRepairSoundness.lean

### 10.9 What a proof translation must preserve

**Proposition 18 — strict inclusions and distinct transfer obstructions.** As relations on literal context–polynomial–type triples,

```math
\{\Gamma\vdash_0p:C\}
\subsetneq
\{\Gamma\vdash_+p:C\}
\subsetneq
\{\Gamma\vdash_Ep:C\}.
```

The first strictness concerns a supplied representation. The second also separates existence of **any** proof at one fixed closed identity type.

**Proof.** The inclusions were established in section 10.1. For the first, $`\mathrm{atom}(t)`$ is typed at $`A_{\mathrm{id}}`$ in the bridge-only system by packing, while Theorem 14 excludes the same original judgment. For the second, (10.14) inhabits $`B_{\mathrm{id}}`$ in $`E`$, while Theorem 17 and raw $`I/SKK`$ separation exclude every bridge-only proof there. $`\square`$

This proposition composes inherited results; it is not a new discovery of either counterexample. Its usefulness is to distinguish two exact translation contracts.

| Proposed transfer | What the displayed witness establishes |
|---|---|
| Every bridge-only derivation becomes an original derivation preserving the same context, proof polynomial and type | Impossible: the opaque $`\mathrm{atom}(t):A_{\mathrm{id}}`$ judgment is a counterexample. |
| A bridge-only result may choose a different original polynomial with the same evaluated raw program | The opaque witness alone does not exclude this: its exposed $`w_t`$ is exactly such a representation. No general translation is constructed here. |
| Every closed $`E`$ identity proof becomes some bridge-only proof at the same context, carrier, endpoint polynomials and identity type | Impossible, even when the output proof polynomial may change arbitrarily: $`B_{\mathrm{id}}`$ has no bridge-only inhabitant. |
| The same identity-preserving transfer from $`E`$ to the original calculus | Impossible for the same $`B_{\mathrm{id}}`$, by original-to-bridge inclusion. |
| A translation changes the type representation, identity endpoints, source rules or semantics | Outside these preservation contracts; no blanket impossibility is inferred. |

The two negative identity-transfer statements require no assumption that a translation is computable. A total translation satisfying the stated preservation conditions would have to output an inhabitant of an empty source-judgment fiber. Allowing a different proof polynomial cannot do that. Conversely, changing the meaning or representation of the target identity is a different obligation and is not ruled out by this argument.

These boundaries explain why a shared semantic interpretation does not itself supply a certificate translation. Old F/G validity passes across literal evaluation equality, yet original typing of the supplied opaque atom fails. Adding the bridge repairs that representation transfer at supplied closed typings, while old F/G validity still does not yield any bridge-only proof of $`B_{\mathrm{id}}`$. Adding typed extensionality supplies that particular identity but does not yield unrestricted semantic completeness: the exact compiler identity of sections 8–9 remains independent in $`E`$. Each statement uses its own unchanged source judgment and its own explicit input conditions.

The scientific contribution of this section is the reconciled account: whole-label preservation and its exact fixity condition, closed bridge transport, the failure of the isolated identity-predicate shortcut, the full eighteen-rule model with both $`J`$ coordinates, and the resulting asymmetric translation consequences. The opaque and bridge results remain inherited from their original proofs; the old residual stop is resolved by the later intensional proof; the positive extensional witness is independently owned prior work. The comparison and organization are composed exposition. No new formal execution, completeness theorem, calculus adoption or historical-priority claim follows.



### 10.10 A normalization theorem for a different calculus

A theorem about weak and strong normalization cannot be transferred merely because both source systems have typing, conversion and an operation called erasure. The family-245 assessment concerns the exact pure-type-system calculus in OpenAI's pinned normalization study. Its system-wide hypothesis ranges over every legal annotated expression and type in every valid context. Checking one closed polynomial or its proof component is a different premise. [R250-093]

There are two structural mismatches. Pure-type-system conversion changes the assigned type while retaining the subject expression and its typed generation witnesses. The assessed `HasE.conv` rule instead changes the term polynomial at the same type through symmetric conversion plus a scope condition; reverse conversion can introduce a discarded subterm without a typing derivation for that subterm. Moreover, the upstream mode-label erasure retains applications, annotations and binders, whereas the actual `J` polynomial discards endpoint and proof coordinates. Equality of terminology supplies neither a typed translation nor an operational simulation.

Three controls identify what a proposed bridge would have to repair. First, the inherited Raw interface permits a non-weakly-normalizing $`\Omega`$. A faithful positive-step simulation into a globally weakly normalizing pure type system conflicts with the inherited nonnormalization and reflection facts; making the raw term an inert quotation changes that operational claim. Second, a reflexive identity can have the normal proof polynomial $`I`$ while its endpoint annotation contains $`\Omega`$. The proof polynomial alone therefore does not satisfy the upstream premise about legal annotated types. Third, reverse conversion at an ordinary closed reflexive identity carrier admits $`KI\Omega`$. It reduces to $`I`$, but reduction may continue forever in its discarded argument. That particular derivation uses neither Raw typing nor the `J` or extensionality rules. Restricting only the final carrier or requiring closedness does not establish strong normalization. These are the assessment's written rule instantiations using inherited lemmas, not new kernel executions here. They agree with the distinction between normalizing representatives and stronger properties of a supplied representation developed above.

The genuinely finite `FiniteDerives` fragment excludes backward conversion and already has its inherited `P01Candidates.finite_SN` theorem. Reproving that fragment through a pure type system would still require elaboration, system-wide weak normalization and nonempty-step simulation; it supplies no missing bridge for the unrestricted target. Likewise, normalizing the fixed witness $`c_3`$ cannot construct or normalize the complete derivation at its exact identity type. A target-specific derivation-normalization argument must preserve contexts, carriers and endpoints, cover every unchanged constructor and establish the needed canonical-form result. The family-245 theorem alone supplies none of these premises. The assessment records its literal scalar-fusion target as open. That historical source status is not a current claim overriding or reopening the exact-calculus independence and certificate results in §§8–9 and §11.

The negative transfer decision was based on a complete 72-page paper reading and bounded inspection of critical interfaces and proof stages. The recorded audit checked 33 upstream module identities (29,547 source lines), 30 target-root identities, 82 frozen scalar predecessors and four scalar sources. Identity checks are not a claim that every tactic or transitive Mathlib proof was independently read. Neither upstream nor target Lean was executed for that assessment. The upstream Lean 4.34.1/Mathlib pin and local Lean 4.19.0 pin remain distinct; importing a theorem or upgrading the toolchain is not justified by this inapplicability finding. [R250-093]

### 10.11 Typed telescopes, recursive universal types and exact source preservation

The representation boundaries above do not prevent a positive typed construction. A separate syntax-generated telescope nucleus makes arbitrary typed dependent products, sums and identities coherent under their stated formation rules; a recursive `All` extension joins this dependence to universal type binding. Their bounded historical source reviews accept the stated constructions and translations. This is stronger than an unreviewed design proposal, but it does not add rules silently to the original judgment or its extensional successor. The earlier design gate and still-in-progress control plan retain their historical status rather than overriding the later exact-source review. Positive substitution and contextual-J results continue to retain the raw I/SKK obstruction and imply neither normalization nor equality reflection through arbitrary heterogeneous links. [T11R81] [T11R76] [N250B-206] [N250B-207] [N250B-208] [N250B-209] [N250B-210] [N250B-224] [N250B-225]

[N250B-206]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/a16f18b461923a2cd4d3d150e583ebb59985c28971cf605a8e359f76a79dac08/README.md
[N250B-207]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/90b2a657a301e94869c39658ff0a3bde4659c87cf8d8031f4d7bfc647cebe6a7/PUBLIC_REVIEW_v2.md
[N250B-208]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/f4eb382dc54e142b14d943affe8602b8dbb2f3097eaea8f6e630f6d182e83545/DEPENDENT_ALL_DESIGN_v5.md
[N250B-209]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/73e85fd8b4750db3999d63b15de4780f589b546a44f8d3e45a246bbc0d16e5f6/CONTROL_PLAN.md
[N250B-210]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/963ff1bc8b09a31637ed9b616410807bd97d1565a6da6d5944573fd4e0bbba21/REVIEW.md
[N250B-224]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/14c1276fc9443f79c4dfcd12e802110f40f3c435482e82ae02068c887fa70d42/README.md
[N250B-225]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/6e1832ad33853ba245c46ef65e7eb560bfb79f76ea5c566b5488a1b223a856c5/REVIEW.md



#### 10.11.1 Derive semantic laws from formation rather than assume them

For a telescope Γ, D expresses admissible valuations, E relates two valuations in one parameter environment, and H relates valuations across the two endpoints of a relation environment. The unary type predicate F and heterogeneous predicate G are defined before their laws. A formed type receives a partial-equivalence-relation interpretation only after the induction establishing its laws. The distinction matters because arbitrary raw type syntax need not have lawful transport. [T11R118] [T11R81]

The relation-law package contains symmetry, transitivity and stability under raw conversion. Endpoint self-relatedness follows from symmetry and transitivity, rather than being an extra universal reflexivity claim about all raw terms. The context package proves admissible endpoints, symmetry and transitivity for E, endpoint conditions for H, two-sided respect of H under E, and the strong diagonal equation H(diagρ,η,ξ) iff E(ρ,η,ξ). The type package likewise proves F is a PER on admissible valuations, transport of F along E, separate left/right endpoint conditions for G, respect under the two endpoint PERs, two-sided valuation invariance, and the diagonal identification of G with F for **E-related**, possibly unequal, valuations. These records are induction conclusions; they are not covert formation premises. [T11R118]

Context extension illustrates why the conditions are not redundant. When the new head is related at the left valuation, its right endpoint must be transported to the right valuation before that extended valuation is declared admissible. Symmetry and transitivity similarly transport the head relation; heterogeneous respect uses both endpoint relations and then valuation invariance. For a typed identity A(p,q), transport also uses the fundamental properties of **both** endpoint polynomials p and q. Raw conversion alone does not supply these typed endpoint premises. A fundamental typing is a heterogeneous preservation statement for every admissible relation environment; its unary consequence follows by the context and type diagonal laws. [T11R118]

The constants and finite-leaf bridge keep this construction anchored to the accepted finite interpretation. For a nondependent arrow, F is the usual related-argument preservation condition. Its heterogeneous G requires each endpoint function separately to preserve its own domain relation, as well as the cross-endpoint mapping of the supplied Link. The I, K and S fundamental cases follow from their corresponding link lemmas under the relevant context/type laws. Translating a finite type code preserves its exact unary and heterogeneous interpretation; an existing `FiniteDerives t C` yields the fundamental interpretation of the unchanged atom t. This is not reconstruction of t or replacement of its literal source polynomial by an extensionally convenient term. [T11R137]

The public packaging makes the resulting objects explicit. `formedObject` has relation exactly F; `formedLink` has relation exactly G between the separately constructed endpoint objects. A dependent fibre is the formed body PER at an admissible argument, and Bottom outside that argument domain. Related arguments yield equal fibre PERs by formation-law transport. Consequently formed Pi and Sigma agree with the corresponding dependent PER constructions, and formed typed identity agrees with `IdPER` at the evaluated endpoints. These are equality statements at the selected interpretation, not canonical carrier equality independent of it. Raw still types Ω, and the retained theorem that Ω has no normal reduct remains. The typed construction therefore does not establish normalization of every term it types. [T11R76]

#### 10.11.2 Both coordinates of contextual J remain present

The contextual identity eliminator has a motive depending on an endpoint **and a proof coordinate**. The representation constructs a motive object over the accepted intrinsic identity context, proves its coherence from E-transport, and represents the submitted identity proof and base case with their exact polynomials. It then invokes the actual accepted contextual J operation. The output code is literally `jPoly d y e`; pulling the motive along the point substitution agrees with the represented target type `motiveAt B y e`, provided the displayed formation and typing hypotheses are supplied. One may not replace that target by a motive depending only on y or replace the proof e by literal I without the relevant equations. [T11R90]

A concrete positive witness uses context [Idα(x,y),α,α], with de Bruijn positions proof0, endpoint1 and original endpoint2. Its motive is a dependent sum whose first component is an α-identity from the original endpoint to the new endpoint, and whose second component states Raw identity of the proof coordinate with I. The base is the pair (I,I). Simultaneous substitution gives the exact base and target types, including the shift beneath the Sigma binder; the literal J term is typed at that target and satisfies its fundamental relation. [T11R151]

The witness is not confined to a Raw-refining carrier or a literal reflexivity token. Choose the parameter PER interpreting polymorphic identity, which relates I and SKK although they are not source-convertible. Evaluate the context at original endpoint I, new endpoint SKK and proof I I. The proof is convertible to I but is not literally I. The same J derivation remains valid, exercising both the changed endpoint and nonliteral proof coordinate. This establishes the intended typed coherence, not raw conversion of I and SKK. [T11R151]

Related controls explain the limits. Total links from a total PER to Raw and back can relate nonconvertible endpoints without reflecting equality on either side. A one-sided identity predicate can admit a witness outside its purported right identity PER. An unformed Raw-indexed family can contain I over one related index while failing over the other. Inspecting proof syntax is not invariant under conversion. Finally, reverse raw conversion can introduce a discarded out-of-scope argument: closed I is convertible to K I var0, whose polynomial is not scoped at depth0. These are source-level separating theorems and countermodels; neither a name such as “Link” nor raw convertibility alone grants the absent transport or scope law. No fresh execution of their axiom-print requests is reported here. [T11R21]

IndependentControls checks the corresponding boundaries in FullPER itself. Universal types range over every saturated PER, including the empty PER; Raw remains conversion, and sums use actual projections. The original I and redundant compiler endpoints are typed-related at EndN while remaining Raw-separated. Paired admissible environments exclude both a single EndN variable and the older endpoint coordinate of theta from Raw. The newest identity-proof coordinate, by contrast, legitimately erases to Raw and supports the specified proof-sensitive motive; those two coordinates must not be confused. A further assumed typed identity does not entail Raw reflection. These controls use the imported FullPER fundamental theorem and explicit environment ordering, rather than automatically inheriting another model's proof or licensing arbitrary unformed motives. [A750-T50-116](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c47711ac052a8aaf0b6f9e9455b158d3a6edc01af1fd46e4eb9b4f8db2d6e0aa/IndependentControls.lean#L16-L45) [A750-T50-116](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c47711ac052a8aaf0b6f9e9455b158d3a6edc01af1fd46e4eb9b4f8db2d6e0aa/IndependentControls.lean#L48-L95) [A750-T50-116](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c47711ac052a8aaf0b6f9e9455b158d3a6edc01af1fd46e4eb9b4f8db2d6e0aa/IndependentControls.lean#L97-L160)

#### 10.11.3 Recursive All requires two distinct binder lifts

The extension's types contain parameters, Bottom, Raw, arbitrary typed Pi and Sigma, typed Id, and recursively generated All. There is no object-language universe or Type:Type. All binds a **type parameter**: it shifts free type parameters in the surrounding telescope while leaving term indices alone. Pi and Sigma bind a **term variable**: substitution must lift term indices in the body and in every replacement type. Literal renaming, composition, top cancellation and mixed-substitution equations keep these lifts separate, including both coordinates of the J motive. Confusing the two lifts would change open dependent replacements even if some closed examples survived. [T11R81]

The guide's construction defines raw unary and heterogeneous predicates together by structural recursion. At All, unary uniformity invokes the heterogeneous predicate of the strictly smaller body. It does not first assume the desired PER or soundness theorem. Finite telescope valuations are total evaluator environments with an unused zero tail; type weakening leaves term coordinates intact. Raw term-substitution and type-renaming equations precede formation-law proofs. [T11R81]

Semantic replacement is conditional on an exact image match relative to a lawful source relation environment: separate unary endpoints, the heterogeneous relation and both diagonal image equations are required. This is a metatheorem hypothesis, not a new typing premise. In the structural induction on the target type, the source environment stays frozen when the target valuation gains a term prefix; syntactic weakening of replacement images cancels that prefix semantically. Under All, it extends by the newly selected PERs and Link. Instantiation obtains the image hypotheses from **smaller replacement-formation conclusions**, evaluating image PERs separately at the two target valuations and taking their actual heterogeneous predicate as the Link. No formation theorem for the substituted result is used to justify the substitution theorem itself. [T11R81]

The formation and typing induction then carries the smaller body results as hereditary conclusions. All introduction derives uniformity at arbitrary Links, including diagonal endpoint environments. All elimination and finite imports use the smaller replacement laws. The strong diagonal argument permits unequal E-related valuations; its reverse direction changes the right valuation by invariance, transports the within-endpoint relation, and applies respect to the right result. It does not identify the two valuations. Intrinsic mixed representation subsequently proves equality of image parameter environments along unary E while retaining the genuine heterogeneous relation for independently evaluated endpoints. Unary context equality is not substituted for cross-endpoint relation preservation. [T11R81]

These construction details are stated in the inherited proof guide, whose exact dependency and review digests are preserved in its source. The guide reports a frozen47-module nucleus and an automated independent contract review, not human-specialist validation. This integration does not rerun or independently recheck every imported module. The positive direct witnesses below retain their own inspected declarations and explicit dependencies. [T11R81]

The mixed-algebra source makes capture precautions into equations. Write `mixed σ τ A` for simultaneous term/type substitution and `psub` for substitution in a term. Its composition law is

```text
mixed σ₂ τ₂ (mixed σ₁ τ₁ A)
 = mixed (n ↦ psub σ₂ (σ₁ n)) (n ↦ mixed σ₂ τ₂ (τ₁ n)) A.
```

Input term substitution changes only the polynomial replacement family: `mixed σ τ (subst δ A) = mixed (n ↦ psub σ (δ n)) τ A`. Output substitution acts on both images: `subst δ (mixed σ τ A) = mixed (n ↦ psub δ (σ n)) (n ↦ subst δ (τ n)) A`. The two-coordinate J motive requires two lifts:

```text
mixed σ τ (motiveAt B y e)
 = motiveAt (mixed (pup (pup σ)) (n ↦ wk (wk (τ n))) B)
            (psub σ y) (psub σ e).
```

A replacement with a free term and a free type parameter shifts both when it crosses the respective binders. Literal positive capture examples and rejected unshifted equations separate these operations. If `TyScoped n A`, `ScopedSub n m σ`, and every `τ k` is `TyScoped m`, then `mixed σ τ A` is `TyScoped m`. These are exact substitution and scope results, not merely naming conventions. [F250-165]

For semantic transport put `EvalImages σ η(n) = eval (σ n) η`. Under `ImageMatch τ r η ξ s`, the three equations are

```text
F (mixed σ τ A) r.left η t u = F A s.left (EvalImages σ η) t u
F (mixed σ τ A) r.right ξ t u = F A s.right (EvalImages σ ξ) t u
G (mixed σ τ A) r η ξ t u = G A s (EvalImages σ η) (EvalImages σ ξ) t u.
```

`ImageMatch` supplies left, right, cross and both diagonal image conditions at frozen base valuations. The source environment `s` stays frozen through term binders while replacement images weaken; the All case needs the two diagonal clauses as well as the cross clause. These hypotheses belong to the substitution metatheorem, not to new formation rules and not to a licence to treat arbitrary raw target types as lawful. They make precise the semantic transport used in §10.11.3. [F250-173]

#### 10.11.4 Open replacements and a joined dependent universal witness

The finite syntactic substitution interface uses an explicit list of term components. Each telescope declaration is instantiated using its previously supplied tail components; replacement types may depend on **all variables of the full target context**. Unused term-image entries are atom-zero, whereas unused type-image entries are Bottom. An identity list agrees with the total variable map only on the finite scope in question. Its action is proved by scoped extensionality; it is not globally equal to the total identity function. [T11R81] [T11R139]

An explicit replacement is Id Raw(var0,var0) in target context [Raw]. It is formed and genuinely open: it is not scoped at depth0. Mapping the sole source parameter to this type and its sole term component to I gives a mixed context map from the target into the source [Param0], and preserves the source variable's typing as the literal I at that replacement. The All-elimination map also accepts this open replacement. At the unused index1, the one-component identity list returns atom-zero, not var1, giving a direct refutation of the alleged global identity-tail equation. No closedness restriction on replacements can be added without excluding this positive example. [T11R139]

The joined example is

Q = All α. Pi x:α. Sigma y:α. Id α x y.

Its witness q is the exact bracket abstraction of the open pair (var0,I). The body is formed and q is typed before All introduction. Instantiating Q with **Q itself** yields exactly Pi Q (Sigma Q (Id Q var1 var0)); All elimination supplies that typing and its fundamental interpretation. This self-instantiation is in the declared recursive grammar, not an assertion of Type:Type or a change to the canonical source conversion. [T11R16]

Polymorphic I can similarly be instantiated at any formed replacement A, yielding the arrow A→A. The controls instantiate it at an open identity over [α,α], at an inhabited dependent Sigma over [α], and at the Raw-specialized Sigma family. The open pair relates (I,I) to (SKK,I) across the corresponding unequal related valuations while retaining ¬Conv(I,SKK). With Raw indices, both fibres at I and SKK are inhabited by their own pairs, but the I-pair does not inhabit the SKK fibre: nonemptiness does not collapse the dependent family into a constant relation. [T11R16] [T11R151]

Capture protection is visible in the exact nested equation. Substituting the open Sigma replacement through All followed by Pi Raw shifts the outer term occurrence to var2, while the inner identity's bound endpoint remains var0 and its type parameter becomes Param1. Both binder effects are necessary. This is a literal syntax equation, accompanied by independently meaningful inhabitation and relation controls, rather than an appeal to a vague claim that substitution is “capture avoiding.” [T11R16]

#### 10.11.5 Translate retained legacy derivations without changing their code

The recursive extension also has a constructor-faithful translation of the entire old type grammar. Parameters, Bottom and Raw remain themselves; old untyped identity becomes typed identity at Raw; arrows become nondependent typed Pi; old Pi and Sigma bind Raw; All is recursively translated wherever it occurs. Term-index substitution, instantiation, motive substitution, type renaming, both lifts and type substitution commute with this translation by structural induction. Finite-code embedding translates to its exact finite interpretation. This is a grammar translation, not literal equality of old and new type syntax. [T11R49]

A `RawContext` provides an actual finite syntactic typing of every in-range variable at Raw. Such contexts extend by Raw and survive type weakening. Any scoped polynomial is typed at Raw by induction on variables, atoms and applications. The identity context Theta requires care: its newest declaration is Id, not Raw, so the explicit proof-erasure rule is needed to obtain Raw access there. A supported legacy motive is first formed in an all-Raw context and then transported unchanged into Theta. [T11R49]

Two transport interfaces must remain distinct. A total identity-polynomial substitution is used only as a syntax-scoped interface. The finite component substitution instead has atom-zero term padding and Bottom type padding. Its action on a formed, scoped type is the identity by the finite-identity theorem; no invalid global equality between its padded function and Poly.var is used. This supplies formation transport into any suitable RawContext, including the two-coordinate J context. [T11R49]

The derivation translation consumes the accepted **Type-valued retained tree before its erasure** to the old Prop judgment. Its support predicate checks every displayed term and type at the actual term-binder depth, including both identity endpoints, implicit All replacement types, Pi/Sigma bodies and arguments, the two-extra-coordinate J motive and displayed conversion endpoints. All binding does not add a term coordinate. Internal hidden histories of a PolyConv certificate are not traversed. Thus support of a retained derivation is stronger than scope of its final term, but is not a claim to inspect every internal conversion witness. [T11R66]

Induction on this retained tree translates every old rule, including All introduction/elimination and genuinely nonfinite dependent All, with **exactly the old polynomial**. There is no Prop-to-Type reification and no reconstruction of imported finite atoms. The applications, dependent introductions/eliminations and J cases use the appropriate commuting equations and separately supplied formation/scoping premises; conversion retains the actual displayed conversion and target scope. Erasing the retained tree still recovers its original old judgment. Concrete witnesses include polymorphic identity, an open identity replacement involving var0, the nonfinite dependent-All tree with literal abstract K, and its self-instantiation. These examples broaden the explicit grammar comparison beyond the finite nucleus without changing that nucleus's prior restriction. [T11R66]

The older finite-image comparison has a stricter domain than this recursive-All result. Its Type-valued derivation predicate excludes All introduction and elimination even if the final displayed type happens to be finite; its accepted old All types must be whole finite-code images. Decoding supplies a unique translation on that domain. The later recursive comparison preserves the unary and heterogeneous interpretations and represented objects on its broader supported grammar. An invalid generalization from an unshifted parameter assumption remains excluded: the premise at Param0 cannot simply become All Param0. These restrictions concern particular derivation interfaces, not the loss of the earned recursive translation. [S250-L255] [S250-L256] [S250-L292]

For the separate legacy admissibility interface, a finite prefix of a type substitution suffices up to the type's **maximum free parameter index plus one**, with the appropriate decrement beneath All, not merely the number of parameter occurrences. Substitution agreement then proves finite-prefix completeness and arbitrary type substitution; term substitution, type substitution and their mixed compositions keep their stated order. Nested replacement controls preserve the endpoint and proof coordinates of J and both kinds of binder lifting. The later intrinsic representation uses finite term lists with zero padding and formed pullbacks; it preserves the exact substituted polynomial rather than choosing a semantically equivalent replacement. [S250-L408] [S250-L357] [S250-L427]

[S250-L255]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/47675347844cf2858eb2e5a0aea9bbca08cdf90e4de0aee7f26cb8e2a73f9d45/TypedLegacy.lean
[S250-L256]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/47ed250bec3cc080c689adeade033b52acd88d733ed897065bb1a7605f310585/AllLegacyComparison.lean
[S250-L292]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/4f1fce0d4f76ff89feb6e35bdef8d1a70d1a588238b18718c048786d48dafcd4/IndependentAllRuleControls.lean
[S250-L408]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6ae02ec07b67a81f3019192118e44d4ac37cd26f9ad61f09831c8fafd55ce121/SubstitutionAdmissibility.lean
[S250-L357]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5ef51c33cee2464f514881e06bd9b647db355cb4297bbdd6276284dd5a720b2f/IndependentControls.lean
[S250-L427]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/736b408e67348b264191a85f0e9591bf8c209ed4dd557bed83e4e1fe83163722/AllRepresentation.lean

#### Exact formation and substitution witnesses

The direct finite-telescope sources support the construction above at distinct levels. `TypedSyntax` requires formation, scope and endpoint typing in the syntax itself; `TypedSoundness` derives context and hereditary type laws by mutual induction. `TypedPiLaws` obtains its dependent-function PER, transport, respect, endpoint and diagonal laws from the context, domain and extended-context codomain laws. The recursive-All structural source derives formation of the result and context, scope, and preservation under type-parameter renaming. Its finite comparison identifies both unary F and heterogeneous G on embedded finite codes with the retained finite interpretation. These are positive structural and semantic preservation results, with their context premises intact. [T750-C675] [T750-C689] [T750-C711] [T750-C700] [T750-C710]

`IndependentNucleusContracts` proves an empty-context variable untypable at any result type, rejects the malformed Raw identity over an arbitrary parameter, and exercises the strong diagonal theorem at related but unequal valuations. Its positive pair witness also has distinct endpoint objects as well as distinct valuations, so it is genuinely heterogeneous. The same source retains zero padding of the empty substitution and literal typed substitution. `SubstitutionControls` supplies concrete open two-sort, dependent-J and Sigma certificates, preserves opaque finite terms as atoms, and binds an admitted candidate to the actually substituted source. Its counterequations distinguish an unlifted substitution from capture avoidance, sequential replacement from simultaneous replacement, and the required two J lifts from one. The positive substituted certificates therefore retain both endpoint and proof coordinates; their nontrivial cases cannot be reduced to closed examples or merely equal denotations. [T750-C690] [T750-C724]

[T750-C675]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b65b90129c3d5e198f9e9266efb8295cea016b41be541b0dbef7683a6438357c/TypedSyntax.lean
[T750-C689]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ba9667b33cb3b6268b3450dbd5a803bb880948d12e2b74f1b3739165ee109143/TypedSoundness.lean
[T750-C690]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/bb2030369ada2d2bf6e355e8f92931989eb4359862169ec41912e610b1b7a2a0/IndependentNucleusContracts.lean
[T750-C700]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/be56bb140b8d9c9ce720eb7f142567b2d4f0f9af56684a79544b8b83959b571d/AllStructuralBase.lean
[T750-C710]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/bf768fbeeff2ff79aba29a1ce1579dbc877239561a8345873b60f2891906ef1a/AllFiniteComparison.lean
[T750-C711]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/bf99ba54a2ee69f0856dc50c7a4c0dc90e3789d590058dcae53909fe39e5e489/TypedPiLaws.lean
[T750-C724]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/c3d31d2c24e9db193bbe60801bffdbc54e1a61ddb13a21ca19672259c57e7dec/SubstitutionControls.lean


<a id="final189-b03-malformed-and-varying-images"></a>

A concrete malformed replacement shows why the diagonal-image condition cannot be omitted. Let A=Sigma(Param0, Id_Raw(var0,I)) and interpret Param0 by the total PER. The raw unary formula F(A) relates (I,I) to (SKK,I), but the right pair is not self-related: its dependent Raw identity would force Conv(SKK,I). Consequently G(A) at the diagonal environment does not relate that pair, and the unrestricted equation G(diagρ,η,η)=F(ρ,η) for every raw type is false. An ImageMatch for this malformed image would imply the excluded diagonal relation, so it is impossible. Formation-dependent diagonality is doing mathematical work, not merely documenting a convention. [F189B-823](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/de9ec5d46ba83491c91dfa416c6fe0b896c9d9f8a49605a9ee5fd65dc02376c1/IndependentMalformedReplacement.lean)

The independent positive mixed controls retain the other side of the distinction. Their image parameter environments actually differ between target valuations headed by I and SKK, rather than being merely syntactically open. They import the finite application I I as one opaque atom and preserve that exact atom through an open contextual type substitution. A nonempty heterogeneous replacement relates (SKK,I) and (I,I) across unequal endpoint interpretations, and the resulting All instantiation acts on that genuine Link. These examples support open code-preserving substitution without imposing equality of the two endpoint PERs. [F189B-869](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ed3f7e8fd54071a09a8d166dbf3354278f92050ee219e478ce0f62c52c3b1374/IndependentMixedControls.lean)

<a id="baseline141-extensional-only-dependent-target"></a>

The IndependentDependentTarget control also makes the target calculus substantive. It constructs an extensional-only context [proofId], a genuinely term-dependent identity replacement, and then a two-entry telescope whose newer declaration depends on the older one. Closed type substitution yields the displayed HasE result in that dependent target. Original context formation is excluded, so no original Has derivation at any result type can inhabit the two-entry target. This is stronger than merely showing that a replacement is syntactically open, but remains conditional on the imported structural and substitution theorems; no fresh dependency replay is asserted. [Exact source](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/0a4017c76784ee709bdfcb43ec57b61dc7b210a227ae4619a8573981f9ee403c/IndependentDependentTarget.lean#L12-L73)

#### 10.11.6 The retained boundary and evidence scope

The twelve sources contribute different things: syntax and derivation translations, semantic-law proofs, exact intrinsic packaging/J, positive joined witnesses, separating countermodels, structural controls and an explanatory dependency guide. The substitution-readback file is different again: it requests definitions and checks for index/type composition, their interchange, finite-prefix elimination/completeness, typed and mixed substitution, and open two-sort, J, Sigma and source-changing substitution controls. Its `#print`, `#check` and `#print axioms` commands preserve the intended inspection surface; their presence supplies no new output or replay result. The structural and endpoint files' own audit commands have the same limitation. [T11R44] [T11R139] [T11R21]

The positive results do not establish raw eta, equality reflection through arbitrary Links, normalization, higher identity, arbitrary frontend correctness, canonical unary carrier equality, full U11 closure or numerical identity of actual bearers. Typed Id here is equality in the selected PER, with witnesses convertible to I; it is not a universal equation between source conversion and semantic relatedness. Formation and fundamental premises are doing real work, as the Raw-family and one-sided-endpoint countermodels demonstrate. Preserve those premises while crediting the exact code-preserving translations, genuinely open substitution and joined dependent/impredicative witnesses that have been obtained. [T11R81] [T11R21] [T11R151]

<a id="baseline141-rigidity-relative-sigma-eta"></a>

Even supplying the explicit Rigidity hypothesis does not settle the universal pair identity. For SigmaRaw=Σ Raw.Raw and Eta=Π z:SigmaRaw.Id_SigmaRaw(z,pair(fst z,snd z)), the tagged-PER source validates Rigidity while refuting Eta, excluding every HasE proof of Rigidity→Eta. The original componentwise PER validates both and excludes every HasE proof of Rigidity→(Eta→bottom). Thus the additional result is two-sided nonderivability relative to Rigidity, not merely failure of unrestricted eta or independence of Rigidity itself. Both exclusions retain their imported fundamental-theorem dependencies; no new compilation is asserted. [Exact source](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/08710f5ab91d89ec916330bd68cb7bc3663e0b6902e0db6f26337e6f9e92404f/Boundary.lean#L27-L122)

The companion review records the converse relative boundary: its imported exclusions rule out every closed HasE witness of Eta→Rigidity and Eta→(Rigidity→bottom). This is distinct from the Rigidity-relative exclusions above. The sum controls also exhibit equal raw projections for I and pair(K,K I) while the tagged Sigma relation separates them; canonical pairs satisfy the eta body, and the old componentwise model satisfies that body even at the ghost I. The Pi/All rigidity interpretation is unchanged between these two PER models. These are exact formula checks and applications of imported separation and model results, not new proofs of those imports, unrestricted raw eta, or fresh compiler acceptance. [SUB250-F28-039](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/54d7af331e0852a5aae9632666aaab3edecb7cb3036d0ef9f1c9ac9998f3a22e/Independent.lean#L4-L23) [SUB250-F28-102](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/60f12a1978a6400267104564d9cbef75f4dcb3ba24730bd1d67abaa758b714de/ReviewControls.lean#L34-L61)

The tagged interpretation supplies its own actual-E soundness construction rather than inheriting the old componentwise F theorem. Its Sigma relation requires the two projection relations and equivalence of the predicates tag(z) and tag(w), where tag(z) means raw conversion to pair(fst z,snd z); it does not require both tags to hold. Conversion invariance of this predicate supports saturation, and dependent environment transport supplies symmetry and transitivity. Structural term and type substitution, fresh finite-grammar soundness, and mutual induction on the actual context, formation and typing recursors then yield the new fundamental and formation-coherence interfaces. In the J case the motive is transported across both the endpoint and the supplied proof coordinate in the actual theta context. These are conclusions of the displayed semantic argument, not new premises inserted into the source grammar. The term carrier, source recursors and raw/compiler transport facts remain supplied imports, with no fresh compilation, unrestricted Sigma eta or enlarged source rule inferred. [A750-F50-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/adfe1306346b6d5f4267c1acaddcef3c20de13db4753d467542deeac613aae8a/TaggedPER.lean#L20-L54) [A750-F50-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/adfe1306346b6d5f4267c1acaddcef3c20de13db4753d467542deeac613aae8a/TaggedPER.lean#L75-L158) [A750-F50-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/adfe1306346b6d5f4267c1acaddcef3c20de13db4753d467542deeac613aae8a/TaggedPER.lean#L243-L294) [A750-F50-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/adfe1306346b6d5f4267c1acaddcef3c20de13db4753d467542deeac613aae8a/TaggedPER.lean#L382-L402) [A750-F50-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/adfe1306346b6d5f4267c1acaddcef3c20de13db4753d467542deeac613aae8a/TaggedPER.lean#L516-L664)

The retained tagged interpretation also supports full external dependent induction under semantic premises: ContextLaws for Γ, TypeLaws for P over N :: Γ, and Fundamental evidence for the zero seed and dependent step yield Fundamental Γ (sectionPoly p s) (Pi N P). The proof pairs each index with its fiber witness, iterates the related total-space step from the related seed, and transports the resulting fiber along the projected-index equation before applying the section evaluation equations. It imposes no old FormE premise or separately supplied rigidity witness, and the displayed argument uses neither a Sigma-eta premise nor a Sigma-elimination premise. This semantic closure is not a source HasE derivation, soundness of an entire enlarged grammar or a received transitive dependency audit. [SUB250-C9-003](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4d38059e808101073cbbb407dc4acff7c3da785fd5592ef3d302928ee7397c37/TaggedInduction.lean#L18-L77)

Three substitution interfaces must be distinguished when applying this construction. The original fifteen-constructor `P01DF.Has` judgment admits term substitution by **every total** index map and type substitution by every type map, with no caller-supplied finite support, scopedness or semantic admissibility premise. This is a proof transformer for the unchanged Prop-valued judgment. Its type-substitution proof uses the old unrestricted All rules and a binder-aware finite prefix sufficient for the submitted type; it does not reclassify arbitrary old terms as finite typed terms. The telescope nucleus instead derives its laws from `Ctx`, `Form` and typed premises, and its finite substitutions use zero-filled unused term slots. The recursive-All mixed substitution adds finite type images with Bottom padding, formation-dependent image laws and the two distinct binder lifts. The stronger hypotheses of the latter theorems are not missing hypotheses of the first: they concern different judgments and stronger semantic conclusions. [N250B-219] [N250B-220] [N250B-224] [N250B-225] [N250B-210]

The earlier fifteen-constructor P01DF judgment states a separate fundamental theorem over arbitrary heterogeneous relation environments and pointwise raw-convertible index environments. Its seven-constructor raw PolyConv deliberately omits abstraction congruence, and no typing constructor accepts arbitrary semantic validity. The displayed J case nevertheless leaves a proof-coordinate transport obligation visible: hbase starts at B(x,I), and hm explicitly transports the endpoint from x to y while retaining I as the proof coordinate; the final relation is then selected at B(y,eval p). The additional transport from I to the supplied identity evidence is not exhibited in that branch. Because imported definitions and elaboration were not checked, this is an unresolved local proof obligation, not an observed compiler failure or a newly accepted fundamental theorem. Its stated unary and substitution semantic corollaries depend on that theorem. This qualification is separate from the already retained syntactic substitution transformer and does not transfer either interface to the later contextual HasE or Joint judgments. [SUB250-R81-097](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/604c355ab04ff6603144ee4e879dbe5d52ddbfbb7d0956fe3e8cbeac3dfec8d7/P01DependentFundamental.lean#L8-L196)

The Joint structural port adds another judgment-specific interface. Context inversion retains the old-E inclusion case; dependent lookup gives a formed lookup type, enabling substitution by any Joint-typed argument and syntactic regularity of the two added result types without semantic reflection. Its mixed substitution requires a formed target context, Joint formation of every type image and Joint typing of each term image at its transformed dependent lookup type. Under a term binder, term images lift and all replacement types weaken; under All, type images lift while the term map is unchanged. The sum branch requires two such term lifts and two weakenings of replacement types. Closed N is fixed, and the step-family square preserves the literal induction witness after substitution. These equations support the authored old-E-to-Joint and Joint-to-Joint formation/typing transformations, including the new elimination and induction cases; they do not assert unrestricted replacement by unformed types or a new dependency audit. [NEXT-J12-20](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1eee1923d77df4ecff12aaba27a61477ee249e01997174243d06e13d36f4873a/JointRegularity.lean#L10-L73) [NEXT-J12-168](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3b6bbb780b092407089122ae93e51f381fe40e4f350778bdab15253b990f2fad/JointMixedSubstitution.lean#L10-L63) [NEXT-J12-168](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3b6bbb780b092407089122ae93e51f381fe40e4f350778bdab15253b990f2fad/JointMixedSubstitution.lean#L229-L246) [NEXT-J12-168](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3b6bbb780b092407089122ae93e51f381fe40e4f350778bdab15253b990f2fad/JointMixedSubstitution.lean#L405-L435) [NEXT-J12-244](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/4aefb592968abd48d87aa45d1191d0ae7f47d191758f467123f21f2e076f0c99/JointMixedAlgebra.lean#L11-L47)

The pure type specializations retain the distinction between actual E and actual Joint judgments. In each, every replacement type must be formed in the target context, and each source lookup must preserve the same term variable at its substituted dependent type; only an empty source telescope makes the lookup condition vacuous. Substituting the newest type variable restores the original telescope and derives the result-formation premise for All elimination, rather than assuming it. A finite type-image list needs formation only at its actual entries, with Bottom supplying the remaining images. Typed composition also respects order: term substitution after type substitution acts on the replacement types as well, whereas type substitution after term substitution keeps the already target-relative type images. These are judgment-specific applications of the imported mixed and dependent substitution theorems, not replacement by merely scoped types or an identification of HasE with HasJ. [SUB250-U20-179](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/701a3e5d84e9dcf3e5607ce2be886a6e2c7ecd17dc38c672a3418594691c3bd8/TypeSubstitutionApplications.lean#L12-L132) [SUB250-U20-128](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6617c64a77785b81b55db3d3c4e6605e429f233f77fb8bf3306ffcd2ea34dff8/JointTypeInstantiation.lean#L13-L136)

The underlying actual-E mixed-substitution theorem carries both replacement families at once. It assumes a formed target telescope, actual-E formation of every type image τ(n), and actual-E typing of every term image σ(n) at the mixed image of its dependent lookup type. These are stronger premises than mere scope and concern HasE rather than HasJ. Under a term binder, σ lifts and every τ image weakens; under All, the telescopes type-weaken, the new type image is parameter0 and the older images type-weaken, while σ is unchanged. The endpoint-and-proof context of J requires two term lifts and two weakenings of each type image. Mutual induction over actual FormE/HasE handles finite imports, dependent products and sums, J, conversion and both extensionality rules, carrying the explicit scope obligations. The exposed typing corollary follows by applying the formation theorem to an identity formed from the supplied typing and then inverting it. Finite type-image lists may use formed Bottom padding, but arbitrary unformed replacement types are not admitted. This source proof retains the imported structural and mixed-algebra interfaces and supplies no fresh dependency audit or compiler result. [A1000-S33-066](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ef218f67761ff75d7a5a68cb97f03f6699c1a3eb2a9a91625719939272df652e/HasEMixedSubstitution.lean#L11-L74) [A1000-S33-066](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ef218f67761ff75d7a5a68cb97f03f6699c1a3eb2a9a91625719939272df652e/HasEMixedSubstitution.lean#L76-L146) [A1000-S33-066](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ef218f67761ff75d7a5a68cb97f03f6699c1a3eb2a9a91625719939272df652e/HasEMixedSubstitution.lean#L147-L247)

The concrete type-substitution controls distinguish capture avoidance from mere replacement-list formation. Starting from I at All(α1→α1), replace the free parameter in context [Raw] by IdRaw(var0,var0). The resulting Pi codomain under All is IdRaw(var1,var1); leaving var0 there would capture the original free variable. Closing that target variable by the typed substitution var0↦I changes both endpoints inside the injected type image and gives All(IdRaw(I,I)→IdRaw(I,I)); retaining the old images after that term map gives a different raw type. A separate closed replacement proofId is formed only in actual E, using the supplied extensional branch witness. Type substitution alone then yields I at All(proofId→proofId), while original formation of proofId, and hence original Has typing at that result for any polynomial, is excluded. These controls preserve the actual-E premises and do not infer that merely scoped replacement types suffice. [NEXT250-Z50-217](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a781b181d745e877b147e700619d3de54864bbefc1fb6f0ef0af768637849391/TypeSubstitutionControls.lean#L16-L49) [NEXT250-Z50-217](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a781b181d745e877b147e700619d3de54864bbefc1fb6f0ef0af768637849391/TypeSubstitutionControls.lean#L51-L70) [NEXT250-Z50-217](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a781b181d745e877b147e700619d3de54864bbefc1fb6f0ef0af768637849391/TypeSubstitutionControls.lean#L72-L104)

The independent actual-E term-substitution controls use CtxE and arbitrary HasE evidence throughout. Context inversion forms dependent lookup types, which builds the top substitution sending the newest variable to any E-typed a:A and retaining the older variables. Substitution then gives exactly psub(cons a var,b) at inst(B,a), with a parallel formation theorem; an identity whose endpoint was the newest variable becomes Id_A(a,a). Typed substitution maps compose by substituting the second map into each first image. Under a term binder the images lift with pup and the dependent types change accordingly; under All the telescope is type-weakened while the term map stays unchanged. These are applications of the imported actual-E structural theorem, not replacement by untyped arguments or a transfer to a different judgment. [SUB250-FINAL28-190](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/722bc48e3307e5f73d9650eaf5e2d2a40f41fe1523f6338743d41ff83bc99acd/IndependentControls.lean#L9-L72)

The underlying actual-E dependent term-substitution construction supplies the general theorem used by those controls. Each lookup image must have HasE typing in the target telescope at its simultaneously substituted dependent type. With a formed target context, mutual formation and typing induction carries FormE and HasE through substitution, including finite type images, J and both extensionality rules. A term binder lifts the map with pup and requires formation of the substituted head; a type binder weakens the telescopes while retaining the term map. J uses two lifted term binders for its endpoint-and-proof context, while product abstraction and extensionality retain their scope obligations. Thus no original-Has witness is required for substituted terms, but arbitrary untyped images are still excluded. The construction keeps the unchanged grammar and imported weakening, conversion and substitution equations; it supplies no new execution or source axiom report. [NEXT250-X25-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9830e8dd5ffa26c1a28dfc85fd2f7660e6c56088ce4acae67035e3884cdbdfc3/HasEDependentSubstitution.lean#L11-L63) [NEXT250-X25-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9830e8dd5ffa26c1a28dfc85fd2f7660e6c56088ce4acae67035e3884cdbdfc3/HasEDependentSubstitution.lean#L65-L122) [NEXT250-X25-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9830e8dd5ffa26c1a28dfc85fd2f7660e6c56088ce4acae67035e3884cdbdfc3/HasEDependentSubstitution.lean#L136-L229) [NEXT250-X25-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9830e8dd5ffa26c1a28dfc85fd2f7660e6c56088ce4acae67035e3884cdbdfc3/HasEDependentSubstitution.lean#L231-L240)

The old-E instantiation/composition control retains concrete applications rather than a new general substitution theorem. In its imported genuinely dependent context it obtains I at the endomorphism type of the supplied image both by top type instantiation and by universal introduction followed by formed elimination. It then composes a nonrenaming mixed map with the single typed Raw substitution sending the head to I. Applying the mixed-substitution interface to the imported J-conversion input gives the unchanged displayed polynomial K (J I I I) I at Id_Raw(I,I) in the empty context. These are dependency-relative proof applications; the imported context, image formation and nonrenaming map are required, not arbitrary unformed replacements or observed kernel results. [NEXT-C8-226](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/463c15dd52a18e24461582e91060aff958bf342486b4ae3693e6c42de7efe501/IndependentInstantiationComposition.lean#L11-L32)

The source-preservation obligation also survives each transition. The nucleus's legacy translation supports a restricted displayed Type-valued derivation tree, excluding unsupported old universal rules. The later recursive-All translation covers the supported old universal tree and finite-instance bridge with exact polynomials, including a finite application imported as one opaque atom. One must not replace `atom (Term.app f a)` by `Poly.app (atom f) (atom a)` merely because their evaluation agrees. Neither translation extracts a Type-valued syntax tree from an arbitrary Prop proof or inspects hidden conversion derivations. The recursive-All proof discharges image matching from smaller formed replacements; the malformed Sigma example above explains why unrestricted raw images cannot be substituted into that semantic theorem. These are the code-preserving gains earned by the later design repair and acceptance, not a claim of normalization or a universe of all types. [N250B-210] [N250B-224] [N250B-225]

The reported checking scope is finite and attributed. The nucleus review describes a 47-module closure, 17 added modules and 300 declaration audits; the recursive-All review describes 81 modules, retaining 47 inherited modules, and 588 candidate plus 44 independent-control declaration checks. The declared axiom boundary is `propext`, `Classical.choice` and `Quot.sound`. These source reports are evidence of historical bounded review, not present kernel output or independent human peer review. The positive joined witnesses, nonempty unequal endpoint Links, Raw boundary and exact old-tree translation remain the mathematical content; counts alone cannot establish them. [N250B-210] [N250B-225]

The scripts explain how that evidence was meant to be reproduced. The dependent-All `check-all` and `check-module` entry points delegate to explicit reproduction drivers. The drivers demand a readable `TOOLCHAIN_ENV`, check the declared Lean executable hash, and use the pinned import environment; they do not independently rebuild and verify every external mathlib object. The source-manifest utility records ordered imports and source hashes. The readback generator enumerates declarations and emits `#check`, `#print axioms` and audit commands; regex-based enumeration and generated commands are not their successful outputs. The public portable driver preserves that checking contract without local absolute paths. The normalized historical failed-log copy retains its failure diagnostics, not an invented success. [N250B-211] [N250B-212] [N250B-213] [N250B-214] [N250B-215] [N250B-216] [N250B-217] [N250B-218]

The sibling wrappers have their own contracts. The syntactic-substitution checker relies on the externally verified environment rather than independently hashing its Lean binary; `verify-inputs` checks the specified manifests, candidate and reviewer-control files, and recorded historical exit status. Its verification shell invokes those checks and readbacks. The nucleus's single-module checker does check the executable hash, validates module names and writes separate fresh logs; its `check-all` and reviewer `compile-one` wrappers delegate rather than furnish extra mathematical evidence. None of these files has been sourced or run here. [N250B-221] [N250B-222] [N250B-223] [N250B-226] [N250B-227] [N250B-228]

The normalization boundary in §10.3 has the same distinction between design, acceptance and reproduction. The design/admission files propose and delimit the literal exposed `S K (K Ω)` polynomial; the later independent review accepts the positive old typing and the no-convertible-finite-representative result under the inherited normalization/confluence closure. That failure was already available through old Raw and is not a regression caused by recursive All. The boundary's source-verification and ordered reproduction scripts preserve this dependency boundary. Its packaging account records an original shell-return 127, does not establish an alleged edit race, and distinguishes a portability smoke test using checked objects from a cold full rebuild. These qualifications preserve the stronger mathematical boundary without promoting the mere presence of a wrapper to successful new execution. [N250B-229] [N250B-230] [N250B-231] [N250B-232] [N250B-233] [N250B-234] [N250B-235]

[N250B-210]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/963ff1bc8b09a31637ed9b616410807bd97d1565a6da6d5944573fd4e0bbba21/REVIEW.md
[N250B-211]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/432d8eb689d7d1c76d5f8183ee434ccbbf6419c7dbe2937b12da833b2d22102d/README.md
[N250B-212]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/c3ce3803eeaa041b78ebe825067062e09cfa6c2bfcd726e82926da4158fdd9de/reproduce-module.sh
[N250B-213]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/45912110fb5ab80505c6173a3eaac1c9d8b761c43e2be0b7d4acee300ca56426/check-all.sh
[N250B-214]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/56ffe2ca9ae7661010b07bc9fb1e06ebc3e92f402c0b66b892eb2bfad7a5d3a4/check-module.sh
[N250B-215]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/46401f4b34aca9ac66b8b4d42f943b38f3ae111ccb8012f377992fe466a4c93a/make-readback.py
[N250B-216]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/14a753487334e8be5f3e1f9836bd6d373acb75c984b0a78f78c4f6a4ddba89c6/reproduce-all.sh
[N250B-217]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/dd33894849ba7f1f6d05594cf05130be5ca4b9a47868fc696b2dca2edf953ad9/reproduce-module.sh
[N250B-218]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/52766301c730ae93458ac25deab71b493a94dadd189fc6ce630a099a27028f59/source-manifest.py
[N250B-219]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/ab02d6afbf5e56a97051682aebe955395d41f1bb9f37e721d775693cca5ebdde/README.md
[N250B-220]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/c0b598b80f5ccd3bbcc2a3c8c9c03c8c51e4e77c9ba92845eaed5982d0178bd8/REVIEW.md
[N250B-221]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/8fa90c19a9f03c674b59a6e86e5750eb10bb503a8c7a719d30d091310ebd4969/check-module.sh
[N250B-222]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/0998ba1ff76bd6620707f38035612431fa94f9e16e1a5105b5f527d12eef21ab/verify-inputs.py
[N250B-223]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/934fc3b6c02da01cac4ab733c6fcfa9ba5aa1edaf6eff246444f4da27896e00f/verify.sh
[N250B-224]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/14c1276fc9443f79c4dfcd12e802110f40f3c435482e82ae02068c887fa70d42/README.md
[N250B-225]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/6e1832ad33853ba245c46ef65e7eb560bfb79f76ea5c566b5488a1b223a856c5/REVIEW.md
[N250B-226]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/6b5f2b434bc1cdc43862d20a4fd88fd73f95830fe009ad16a7cc5e5950cc0d09/compile-one.sh
[N250B-227]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/f9dccb6b33bb463a9d24f22cc4c9a5da3585772034808d4767ea3bac023722f7/check-all.sh
[N250B-228]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/e20f549d36bdc98d97b485f9365fb281b7c363a1aae9a44f6a2619a0d3f10b74/check-module.sh
[N250B-229]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/c4ac4efd0e0abaa29d031c377ab78d4e9b0083a4fd807584991a54bd05c4a81f/PACKAGING.md
[N250B-230]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/f9690e33ee57f8e665d47954e7dbe0cfedf7ddc6770557d3e2566ccd055dbc23/README.md
[N250B-231]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/be25d5f4177387c99909bd173009e391ea80be6335e8ba5bcc452b5dd436fa5d/DESIGN_REVIEW_v1.md
[N250B-232]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/2c67e22d0b19126c63fc9f1e476dd38d06174bd9208d816680165a64b437ea23/INDEPENDENT_REVIEW.md
[N250B-233]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/f0cab5068c0ea6205a51d07d1fd3686b8551417f749ad55c327fb1a4c2b39851/POLYMORPHIC_NONNORMALIZATION_ADMISSION_v1.md
[N250B-234]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/b1551290af5638d00a3ceb40b4c6d0407b99910591375523997be247f28cf012/reproduce-all.sh
[N250B-235]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/59dfb863bd8f583993d9497f961db96d009343d805abb81fd4f67e5516600a23/verify-sources.py

#### Exact sources for the typed-telescope extension

[T11R16]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0469bca07f0057d734ea479380f4e33cc45e6f673ab1aa71be93ca141c549912/AllJoinedControls.lean
[T11R21]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/05b13737c47cf4987d0a8892a8e791930a8da714684d8acaccb4dac81e1d2f9e/IndependentEndpointControls.lean
[T11R44]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0a0b469b9b874b9ec4bf6d1d3c94e4214a14d7ca90961b0d6e6b14cbd4a76137/SubstitutionReadback.lean
[T11R49]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0d2d2c2d2aba2dadd6f194b86b1ba87c693a9f3cebe0fc4fda5cc0391c7a192e/AllLegacySyntax.lean
[T11R66]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/1272802684942dfd8e4009ce772f2685cdd5550fad4ae1fb36059245d39435fa/AllLegacyDerivations.lean
[T11R76]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/15f1fd5429884678f073c9b7bb302a2711567ef7952de7de8160c606ddaf2c66/TypedBoundaryResults.lean
[T11R81]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/18db66b880752841d3103651ee62224312bd37c2b030a77b44011f56439b4140/PROOF_GUIDE.md
[T11R90]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/1be1692557b5ec60b7b0170f0682c0503b1d9ea76ca582ff95a3a8af66517f8d/TypedContextualJ.lean
[T11R118]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/234d778b12696c34cf7d61f5fa0c75b4f3e488d14b29f09aef89ea6a12ac8a12/TypedLaws.lean
[T11R137]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/29ef624541635cd7a2ae00c5c19de93895472b7c676d63ce6c2d8233b7614834/TypedConstants.lean
[T11R139]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/29f0417393cb5dcc24173c892f385de9cab9ceb721ca85a417b3cfd04727006c/AllStructuralChecks.lean
[T11R151]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/2f5d21fa81bed6dbabc6659a9f695983e9dafad5f9d36656c23d9988b209527b/TypedPositiveControls.lean


The exact structural providers give separate support to this already established construction. `TypedStructural` proves dependent lookup and scope preservation, weakening, formation of typing results, and finite substitution composition for the typed telescope. `AllStructural` supplies simultaneous term/type substitution for recursive All, with atom-zero term padding, Bottom type padding, scoped finite identities, and the two lifts needed by the endpoint/proof motive. Their finite maps are not arbitrary total semantic transports. [R750A-511] [R750A-550]

The separately retained `TypedSigmaLaws` and `AllPiLaws` derive their law packages from the smaller domain/codomain laws. Sigma preserves the represented pair and the first-coordinate-dependent second fibre; Pi extends the related argument environments before applying codomain laws. `AllPredicates`, already cited as [original-predicates], supplies the actual mutually structural F/G definitions, including All's use of the smaller body's heterogeneous predicate and identity's proof conversion to I. It is a provider of these definitions, not another derivation of all their laws. [R750A-514] [R750A-525] [R750A-523]

`AllInheritedPositiveControls` gives exact examples for the positive dependent pair, bracket abstraction, heterogeneous pair and two-coordinate J described above. Its non-Raw PER relates I and SKK although the source terms are not convertible; its J witness uses a changed endpoint and a nonliteral proof convertible to I. The inhabited but distinct Raw fibres remain a countercontrol. These additional exact witnesses preserve the earned coherence result without extending arbitrary heterogeneous links into raw equality reflection. [R750A-503]

[R750A-503]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/86989a82ccb5c8afd430b1c87a446d30f8b1df76239a80f281c5a0a11316fd37/AllInheritedPositiveControls.lean
[R750A-511]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/881b63b6e21657c32cdd5347c0e32b7877214836ba6c15c45d3e67048d2f0caf/TypedStructural.lean
[R750A-514]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/88d025701e15b575b14f6790d0e6ef707591951ed8fd2d3af5aa37ccf92d707e/TypedSigmaLaws.lean
[R750A-523]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/8a8986200e9f4a6713238b77a1f23605201ee61552e55e72a2165eef05bab1d3/AllPredicates.lean
[R750A-525]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/8bf72d8305f56d39b629be8d1c417cb58e0259b579d5cfada2fe5017e7ed242f/AllPiLaws.lean
[R750A-550]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/9396848b7cfd7463d1b445783193795eb50fbaa7b6165ba89cb0e6811d03d4e1/AllStructural.lean

### 10.12 Finite proof checking does not decide general inhabitation

The closed criterion of §10.7 admits an exact algorithmic classification, provided the input problem is specified. Checking a *supplied, fully annotated finite derivation tree* differs from finding such a tree for a displayed judgment, and both differ from finding some polynomial inhabiting a displayed type. Finite syntax can be encoded with constructor tags, natural-number labels and finite list delimiters. Parsing and equality of annotations are literal syntactic operations, never calls to a conversion oracle. The actual term and type substitutions, their separate binder lifts, weakening, instantiation, abstraction, finite-type embedding and context lookup are computable structural operations on this syntax. Arbitrary semantic functions or valuations are not free certificate inputs. [Q250A-010]

FiniteTypeCodeCompilation makes two of these structural operations numerical without turning them into validity tests. One fold computes the finite-code support: a variable contributes its index plus one, a universal binder takes the predecessor, and an arrow takes the maximum. A second fold translates the finite type code into Ty; the arrow branch weakens its translated codomain. Both numerical functions are stated primitive recursive, with exact agreement on every encoded TypeCode, uniformly in the fold’s otherwise unused environment. Their step functions are total, using zero for missing child values and support fallback and Ty.bottom for the translation fallback. These defaults do not certify that an arbitrary natural was a finite type encoding or that its translated type is formed in a supplied context. [NEXT-FC14-165](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3af59a3bc61edd9a25b7418077ea1a9d07549ae94df0e09bd79b6167f0b2eb17/FiniteTypeCodeCompilation.lean#L8-L94)

The numerical substitution interfaces remain sort-specific. TypeCode substitution uses a finite replacement list with variable tail n−length(images)+shift, lifting the list and shift under All; its single-entry, zero-shift specialization agrees exactly with type instantiation on encoded TypeCode values. The larger Ty mixed operation instead uses separate term- and type-binder lifts, and substitutes into the two polynomial endpoints of an identity as well as its carrier. Each is stated primitive recursive and exact on its specified encoded inputs. The visible mixed Ty fold filters children by strictly smaller syntax code; this is not the sorted validity evaluator's additional check that every originally listed child descends. Thus the total substitution folds, missing-child defaults and exactness equations do not themselves validate arbitrary natural codes, establish target formation or accept source derivations. The proofs remain relative to their imported environments, folds and encodings. [SUB250-U20-225](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7a0d7f680593f6103a1def6653bdd1fb93b7a9494860cb29c6e29508d44d0c82/TypeCodeSubstitution.lean#L7-L107) [SUB250-U20-248](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7dccb04e63985a804a01bc0baa451de4d2afb3d0b4c5a99e5fb1e4535d0fd1de/MixedTypeSubstitution.lean#L8-L130)

The finite mixed environment exposes two distinct type tails. A listed image is used when present; beyond the list, variable-tail mode returns parameter n−length(images)+shift, while bottom-tail mode returns Bottom and ignores the shift. Crossing a term binder lifts the polynomial environment and term-weakens each listed type image without changing its tail mode or shift. Crossing a type binder leaves the polynomial environment unchanged, prepends parameter zero, type-weakens the listed images and increments the shift. The source states primitive recursiveness of these numerical operations and exact agreement with the corresponding source environments. Independent unfolding equations distinguish these lifts from type-parameter renaming, whose Pi codomain uses the unchanged renaming environment, and test the missing-parameter Bottom branch. These are finite environment and encoded-input equations, not validity or formation checks; their imported encoding and renaming dependencies remain unverified here. [NEXT250-Q25-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8d1de1cd47a02c741eb8601c1c91a63247916e5a60cba9e3b2fbc4cb9dab78cd/FiniteTypeEnvironments.lean#L7-L79) [NEXT250-Q25-085](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8f33af4663ff4a8725001fa7e852dc677569179673d7cd43eb4084faf29fb42e/IndependentCodeEquations.lean#L6-L51)

The finite polynomial environment has its own total numerical substitution construction. Listed images are used in order and the unlisted tail maps n to var(n−length(images)+shift). The numerical transformer substitutes a tag-zero variable, leaves tag-one codes unchanged, and recursively transforms both children of a tag-two application only when both codes strictly decrease; unsupported or nondecreasing branches return zero. Strong-recursion tabulation establishes primitive recursiveness, and structural induction identifies the result on encoded polynomials with actual substitution. Empty images realize variable shifts, one image with zero tail shift realizes single instantiation, and crossing a term binder prepends var0, shifts every listed image and increments the tail shift, exactly matching pup. The arbitrary-code defaults make the numerical function total; they do not validate arbitrary atom payloads, establish type formation or turn encoded-input exactness into all-natural syntax recognition. [NEXT250-Z50-236](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/aac5c80b5842c9cfe01b587a9d7880a6235dddf78ddb927f20e0e4c9fef7a7c9/FinitePolySubstitution.lean#L8-L44) [NEXT250-Z50-236](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/aac5c80b5842c9cfe01b587a9d7880a6235dddf78ddb927f20e0e4c9fef7a7c9/FinitePolySubstitution.lean#L46-L98) [NEXT250-Z50-236](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/aac5c80b5842c9cfe01b587a9d7880a6235dddf78ddb927f20e0e4c9fef7a7c9/FinitePolySubstitution.lean#L100-L162)

Term substitution into the larger Ty grammar has its own numerical fold. It retains the finite polynomial environment under All, lifts it only in the codomain of Pi and Sigma, and transforms both wrapped polynomial endpoints as well as the carrier of an identity. Well-founded recursion filters children by strictly smaller syntax codes and uses total missing-child defaults; primitive-recursion closure then supplies the numerical transformer. Structural induction states exact agreement on every encoded Ty, with empty images and shift1 giving term weakening and one image with shift0 giving instantiation. This is distinct from type-parameter renaming and mixed substitution. Neither its filtered fold nor its encoded-input exactness validates arbitrary natural codes, forms a target type or establishes a source judgment, and its imported polynomial/environment interfaces remain dependencies. [A750-S50-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bc3b5580f5a285c3055b85f157221c7c2df4262224cec58300d9e46d68d0b548/TermTypeSubstitution.lean#L8-L50) [A750-S50-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bc3b5580f5a285c3055b85f157221c7c2df4262224cec58300d9e46d68d0b548/TermTypeSubstitution.lean#L52-L95) [A750-S50-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bc3b5580f5a285c3055b85f157221c7c2df4262224cec58300d9e46d68d0b548/TermTypeSubstitution.lean#L97-L144)

The separate coded type-renaming interface represents a renaming by a finite image list and a tail shift: index n uses the listed image when present, otherwise n−length(images)+shift. Passing a type binder prepends zero, increments every listed image and increments the shift. The authored primitive-recursive fold agrees with type-parameter renaming on every encoded Ty; on identity types it transforms the carrier while retaining both polynomial endpoints. The empty image list with shift one gives exact coded type weakening. These total numerical operations are not tests of code validity or context formation, and their exactness proof uses the imported bounded-fold interface. [NEXT-T8-081](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2be86e10b9afad02649da01fcf4ee39a06659c2e2cbe1f3cc7cae7ee961706de/TypeRenaming.lean#L7-L121)

The finite TypeCode renamer has its own exact interface: its bounded fold handles variables, arrows, universal binders and bottom, lifting the finite renaming environment under All. It is stated primitive recursive and agrees with finiteRen renaming on encoded TypeCode values; the empty image list with shift one gives exact successor renaming. This is distinct from the larger Ty operation above. The rule-template helpers likewise state primitive recursiveness and encoded-input agreement for telescope cons, type weakening, theta, length, the six context/formation/typing claim constructors and the ordered finite-image formation list. These numerical building blocks do not test whether an arbitrary code is well formed, establish the listed premises or accept a whole derivation. Their proofs remain relative to the imported folds, transports and encoding interfaces. [SUB250-C9-028](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/536f7894ebb7650d9802eb4000524190fcadb145a9940973d7a6b0471d4ead8f/TypeCodeRenaming.lean#L7-L71) [SUB250-C9-002](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4d2e0779f1da48dc05dd46cbf90545ea03df8d7623cc566461d2a27e81c3583e/RuleCodeBasics.lean#L11-L100)

**Exact finite presentation.** Validate all two context, seven formation and eighteen typing constructors recursively, together with the five raw `Step`, two `Red`, four `Conv`, two `Lookup`, seven `FiniteDerives` and eight bridge-extended polynomial-conversion cases. For unchanged Has, omit only the extra bridge constructor. Every repeated endpoint or computed annotation must agree literally. In particular, a `Red` certificate may use either application context and any finite sequence, not just the inherited head-step elaborator. `Lookup` computes the rule's iterated weakenings, not unweakened list access. A finite import with image list τ has exactly length(τ) image-formation certificates, one for each actual index below that length; the displayed universal implication over natural indices is reconstructed from that finite list and is vacuous beyond it. Bottom defaults do not add infinitely many premises. Likewise finite `allI` has one child, not a family indexed by semantic types. Do not insert extra TypeCode scope conditions from a convenience checker where the actual relation has none. [Q250A-010]

The separate LookupCert image lemma concerns which natural codes encode syntax, not whether the encoded lookup judgement holds. It reconstructs either constructor from the local shape and canonical child codes; the successor case retains its raw natural payload separately from its four canonical fields. Thus local encoded-image recognition and checking the represented telescope lookup remain distinct obligations. [B141-052](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/0af3a293348ba5d2830c0e899797a2fa151187b467091fa0a84be69d09476b02/LookupCertImageRule.lean)

The selected code proofs distinguish three further obligations. GrammarExactness characterizes the image of each of Term, TypeCode, Poly and Ty by local shape plus canonical children; the StepCert and PolyCert image rules likewise reconstruct certificate syntax, without asserting its judgment. The StepCert child bound assumes that the parent already lies in the encoded image. By contrast, StepExact, FiniteExact and LookupCode compare numerical checking with typed certificate checking only when certificate and endpoint inputs are actual encodings. LookupCode computes the weakened type and increments the successor index; RedCode performs its step-certificate check locally and sends only the reduction tail to its recursive child. None of these image-restricted agreement statements alone rejects every malformed natural code. TelescopeDecoderBridge supplies a different all-natural interface: normalizeTel retains c exactly when validTel c holds, agrees with decode₂ Tel c followed by re-encoding, and yields primitive recursiveness of the encoded optional decoder without assuming Primcodable Ty. These are source-level proofs relative to their imports, not newly checked compilation. [NEXT-FC14-134](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/34e2dc12d272d788c1486bcc297a1db469f29752e4643e6c9fc87404e06d3dab/GrammarExactness.lean#L7-L105) [NEXT-FC14-196](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3fd121ca64cd6040b3115c37e8e8874be104cfc79f47e8f076f29941cea52926/StepCertImageRule.lean#L9-L44) [NEXT-FC14-178](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3d3d2bff2dc3d83deace29aafe51cf23fbea5488f285156c219b67a5b9fd8778/PolyCertImageRule.lean#L9-L59) [NEXT-FC14-029](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/207cd23966fc3739f3f85e76c3d899309d67c5b8b95412b940f2f94bd3be96aa/StepCertBounds.lean#L9-L16) [NEXT-FC14-048](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/241549430d00dcf35b9b534aa3fc73633145c435513e1679db2478e5ae70269e/StepExact.lean#L10-L48) [NEXT-FC14-167](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3b6110d2c9bdf01e0b1a4919af7533f014d9d9e2ccd102edf3bc6adb5d5cd7bc/FiniteExact.lean#L10-L69) [NEXT-FC14-028](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/205e4fc56700411e39a6aa6dc40c46ca8cf527e4e4512ea321a5b73fda367fca/LookupCode.lean#L29-L96) [NEXT-FC14-092](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2e5c2b441c218013799e3438374f99bca4902f291d40222b7e5f9fa2e9f4c4e6/RedCode.lean#L13-L41) [NEXT-FC14-011](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1c5de72e470fd616a9f35ea502f9ad3da4a9e4184967effac8606a8b3f14c0cb/TelescopeDecoderBridge.lean#L8-L37)

Two concrete code components refine these interfaces. The polynomial templates compile pair, projections, erased J, branch application and the total-space section by primitive-recursive numerical constructors. branchAtCode uses the ordered substitution list [b,a], and sectionPolyCode shifts both seed and step before abstracting; their agreement statements apply to actual encoded polynomials. The separate StepCode dispatcher has exactly five tags for I, K, S and left/right application congruence. It checks the stated endpoint equations locally, passing one endpoint-pair/certificate child only in each congruence case; other tags return false. Its final result is primitive recursiveness of that numerical check through the imported evaluator, not a new all-natural syntax-validity or judgment-exactness theorem. Neither component by itself forms a type, validates arbitrary payloads or accepts a source derivation. [NEXT250-T25-057](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/89deb4788ac40500777a8547419d52ccc18e4338de4b26f49b911db554cf61a2/PolyTemplates.initial.lean#L7-L46) [NEXT250-T25-057](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/89deb4788ac40500777a8547419d52ccc18e4338de4b26f49b911db554cf61a2/PolyTemplates.initial.lean#L48-L78) [NEXT250-T25-067](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8b188c36004c91c2559bda4c6851a2402cd6ca5d0dcaa689a893bf8db5839d6a/StepCode.lean#L9-L32) [NEXT250-T25-067](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8b188c36004c91c2559bda4c6851a2402cd6ca5d0dcaa689a893bf8db5839d6a/StepCode.lean#L34-L44)

The corresponding type templates compile more than the polynomial witnesses. arrCode weakens its codomain, motiveAtCode substitutes the ordered images [e,y] with tail zero, the Sigma branch substitutes [pair(var1,var0)] with tail two, and the successor family substitutes [succ(var0)] with tail one. These form the dependent step type, while thetaListCode places Id_(wk A)(shift x,var0) before A and the old telescope. Primitive-recursion and exactness statements identify these numerical constructions on actual encodings. The separate no-lift control exposes a binder obligation: substituting e=var4 and y=var3 into the displayed Pi identity must lift the images under Pi to var5 and var4, rather than retain var4 and var3. That negative target is not a received rejection. Neither the positive template equations nor this control establish formation, off-image validity or derivability of arbitrary supplied codes. [AFTER750-F50-215](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d71ac2b967488993a0de3d01a3a1c7ef7452c1848b1982141e2a7bb826c14184/TypeTemplates.lean#L8-L58) [AFTER750-F50-244](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/dd9971bd57e2962eff325923396ec95e02f9bb88bf1b04d0db39701a775b2b43/WrongMotivePiNoLift.lean#L6-L7)

The finite-code controls retain the numerical binder contract for the type templates as well as the polynomial ones: motiveAtCode uses ordered images [e,y] with tail0, the Sigma branch type uses [pair(var1,var0)] with tail2, and the successor family uses [succ(var0)] with tail1. Theta prefixes Id_(wk A)(shift x,var0) and A to the telescope. Pi lifts term images while All leaves that term environment unchanged. The mixed-code specializations separately distinguish false-mode type-image padding by Bottom from the true-mode singleton environment that retains successor parameters. With an empty term-image list, the latter computes type instantiation; false mode computes finite type-image substitution, and mapping type weakening computes twkTel. Their primitive-recursion and exactness statements concern actual encodings. They do not validate arbitrary natural codes or supply formation or derivability; the separate ordered finite-image premises, including unused and duplicate entries, remain obligatory. [L34-102](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f75a1be2f043b8b860156bc7ed869f467bffcd2400fceb16fca5bdcb01117bdd/IndependentTemplateControls.lean#L12-L37) [L34-127](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ff1f5143c2fe6d0bb25036b14d6be332fbfe4156ac1c899460bcdefc8b708577/MixedSpecializations.lean#L9-L46)

The polynomial analyzer supplies three linked numerical operations in one recursion: occurrence of variable zero, binder-removing drop, and the literal compiled bracket abstraction. Its variable and atom branches construct those three results directly; at an application it combines the two occurrence flags, combines the dropped children, and chooses the S branch only when a child uses variable zero, otherwise applying K to the dropped application. Strictly smaller child-code tests make the natural-code definition total, with a fixed default outside the supported branches. A list of earlier results gives the bounded-table step used in the primitive-recursion proof. Structural induction then states analyze(encode p)=(freeZero p,encode(drop p),encode(abstract p)), and projection gives primitive recursiveness and encoded-input exactness of each component. Totalization does not certify an arbitrary natural as syntax, and this code-level correspondence neither supplies typing nor permits arbitrary abstraction congruence. The coding, child bounds and compiler equations remain imported; no axiom-print output or kernel execution is supplied. [R134-002](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/deb8e4780f2ee2ee2f05de1dd2a5893261f51caa025e729557bef670576c835b/PolyAnalysis.lean#L7-L108) [R134-002](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/deb8e4780f2ee2ee2f05de1dd2a5893261f51caa025e729557bef670576c835b/PolyAnalysis.lean#L110-L153)

The numerical PolyCert dispatcher has eight tags: reflexivity, symmetry, transitivity, application congruence, I, K, S, and the atom/application bridge. It checks the requested endpoint equations locally. Symmetry creates one recursive child with the original endpoint order, transitivity creates the two ordered links through its stated middle, and application creates function and argument children; the remaining branches have no recursive certificate children. The bridge is directed from the atom of a raw application to the polynomial application of its two atoms, so reversing those endpoints is not the same certificate. The stated primitive-recursion result follows by composing the primitive-recursive shape and child functions with the imported evaluator. This is a total numerical checking component, not an all-natural canonicality gate or an independent proof that its accepted endpoints denote a valid judgment. Its constructor encodings and evaluator stay explicit dependencies. [R134-004](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/df3b012c33bc1502fb711ea5a48070ab30bb4c558211a188cd0921f8a500e9d3/PolyCode.lean#L9-L42) [R134-004](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/df3b012c33bc1502fb711ea5a48070ab30bb4c558211a188cd0921f8a500e9d3/PolyCode.lean#L44-L56)

The Rule image proof performs the corresponding reconstruction for all 63 tags, numbered zero through 62, across the Joint and old-E rule constructors. For every natural c it states that c encodes an actual Rule exactly when its rule descriptor has local shape and every listed child is CertCanonical. The reverse cases reconstruct canonical syntax fields from their child witnesses while recovering raw natural payloads directly from their wrapped slots. This recognizes rule syntax, not the truth of the rule's premises or conclusion. The companion certValid controls retain overlapping numerical images: the code of Term.i also encodes the empty serial-certificate list, Term.k the empty Joint-context rule, and Poly.var(0) the empty Joint-context claim. Intended sort, exact shape and recursive child validity therefore remain separate obligations; neither these controls nor the Rule image equivalence supplies a fresh compiled checker or the generic evaluator's child-descent proof. [SUB250-F28-104](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/612f222a031e552d406ea7beede269ebcf6bd0bd326d92f71e6d0e3a163a7562/RuleImageRule.lean#L9-L1024) [SUB250-F28-146](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6a220150949a9ea156ceac6902c145475caa0adf29027d0b625dfcf3730587c2/ControlsPrefix.lean#L10-L63)

The rule-conclusion encoder supplies a different numerical interface from rule-image recognition. It has 63 tag branches for the Joint and actual-E context, formation and typing constructors; the dispatcher returns zero outside those tags. Its source states both primitive recursiveness and exact agreement conclusionCode(encode r)=encode(r.conclusion) for every syntactic Rule r. Dependent projections and J compute their indicated instantiated result types, and the Joint-only sum-elimination and induction branches construct their own conclusions. This extracts syntax without checking the rule premises: lookup and conversion certificates, and some extensionality witnesses, need not affect the computed conclusion. Exactness on encoded rules therefore supplies neither acceptance of malformed natural codes nor derivability of their conclusions. The code-constructor, substitution and encoding equations remain imported dependencies, and the axiom-print requests are not received execution results. [NEXT250-X25-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9a8846405f456079b1bb0676355f8203c3474785187b9b31ca30ddc8767f076a/RuleConclusionCode.lean#L191-L204) [NEXT250-X25-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9a8846405f456079b1bb0676355f8203c3474785187b9b31ca30ddc8767f076a/RuleConclusionCode.lean#L386-L519) [NEXT250-X25-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9a8846405f456079b1bb0676355f8203c3474785187b9b31ca30ddc8767f076a/RuleConclusionCode.lean#L956-L1209) [NEXT250-X25-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9a8846405f456079b1bb0676355f8203c3474785187b9b31ca30ddc8767f076a/RuleConclusionCode.lean#L1210-L1404)

A different generated RuleConclusionCode.initial body must not inherit that exactness claim by its name. In both its Joint and actual-E piExt branches, the displayed expression puts piCode outside identityTyCode, includes the anomalous subexpression encode(), and applies the outer Pi constructor to additional arguments. The corresponding Primrec expression repeats the same constructor nesting. This differs from an identity whose carrier is the Pi type and whose endpoints are the two supplied functions. A lossless structural census retains all 63 constructor blocks and 63 dispatch definitions, but only the two anomalous blocks and an initial bounded range receive full raw-body analysis here; the remaining proof bodies are not thereby verified. The local template discrepancy blocks promotion of this variant's advertised total exactness, without replacing the correctly bound encoder above or reporting compiler execution. [A750-T50-108](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c34174d2511c2ef1f6e9a47075e1fbd992032f761f4321eb2b8c220a171f9464/RuleConclusionCode.initial.lean#L521-L537) [A750-T50-108](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c34174d2511c2ef1f6e9a47075e1fbd992032f761f4321eb2b8c220a171f9464/RuleConclusionCode.initial.lean#L1048-L1064)

The reduction-specific counterparts keep the same input restrictions. RedExact compares checkRedCode on the encodings of an actual RedCert and actual endpoint terms with checkRed on those objects; induction handles reflexivity and the tail constructor, using exact step checking and strict descent of the encoded reduction tail. RedCertBounds separately proves descent for every listed local child only under the premise that the parent already encodes an actual RedCert. Neither result replaces the stronger local-shape descent premise of the generic sorted evaluator, rejects arbitrary malformed naturals by itself, or says that every supplied reduction certificate is accepted. These remain agreement and image-bound interfaces relative to their imports, not fresh compiler or axiom-readback results. [SUB250-R25-114](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6418f5d8dca6647618567550105573ebc7b39f3d3d98d02860ad7c94d5cad43a/RedExact.lean#L10-L30) [SUB250-R25-192](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/726ce24640ec6a8939e32515b15ce12512fe23cdd4a3a524d737c657f43a583f/RedCertBounds.lean#L9-L16)

Two additional image rules reconstruct certificate syntax on every natural input. RedCert has the reflexive and tail tags, reconstructed respectively from one and five canonical fields; FiniteCert splits its seven I, K, S, application, universal-introduction, universal-elimination and reduction tags and reconstructs their canonical payloads. In each case encoded-image membership is equivalent to local shape plus canonicality of every listed child. This does not make the represented reduction or typing judgment true. PolyExact proves a different statement: at an actual encoded PolyCert and actual encoded endpoints, checkPolyCode agrees with checkPoly. Its eight-constructor induction uses strict child-code bounds in the recursive symmetry, transitivity and application cases. Image reconstruction, image-restricted checker agreement, and all-natural judgment acceptance remain separate, and the grammar, codec and evaluator interfaces are imported rather than newly audited. [A750-F50-003](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ae3d6d456fe9b3825e6135d7cc0ae2c08335dba35aa9ced9054b23121a50f65d/RedCertImageRule.lean#L9-L29) [A750-F50-022](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b25f6e5ea74551b6a81c9805623ba6f96b766c67e5766569b91ea51e9bd761eb/FiniteCertImageRule.lean#L9-L54) [A750-F50-017](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b15cc421bb5be1e4664be5e885f254733b50743e7a7e840b88b0b28fe691c306/PolyExact.lean#L10-L75)

The standard list-to-natural transport has a weaker input assumption than a primitive-recursive decoder for every head type. For any Encodable alpha and list xs, encoding the list of encoded heads gives the same natural as encoding xs itself; consequently listNatDecode (encode xs) returns xs.map encode. The source inherits primitive recursiveness of this natural-list decoder from telNatDecode. These algebraic transport statements require no Primcodable alpha premise and do not establish primitive-recursive decoding or validity recognition for arbitrary alpha values. [SUB250-U20-158](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6c741ab45a9db890fa98fb6c8fee7148e2f552917a288a36d726b9c556144ff9/ListNatCodeTransport.lean#L7-L27)

The exact telescope replay driver has a source-level audit-dispatch inconsistency before its final PASS receipt. Its selected module list includes ListNatCodeTransport. After a successful compile, that name enters the four-name audit branch, but the required-count dictionary contains only TelescopeValidityAudit, TelescopeTransportAudit and ListNatTransportAudit. Indexing it with ListNatCodeTransport therefore raises KeyError if execution reaches that branch, regardless of the number of printed axiom records. Earlier compilation or dependency failures could stop sooner. The later negative-control loop, final pin check and FINAL_REPLAY.json emission cannot be credited from this body as a successful completed path. This observation does not refute the algebraic list-code transport statement or establish a compiler failure in its Lean module; no target was executed and no historical receipt was opened here. It qualifies only this exact Python variant and cannot be transferred to another verify_final.py or silently repaired by omitting the selected module. [AFTER1884-N25-223](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8018308dae4fbacb2e250ceecd40204eb0f36f8a5252b99564379d7e7cf2e065/verify_final.py#L8-L10) [AFTER1884-N25-223](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8018308dae4fbacb2e250ceecd40204eb0f36f8a5252b99564379d7e7cf2e065/verify_final.py#L23-L46)

The separately retained verify_release.py has a different dispatch condition: it compiles ListNatCodeTransport, but its axiom-count branch contains only TelescopeValidityAudit, TelescopeTransportAudit and ListNatTransportAudit, with matching required counts eight, three and four. The specific missing-dictionary-key mechanism in the preceding verify_final.py therefore does not occur at this branch; that comparison neither repairs nor requalifies the earlier body. This release wrapper additionally requests exact Boolean control outputs, three source-specific negative diagnostics and pin checks before and after its selected trust-zero compilation. Its receipt template withholds baseline rebuilding, ordinary-decoder equivalence and whole-checker computability; the imported verifier, Lean sources, actual outputs and receipt remain separate evidence. No execution or successful release is inferred from this source-level variant comparison. [AFTER2884-SECOND25-40](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ec5481854cebf1ccd408355ab91974eead812273936da505a64442f180ef733c/verify_release.py#L6-L20) [AFTER2884-SECOND25-40](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ec5481854cebf1ccd408355ab91974eead812273936da505a64442f180ef733c/verify_release.py#L23-L47)

Two further numerical interfaces keep these obligations separate. FiniteCode instantiates the generic evaluator with the seven finite-typing tags: application supplies two ordered children, universal introduction/elimination one, and reduction checks its Red certificate locally while recursing on the finite-typing premise. Its primitive-recursion theorem does not add all-natural judgment exactness. CanonicalDecoderBridge instead uses the exact image characterization of each of Term, TypeCode, Poly and Ty to prove that normalize(s,c) retains precisely canonical codes and equals decode₂ followed by re-encoding. It thereby obtains primitive recursiveness of the encoded optional canonical decoder; arbitrary Encodable decoders are not assumed canonical. [SUB250-U25-183](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/70adda5b1c8e800cdb922a798881d1e1e00252f54f3471e5b43fc14b9d411b65/FiniteCode.lean#L11-L53) [SUB250-U25-186](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7117b558c50b00e345be4d5063c9a6b1c957d855cf7fde1f2ae25ed6f67d08df/CanonicalDecoderBridge.lean#L8-L63)

The descriptor controls make the local/global distinction concrete. They state local-shape acceptance for step, claim and serial-list descriptors without asserting global validity of the children; the serial-list example records child sorts 13 and 14 separately. Their literal equality encode(Term.zero)=encode(TypeCode.bottom) also shows that syntax sorts can overlap numerically. A code therefore needs its intended sort and recursive validity conditions; numerical equality alone cannot supply a globally disjoint sort classification. Separate bad-tag and malformed-field controls concern local shape only. These are dependency-relative written controls, not newly observed checker results. [NEXT-C30-192](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3f2c5a9bf0d9fa9c8e694dfb5abbe0d9171c72f9810a20238db5ead0748f47d8/DescriptorReviewControls.lean#L6-L16)

The serial-certificate-list image rule supplies the corresponding all-natural grammar equivalence: c encodes an actual SerialCertList exactly when its descriptor has local shape and all listed children are CertCanonical. The reverse proof splits the nil and cons tags and reconstructs the latter from its certificate-head and list-tail witnesses. The companion controls exhibit locally shaped cons data whose head or tail code is invalid, alongside the shared numerical encoding of Term.i and the empty list. Thus local shape, intended child sort and recursive validity remain distinct, and this image equivalence does not establish any encoded judgment or the soundness of a submitted proof tree. The listed constructor examples and diagnostic #check/#eval commands are authored requests, not observed runtime acceptance. [NEXT250-V25-122](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96eb9b301e181b3b94cab0b1f86b8f12d4bc3c3e10b9c715c2eab096a6bcb8e5/SerialCertListImageRule.lean#L9-L28) [NEXT250-V25-123](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96f12086107c3a32ccce4e1ead8f6dbfa91aef6e8d8e33275f4c8e67bf6716cf/ControlsStackProbe.lean#L10-L33) [NEXT250-V25-123](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96f12086107c3a32ccce4e1ead8f6dbfa91aef6e8d8e33275f4c8e67bf6716cf/ControlsStackProbe.lean#L74-L94) [NEXT250-V25-123](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96f12086107c3a32ccce4e1ead8f6dbfa91aef6e8d8e33275f4c8e67bf6716cf/ControlsStackProbe.lean#L96-L166) [NEXT250-V25-123](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96f12086107c3a32ccce4e1ead8f6dbfa91aef6e8d8e33275f4c8e67bf6716cf/ControlsStackProbe.lean#L168-L269)

The descriptor interpreter makes those grammar obligations explicit. Each field records its external-leaf wrapper flag and intended syntax sort; localShape checks tag range and exact repacking, while localChildren separately extracts the sort/code dependencies. Packing, field extraction, reconstruction and both local functions are stated primitive recursive for parameterized finite descriptions. The Claim image theorem supplies a further exact equivalence on every natural c: c encodes one of ctxJ, formJ, hasJ, ctxE, formE or hasE precisely when its claim descriptor has local shape and every listed child is CertCanonical. Its reverse proof reconstructs the six constructors tag by tag. Neither the local operations nor this grammatical image equivalence prove the represented judgments, acceptance of a derivation tree or the additional strict-child-descent obligations of the generic evaluator. All statements retain their imported grammar and encoding dependencies. [SUB250-R81-172](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6ee7c95c6b686ad0c03f12ca431a781ffc3059b44b4d6a1ab764c650d7770915/ConstructorDescriptors.lean#L7-L89) [SUB250-R81-222](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/79b4b843ec16befc677a1dec59251a5db1720a169a858472c30f317dd63ff0ad/ClaimImageRule.lean#L9-L49)

The generic sorted-code evaluator supplies a separate recursion contract. At a sort/code pair it tests local shape and every listed child, returning false if any child code is not strictly smaller. Its primitive-recursion proof assumes primitive-recursive shape and child-list functions; although recursion uses the filtered smaller-child list, the driver also checks the bounds of every original child, so a nondecreasing dependency is not silently discarded. Exactness for a predicate P additionally requires a local generation equivalence and strict descent for every child of every locally shaped parent. The displayed proof is generic, not four supplied grammar instantiations or a source-judgement checker. The companion PolyCert and LookupCert bounds have a narrower premise: the parent must already be an actual encoding of the respective certificate. Those image-restricted bounds do not alone discharge the evaluator’s stronger local-shape premise or establish truth of the encoded conversion or lookup judgement. These are dependency-relative source proofs on natural codes, without a new source Primcodable assumption or received compiler result. [SUB250-B25-067](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5b23b70952c9d85cca0f75fcaed82b3dcd141bd620e5cad831b1425a622c1fc3/ExactSyntaxValidity.lean#L10-L104) [SUB250-B25-063](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5a75294d2d4b83cb8059b08f88fe8f17beceae509f01e60524574ed5f5ac93a0/PolyCertBounds.lean#L9-L16) [SUB250-B25-065](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5b13972e05bafedccb258b6dca7e36420f2d6da2353ab8fa1cf7df6dbf59c1c2/LookupCertBounds.lean#L9-L16)

GrammarImage supplies an alternative exactness argument whose child-descent premise is required only for genuine P objects. The evaluator still tests strict descent on every child of arbitrary input; in the acceptance direction that runtime condition supplies the induction bound, while in the reverse direction P supplies it. Applying the canonical reconstruction rule and image-specific bounds therefore gives valid(s,c)=true exactly when c encodes a Term, TypeCode, Poly or Ty of the requested sort. A separate primitive-recursive checkTyScope computes the actual TyScoped predicate on encoded types: Pi and Sigma increase term scope in their codomains, All retains it, and identity checks both polynomial endpoints. This latter agreement is restricted to genuine type encodings and is not an all-natural grammar-validity or typing test. Both bodies retain their imported evaluator, grammar and coding dependencies; no compilation is newly established. [NEXT250-F25-004](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7eacd15ff1794e50b2b058150f85ad3b32d0a79340bb1171972daace810293cf/GrammarImage.lean#L28-L89) [NEXT250-F25-002](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7e4a33b9209b112457858b37c5c23a307c3540fdad0be26e804adc9405dbe53c/TypeScope.lean#L7-L84)

ScopeControls makes the same distinction concrete for polynomials: checkScope 1 0 returns true, but its structural case analysis states that no polynomial has natural encoding zero. The scope routine can thus accept a natural outside the syntax image while still being exact on actual polynomial encodings. Its ordinary in-range and out-of-range variable examples concern scope only. This is why a separately justified grammar-validity gate must precede any inference that a scoped natural denotes syntax; it is not a refutation of encoded-input scope exactness or evidence that the examples were executed. [A750-T50-136](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c74e382a7d9c538168710a6cccaf9e4be602d29ef28d0aea7b3046eaac3a7290/ScopeControls.lean#L7-L30)

The polynomial-scope provider gives a separate total natural-code computation. Its variable branch tests the index against the supplied scope, atom branches return true, and application checks both children under explicit strict child-code bounds; unsupported shapes return false. A bounded-table construction proves primitive recursiveness, and the exactness theorem identifies the result with Scoped on actual encoded polynomials. This supplies the term-scope component used inside type checks without conflating it with the all-natural grammatical image test. In particular, exactness on encode(p) is not type formation, certificate validity or derivability, and the source retains its numerical coding and recursion dependencies without a new run. [AFTER750-F50-240](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/dc345bc6302875f4ec6fc58ca211bc6f70f59d76ff31f022c45380323002cd9e/CodedScope.lean#L8-L142)

The concrete four-sort computability attempt supplies the primitive-recursive shape and child-list functions needed by that evaluator, dispatching among Term, TypeCode, Poly and Ty and then deriving Primrec₂ valid. Its Ty child list keeps the carrier type and the two polynomial endpoints of identity in their respective sorts. This is a concrete primitive-recursion instantiation, not an additional all-natural image-exactness proof. A separate Claim bound proves strict descent of every listed descriptor child only when the parent already encodes an actual Claim; it does not strengthen that premise to arbitrary locally shaped input or prove the represented judgment. Both constructions retain their imported evaluator, grammar and field-bound interfaces, without newly established compilation. [NEXT250-X25-127](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/97d40bcde0b2ef129a36c095eba68db12788e5a44b488230c5cd0b62eda688d8/ComputabilityAttempt01.lean#L7-L74) [NEXT250-X25-127](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/97d40bcde0b2ef129a36c095eba68db12788e5a44b488230c5cd0b62eda688d8/ComputabilityAttempt01.lean#L76-L120) [NEXT250-X25-138](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/997a7c294b896aef73d504541f74887f5f5e7a17031490ad5bebd028b795382d/ClaimBounds.lean#L9-L16)

The fifteen-sort CertificateImage assembly uses the image-restricted exactness interface explicitly. Its canonical predicate excludes sort indices at least 15; the admitted sorts are Term, TypeCode, Poly, Ty, Nat, Tel, StepCert, RedCert, FiniteCert, PolyCert, LookupCert, Claim, Rule, SerialCert and SerialCertList, in that order. The local canonical equivalence dispatches to each sort’s grammar rule, and its strict-child bound assumes an already canonical parent. Passing those two statements to the imported evaluate_exact_of_image yields certValid(s,c)=true exactly when (s,c) is canonical, with a separate encoded-image corollary for each of the fifteen sorts. This assembles an all-natural syntax-image gate from the explicitly named grammar and bound dependencies; it neither proves the encoded judgment nor strengthens image-restricted descent to descent from local shape alone. The construction does not give fresh verification of those imports or of the evaluator. [NEXT250-E25-195](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a46300dc9cc1c253afab6f14d2174cd0430bdb57d58d2035b8df23bf5d34e531/CertificateImage.lean#L17-L67) [NEXT250-E25-195](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a46300dc9cc1c253afab6f14d2174cd0430bdb57d58d2035b8df23bf5d34e531/CertificateImage.lean#L69-L101) [NEXT250-E25-195](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a46300dc9cc1c253afab6f14d2174cd0430bdb57d58d2035b8df23bf5d34e531/CertificateImage.lean#L103-L146)

Every validation step either descends into a proper certificate subtree or computes a terminating syntax operation. Induction on accepted trees reconstructs genuine judgments; induction on derivations produces such finite trees, including the finite import's explicitly enumerated image indices. This proves decidability of supplied-certificate checking and completeness of the finite certificate format for the specified judgments. Enumerating finite strings by length, parsing and checking each, then emitting accepted conclusions enumerates every derivable judgment. Searching that stream for a fixed conclusion semidecides derivability; searching for any `Has Γ p A` with the requested Γ and A semidecides inhabitation and returns both p and its tree. Unbounded proof heights, indices and reduction lengths are accommodated by the enumeration. No finite failure cutoff or negative certificate follows. This is written existence of a validator and search procedure, not a new executable implementation or kernel run. [Q250A-010]

The distinct Joint/old-E certificate sources state a six-judgment completeness interface for CtxE, FormE, HasE, CtxJ, FormJ and HasJ. Their authored mutual inductions preserve ordered premises, enumerate the finite-import formation family and consume separate lookup, finite-typing and polynomial-conversion witnesses. The Joint cases also retain dependent sum elimination and natural induction. This is not the earlier eighteen-rule judgment or a semantic completeness claim. A separate canonical-code checker gates claim/certificate codes with validity tags11/13, traverses list heads and tails together, and supplies primitive-recursion and encoded-image correspondence proofs. Its SerialCert format is not identified here with DerivationCertificate without the imported serialization bridge. Neither these bodies nor their requested axiom listings supply a fresh compilation, arbitrary off-image decoder equivalence or a terminating negative search. [baseline141 source 2](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/00a1b081562fc33f99a78dff001f7040e706032659a632932049d566e84107c8/CertificateCompleteness.lean) [baseline141 source 9](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/017c8616c1d18c9cdf651680ed53a7d9616d28bf7f488cc83483fad7fa52de8a/CanonicalCertificateCode.lean)

The generic CertificateFramework isolates the soundness obligation behind that interface. At every node it checks the side Boolean, exact ordered equality of child conclusions with the rule premises, and recursive acceptance of every child; checkRoot additionally compares the actual conclusion with the requested claim. Induction transports a supplied localSound premise to accepted-root truth. Conversely, accepted certificates for a rule’s premises can be assembled into a certificate for its conclusion when its side condition holds. The framework does not itself prove localSound for arbitrary rule data or decide negative derivability, and its six imported claim denotations are not new semantics for the current calculus. [NEXT-CERT8-091](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2e13df720328457835592a46b5176ee939cd6052b03a98fda9311be481ff2e85/CertificateFramework.lean)

The concrete CertificateRules body supplies the local soundness argument required by that framework for 63 Joint and actual-E rule payloads. Context, formation and typing premises are stored separately from finite lookup, finite-typing and polynomial-conversion certificates; their auxiliary checkers supply the corresponding side-condition evidence. Finite import requires the support bound and every formation in the supplied finite image list, followed by formation of the substituted result. Pi introduction retains abstracted-term scope, conversion retains target scope, and the extensionality cases retain their endpoint, witness and type-scope premises. The two Joint-only rules retain a six-premise dependent-sum branch interface and a four-premise natural-induction interface, without adding their constructors to E. Case analysis passes the ordered semantic premises and checked side evidence to the respective source constructor; the resulting Rule.sound is then passed to checkRoot_sound. This is a concrete source-relative soundness provider, distinct from rule-image recognition, premise/conclusion encoding and completeness. Its opening assertion of kernel checking and final axiom-print requests are not newly received execution evidence. [NEXT250-E25-176](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a1b58e5bf5c6337b41a50447784719d721ad42509d439d89f126990d8496e886/CertificateRules.lean#L11-L74) [NEXT250-E25-176](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a1b58e5bf5c6337b41a50447784719d721ad42509d439d89f126990d8496e886/CertificateRules.lean#L141-L175) [NEXT250-E25-176](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a1b58e5bf5c6337b41a50447784719d721ad42509d439d89f126990d8496e886/CertificateRules.lean#L185-L204) [NEXT250-E25-176](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a1b58e5bf5c6337b41a50447784719d721ad42509d439d89f126990d8496e886/CertificateRules.lean#L206-L272) [NEXT250-E25-176](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a1b58e5bf5c6337b41a50447784719d721ad42509d439d89f126990d8496e886/CertificateRules.lean#L333-L359) [NEXT250-E25-176](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a1b58e5bf5c6337b41a50447784719d721ad42509d439d89f126990d8496e886/CertificateRules.lean#L380-L449) [NEXT250-E25-176](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a1b58e5bf5c6337b41a50447784719d721ad42509d439d89f126990d8496e886/CertificateRules.lean#L494-L617)

The numerical SidePrefix is explicitly smaller than that full rule system. It supplies16 Joint-side functions: three context, eight formation and five typing branches. Fifteen are constantly true; the variable branch instead calls checkLookupCode on fields3,0,2,1. Each displayed branch has a primitive-recursion proof and agreement with checkSide on the encoding of its matching actual Rule constructor. This prefix supplies neither a complete63-tag side dispatcher nor validity of arbitrary fields, recursive premises or conclusions. In particular, constant true leaves all separately stored formation and typing premises intact. The exactness proofs depend on imported slot/encoding and auxiliary-checker equations and are not received execution results. [L34-133](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ffac9bc3f15916cb1a91a152f0cb490ae29956d5ec423bb99f7ab9ec92147fa2/SidePrefix.lean#L13-L143) [L34-133](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ffac9bc3f15916cb1a91a152f0cb490ae29956d5ec423bb99f7ab9ec92147fa2/SidePrefix.lean#L145-L187)

AuxiliaryCertificates makes five of those side-condition formats explicit: finite trees for Step, Red, FiniteDerives, PolyConvPlus and telescope Lookup. Their Boolean checks retain the requested endpoints, ordered transitivity middles and recursively supplied evidence; lookup also retains the weakening of the type returned from the tail. Separate structural inductions supply accepted-check soundness and a certificate for every derivation of each relation. The polynomial certificate has reflexivity, symmetry, transitivity, application congruence, I/K/S equations and the atom/application bridge; no semantic function or proof object is stored in its data. These are source-relative soundness and completeness statements for supplied finite certificates. They do not decide whether an arbitrary judgment has a certificate, validate an arbitrary natural code or establish a newly observed kernel run. [A750-T50-104](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c2c3ebad5fdb7040827f71d4f007bfad410b91188c06da553227a0df7ebc65c5/AuxiliaryCertificates.lean#L10-L79) [A750-T50-104](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c2c3ebad5fdb7040827f71d4f007bfad410b91188c06da553227a0df7ebc65c5/AuxiliaryCertificates.lean#L82-L145) [A750-T50-104](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c2c3ebad5fdb7040827f71d4f007bfad410b91188c06da553227a0df7ebc65c5/AuxiliaryCertificates.lean#L147-L250)

The serialized checker supplies a specific ordered-tree bridge: serialCheck tests the node's side Boolean and requested conclusion, while serialCheckList consumes exactly one child for each premise and rejects either list-length mismatch. Mutual induction identifies these checks with checking fromSerial and its ordered child list. Soundness and completeness then transfer through the imported check_sound, complete and fromSerial/toSerial equations. This is an explicit serialization interface relative to those imports, not verification of arbitrary numeric encodings, a new semantic completeness theorem, or termination of negative proof search. [SUB250-U25-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/60b5ca1546ac3eef0bf1ba9b7e30ffc4ad5977bc4d2e01d0d4c579aa39123789/SerialCertificateCheck.lean#L7-L51)

The distinct SerializedCertificateCodec body supplies the serialization equations themselves. Mutually recursive tree and list conversions are inverse in both directions. After encoding the serial tree as a natural and partially decoding it, decodeCertificate(encodeCertificate c)=some c; malformed decoding makes checkCode return false. Accepted numeric or serial checks imply the requested derivation, while completeness gives existence of a suitable numeric or serial certificate for every derivation. These transfers remain relative to the imported certificate checker and its soundness/completeness. The round trip is for codes produced by the encoder, not an assertion that every natural is a valid or canonical certificate, and the existence equivalences provide neither terminating negative proof search nor a separately verified machine-model implementation. [A750-T50-105](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c2f656e0a330056b4da5834154a18ed7cc29bd6e30c836953fe59016dac74593/SerializedCertificateCodec.lean#L10-L87) [A750-T50-105](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c2f656e0a330056b4da5834154a18ed7cc29bd6e30c836953fe59016dac74593/SerializedCertificateCodec.lean#L90-L144)

The canonical source-search controls exercise the validity gate separately from ordered proof checking. They accept the empty Joint context and its well-formed extension, but reject missing or extra premises, a swap of distinct premise claims, a wrong requested root and a false conversion witness. Every supplied finite-image formation obligation remains, including an unused image. Claim code zero rejects every certificate, certificate code zero rejects every claim, and proof search on claim zero has no domain witness. The companion validity wrapper retains local shape together with strict descent and recursive validity of every listed child; its image-membership examples do not establish the judgments encoded. These are dependency-relative written controls, and the requested evaluations neither execute unbounded search nor make finite search failure a negative derivability certificate. [SUB250-FINAL28-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6eec605dd7cc2eb4ee5fdae6a4f058ba0d31bb98a84f6e920049bf350801a39b/SourceSearchControls.lean#L8-L93) [SUB250-FINAL28-193](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/728265b9b5dc3d94bb2c2e1addda5a69c32168ae5baa2fa81106b3e7a1b88941/ControlsWrapperProbe.lean#L10-L66)

The independent actual-source controls extend the canonical-search boundary beyond the special zero codes. Acceptance implies actual encoded Claim and SerialCert inputs, so every noncanonical claim or certificate is rejected, and malformed claim/type codes have no proof/inhabitation search domain. Returned proof certificates are sound and least among accepted certificate codes; inhabitant search instead returns the least accepted natural pair, whose type, polynomial and serial-certificate components are all canonical. These least-code results are not shortest-proof or semantic-minimality claims. Ordered checking preserves list arity, rejects either exhaustion mismatch and rejects swapping distinct Joint/E empty-context claims, while swapping certificates for the same repeated claim is harmless. The finite-import control accepts all supplied image formations but rejects omission of an unused Bottom image. A literal raw I inhabitant supplies a positive inhabitation control. These are import-relative declarations plus two small evaluation requests and an axiom/dependency audit program, not executed searches or observed PASS output. [NEXT250-E25-196](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a482c89d7f7114922fe05059bfe375e368a44769d4c6ad020a8d6559880b813d/IndependentControls.lean#L8-L105) [NEXT250-E25-196](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a482c89d7f7114922fe05059bfe375e368a44769d4c6ad020a8d6559880b813d/IndependentControls.lean#L108-L160) [NEXT250-E25-196](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a482c89d7f7114922fe05059bfe375e368a44769d4c6ad020a8d6559880b813d/IndependentControls.lean#L162-L185)


The auxiliary-code controls exhibit why that canonical gate must remain separate. The deliberately ungated polynomial checker accepts the malformed payload pack 0 [leaf 0] with both endpoint codes zero, while the polynomial syntax-validity test rejects endpoint code zero. Positive encoded controls still accept contextual I reduction, actual type instantiation and weakened telescope lookup; mismatched endpoints, transitivity middles and unweakened lookup reject. The malformed acceptance is a control for the total extension, not a counterexample to the separately gated certificate checker. These are written source proofs, without fresh execution. [NEXT-BOUNDARY12-025](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/20234adacc4d2123f145b27adbdb2d6c1561a07c313d096adf0d99e98bc87634/AuxiliaryControls.lean)

The separate RulePremisesCode source makes ordered premise extraction explicit: a primitive-recursive dispatcher selects among 63 rule tags, and its correspondence theorem states premisesCode(encode r) = r.premises.map encode. Finite-import branches place the actual image-formation list first, followed by the substituted finite-type formation premise. This total extractor is not a validity test: an unrecognized tag returns the empty list, just as the two genuine context-nil rules do, while recognized branches do not themselves validate their fields or auxiliary certificates. Its exactness on encoded rules therefore cannot replace the separate validity and certificate checks. The final axiom-print commands are not received audit results. [NEXT-RULE-PREMISES-135](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/34fcbe0c90f627af0605f769ebe750834b2f1d98d5b8d3e9d38b9437431dbab1/RulePremisesCode.lean#L11-L1405)

The separate DeepRuntimeAttempt controls apply the canonical gate to supplied certificates: they state acceptance of the empty context and its Raw extension, and refusal of missing or extra premises, a swap of distinct premise claims, a wrong root, false conversion and a dropped finite-import image. The finite-import premise list retains the bottom image even when unused by the finite type. No claim is made that swapping interchangeable certificates of the same claim must fail. Separate zero-code validity assertions feed universal refusal statements for malformed claim or certificate zero. These are authored control obligations and evaluation/readback requests, not observed runtime outcomes, an executed unbounded proof search or evidence that every displayed proof compiled. [NEXT-R11-181](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3d50e642fbaf28d707006a749c1dafa9d1be8bd96d6d07257ed9c97be1e03083/DeepRuntimeAttempt.lean#L8-L91)

**Bridge-only opaque targets.** For arbitrary closed raw terms t,u, construct $`R(t,u)=\mathrm{Id}_{\mathrm{Raw}}(\mathrm{atom}(t),\mathrm{atom}(u))`$. Raw formation, both endpoint typings and scope-zero certificates are effective for every such pair. Section 10.7 therefore gives

```math
\mathrm{Conv}(t,u)
\iff []\vdash_+\mathrm{atom}(I):R(t,u)
\iff \exists p\;[]\vdash_+p:R(t,u).
```

The reverse implication uses the full eighteen-rule saturated soundness theorem, not inversion of the last identity-introduction rule. This is why §10.5's earlier residual stopping point is historical rather than the present conclusion. The older F/G semantic inhabitant of the polymorphic-I/SKK identity and the now proved syntactic noninhabitation coexist: that semantic interpretation is sound but not complete for this syntactic problem. [Q250A-008] [Q250A-011] [Q250A-010]

**Unchanged Has has a different exact reduction.** Define Ex on raw syntax by exposing applications: primitive raw constants become their polynomial atoms, and $`\mathrm{Ex}(ts)=\mathrm{app}(\mathrm{Ex}(t),\mathrm{Ex}(s))`$. Every raw contraction translates to an old polynomial contraction, and the left/right congruences, symmetry and transitivity preserve the translation. Conversely evaluation of an old polynomial-conversion proof at the empty environment gives raw conversion. Hence $`\mathrm{Conv}(t,u)\iff\mathrm{PolyConv}_0(\mathrm{Ex}(t),\mathrm{Ex}(u))`$. These exposed endpoints have old Raw typings by structural induction. The all-rule raw-conversion interpretation gives the converse from **any** old inhabitant, while identity introduction gives the forward direction. Thus the same three-way equivalence holds for unchanged Has with $`R_0(t,u)=\mathrm{Id}_{\mathrm{Raw}}(\mathrm{Ex}(t),\mathrm{Ex}(u))`$. It is not a converse for old opaque endpoints. Neither reduction changes the current grammar or adopts the hypothetical bridge. [Q250A-010]

**Undecidability premise and its exact transfer.** The inherited combinatory representation theorem for partial recursive functions supplies a closed pure I/K/S representative F of a partial characteristic function h with h(n)=0 exactly on halting inputs. With Church numerals, halting implies $`F N_n\simeq N_0`$; otherwise the represented computation has no weak normal form. Confluence makes conversion to the normal numeral $`N_0=KI`$ impossible in the latter case. This is compatible weak I/K/S conversion, not extensional equality or an asserted equivalence with lambda-beta conversion. The inert constants zero and one do not weaken the lower bound: retract them to I in a purported extended conversion proof between pure terms. The substitution preserves each rule and fixes the pure endpoints. The source's cited representation result remains an imported theorem, not a new primary-source inspection. [Q250A-010]

Composing this reduction with either exact identity map proves undecidability of general inhabitation and fixed-witness derivability, already on effectively formed closed Raw identity targets with supplied endpoint typings. Both problems remain semidecidable. Decidable finite proof checking, and conversion decisions for the separately controlled finitely typed fragment, are compatible with that limit. The written classification adds no claim of completeness for the original F/G semantics, a negative search cutoff, or a new adopted calculus. [Q250A-010]

#### Retained proof interfaces keep their different normalization and identity contracts

The predecessor sources explain why these boundaries cannot be collapsed into one certification claim. `InternalPolymorphism` interprets types by raw-conversion-stable codes and represents a uniform section by one literal tracker; quantification over all codes includes self-instances but does not provide arbitrary ambient functions as programs. `BoundaryResults` gives uniform left/right behavior only with its marker-free hypothesis and distinguishes the weak three-property singleton counterexample from the richer no-full-sections obstruction. `Effects` proves membership of every positive-support outcome and existence of an outcome for its finite derivations; a quantitative mass law or coupling theorem is not established by that support theorem. These retained declarations supply mathematical interfaces, not a license to replace them with a prose assertion of parametricity. [Q250A-018] [Q250A-015] [Q250A-016]

The finite-effect extension makes the support statement relational: every Outcome of an EffectDerives term has a finite derivation, hence satisfies the imported relational interpretation, and its diagonal support works for every relation environment. That unverified support file defines no mass. The separate quantitative controls give I and SKK marginal mass 1/2 each; their independent comparison puts mass 1/4 on a raw-unrelated pair, whereas the common-seed coupling puts zero there. This does not require sharing samples between repeated syntax occurrences within one run: applying the mixture to itself still gives the mixed application mass 1/4. Other written controls retain exact zero/full branch weights, equality of the 2/4 and 1/2 laws, and summation of colliding branches to mass one. These are dependency-relative source statements, not fresh kernel or runtime results. [SUB250-U25-182](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/707ac140dc356f27647a416b64f483bf3c814e14b1b025b87cf69b69752051a0/P01FiniteEffects.lean#L1-L45) [SUB250-U25-195](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/72aa975f546c7de1d02975f9c370b3d7b4497abdc92f9e06f391716ea674602b/IndependentEffectControls-attempt3.lean#L9-L91)

Existence of a suitable coupling separately for each relation does not supply one coupling suitable for every relation. Let both marginals be the fair law on {0,1}. The diagonal relation {(0,0),(1,1)} admits the coupling placing mass 1/2 at each diagonal point. The antidiagonal relation {(0,1),(1,0)} likewise admits mass 1/2 at each of its two points. Their intersection is empty, so no probability coupling can be supported on both relations at once. Thus the quantifiers “for every relation there exists a coupling” and “there exists a coupling valid for every relation” are different, even for these fixed equal marginals. This elementary control complements the preceding independent-versus-common-seed distinction; it does not refute a theorem that already provides one uniform diagonal witness on an admitted relational family. The source’s imported probe implementation was not received or run. [AFTER2634-SEVENTH25-169](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/dea5bc8fe7521661d6dcf859f7a5c41c99db8c429c71cc6cb98e6095b9abb938/test_probes.py#L70-L76)

The successor audit describes a constructive quantitative interface beyond the earlier support-only result. Each finite fixed-weight expression has a nonempty finite product seed space, with mixture coordinates sampled at their exact rational weights and separate child coordinates for application. Pushing uniform seed mass to outputs sums collisions and gives normalized laws; pushing the same seed to two valuations gives a nonnegative joint matrix with those exact marginals, chosen before quantifying over the relation environment. For open expressions its relation-support conclusion retains ValRelated; the embedded original closed-language theorem needs no valuation premise and has diagonal raw outputs. A separate open witness is genuinely nondiagonal: its left law puts mass one on I, its right law gives I and SKK mass one-half each, and the joint mass at (I,SKK) is one-half, with the input valuations related at polymorphic identity for every relation environment. The audit reports an isolated rebuild and declaration/axiom checks, not performed here. This is one finite expression under two valuations, not arbitrary program pairs, value-dependent bind, unrestricted recursion, independent cross-run sampling or a universal coupling quantifier exchange. [AFTER3384-SECOND25-030](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/06b514e04dc36b0d6796f8baf11c8e017e938569ae76fba11142d0a58d98b755/REPORT.md#L36-L58) [AFTER3384-SECOND25-030](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/06b514e04dc36b0d6796f8baf11c8e017e938569ae76fba11142d0a58d98b755/REPORT.md#L60-L76)

Raw-conversion-stable membership is not strong normalization: a discarded divergent argument remains accepted in every inhabited stable code. The direct reducibility-candidate proof instead uses strongly normalizing candidates, neutral expansion and careful S-contraction duplication to prove strong normalization of all seven `FiniteDerives` rules. Its bottom-tag candidate is a normalization candidate, not the empty canonical semantic code. Compatible-reduction confluence supplies joinability and uniqueness of normal forms; the separate Ω shape argument proves that **every** reduct remains reducible, rather than merely displaying one cycle. Together these prove no finitely typed representative converts to Ω. The alternative System F route supplies capture-avoiding lambda substitution, source typing preservation, subject reduction and positive-length simulation of each I/K/S step; its generic normalization reflection requires a nonempty simulated reduction, and the retained translation does not itself prove System F strong normalization. These are complementary explicit proof dependencies, not interchangeable assumptions. [Q250A-019] [Q250A-020] [Q250A-023] [Q250A-035] [Q250A-033] [Q250A-040] [Q250A-041] [Q250A-039] [Q250A-042]

The ordinary Curry-style subject-reduction argument has a specific inversion obligation. Universal introduction uses the shifted context Γ↑, so a freshly generalized type variable does not occur in the old assumptions; universal elimination uses the same capture-avoiding type instantiation as the source. A derivation typing λb may end with either universal rule, not lambda introduction. Introduce an auxiliary view with constructors Has(A::Γ,b,B) ⇒ LamView(Γ,b,A→B) and LamView(Γ↑,b,B) ⇒ LamView(Γ,b,∀B). Type-substitution stability of this view, together with the up/shift identity, makes an all-view instantiable back at Γ. Induction on the original typing derivation therefore yields the view even through allE; an arrow-valued view must use its arrow constructor, giving Has(Γ,λb,A→B) ⇒ Has(A::Γ,b,B). Single term substitution then types a root beta contractum, and typing induction handles compatible contexts and universal rules. Reduction is not inserted as a target typing constructor to obtain subject reduction circularly. This is the supplied ordinary proof architecture, not a fresh elaboration or axiom audit of the authored candidates. [AFTER3634-THIRD25-60](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/1a9ccfafea81183cab384e53ad414ba16c66ecaf0c1076e799934ce7769691bb/U09_SYSTEM_F_BRIDGE.md#L34-L149)

At the dependent interface, forgetting a PER to its domain preserves less than the relation: raw identity is exact for its raw-conversion carrier, while an arbitrary PER identity may relate I and SKK without raw conversion; arrow projection has only the stated direction. The finite witnesses and negative controls make those failures explicit. The recursive model's independently related environments, endpoint restrictions and diagonal identity extension give the positive finite fundamental theorem; they do not turn arbitrary old unary membership into relational validity. The polynomial compiler's literal abstraction-substitution naturality preserves its K-priority treatment of absent variables, not arbitrary abstraction congruence or eta. Curry parametricity respects the shifted context at universal introduction and application-beta behavior, not equality of arbitrary unapplied raw labels. [Q250A-021] [Q250A-034] [Q250A-026] [Q250A-038] [Q250A-037] [Q250A-025]

The early-type interface report makes the lost relational information a concrete constructor obstruction. Let U relate every raw term to every other, and let R be raw conversion. Both have the same unary carrier, all raw terms. With codomain R fixed, I belongs to the carrier of ArrPER R R because application by I preserves raw conversion. It does not belong to ArrPER U R: U relates I and SKK, whereas their identity outputs are not raw-convertible. Consequently an Arrow operation depending only on the two unary input carriers cannot reproduce both actual Arrow carriers. Equality at the present admission interface is not a congruence for this future constructor. This written consequence of the retained definitions and separating theorem does not erase the positive raw-index Pi, coherent represented-Sigma and raw-identity projection squares, which preserve the same evaluated source term under their own hypotheses. Nor does it identify this P01 interface with HasE, HasJ or their extensions, or turn the comparison into a newly kernel-checked theorem. [After3634 fifth25 source 107, lines 7–51](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/1d7c9a5d7ed57351455c954d5c3258bc7e05898a681dbbba6cec6eeb557ed9df/REPORT.md#L7-L51)

The carrier controls isolate a further dependent-family premise. Coherence along an empty domain PER is vacuous, yet an inspected fibre can distinguish convertible raw terms; PER-relative coherence alone therefore does not supply global conversion coherence for the projected unary family. Their anchored identity family is nonconstant: it accepts the identity evidence at index I and accepts none at SKK. The displayed source pair is admitted into the canonical dependent sum with its unchanged evaluated polynomial, whereas pair(SKK,I) is rejected at that same family. Empty fibres exclude every product or sum inhabitant at the raw-conversion domain, and the PER sum projection still requires an actually represented pair. These source-relative controls refine the projection boundary above; they neither identify equal unary carriers with equal PERs nor validate the imported fundamental and admission theorems anew. [SUB250-F28-105](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/615a28d1dfdb0d943031a1efaea3872836d33ad23978e9b4cdd4cd41d7d4ec80/ScopeControls.lean#L48-L101)

Nonempty dependent fibres still need not form a constant family. The independent control uses the arrow from an anchored identity to itself: I inhabits it at every index, while K SKK is accepted at the SKK index and rejected at I. Its dependent product is nevertheless explicitly typed and inhabited. Additional exact substitutions keep both free term and type coordinates safe under nested binders, and a J example varies both endpoint and proof coordinates. A mixed All body contains genuine index dependence and a bound parameter yet admits its stated self-instance. These examples do not license a free raw variable at an arbitrary parameter or unrestricted transport of raw identity along every heterogeneous Link. Their nonemptiness and separation rely on imported unary soundness and raw I/SKK separation, without new compilation or identification of the different grammars. [A750-S50-093](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c19e5d1a8134f9f76b5b3d4de44c6cd31caa899359f7c15e553f66f655d16208/IndependentDependentControls.lean#L6-L50) [A750-S50-093](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c19e5d1a8134f9f76b5b3d4de44c6cd31caa899359f7c15e553f66f655d16208/IndependentDependentControls.lean#L52-L80) [A750-S50-093](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c19e5d1a8134f9f76b5b3d4de44c6cd31caa899359f7c15e553f66f655d16208/IndependentDependentControls.lean#L83-L101)

The intrinsic dependent core represents terms by finite polynomial trackers plus their validity, with coherent PER families for dependent products and sums and an extra parametric-family obligation at universal formation/introduction. The raw-index grammar has its own fundamental theorem; its two-sort substitution identities freeze the original valuation of type images across term binders. The representation map into the repaired core preserves exact code and the candidate Pi/Sigma/identity/All operations, not an unproved identification with every canonical unary carrier. The contextual J proof uses both the endpoint and proof coordinates; a motive branching on literal proof syntax fails coherence, whereas the supplied reflexivity, pair and J examples witness nonempty genuine dependent constructions. These positive constructions and their controls remain attached to their respective grammars. [Q250A-027] [Q250A-036] [Q250A-028] [Q250A-029] [Q250A-031] [Q250A-030] [Q250A-024] [Q250A-032]

The tracked contextual core additionally separates exact substitution equality from semantic relatedness. SubEq requires equal valuation maps and equal polynomial trackers, whereas SubRel compares the images of related valuations in the target context relation. Code-exact equality implies SubRel, and SubRel is preserved by composition; coherence then identifies pulled-back fibers and term validity relates the substituted trackers even when the substitutions are only semantically related. Identity and associativity are retained at the stronger code-exact level. This does not turn arbitrary ambient sections into terms, infer raw conversion from product equality, or discharge the explicit uniformity premise of universal introduction. The selected source labels its authored attempt uncompiled, and no execution is supplied here. [NEXT-D8-72](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2955aa515e77baf2f5e2de8341819891177a5d3b00b88092be328738858c41ac/P01DependentCore.lean#L56-L166) [NEXT-D8-72](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2955aa515e77baf2f5e2de8341819891177a5d3b00b88092be328738858c41ac/P01DependentCore.lean#L374-L413)

Finally, the retained finite bridge translates each finite derivation to semantic validity, but its executable convenience certificate uses an explicitly restricted strategy and scope test. The certificate module adds addressed compatible reduction traces, join certificates and envelopes binding a finite proof to a literal term and type. Its dependent envelope binds an actual represented term and exact code; its finite TypeCode image does not thereby acquire every dependent sum or identity type. No JSON parser refinement, complete target recognizer or fresh kernel execution follows. This is why the complete finite-tree *mathematical* presentation above is stated separately from those useful narrower implementations, and why their Lean sources and imported modules remain retained dependencies. [Q250A-017] [Q250A-022]

A separate two-sort Python frontend makes the gap between source acceptance and finite export explicit. It freezes only lists, tuples, strings and exact integer leaves, rejects cycles and excessive syntax, and checks term and type binders separately; the J motive crosses two term binders. Conversion is supplied by two addressed reduction traces ending at the same literal expression, rather than by an oracle for general equality. Its accepted dependent syntax includes Sigma and identity types, but the unchanged finite Cert vocabulary does not. Export therefore freshly checks the accepted term and type, refuses an open context, checks the restricted target type, and requires the emitted certificate's erased term to equal the literal SKI compilation. The accompanying tests request both an accepted dependent identity that cannot be exported and refusal of a forged accepted Result. Every returned export record leaves kernel_verified false. These are distinct implemented gates and unexecuted test obligations, not a proof that Python refines the kernel, that resource refusal establishes inequivalence, or that every accepted source term has an export. The test file's import name does not by itself identify its actual checker dependency. [G24–25-063](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/096218de3e630030fcac53a7b8e02aa21be121a75a0a0a003d72a36c45fdaa85/checker.py#L293-L307) [G24–25-063](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/096218de3e630030fcac53a7b8e02aa21be121a75a0a0a003d72a36c45fdaa85/checker.py#L342-L430) [G24–25-180](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/1b35af2893c77e3b0f626cf9b3a3b01003de9338efb7aba31915b69e73431f89/test_checker.py#L114-L158)

#### Native-tree decoding, independent checking and partial export

The retained native model adds a concrete positive bridge without claiming verification of a host parser. `SourceProof` has seven rules: I, K, S, application, universal introduction/elimination and explicit reduction. Its source evaluator independently checks scope, matching application types, capture-avoiding instantiation and every supplied head-step transition; a trace must be nonempty and begin at the checked term. Separate equations identify source scope, substitution and head stepping with the inherited mathematical operations. Induction on successful source checking then establishes target `check` acceptance of the erased certificate with the same term and type, and hence inherited semantic acceptance. This is a forward constructor-erasure theorem. A wrong-start singleton trace is refused by the source checker but erases to an accepted certificate, explicitly disproving the converse. [F109-N053] [F109-N062] [F109-N058] [F109-N055] [F109-N061] [F109-N056]

The resource layer retains that direction: resource acceptance refines semantic-core acceptance, so a semantic refusal cannot become success. Its transport shape counts containers, keys, tags and integer leaves, unfolds occurrences and requires at most 20,000 nodes, height 100 and natural indices below 2^256. The initial type-depth guard is 100; successful subtree outputs are charged by their term/type node sizes against an aggregate 2,000,000 limit. Explicit native-tree encoding preserves all three shape components, and successful source checking bounds proof visits by 20,000 and proof-call height by 100. These are structural guards, not bounds on host allocation, elapsed time or textual input bytes. [F109-N061] [F109-N059] [F109-N060] [F109-N052]

The concrete work controls distinguish the returned term from the expanded types being charged. Write A_d for d universal constructors around bottom and B_0(X)=X, B_(n+1)(X)=B_n(X)→B_n(X). Work007 states successful sourceRun 0 equalities for identity at A_d with charges 368, 388, 396 and 400 for d=90, 95, 97 and 98, and at B_n(bottom) with charges 2048, 4096, 8192 and 16384 for n=8, 9, 10 and 11; each returns I at the corresponding identity-arrow type. For n=3, 4 and 5, allE(allI(i(B_n(var0))), B_n(bottom)) instead returns I at B_(2n+1)(bottom), with charges 674, 2370 and 8834. These fixed substitution controls display type expansion while retaining the same returned term. They supply neither an all-depth cost theorem, a sharp refusal threshold nor a host-resource estimate. All eleven authored equations depend on SourceResources and end with by decide; maxRecDepth 200000 and maxHeartbeats 0 are elaboration settings, not received compilation or audit evidence. [SUB250-W007-198](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/72d80992489847547c09d3bf10eb0683a2b159f68de09173a6d7b5fb40e33c03/Work007.lean#L1-L15)

The separate constructor-erasure review reports an accepted pair with the same exact erased certificate but different source work. At variable type zero, the identity result contributes arrow shape 8 and term shape 2, giving charge 10. Universal introduction adds 12, giving 22; wrapping that accepted source proof in a valid singleton reduction adds another 12, giving 34. The singleton trace has no transitions, so erasure adds no certificate steps, although exporter construction counts the extra wrapper and changes its constructor count from 2 to 3. The displayed arithmetic and equality-substitution argument are transparent: no function of that one certificate can recover both exact source charges. Acceptance, exact certificate equality and the reported trust-zero theorem replay remain the review's evidence, not fresh checker execution here. This is a concrete instance of the existing fibre criterion, not a new general nonfactorization theorem, a defect in target-only cost, or a host-time estimate. [AFTER3384-SIXTH25-131](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/root_math/erasure_review/REVIEW.md#L3-L7)

The Cross019 controls add fixed refusal obligations to that resource comparison. With A_d and B_n as above, sourceCheck 0 is written to refuse identity at A_101 and A_110, accept identity at B_n(bottom) for n=8,9,10,11 with result (I,B_(n+1)(bottom)), and refuse n=12. The substitutions allE(allI(i(B_n(var0))),B_n(bottom)) are written to return (I,B_(2n+1)(bottom)) for n=3,4,5 and to refuse n=6,7. Every one of the twelve examples ends by decide. These are exact finite test obligations relative to SourceResources, not an all-depth threshold theorem or evidence that either implementation was run; the Python accept/refuse labels are comments. The repetitive literal terms were examined through an exactly reconstructing abbreviation, with no imported checker expansion or proof-execution claim. [NEXT250-S25-044](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/874c2e88b2c3aba108b699b138af72551bdff372cb3e4dd6a1d181d39bbafcc7/Cross019.lean#L1-L28)

The finite Python reference checker makes the placement of one resource guard explicit. In type instantiation it first counts the argument, then charges that count at every substituted occurrence before calling the capture-avoiding shift that constructs its copy. Other visited type nodes are charged separately, and a final structural check remains. This 20,000-node construction budget therefore differs from discovering excessive expansion only after the entire substituted result has been built. It is not a bound on all host allocation: the same body first constructs a head-reduction successor and only then checks its aggregate work and freezes it. Weak-head fuel exhaustion is also reported separately from reaching a normal form. These are local program mechanisms, not a proof of termination, full normalization, universal parser refinement or a common instantaneous snapshot of mutable input. The imported boundary counter and JSON loader were not followed, and no execution is claimed. [AFTER1384-S10-165](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5/source/reference.py#L85-L117) [AFTER1384-S10-165](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5/source/reference.py#L120-L157)

`WireValue` distinguishes natural and negative integers, booleans, null, strings, arrays and ordered object-field lists. The decoder uses exact rule-field sets and rejects duplicates; `NativeProofRep` describes the same seven-rule syntax by key permutations, field membership and recursive representation, allowing field order to vary. Successful decoding yields that grammar witness. Canonical roundtrips require sufficient structural fuel, while grammar completeness covers every valid field ordering with sufficient fuel; these imply representation determinism. With a grammar witness and the actual native tree's shape bound, `nativeCheck` equals `sourceCheck` on the represented proof, including semantic and resource refusal. Unlike constructor erasure, this bounded representation bridge preserves the entire outcome. The positive native bridge also transfers accepted term/type results and universally refuses duplicate object keys. [F109-N042] [F109-N049] [F109-N047] [F109-N050] [F109-N046] [F109-N048] [F109-N044] [F109-N051] [F109-N041]

Constructor export has a further independent limit. `partialConstructorExport` first checks at depth 0 and then requires expansion work at most 512. Reduction wrappers count an extra source work unit, making that work a conservative bound on emitted certificate nodes. Export success implies accepted target output and at most 512 nodes, but checker acceptance alone does not imply export success: `balancedIdentity 8` has 7,916 transport nodes, is accepted, and incurs 1,022 expansion-work units, so export refuses it. Identifier, row, byte and host guards of a textual exporter remain outside this theorem. [F109-N057]

The selected textual exporter exposes several of those otherwise separate host guards. It requires an exact string identifier beginning with an ASCII letter, followed by at most 79 letters, digits or underscores, and a module collection of one through sixteen exact list/tuple pairs with distinct names. It invokes the imported strict JSON loader and reference checker before emitting syntax. Its certificate budget begins at 512, charges each visited proof constructor and additionally charges every reduction step; both each export and the final module have a 1,048,576-byte UTF-8 ceiling checked after their text is constructed. These byte tests therefore do not bound peak construction memory. The emitted Checked value asks Lean to evaluate check 0, and the erasure and type equations each use decide; semantic acceptance then invokes checked_sound with both equations. The generated module expressly says UNCOMPILED. This body specifies a bounded text-generation interface, not a successful Lean build, a verified Python/JSON-to-Lean refinement, or proof that every checker-accepted input exports within budget. Its same-named imports are not identified with any other retained variant. [AFTER1884-S25-048](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6980b13029b17602c1eb516b8cc6ffa6b750e3e226513ba4fd8b7a52fb65467b/proof_export.py#L1-L12) [AFTER1884-S25-048](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6980b13029b17602c1eb516b8cc6ffa6b750e3e226513ba4fd8b7a52fb65467b/proof_export.py#L26-L76)

The finite controls distinguish grammar failures from semantic failures: reordered fields are accepted; missing, extra and duplicate fields and malformed tags/types/traces are refused; an empty trace successfully decodes yet fails semantic checking. Separate branch and binder-capture fixtures supplement the general proofs. The audit files mainly request declaration and axiom readback, plus example applications of existing theorems; those requests are not obtained audit outputs. This source-level reconciliation performs no Lean execution or external dependency closure, and proves no UTF-8 JSON parser, Python object/protocol behavior, atomic capture of mutable inputs or total textual export. [F109-N045] [F109-N052] [F109-N043] [F109-N054]

The P03 runtime driver specifies a finite comparison rather than a universal parser refinement. Its 188 hash-bound raw JSON cases must match recorded outcomes, with 54 accepts and 134 refusals; accepted outputs are compared after JSON normalization. For ordinary wires it also requires native-object and strict-JSON checking to agree, but duplicate-field wires are deliberately excluded from that duplicate-losing object comparison and must instead refuse. Thus the intended experiment compares different representations under an explicit exception, not every wire with its parsed object. The imported checker, case data and runtime results were not obtained in this reading, so these are authored test obligations rather than observed successes or kernel certification of Python. [AFTER1134-G20-139](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/1608e28ca2759d68b734c13f0bc830a3da20c42d0ea2ad57b78adf24c6d419a3/replay_p03_runtime.py#L24-L49)

A separate independent successor audit reports completion of that finite native comparison: all 188 archived cases agreed with exact returned term/type or refusal, comprising 54 accepted and 134 refused cases. The 147 duplicate-free cases additionally agreed with native reference checking; the 41 duplicate-bearing cases were tested through strict raw JSON with duplicate fields retained. The same report records a fresh source rebuild of 24 local P03 modules and type/axiom readback for 30 designated targets. Its grammar theorem allows arbitrary field order and preserves the entire Option outcome, while constructor erasure remains only acceptance-directed and the 512-unit exporter keeps its separate refusal gate. These are attributed historical audit outcomes rather than executions of the supplied driver in this consolidation. They do not verify arbitrary UTF-8/JSON parsing, CPython heaps or races, foreign objects, host failures or the complete textual exporter. [AFTER3384-SECOND25-030](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/06b514e04dc36b0d6796f8baf11c8e017e938569ae76fba11142d0a58d98b755/REPORT.md#L13-L33) [AFTER3384-SECOND25-030](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/06b514e04dc36b0d6796f8baf11c8e017e938569ae76fba11142d0a58d98b755/REPORT.md#L78-L108)

The bounded correspondence probe uses simultaneous substitution as a distinct oracle for the reference checker's cutoff traversal, and application spines as an oracle for its recursive head-context reduction. Under a universal type binder the substitution fixes index 0 and shifts every substituted free image by one. Its explicit witness instantiates the body ∀.var1 with var0 and returns ∀.var1, not the captured ∀.var0. For I, K and S it contracts the head only when enough arguments are present, then reapplies the remaining spine. The requested comparison covers types of at most five AST nodes with initial variable indices 0,1,2, shift amounts and cutoffs 0 through 3, and application terms of at most seven AST nodes over I,K,S,zero,one. These independent finite representations expose binder and head-reduction mistakes without proving universal Python refinement or kernel correspondence. The imported reference, generated corpus and PASS_FINITE_ONLY output were not executed or received as successful results. [AFTER1884-Q25-081](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6edd51a78bb1309ac14303c58c30937d9ac49374766cd50388bd855cc1e71132/probe_finite_correspondence.py#L11-L87)

The separate owned-value adapter provides a narrower capture mechanism. It copies exact builtin containers into private dictionaries and tuples, rejects cycles, expands shared occurrences separately, and retains only bounded immutable builtin leaves. A successful encoding is explicitly passed through the existing strict decoder again; no decoder guard is relaxed by the wrapper. This owns the resulting transport value, but does not establish a single-instant snapshot of a concurrently changing caller tree: the source permits a bounded mixed-time read transcript or refusal and leaves atomicity to caller cooperation. Its export entry also narrows the input to one through sixteen exact sequence pairs with immutable string/bytes leaves, rather than proving equivalence to an arbitrary iterator interface. The imported boundary checker and exporter remain separate dependencies, host resource failures are not logical refutations, and generated module text is not kernel proof. [AFTER1384-R10-015, lines 1–107]

The separately retained pre-count-capture export variant leaves a specific concurrency gap even within that narrower input domain. It first checks that examples is an exact list or tuple with length between one and sixteen, then obtains count by calling len(examples) again. If a caller grows an exact list between these reads, the second count can exceed sixteen; the loop then attempts that many rows. If it shrinks the list to empty in that interval, the loop can instead produce no rows. The later IndexError handler covers a failed indexed read, not this disagreement between two successful length reads. This hand interleaving concerns the adapter's own admission and capture sequence; the unread downstream exporter might still refuse the captured rows, so no oversized successful export is inferred. It is distinct from the already stated lack of a single-instant snapshot of row contents, and it supplies neither a runtime result nor a replacement implementation. [AFTER2634-EIGHTH25-183](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e01fd0f334f2eba45523f053d44d884d27138436d5c3f07f9fb7f712accc2fd0/safe_frontend_before_count_capture.py#L82-L105)

The distinct bounded-transport body specifies the textual guard left separate above. Its tree walk permits exact builtin containers and leaves, rejects active-path cycles and unpaired surrogates, limits native depth to 100 and visited nodes to 20,000, and permits integers of at most 256 bits. Its JSON loader additionally requires strict UTF-8 bytes of at most 524,288 bytes, rejects duplicate keys and nonintegral numeric forms, and counts container nesting before parsing. Native depth counts a root at zero, whereas JSON counts the root container as one. Accordingly the exporter separately rejects a container at native depth 100, while a scalar leaf at that depth remains admissible. It streams ASCII JSON chunks and checks the accumulating output byte count instead of first allocating the complete oversized serialization. These are distinct input, structural and output guards; they do not prove a total host-memory bound or a single-instant snapshot of caller-owned mutable input. The optional Fraction branch belongs to the tree checker and is not enabled by the JSON entry points. Resource refusal remains operational refusal, not logical falsity, and no checker or transport execution is claimed. [AFTER2134-S25-026](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/86794c3b03f26421dd007e0d317930fd57fd27dc042342b56815c8ec561eb7c4/boundaries.py#L1-L100)

The earlier canonical bounded-transport body has a narrower roundtrip contract than the later variant just described. Its native tree walk starts at depth zero and permits a container at depth 100, while its JSON scanner counts the root container as depth one and refuses nesting above 100. Its streaming exporter calls the native tree guard but adds no separate deepest-container check. Consequently a nested-list chain whose deepest empty list is at native depth 100 meets that depth condition yet serializes with 101 container levels, which its loader refuses. This is a direct comparison of the displayed guards, not an executed test or a defect in the distinct later variant. The separate allocation test requests refusal of one oversized payload and a peak below four byte budgets; it supplies neither an observed result nor a universal allocation bound. [0](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5/source/boundaries.py#L6-L88) [2](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5/source/tests/test_final_boundaries.py#L7-L19)

The separate refinement-contract suite makes the input/output byte distinction concrete. Its fixture is a list of thirty strings, each containing 4096 copies of é. Compact JSON with literal UTF-8 characters occupies 245,851 bytes; compact all-ASCII JSON using a six-byte \u00e9 escape for each character occupies 737,371 bytes. Thus with a 524,288-byte cap at both interfaces, the first representation fits and the second does not, although they represent the same JSON value. The suite explicitly requests successful decoding followed by output-budget refusal from its unread boundary implementation. This is an authored regression expectation, not a received pass or identification of that import with another retained variant. Its tuple-to-list and key-order example likewise treats canonicalization as a value quotient, not preservation of original object type or wire bytes. The arithmetic explains why input acceptance cannot alone promise re-encoding within a differently expressed output budget; it supplies no total host-allocation bound or semantic rejection. [AFTER2384-TENTH25-231](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c31c30728e19f0e4bc83977711513add57ef2530ab242e8aa7453e11a20e4d25/test_refinement_contracts.py#L31-L54)

The observation-signature patch makes a smaller ownership boundary explicit. It first requires an exact builtin list or tuple, captures tuple(values[:4097]) before validation and before waiting for the registry lock, and then permits only one through 4096 exact nonnegative integers. The extra captured position is an oversize sentinel, so the copy is bounded even when the caller supplies a much longer list; booleans do not pass the exact-int test. Subsequent validation therefore sees the captured tuple rather than the caller's mutable list. This local change does not establish a single-instant snapshot across concurrent caller mutations, prove the undisplayed storage and dispatch path, or qualify the imported bound_tree guard. The patch was read as text and remains unapplied. [AFTER1884-Q25-084](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6f74c4489e45da213f6831c9e9e559494aeeedbd39db2debee1536a654cf6bc2/operational.py.patch#L3-L17)

[F109-N041]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/d060856a54e1fc122a4080d8a203701584e0205ab1a6b2f568cf91c8b7cad932.lean
[F109-N042]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/a2c025d675ceebf357dd25ba976ce4bf7bbf3e21a9203c78ae97c650a81adb22.lean
[F109-N043]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/8698fa61b4f65fbab39b91911fb65a6cba7d5d0e0d0028822446a9e4b4bc3270.lean
[F109-N044]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/ca82dd9791b6746d5d350d69226aa1638d81e32e042e4e5b0c94875944ea91d6.lean
[F109-N045]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/7ff3a0ff99449d52ba123f2543ec93f0b71219cf0ba81ad0c14e29ab588a4e21.lean
[F109-N046]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/342771fe9e1de1059429dda64888287c42d3b076ceebe8e21d92f2516dced827.lean
[F109-N047]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/66b33036ade34e22271d395cff12ea4d235c063075e701d0b45578d59ab387d7.lean
[F109-N048]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/3e72827eaa86ff17fa39e050529802b16091e8562414e56f5610f6a3982ea629.lean
[F109-N049]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/59c39ea0d7ff8e837dcb51ce24edd147e7cf0e12a6326f79111b82b210ade605.lean
[F109-N050]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/053e43f23ec8949886f08817443b830fc0b6f3b9546b0199cb185e945ae6f898.lean
[F109-N051]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/afb708e5195fcbbc43d09402e82830982a8b0cb19c4301f6c1c2c80e972706f9.lean
[F109-N052]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/7194891944b852fe2b301b03f895e8ed47ab3dc8336a94c2a44fb6cebb30ac99.lean
[F109-N053]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/0469fa6f9f32452bba861eddba88c389f0f9eae4ef529468926ac959c67cc299.lean
[F109-N054]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/0832f94fb866da91dea03247af1a1cbdf4810b1cfad1d0f2a494ae2d29274e8e.lean
[F109-N055]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/22d81a3948be52b14749eb6c200e6e4fcb971bc44bb87240e4760158d8148e27.lean
[F109-N056]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/be028b2ca3d26319e8a76aaa4687c67982cebf5afe6c31cba2f4755d3e36fa38.lean
[F109-N057]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/eaff0792a6eab2665c3e34ccc860c3e2d74e23ae49168934680a56bb964dba7c.lean
[F109-N058]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/dcd10c48454ef1e84c9ed136d040d9cee4a5d746ff2081e9f73e3c02020ae877.lean
[F109-N059]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/d0c1117bdce0d2990b89534cd88ad64d802c3faee533f22816a04314551bac91.lean
[F109-N060]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/752290febc488db6a8d84b9acc4f57fa17b7aad2f8e955c7b852c36451a8aff0.lean
[F109-N061]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/6b293ac5119cc072754413a7e9b084db0a3b2bcbd65a724b8646cf5666f23429.lean
[F109-N062]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/579aaaf659975a05aecb874b67f555bd64d642c390477663dbe92dd909ac30d8.lean

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored Reference Definitions -->
[bridge-definitions]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/37a270542756fe1f93e7cd07b12a777cd5977c17b97f656edbd358625c4d6333/IntensionalIdentityBridge.lean
[bridge-source]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/02f2ba85547a0798288ec5d307f06fa5b239b8cb9e0faa4b7c7a6ba303097bbe/HYPOTHETICAL_ATOM_APPLICATION_BRIDGE_v2.md
[discarded-loop-source]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/13c3b0ba7aa7e57fd13bf1d61d28ef842755d5f5103ef9598d18cc885f4e2ca2/NormalisationAndNumerals.lean
[extensional-identity-consequences]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/4cd35d7e986496a7306ee239d9b4f3a24666a7e3979f46d46700ca49a175fc51/ExtensionalRepairTheorems.lean
[extensional-identity-witness]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0a4a840f4256c0586c6d3443009889887720d82a2afa1f93150c8eea058e9b29/ExtensionalRepairWitness.lean
[finite-grammar]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/f75306d1a29cd76385058ca1a819910b1f635a63369d807d484ab6db981a0042/FiniteBridge.lean
[intensional-source]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5d58087eab7e247235ec159abc17f6dc6d5779dc7722518f06d5040b25414e3a/Intensional_Identity_Separation_and_Closed_Identity_Conversion.md
[intensional-theorems]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/48c216af205451ec75f6d761f0dbee97a0ba279dfaa386cfd125676b96d6975c/IntensionalIdentityTheorems.lean
[normalization-boundary]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/dc41ea4ff297e4cd29501b1d1160195c2a1a4be2e91cbdd6f811bca1124152bc/PolymorphicNormalizationBoundary.lean
[opaque-source]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b99fb16058f99ce5db66dd7a02e7515ede5157a002a6e76fc29d0f1bd8d65236/OPAQUE_ATOM_COMPLETENESS_PROOF_v3.md
[original-polynomials]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/57bef4972e782bb85bc9f267bd899afdd09f65ebad610b107348db42b2b3b8b8/P01Polynomials.lean
[original-predicates]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/8a8986200e9f4a6713238b77a1f23605201ee61552e55e72a2165eef05bab1d3/AllPredicates.lean
[original-soundness]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/e5eabefb6f4d09efe592a53c2b9425707632d09f53241f7b4d0a5c30637bf4a7/AllSoundness.lean
[original-syntax]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/633c8de0c13b7fd2972710836ed6ab6bd85f7b86145e7c33a32fc38a7e6ddc46/AllSyntax.lean
[original-term-lemmas]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6158c711c97f461c0661fdd126a4458be3fabc853ca8bb4d059087e48406ce2e/AllTermLemmas.lean
[R18-G060]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/2c67e22d0b19126c63fc9f1e476dd38d06174bd9208d816680165a64b437ea23/REVIEW.md
[residual-source]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/7ff286710275b8873e2847ef21b9a30e70c20f465b6bb680569b8f107b484f3e/RESIDUAL_IDENTITY_COMPLETENESS_FEASIBILITY_v1.md
[syntax]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/dc4415c2e367c957589f1162243804cce1955f28894355a0d73a4a0b7ef66d9f/ExtensionalRepairSyntax.lean

<!-- Restored PR #40 owner-work reference definitions -->
[F250-165]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/327cf7b9d6679924b7047a76dbefe1fd632bae72cc3524539a2feedca491b367/AllMixedAlgebra.lean
[F250-173]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/352395bd515bdc85e3c4112ca9c9b0f541d6f336bb3ad716bef1ee5198762d09/AllSemanticSubstitution.lean
[Q250A-006]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/02f2ba85547a0798288ec5d307f06fa5b239b8cb9e0faa4b7c7a6ba303097bbe/HYPOTHETICAL_ATOM_APPLICATION_BRIDGE_v2.md
[Q250A-008]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/7ff286710275b8873e2847ef21b9a30e70c20f465b6bb680569b8f107b484f3e/RESIDUAL_IDENTITY_COMPLETENESS_FEASIBILITY_v1.md
[Q250A-010]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/2c16dbf40f6a945785b51ddc230a0e1f78004fe716a0412492b4345be8c95734/Finite_Certificates_and_Inhabitation_Limits_for_P01AC_and_HasPlus_v1.md
[Q250A-011]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5d58087eab7e247235ec159abc17f6dc6d5779dc7722518f06d5040b25414e3a/Intensional_Identity_Separation_and_Closed_Identity_Conversion.md
[Q250A-015]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/cf337cad057a4c2cb93f2c0145f8132368867257c2b0bf7ee32f7be70d29d11c.lean
[Q250A-016]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/0e3adde9d907e2c0a28afb5087feb42986e2e1fd880682edd70d4b4214790be2.lean
[Q250A-017]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/f75306d1a29cd76385058ca1a819910b1f635a63369d807d484ab6db981a0042.lean
[Q250A-018]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/7cf85525305944e343b50f63e9b593a0fdcab3c89303f2f32cdb37d92c70b1ee.lean
[Q250A-019]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/13c3b0ba7aa7e57fd13bf1d61d28ef842755d5f5103ef9598d18cc885f4e2ca2.lean
[Q250A-020]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/9b1a18c1f189774d22858ba56bb77aecd5fc7506a08195c94fbb1873158a0e7e.lean
[Q250A-021]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/d2cd1460fd8f15eabdcf0bc7044af5b01e82f7ea05242157f2503eaf5585b41e.lean
[Q250A-022]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/5e457f06ecc1622fd53b1917f383c48ce019887910ce0fcb64d99c7e5a2b35f6.lean
[Q250A-023]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/682ad4ce3fda2b69601f267e6c7cfd729d8004fbfdd95c60f12d24fb59bc303e.lean
[Q250A-024]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/e3342d36b3012206cdcf39115d13f14246236f24a122cbd466d6b11bda15d28c.lean
[Q250A-025]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/b29f2917d48adf8462cc272ecffb12e50cb3217b4de360c71f9f13fe75bbeb2a.lean
[Q250A-026]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/6f1afe90be0a46d00763808013733f068a65b4f0fd34d215fb101f0db313856c.lean
[Q250A-027]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/d69233c44f1406044f649204626c4f58155bcb2dc81ac319cf451c473ab13498.lean
[Q250A-028]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/82cd316ba5a0c4efbfb7bbc8ce5e69659e33cb7227d1d4effbaddb3d2f1d66aa.lean
[Q250A-029]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/f2017f4ff67c81eb2d1cb6d4ed3b7efea3e686567409e9d07531a61f6b6d5e59.lean
[Q250A-030]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/e7c7bd5d62f361f4f8a283e1fe442341e87f0200f0494cb2553af4da3a0ff737.lean
[Q250A-031]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/74eec27e534d5b3fe69b0543d343043483288011d7edc85a424cc8458e91a610.lean
[Q250A-032]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/7372d4bd7f7c70fb1b4178743ba84c3ba2f072be88c5a0b04a67a53ccf947c82.lean
[Q250A-033]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/1a969ade6fc6daf226cde5a9f077bb7f16ef5a396a090728c8468356df555e21.lean
[Q250A-034]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/f49f5693dd928e74bb375a3a52a4e8cd0e9792ba0f90b9d543928ab0cf84510f.lean
[Q250A-035]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/df83be41f01616777a5e53aba4e890161c155ad21d6c8b594d0c6cf7806fdf88.lean
[Q250A-036]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/ee15654ad70d9c0e9a77d699a0ff53122d1dcde65f610e26555edc589f97c87e.lean
[Q250A-037]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/57bef4972e782bb85bc9f267bd899afdd09f65ebad610b107348db42b2b3b8b8.lean
[Q250A-038]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/a53b9b16b5013701ab18692035d140db6d34fd3076dd595837dd8808553274f9.lean
[Q250A-039]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/017d12cb7f47f1767310f550277043536a6606e520bdd2f406eabcd91480dd86.lean
[Q250A-040]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/9d06b1180a90048ebe6249e461ed6551fdbf94971a8ba1232b6ffb86e5d45f1a.lean
[Q250A-041]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/538b51e6c199bc43ef2f32d4ffdc16f52043e277b8ea50b1da93a73aa9b38b4d.lean
[Q250A-042]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/222b99bb10321cfe4fbd55ea252631fb0824fa43d966995bb7873a3c8b11b188.lean
[R250-093]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/1db37f08cdb7a7d8e31fef95b48e4c6720c29f1550ca0549d8e7905bc9aff5e4/CORPUS_AND_TRANSFER_SCOPE.md "Retained public DERIVED assessment projection; Git 2288057541be6de7c9c876cb62fea97ab1ed55cc; SHA-256 1db37f08cdb7a7d8e31fef95b48e4c6720c29f1550ca0549d8e7905bc9aff5e4"
