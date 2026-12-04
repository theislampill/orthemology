# Reporting Clocks, Root Queries, and Open Scope

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · ← Previous: [Certificate Selection & Persistent Repair](persistent-repair-under-unknown-standards.md)

*Part 4 of Information Retained by Inquiry: literal repair with disturbances, sparse priors, authenticated root thresholds, copying controls, and open scope.*

---

### 9.8 Literal repair with a fixed disturbance: counts, priors and reporting clocks

The shrinking target in §9.7 can force an output to identify its hidden standard exactly. A fixed positive disturbance gives a different statistical problem: an interval of estimates can repair a given interior standard. One empirical policy then makes only finitely many mistakes at each fixed model, while its expected count necessarily becomes unbounded near the endpoints. Averaging over an unknown but fixed standard introduces a further distinction. Under a Beta prior, the endpoint powers decide whether a finite expected lifetime count is possible; changing the declared reporting clock changes that threshold. The same rate argument extends to a precisely specified class of nonconjugate priors. These conclusions concern the literal repair event, not the magnitude of the excess loss. [48–54]

#### The experiment and the accepted intervals

Fix $`0<\varepsilon\leq1/4`$. Draw or fix one $`\alpha\in[0,1]`$ and retain it throughout the experiment. Conditional on α, receipts are independent Bernoulli(α) bits. At index n, including n=0, a common measurable policy issues a report after exactly n receipts. Its report is a function $`Q_n(R,w)`$ of the acquired word w and a private seed R with one law independent of both the parameter and the randomness generating the receipts. In a prior experiment the full law is $`\rho(dR)\mu(d\alpha)P_\alpha(dy)`$. Marginal independence of R from α alone would not establish the conditional arguments below. Reports neither alter the passive receipts nor receive an additional correctness label. There is no abstention or extra uncounted acquisition.

The two all-truth excesses are

```math
D_0(\alpha,\varepsilon,q)=q^2-\frac14-\alpha\varepsilon(1+\varepsilon),
\qquad
D_1(\alpha,\varepsilon,q)=(1-q)^2-\frac14+\alpha\varepsilon(1-\varepsilon).
```

A weak repair is coherent and has both excesses nonpositive; equality is accepted. A strict repair has both negative. Write f(α,q) for the weak-failure indicator, counting an incoherent output as a failure if the interface permits it, and put

```math
C_\alpha=\mathbb E_\alpha\sum_{n\geq0} f(\alpha,Q_n(R,Y_1\cdots Y_n)).
```

This is an extended nonnegative expected **number** of incorrect reports. It is neither accumulated excess magnitude nor an expected last-error time. [48–49]

At α=0 the unique weak repair is $`q_0=1/2`$; at α=1 it is $`q_1=1/2+\varepsilon`$. Both facts follow by intersecting the two square inequalities with coherence. Strict endpoint repair is impossible. At an interior α, the report $`q_\alpha=1/2+\varepsilon\alpha`$ has both excesses equal to $`-\varepsilon^2\alpha(1-\alpha)<0`$. The endpoint reports instead obey

```math
D_1(\alpha,\varepsilon,q_0)=\alpha\varepsilon(1-\varepsilon)>0
\quad(\alpha>0),
\qquad
D_0(\alpha,\varepsilon,q_1)=(1-\alpha)\varepsilon(1+\varepsilon)>0
\quad(\alpha<1).
```

Any report accepted for at least one parameter lies in $`[1/2,1/2+\varepsilon]`$. For q in that interval, acceptance is exactly α in $`[\ell(q),u(q)]`$, where

```math
\ell(q)=\frac{q^2-1/4}{\varepsilon(1+\varepsilon)},
\qquad
u(q)=\frac{1/4-(1-q)^2}{\varepsilon(1-\varepsilon)}.
```

Direct substitution gives $`0\leq\ell\leq u\leq1`$; clipping is unnecessary for these nonempty intervals. Writing $`q=1/2+x`$ shows

```math
u\leq R_0\ell,\qquad R_0=\frac{1+\varepsilon}{1-\varepsilon}>1.
```

For the reflected parameter $`\beta=1-\alpha`$, write $`q=1/2+\varepsilon-z`$. The accepted β interval has endpoints

```math
\ell_1=\frac{z(1-2\varepsilon+z)}{\varepsilon(1-\varepsilon)},
\quad
u_1=\frac{z(1+2\varepsilon-z)}{\varepsilon(1+\varepsilon)},
\quad
u_1\leq R_1\ell_1,
\quad
R_1=\frac{(1+2\varepsilon)(1-\varepsilon)}{(1-2\varepsilon)(1+\varepsilon)}>1.
```

Thus one accepted report covers only a bounded multiplicative interval at either endpoint. An endpoint report accepts only that endpoint. These are prior-free geometric facts. At ε=0 the constant report 1/2 repairs every parameter, so the positive-disturbance hypothesis cannot be dropped. [50–51,54]

The retained RepairEndpointCells source needs a narrower qualification. Its positive-weight declaration bounds every successful report by q≤1/2+αε, but the displayed excess formulas admit α=1/2, ε=1/4 and q=63/100: the two excesses are −187/20000 and −387/20000, while q>5/8. Thus the claimed upper bound excludes a coherent strict repair. The source also states the two unique endpoint reports and a below-one punctured bound, 1/2+ε−2ε(1−α)≤q<1/2+ε; those are separate declarations and are not refuted by this counterexample. The discrepancy is relative to the ordinary excess definitions above, not newly observed compiler rejection or verification of the uninspected imported definitions. [NEXT-E6-164](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3af48cac4f14a169c3f984e55266821ac5de04f82ff0897db1adae9e26916dcf/RepairEndpointCells.lean)

#### Pointwise finite expectation and an unavoidable endpoint cost

Take $`q_0=1/2`$ and, after n≥1 receipts, use $`q_n=1/2+\varepsilon h_n`$, where hₙ is their empirical mean. Put $`v=\alpha(1-\alpha)`$. For an interior parameter, deviation $`|h_n-\alpha|\leq v\varepsilon/4`$ gives a coherent strict repair. Indeed, writing $`m=v\varepsilon^2`$ and $`d=\varepsilon(h_n-\alpha)`$, the two excesses are

```math
-m+(1+2\alpha\varepsilon)d+d^2,
\qquad
-m-(1-2\alpha\varepsilon)d+d^2.
```

Here $`|d|\leq m/4`$, $`d^2\leq|d|`$ and both linear coefficients have absolute value at most 2, so each excess is at most $`-m/4`$.

For centered independent Bernoulli variables, expansion of the fourth moment leaves only fourfold and paired indices. It gives

```math
\mathbb E(h_n-\alpha)^4
=\frac{nv(1-3v)+3n(n-1)v^2}{n^4}
\leq\frac{v}{n^3}+\frac{3v^2}{n^2}.
```

Markov's inequality and the repair radius bound the post-acquisition failure probability by

```math
\min\left(1,\frac{A}{n^3}+\frac{B}{n^2}\right),
\qquad A=\frac{256}{v^3\varepsilon^4},\quad B=\frac{768}{v^2\varepsilon^4}.
```

Let $`K=1/(v\varepsilon^2)\geq64`$ and $`N=\lceil28K\rceil`$. Bounding the first N terms by one and the decreasing tails by integrals gives

```math
\sum_{n\geq1}\Pr_\alpha(\text{failure at }n)
\leq N+\frac{A}{2N^2}+\frac{B}{N}
\leq\left(28+\frac1{64}+\frac1{98}+\frac{192}{7}\right)K<56K.
```

The initial report contributes at most one. Consequently

```math
C_\alpha\leq1+\frac{56}{\alpha(1-\alpha)\varepsilon^2}
\qquad(0<\alpha<1).
```

Tonelli justifies summing these probabilities without independence of the errors across reporting times. Finite expectation implies almost-sure eventual weak repair, and the same radius argument gives eventual strict repair in the interior. For this clock the exact endpoint weak costs are $`(C_0,C_1)=(0,1)`$. The displayed interior bound is uniform on every compact interval $`[\eta,1-\eta]`$ with η>0. This is the retained empirical learner and sharper ordinary bound, not a new learner inferred from a simulation. [48–49]

The retained EmpiricalExpectedCost source separates its per-opportunity radius estimate from an unresolved cost observable. With r=a(1−a)e/4 it declares failure probability at most 4/((n+1)^2 r^4), then bounds a telescoping spending sequence by 8/r^4. Its final expected-failure statement, however, uses an indicator with value n+1, while its integration argument explicitly uses value one. Summability of the stated n^−2 probability bound supports a unit count; multiplying that bound by n+1 gives a harmonic majorant and does not establish the written weighted claim. This discrepancy does not replace the ordinary unit-count argument above with a weighted-cost theorem. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 2](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1b9c42e5fdb4d705d024e7ad5d0140f7a4650a448a2d61f71835d76282b42be7/EmpiricalExpectedCost.lean)

Two further source variants do not replace this ordinary bound. EmpiricalFourthMoment deletes the paired-index term 3n(n−1)v² from its stated fourth moment, although its own fourth-step recurrence retains the term 6v times the second moment. At n=2 and a=1/2, the actual centered fourth moment is 1/2, not the stated 1/8. The distinct EmpiricalExpectedCost variant uses r=4a(1−a)e, sixteen times the sufficient radius above. At a=1/2, e=1/4 and empirical mean 3/4, its radius premise holds with equality, but its report q=11/16 has first excess 17/256>0 and so is not a weak repair. This version counts failures with unit indicators, rather than the weighted observable in the preceding variant, but its radius implication leaves its displayed derivation unsupported; the named imported fourth-moment bound is also unverified here. These exact arithmetic controls concern the written formulas relative to the ordinary Bernoulli evaluator; they are not observed compiler outcomes. [SUB-M6-241](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/7c49e9f366dffa68113ff21cdddb76e5279f1fec67e07e764e3e0fa506e20acd/EmpiricalFourthMoment.lean#L53-L94) [SUB-M6-196](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/72b2dd249fcebaa586eb697c18f12094c9fbd300cadc8d48e9abaf41be81b1ca/EmpiricalExpectedCost.lean#L11-L29) [SUB-M6-196](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/72b2dd249fcebaa586eb697c18f12094c9fbd300cadc8d48e9abaf41be81b1ca/EmpiricalExpectedCost.lean#L55-L125)

At either endpoint, the actual receipt law is almost surely constant, so every empirical report after at least one receipt is the unique weakly correct endpoint report and contributes zero expected failures. The endpoint-one cost1 above comes entirely from the pre-receipt initial report q0=1/2; a clock beginning after the first receipt has endpoint costs(0,0). [N250-143]

A distinct EmpiricalEndpointLaw variant sets endpointWeight(false)=endpointWeight(true)=1/2, then claims that the resulting one-step law is Dirac false and Dirac true respectively. Those two Dirac measures differ, so the single unchanged law cannot satisfy both identities. Its later all-coordinate constancy, all-time weak repair and zero expected failure declarations depend on that endpoint claim. They therefore do not supply the endpoint bridge just used, and the correct distinction between the pre-receipt and post-receipt clocks remains unchanged. This is a source-local inconsistency, not a newly observed compiler result. [SUB-M6-004](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/4d48cdd6097cf61d55d37e9b3b4c8a6723654a07ec2d55912074636b3c4d12b4/EmpiricalEndpointLaw.lean#L9-L77)

Another EmpiricalEndpointLaw body retains endpointWeight(false)=0 and endpointWeight(true)=1 and states the correct one-step Dirac law, but its all-coordinate conclusion says that the sample equals the opposite bit !b. In the same proof the coordinate marginal is Dirac b and the almost-everywhere statement passed back through the map is equality to b. The subsequent constant-prefix rewrite also needs equality to b. A Boolean bit is never its own negation, so this changed conclusion cannot be identified with that proof or used as the displayed endpoint repair bridge. The all-time weak-repair and zero unit-failure-count declarations remain dependency-relative claims following the mismatch, not newly verified consequences; the ordinary pre-receipt/post-receipt distinction is unchanged. [T33-074](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f1453a7f95dce7e7ca4c3fd7ef636fcfd2c0238e0387a651583b5108c7312103/EmpiricalEndpointLaw.lean#L9-L40) [T33-074](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f1453a7f95dce7e7ca4c3fd7ef636fcfd2c0238e0387a651583b5108c7312103/EmpiricalEndpointLaw.lean#L44-L77)

The empirical lower-cost source retains a different positivity gap. Its constant-prefix failure helper assumes 0≤ε but immediately derives 0<ε and applies punctured-cell bounds. At ε=0 the two empirical endpoint reports coincide at1/2, so that strict-disturbance argument cannot follow from the stated premise. Its later theorems do retain 0<ε≤1/4 and an interior Bernoulli parameter a: the intended disjoint all-zero/all-one prefix argument gives failure probability at least (1−a)^(n+1)+a^(n+1), and summing unit indicators gives expected cost at least (1−a)/a+a/(1−a). Those later declarations nevertheless depend on the weakened helper as written. Restoring its strict premise is a separate source repair; the source does not establish the zero-disturbance case, a uniform endpoint bound or a newly executed proof. [A750-S50-082](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bda25e2e65cc95f0946ae5a3658f8fae53a5122b576d7bf9e8f47d665b15e087/EmpiricalRepairCost.lean#L28-L57) [A750-S50-082](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/bda25e2e65cc95f0946ae5a3658f8fae53a5122b576d7bf9e8f47d665b15e087/EmpiricalRepairCost.lean#L59-L106)

The ContinuumAuditRestoration variant uses the count from n+1 receipts divided by n+2, rather than their empirical mean. Its bound proof uses denominator n+1 and its strong-law proof tries to identify the two fractions directly. The limiting conclusion is nevertheless repairable: the written fraction is the ordinary mean multiplied by (n+1)/(n+2), a factor tending to one. This preserves the possibility of eventual strict repair at each interior parameter but does not supply the missing proof or transfer the ordinary learner’s exact endpoint costs. In particular, at parameter one the finite fraction remains below one, so its post-receipt report is not the unique correct endpoint report when the disturbance is positive. No finite expected-cost theorem or compiler outcome is established by this source inspection. [AF750-Q4-195](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d1829c1732d39fcf2b3c411fe2d53dbcc2c3969d78072b1daa2ea890321dca10/ContinuumAuditRestoration.lean#L12-L48) [AF750-Q4-195](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d1829c1732d39fcf2b3c411fe2d53dbcc2c3969d78072b1daa2ea890321dca10/ContinuumAuditRestoration.lean#L58-L120)


The divergence of the bound near an endpoint is not merely an artifact of that learner. Suppose first that an arbitrary common policy eventually repairs α=0 almost surely. On the counterfactual all-zero history let

```math
E_N=\{r:Q_n(r,0^n)=q_0\text{ for every }n\geq N\}.
```

Endpoint uniqueness implies $`\rho(E_N)\uparrow1`$. These are measurable seed events, not observable stopping events. For each n≥N, the report on E_N fails at every α>0 whenever the acquired prefix is all zeros. Independence gives

```math
C_\alpha\geq\rho(E_N)\sum_{n\geq N}(1-\alpha)^n
=\rho(E_N)\frac{(1-\alpha)^N}{\alpha}.
```

Taking α down to zero with N fixed, then increasing N, proves

```math
\liminf_{\alpha\downarrow0}\alpha C_\alpha\geq1.
```

The corresponding endpoint-one correctness premise gives $`\liminf_{\alpha\uparrow1}(1-\alpha)C_\alpha\geq1`$. No finite expected settling time at an endpoint is assumed.

A related finite-parameter inequality requires only a finite endpoint cost. Put $`p_n=\rho(Q_n(R,0^n)=q_0)`$. Endpoint uniqueness gives $`C_0=\sum_n(1-p_n)`$, while causality gives $`C_\alpha\geq\sum_n(1-\alpha)^np_n`$. If C₀ is finite, the subtracted series is finite and

```math
C_\alpha\geq\frac1\alpha-C_0,
\qquad C_\alpha+C_0\geq\frac1\alpha.
```

If C₀ is infinite the latter extended sum inequality already holds; no infinity-minus-infinity subtraction is used. Reflection gives $`C_\alpha+C_1\geq1/(1-\alpha)`$.

For an arbitrary fixed policy, α↦Cα is lower semicontinuous. For a fixed report, failure is a strict positive violation of a continuous polynomial, or parameter-independent incoherence. Its indicator is therefore lower semicontinuous. For each finite word w, the weight $`\alpha^{\#1(w)}(1-\alpha)^{\#0(w)}`$ is continuous and nonnegative, so its product with that indicator remains lower semicontinuous, including at zero word mass. Fatou on the common seed space, finite word/horizon sums and then the supremum over finite horizons yield

```math
C_a\leq\liminf_{\alpha\to a}C_\alpha.
```

If C₀ is infinite, this inequality forces interior costs to diverge near zero. If C₀ is finite, the paired trade-off does. The symmetric argument applies at one. **Every common always-issued policy therefore has unscaled expected cost tending to infinity at both endpoints**, even without endpoint correctness. This excludes a uniform finite bound on any parameter family accumulating at an excluded endpoint: its policy table still defines the hypothetical endpoint experiment. The scaled constants above retain their endpoint-correctness premises. [48–49]

#### Two minimax pairs and the exact initial report

The initial report is part of the experiment, so two commonly conflated examples must be kept separate.

| Models | Policy | Expected lifetime failures |
|---|---|---|
| $`\{0,1/2\}`$ | Initially report $`1/2+\varepsilon/2`$; thereafter use that report after at least one receipt equal to 1 has been observed and use $`q_0`$ otherwise | $`(1,1)`$ |
| $`\{0,1/2\}`$ | The same post-acquisition rule, initially reporting $`q_0`$ | $`(0,2)`$ |
| $`\{0,1\}`$ | Initially randomize fairly between $`q_0,q_1`$; use the exact endpoint report after the first receipt | $`(1/2,1/2)`$ |

For the first pair, $`C_0+C_{1/2}\geq2`$ gives minimax cost at least 1 even for arbitrary independent-seed real-report policies. The first policy attains it: the zero source has just the initial error; the half source has an error at n≥1 exactly on an all-zero prefix, and $`\sum_{n\geq1}2^{-n}=1`$. Changing only the initial report to q₀ removes the zero-source error but adds a half-source error. For the endpoint pair, no initial report repairs both models, so the two initial failure probabilities sum to at least 1. The fair choice attains randomized minimax 1/2. A deterministic initial report has minimax 1 instead. These are different model pairs and different policies. [48–49]

The recovered endpoint-code review separately reports a 59-byte incremental program and a 105-byte prefix program with stated cache, receipt and rational-readout adapters and ordinary pair $`(0,2)`$. Their statement-transition meter excludes arithmetic, acquisition, codecs, host time and bit complexity. The mathematical initial-report modification above is not a claim that those exact programs implement the minimax variant, nor does their recovered source/execution identity restore the missing formal closure. [57]

The independent endpoint body spells out why equal seen-one outputs do not make the two recorded programs interchangeable. Its recursive statement meter counts syntax tasks; the controls require five tasks for one cache tick and 6m+10 tasks for a prefix call processing m bits, with expression arithmetic, acquisition and codecs outside that meter. The cache controls require L to become 0 after bit one and 2L after bit zero, R to remain fixed, and the output to equal the post-update predicate L+1≤R. Their intended cold frame is L=R=1, not an arbitrary all-zero frame, and their negative controls request different answers after stale-frame reuse or a pre-update read. The prefix controls instead use a separate input arity and sentinel-encoded word, and require a changed all-zero receipt when one extra iteration consumes the sentinel. For fair prefixes, the displayed loss tests count the initial report as well as later reports, giving partial expected failures 2−2^(−H) through H rather than deleting the initial charge. These are requested finite comparisons of an independently written parser/semantics with an imported retained codec, not observed runs or a formal stream/cost proof. The snapshot's literal program indices and the imported codec were not separately admitted here. [A1634-F25-240](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6272270021a66562d36ec78a55cc4a70698b9854f4049f9307fa4917be73d4f8/independent_endpoint.py#L13-L78) [A1634-F25-240](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6272270021a66562d36ec78a55cc4a70698b9854f4049f9307fa4917be73d4f8/independent_endpoint.py#L84-L137)

The recovered-source report supplies an ordinary all-prefix argument beyond those finite control requests. From the initialized cache L=R=1, its displayed assignments keep R=1 and give L=2^m on an all-zero m-receipt prefix and L=0 otherwise. The sentinel-prefix program computes the same seen-one predicate because it processes exactly the receipt bits and its product factors commute. Prepending the false initial action aligns action n with n acquired receipts, so coordinatewise equality yields equal measurable output maps and equal pushforwards under every supplied input law. Every output is all false or a finite false run followed by true forever, hence has countable image and zero nonatomic mass; this does not remove the half-model's expected literal failure count two. The report also records successful bounded runs of both original checkers, but no such execution is performed here. It supersedes the earlier report's executable-source availability gap while leaving the missing FiniteLikelihoodRisk import and historical endpoint formal closures unverified. The cache and indexed-prefix APIs, natural-register restrictions and excluded arithmetic/storage costs remain essential. [AFTER3384-NINTH25-211](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/early_remaining/t4_recovered/REPORT.md#L5-L19) [AFTER3384-NINTH25-211](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/early_remaining/t4_recovered/REPORT.md#L21-L45)

#### A sharp Beta-prior lifetime boundary

Now draw α once from Beta(a,b), with a,b>0. Its density is $`\alpha^{a-1}(1-\alpha)^{b-1}/B(a,b)`$. Conditional receipts are iid, but the mixed process is exchangeable and generally not an iid fair coin. For example, the uniform-prior probability of two zeros is 1/3, not 1/4. Let $`C_{a,b}=\int C_\alpha\,\mathrm{Beta}(a,b)(d\alpha)`$.

**Theorem (finite Beta-averaged budget).** There exists a common always-issued policy with $`C_{a,b}<\infty`$ if and only if a>1 and b>1. If either shape is at most one, every such policy has infinite expected lifetime literal failures. The necessary direction makes no endpoint-correctness assumption. [50–51]

After n≥1 zero receipts the posterior is Beta(a,b+n). If F is its CDF, then for R≥1 and z∈[0,1], substitution gives

```math
F(z/R)=R^{-a}K_n\int_0^z x^{a-1}(1-x/R)^{b+n-1}\,dx
\geq R^{-a}F(z),
```

because b+n−1≥0. The positive normalizing constant Kₙ is finite even for an integrable endpoint singularity. Since $`\ell\geq u/R_0`$, an accepted interval has posterior mass at most $`1-R_0^{-a}`$. Every issued report therefore fails with conditional probability at least $`R_0^{-a}`$ after that prefix. Conditioning on the fixed acquired word leaves the seed independent of α, so the same bound holds after averaging arbitrary private randomization. Reflection gives lower failure probability $`R_1^{-b}`$ after n ones.

The two extreme-prefix events are disjoint for n≥1, with unconditional probabilities

```math
M_0(n)=\frac{B(a,b+n)}{B(a,b)}=\mathbb E(1-\alpha)^n,
\qquad
M_1(n)=\frac{B(a+n,b)}{B(a,b)}=\mathbb E\alpha^n.
```

Thus every policy obeys

```math
p_n\geq R_0^{-a}M_0(n)+R_1^{-b}M_1(n).
```

Tonelli and the geometric series give

```math
C_{a,b}\geq
R_0^{-a}\mathbb E\frac{1-\alpha}{\alpha}
+R_1^{-b}\mathbb E\frac{\alpha}{1-\alpha}.
```

The first Beta integral diverges exactly when a≤1, and the second exactly when b≤1. For a,b>1 the displayed finite lower bound is $`R_0^{-a}b/(a-1)+R_1^{-b}a/(b-1)`$. For a=b=1 and ε=1/4, $`R_0^{-1}=3/5`$ and $`R_1^{-1}=5/9`$, giving the exact lower bound $`(52/45)(H_{N+1}-1)`$ over indices 1 through N. The n=0 extreme events coincide and must not be counted twice; the posterior CDF scaling also need not hold there when a complementary exponent is negative.

For sufficiency, integrate the retained empirical bound using

```math
\mathbb E\frac1{\alpha(1-\alpha)}
=(a+b-1)\left(\frac1{a-1}+\frac1{b-1}\right).
```

It gives

```math
C_{a,b}^{\rm emp}\leq1+
\frac{56}{\varepsilon^2}(a+b-1)
\left(\frac1{a-1}+\frac1{b-1}\right)<\infty.
```

This proves both directions. Nevertheless the empirical learner has finitely many failures almost surely under **every** proper Beta prior, since it does so at every fixed interior α and the prior has no endpoint atoms. Almost-sure finite count and finite prior expectation are different statements. Neither implies a bound on the time of the last error. [50–51]

#### Finite-horizon rates and an exact Bayes existence statement

The same experiment admits matching all-policy lower and empirical upper orders. For every n≥1 there are finite c,C>0 depending on a,b,ε, but not the policy or n, such that

```math
p_n(\pi)\geq c(n^{-a}+n^{-b})\quad\text{for every policy }\pi,
\qquad
p_n({\rm emp})\leq C(n^{-a}+n^{-b}).
```

Here the empirical learner needs neither prior shape. For completeness the concentration and integration arguments are given explicitly. At $`q_h=1/2+\varepsilon h`$, for h∈[0,1], the changes from qα in D₀ and D₁ have absolute values at most $`(3/2)\varepsilon|h-\alpha|`$ and $`\varepsilon|h-\alpha|`$. Hence the radius $`r=v\varepsilon/4`$ suffices. For $`X=Y-\alpha`$, $`\mathbb EX=0`$, $`|X|\leq1`$, and $`\mathbb E|X|^k\leq v`$ for every integer k≥2. Using $`k!\geq2\cdot3^{k-2}`$, for 0≤λ<3,

```math
\mathbb E e^{\lambda X}
\leq1+\frac{v\lambda^2}{2(1-\lambda/3)}
\leq\exp\!\left(\frac{v\lambda^2}{2(1-\lambda/3)}\right).
```

The same bound holds for −X. Independence, exponential Markov inequality and $`\lambda=r/(v+r/3)<3`$ yield

```math
\Pr(|h_n-\alpha|\geq r)
\leq2\exp\!\left(-\frac{nr^2}{2(v+r/3)}\right)
\leq2\exp\!\left(-\frac{nv\varepsilon^2}{33}\right).
```

The last inequality follows from $`r^2/[2(v+r/3)]=v\varepsilon^2/[32(1+\varepsilon/12)]`$ and ε≤1/4. This fixed-index estimate can exceed one at small n without invalidating the bound.

Put $`t=\varepsilon^2/66`$ and $`K(s)=\max(1,2^{1-s})`$. On α≤1/2, v≥α/2 and $`(1-\alpha)^{b-1}\leq K(b)`$; reflect the other half. Extending nonnegative integrals to [0,∞) gives

```math
p_n({\rm emp})\leq\frac{2}{B(a,b)}
\left[\frac{K(b)\Gamma(a)}{(tn)^a}
+\frac{K(a)\Gamma(b)}{(tn)^b}\right].
```

For a lower bound put $`k(s)=\min(1,2^{1-s})`$ and restrict M₀(n) to $`0\leq\alpha\leq1/(n+1)`$. On this interval $`(1-\alpha)^{b-1}\geq k(b)`$ and $`(1-\alpha)^n\geq[n/(n+1)]^n\geq e^{-1}`$. Therefore

```math
M_0(n)\geq\frac{e^{-1}k(b)2^{-a}}{aB(a,b)}n^{-a},
\qquad
M_1(n)\geq\frac{e^{-1}k(a)2^{-b}}{bB(a,b)}n^{-b}.
```

Combining these with the posterior lower bound proves the positive constant c without a gamma-ratio limit or asymptotic exchange. Every lower bound holds even for a horizon-dependent policy, while one horizon-independent empirical policy supplies all the upper bounds. [52]

Writing $`H_N(s)=\sum_{n=1}^N n^{-s}`$ and $`m=\min(a,b)`$, the optimal expected count through N is $`\Theta(H_N(a)+H_N(b))`$: it grows as $`\Theta(N^{1-m})`$ for m<1, $`\Theta(\log(N+1))`$ for m=1, and $`\Theta(1)`$ for m>1. If a,b>1, the optimal expected future count over n>N has order $`N^{1-a}+N^{1-b}`$; otherwise every policy has infinite expected tail after every deterministic cutoff. These are unconditional original-prior expectations, not bounds asserted uniformly over every realized posterior.

The empirical policy is optimal **in order**, not necessarily in leading constant or exact risk. An exact Bayes minimizer nevertheless exists in this passive experiment. After a word of length n with k ones, the posterior is Beta(a+k,b+n−k). Its continuous CDF F makes the success function $`F(u(q))-F(\ell(q))`$ continuous on the compact report interval. Choose its least maximizer, which exists because the nonempty maximizer set is compact. There are only countably many finite histories, so this deterministic selection is measurable. Randomization cannot exceed the maximum, and reports cannot affect later receipts. Conditional expectation and Tonelli therefore show that the same policy minimizes every per-index risk, every finite-horizon sum, every prescribed tail and the extended lifetime count. An infinite lifetime minimum can be vacuous; the finite-horizon conclusion remains substantive. This is an ordinary existence result, not a certified numerical argmax algorithm. Approximate maximization does not automatically preserve exact literal correctness. [52]

The exact-rate control supplies a strict finite-risk witness for the distinction between order optimality and Bayes optimality. At disturbance ε=1/4 under the uniform prior, the accepted-parameter interval for a report q has length maximized at q=5/8, with maximum 2/15. Indeed, writing x=q−1/2, the shortfall from that maximum is 2(x−ε/2)²/[ε(1−ε²)] on the admitted report interval. After one receipt the empirical report is either endpoint, whose accepted interval has zero prior mass, giving unconditional failure probability one. Ignoring that receipt and always reporting 5/8 instead gives unconditional failure 13/15. This does not assert that the constant report is conditionally Bayes optimal after each receipt; it is already a strictly better unconditional competitor. The same control warns against using the two extreme-history lower bounds at observation index zero: there the two histories coincide, and their purported combined lower bound is 3/5+5/9=52/45>1. These conclusions follow from the displayed interval algebra and uniform integration, not the source's unexecuted finite rate sweep or a new all-real rate theorem. [AFTER2634-EIGHTH25-192](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e12ae1c6fe8553690d381e71945633705bba5864cf2dafc4603ca82df956f19c/check_independent_rates.py#L15-L16) [AFTER2634-EIGHTH25-192](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e12ae1c6fe8553690d381e71945633705bba5864cf2dafc4603ca82df956f19c/check_independent_rates.py#L57-L73)

#### A declared deterministic reporting clock

Suppose instead that evaluated report j sees exactly nⱼ receipts, where (nⱼ) is a fixed deterministic nondecreasing sequence of positive integers. Charge every declared evaluation, including repeated nⱼ. Apply the all-n lower and upper bounds separately to each report. Independence between errors is unnecessary. A finite expected total evaluated-report count is possible exactly when

```math
\sum_j(n_j^{-a}+n_j^{-b})<\infty,
\qquad\text{equivalently}\qquad
\sum_j n_j^{-\min(a,b)}<\infty.
```

The empirical learner witnesses sufficiency; the lower bound excludes every common independently randomized policy when the sum diverges. If $`n_j\asymp j^\gamma`$, the condition is $`\gamma m>1`$. For $`n_j\asymp j^\gamma[\log(j+1)]^p`$ it is γm>1, or γm=1 with pm>1; it fails when γm<1 or at equality with pm≤1. Assume the schedule is eventually positive and nondecreasing; finitely many initial terms do not matter. A geometrically increasing receipt count works for every proper Beta prior. For the uniform prior, the schedule $`j[\log(j+1)]^p`$ works exactly when p>1, whereas linear acquisition cannot give a finite budget. [53]

This trades more acquisitions for fewer evaluated reports. It does not remove the costs of intervening reports if a physical interface still requires their evaluation. A data-dependent acquisition time changes the posterior-history events and needs another proof; fixed-index concentration is not a stopping-time theorem. A bounded schedule repeated infinitely often cannot satisfy the criterion.

#### Endpoint-density robustness, with atoms handled separately

The rate conclusion is not confined to Beta conjugacy. Suppose one fixed prior has the decomposition

```math
\mu=p_0\delta_0+p_1\delta_1
+f_0(\alpha)\mathbf1_{(0,\delta)}\,d\alpha
+f_1(\alpha)\mathbf1_{(1-\delta,1)}\,d\alpha+\nu,
```

where 0<δ<1/2, ν is any finite nonnegative measure supported on [δ,1−δ], the total mass is one, and for some a,b>0 and finite positive constants,

```math
m_0\alpha^{a-1}\leq f_0(\alpha)\leq M_0\alpha^{a-1},
\qquad
m_1(1-\alpha)^{b-1}\leq f_1(\alpha)\leq M_1(1-\alpha)^{b-1}
```

almost everywhere on the respective punctured endpoint neighborhoods. The interior may contain atoms or singular continuous mass, including an affine Cantor measure. There is no additional unspecified singular mass near either endpoint. The constants concern this fixed prior, not a uniform class of priors. [54]

The geometric ingredient is a prior-free missing-mass bound. For s>0, R≥1, t>0 and $`0\leq\ell\leq u\leq R\ell`$,

```math
\int_{(0,t)\setminus[\ell,u]}x^{s-1}\,dx
\geq\frac{R^{-s}t^s}{s}.
```

If u≤t, multiplying the excluded mass by s gives $`\ell^s+t^s-u^s\geq t^s-(1-R^{-s})u^s\geq R^{-s}t^s`$. If u>t and ℓ<t, the excluded interval (0,ℓ) has mass at least $`(t/R)^s/s`$. If ℓ≥t the entire interval is excluded. Empty acceptance sets also satisfy the inequality. The upper complement when u<t is essential: the claim ℓ≥t/R for every report would be false.

Set $`t=\delta/(n+1)`$. On the zero prefix and 0<α<t, the likelihood is at least e⁻¹. Fixing a seed fixes the report, so the lower density envelope and missing-mass lemma give an **unnormalized joint** failure-and-zero-prefix mass at least $`e^{-1}m_0R_0^{-a}t^a/a`$. The same inequality holds for every seed; the product law and Tonelli justify averaging. Reflection gives the one-prefix mass, and disjointness for n≥1 permits addition:

```math
p_n(\pi)\geq c_0n^{-a}+c_1n^{-b},
\quad
c_0=\frac{e^{-1}m_0R_0^{-a}\delta^a}{a2^a},
\quad
c_1=\frac{e^{-1}m_1R_1^{-b}\delta^b}{b2^b}.
```

No conjugate posterior or optimal selector is needed. Endpoint atoms cannot weaken this lower bound, but they invalidate a tempting conditional shortcut. For $`\mu=(99/100)\delta_0+(1/100)\mathrm{Uniform}[0,1]`$, reporting q₀ after n zeros has posterior failure probability

```math
\frac{1/[100(n+1)]}{99/100+1/[100(n+1)]}\longrightarrow0.
```

A positive constant conditional failure bound copied from the Beta posterior lemma would therefore be wrong. The unnormalized tail calculation is what survives. [54]

For the upper bound put $`\kappa=\varepsilon^2/33`$. At α=0 or 1 the empirical learner is exact after the first receipt, so its n≥1 endpoint-atom cost is zero. On (0,δ), $`\alpha(1-\alpha)\geq(1-\delta)\alpha`$, and the concentration estimate integrates to $`2M_0\Gamma(a)[\kappa(1-\delta)n]^{-a}`$. Reflect the other endpoint. If $`w=\nu([\delta,1-\delta])`$ and $`h=\kappa\delta(1-\delta)>0`$, the interior contribution is at most $`2w e^{-hn}`$. Thus

```math
p_n({\rm emp})\leq A_0n^{-a}+A_1n^{-b}+2we^{-hn},
\qquad
A_0=\frac{2M_0\Gamma(a)}{[\kappa(1-\delta)]^a},
\quad
A_1=\frac{2M_1\Gamma(b)}{[\kappa(1-\delta)]^b}.
```

This integrates a uniform pointwise bound against the entire interior measure; no density or finite atomic support is required there. With r=⌈a⌉, $`e^{-hn}\leq r!h^{-r}n^{-r}\leq r!h^{-r}n^{-a}`$ for n≥1, yielding a finite polynomial upper constant for all n.

Consequently the same optimal cumulative orders, finite-budget iff a,b>1, deterministic-cutoff tail orders and deterministic reporting-clock criterion hold. They give an upper rate for the empirical or optimal policy, not for every policy: an always-wrong policy can have risk one. The empirical learner is eventually accepted almost surely under every prior in this class, including those with infinite expected count. Endpoints are exact after one receipt; at each interior α the strong law eventually places hₙ in its positive repair radius. Integrating the probability-one conclusion is legitimate.

Both density envelopes matter. A pure endpoint prior has zero empirical post-acquisition cost and cannot be assigned arbitrary positive lower tail powers. Lower comparability alone cannot control the upper rate: adding a uniform component to a prior with faster endpoint powers preserves those weaker lower bounds but introduces the critical uniform-prior risk. A full-prior inverse-moment slogan is also false in the presence of atoms. For $`\mu=(1/2)\delta_0+(1/2)\mathrm{Beta}(2,2)`$, the interior integral of $`1/[\alpha(1-\alpha)]`$ is 3, while its full extended integral is infinite. The endpoint atom has zero actual post-acquisition error cost. It must not be inserted into a zero-variance upper formula as if the formula's infinite value were an error count. [54]

The punctured inverse moment also has an exact counting interpretation that needs no endpoint density. Let ν be the restriction of any Borel measure μ to (0,1), and define

\[
F_0(n)=\nu\{x:x\leq1/(n+1)\},\qquad
F_1(n)=\nu\{x:1-x\leq1/(n+1)\}.
\]

For each interior x, the numbers of qualifying indices n≥0 are respectively ⌊1/x⌋ and ⌊1/(1−x)⌋. Nonnegative Tonelli therefore gives

\[
\sum_{n\geq0}\bigl(F_0(n)+F_1(n)\bigr)
=\int_{(0,1)}\left(\lfloor1/x\rfloor+\lfloor1/(1-x)\rfloor\right)\,d\mu(x).
\]

For 0<d≤1, ⌊1/d⌋≤1/d≤2⌊1/d⌋. Together with 1/[x(1−x)]=1/x+1/(1−x), this proves that the displayed series is finite exactly when the punctured inverse-variance moment is finite. No measure-finiteness assumption is needed for this full-series equivalence. If μ is finite, the same finiteness equivalence holds after any deterministic finite index cutoff. Indeed, starting at N replaces each floor by its nonnegative integer difference from N; equivalently the removed finite sum has finite measure. For n≥1 the two terms are exactly μ((0,1/(n+1)]) and μ([1−1/(n+1),1)), retaining atoms at the cutoff while excluding endpoint atoms. This counts mass in punctured endpoint neighborhoods; it does not by itself identify a policy's error probability or make the inverse moment a necessary condition for every prior. The separate experiment and lower-growth assumptions remain essential, as the sparse-prior example in §9.10 shows. [C250-023]

[C250-023]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/e2a61649f0ca59b94c3dd8ae0e578f49ab9b40ef111592036b4691479d7842d3.lean


The density theorem does not cover uncontrolled singular endpoint tails, holes in the positive lower envelope, unbounded slowly varying factors, changing α, informative extra feedback or control-dependent sampling. The Beta continuous-CDF maximizer argument is not imported across atoms; no exact Bayes selector or computable argmax is asserted for this larger class. An α-revealing seed would permit the exact report qα everywhere and defeat the universal lower bound, which is why the independent-information contract is substantive. These statistical guarantees authenticate neither a scoring source nor any normative or metaphysical authority.

A separate lower bound needs endpoint growth rather than a density. For the same fixed-disturbance experiment, write G₀(x)=μ((0,x]) and G₁(x)=μ([1−x,1)), excluding endpoint atoms. Fix a deterministic n≥1, 0<x≤1/16 and nx≤1. Suppose κ₀,κ₁>0 and, for i=0,1,

\[
G_i(2x)\ge(1+\kappa_i)G_i(x),\qquad
G_i(8x)\ge(1+\kappa_i)G_i(4x).
\]

Then every common measurable reporting policy with the fixed independent seed law of this experiment has nth-report failure probability

\[
p_n(\pi)\ge e^{-16}\bigl(\kappa_0G_0(x)+\kappa_1G_1(x)\bigr).
\]

Here is the missing-mass argument. The accepted parameter interval has left multiplicative width at most 5/3 and reflected right width at most 9/5, proved separately. Thus one real report cannot be accepted in both (x,2x] and (4x,8x], or in both reflected annuli [1−2x,1−x) and [1−8x,1−4x). At least one whole annulus on each side is missed. The two growth inequalities make each relevant annulus have mass at least κᵢGᵢ(x). On the left annuli, α≤8x≤1/2 and nα≤8 imply (1−α)ⁿ≥e⁻¹⁶; reflection gives αⁿ≥e⁻¹⁶ on the right. These are unnormalized failure-and-prefix masses. Fixing the seed fixes the reports after the zero and one words, so integrating the pointwise inequalities preserves them. The two words are disjoint for n≥1, permitting addition. [C250-013]

This is a lower bound at the stated scales, not a density-free upper rate or a finite-budget equivalence for arbitrary priors. It retains deterministic acquisition and the complete independent-information contract. Endpoint atoms are excluded from G₀,G₁; they need not be removed from μ. The gaps in §9.10's sparse prior can violate the growth premise, so an infinite punctured inverse moment alone still does not imply this policy lower bound.

The local growth bound also gives a necessary condition for finite total risk. Write G₀(x)=μ((0,x]) and G₁(x)=μ([1−x,1)) for the preceding punctured endpoint masses. Suppose μ is finite and some x₀>0 and γ>0 satisfy

\[
G_i(2x)\ge(1+\gamma)G_i(x)
\quad(i=0,1;\ 0<x\le x_0).
\]

Choose N≥15 with 4/(N+1)≤x₀. For every n≥N+1, apply the annular bound at x=1/n, using growth at x and 4x. Under the same fixed-parameter, independent-information reporting experiment,

\[
p_n(\pi)\ge e^{-16}\gamma
\bigl(G_0(1/n)+G_1(1/n)\bigr).
\]

Consequently, finite summed report-failure risk forces these endpoint masses to have a summable tail. The earlier count/moment identity, with F_i(n)=G_i(1/(n+1)) for n≥1, and finite μ to remove the initial cutoff, then gives

\[
\int_{(0,1)}\frac{d\mu(\alpha)}{\alpha(1-\alpha)}<\infty.
\]

Separate positive endpoint growth factors may be replaced by their minimum. This is a density-free necessary condition, not an upper risk bound or an equivalence for arbitrary priors. Endpoint atoms remain excluded from the moment, and sparse endpoint mass that fails the growth hypothesis remains outside this implication. [C250-047]

[C250-013]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/66dce1aa30b7f75987a9e145e3fc82051c97f08082fedaa5938ac49cf8759ff6.lean
[C250-047]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/c79a4d9c42440f1ccb6b92d48f650c657fe164baf82610520893b48d9b64ebab.lean



### 9.9 Common observations, acquired-history laws and physical action time

The preceding impossibility results use several different comparisons of probability laws. Their directions and their observable objects matter. A reference measure that dominates every model supports a countability argument; a nonzero measure dominated by every model transfers all of their almost-sure requirements to common paths. A construction with the right one-time marginals is still insufficient to realize a causal controller. This section makes those interfaces explicit and connects them to the controlled-restoration proof in [Collective Inquiry, §7.11](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/studies/mathematics/collective-inquiry-and-strategic-coordination.md#711-controlled-observations-and-eventual-correctness). The argument uses the public common-observation, necessity, generated-process and physical-clock sources cited below; their execution reports retain their separate historical scopes.

#### A common lower reference and compatible eventual targets

Let $`\nu_\theta`$ be probability laws on one measurable complete-path space $`\Omega`$, and let $`X_t:\Omega\to A`$ be one common measurable sequence of action readouts. Fix measurable target sets $`G_\theta\subseteq A`$. Suppose there is a nonzero measure $`\mu`$ such that


```math
\mu\ll\nu_\theta\quad\text{for every }\theta,
\qquad
\nu_\theta(E_\theta)=1,\qquad
E_\theta=\{\exists N\ \forall t\ge N:\ X_t\in G_\theta\}.
```



**Proposition — Common-path target obstruction.** If the model family is finite, then $`\bigcap_\theta G_\theta\ne\varnothing`$. The same conclusion holds for an arbitrary model family when the action set $`A`$ is finite.

For a finite family, absolute continuity makes every $`E_\theta`$ conull for $`\mu`$. Their finite intersection is conull and nonempty, since $`\mu`$ is nonzero. On a path in that intersection, take the maximum of the finitely many tail cutoffs; any later action belongs to every target. For finite $`A`$ and an arbitrary family, if the total intersection were empty, choose for each $`a\in A`$ one model whose target rejects it. This gives a finite subfamily with empty intersection, contradicting the first case. No uniform cutoff over all paths has been used. [common-observation-review], [common-observation-source]

This is the opposite direction of domination from Lemma 23. There the actual restricted laws are dominated by one upper reference, and disjoint positive-mass readout events give a countability bound. An upper reference alone cannot impose compatible targets: the two Dirac laws at 0 and 1 are both dominated by their mixture, and the common readout $`X_t(\omega)=\omega`$ succeeds forever at the disjoint singleton targets. A zero lower reference would also be vacuous. The common readout is substantive: allowing a different constant action map for each model would replace one controller by a collection of model-informed controllers.

There is a useful compactness extension. Let $`A`$ be a metric space with its Borel sets, let every $`G_\theta`$ be closed, and suppose that for some compact $`K\subseteq A`$ the common action sequence is eventually in $`K`$ almost everywhere for $`\mu`$. For each finite set of models, the preceding finite-intersection argument supplies a point in $`K`$ and all of those targets. The closed subsets $`K\cap G_\theta`$ therefore have the finite intersection property. Compactness gives


```math
K\cap\bigcap_\theta G_\theta\ne\varnothing.
```


This establishes compatible target values, not that the controller ever visits their total intersection. For $`K=[0,1]`$, $`G_n=[0,1/(n+1)]`$ and $`X_t=1/(t+1)`$, every individual target eventually contains the sequence, but the total intersection is $`\{0\}`$ and the sequence never reaches it. Without finite actions or a compact confinement condition, even compatibility can fail: on $`A=\mathbb N`$, take $`G_n=\{a:a\ge n\}`$ and $`X_t=t`$.

The compact-intersection argument has a more general topological form: it needs neither a metric nor a countable model family, provided the stated almost-everywhere eventual-membership hypotheses hold and the targets are closed in the ambient topology. One compact target already supplies confinement, since its eventual membership transfers to the same nonzero lower reference. For continuous real-valued scores, each target defined by all inequalities loss(θ,j,a)≤baseline(θ,j) is closed, even for infinitely many standards j. The result therefore yields a common weakly nonworsening point in a compact confinement set. In a finite-dimensional coordinate space, the convex hull of finitely many truth vectors is compact; with almost-everywhere eventual confinement to that hull, the same lower-reference condition and eventual simultaneous success for its finitely many truth-vector standards, the finite weighted-quadratic specialization gives a point in the hull satisfying every stated nonworsening inequality. Positivity of the weights is not required for continuity and closedness, and normative legitimacy remains separate. No controller or measurable choice rule is thereby constructed. [BRIDGE18-068]

Closedness is essential even with genuine compact confinement and identical nonzero probability laws. Take X_n=1/(n+1), C=[0,1], and G_θ=(0,1/(θ+1)]. Every fixed target eventually contains the sequence, but their total intersection is empty. The excluded limit point 0 is exactly what invalidates the compact closed-set argument. [BRIDGE18-067]

Compactness of a named set does not itself give confinement to that set. A separate control uses the same Dirac probability law on both sides, compact C={0}, closed target G={1}, and the constant trajectory X_n=1. Eventual target membership and absolute continuity hold, yet C∩G is empty and eventual membership in C is false. This isolates the missing confinement premise even with one target, compact C and a common nonzero probability law; it is different from the nonclosed-target control above. The displayed proof is a source-level counterexample, not a newly executed verification. [NEXT250-F25-011](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7fb423c012d9cda8fbb9287f55fad4852bf760658203712c3bbad429a9069959/ConfinementControl.lean#L7-L29)

[BRIDGE18-068]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/874ceabb1267306eaff41f28fa4e2450c47d6bc10cdde2e7cee4ce5819dd1b10.lean#L9-L114
[BRIDGE18-067]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/a6fdb6988be16dd35cca26cc8573d98c0b5f4828ef340446cc315d9d613c7d58.lean#L9-L51

The lower-reference assumption concerns complete paths. Consistent references on every finite observation prefix do not suffice. Compare the all-one Dirac sequence with independent fair bits. On each finite prefix, the all-one Dirac law is a nonzero common lower reference, but the complete all-one path has probability zero under the fair law. The controller that outputs 0 until the first observed zero and 1 thereafter succeeds eventually at $`\{0\}`$ in the Dirac model and at $`\{1\}`$ in the fair model. Thus prefix domination must be joined to an appropriate continuation argument before it can support a tail impossibility. This is precisely the role of the killed continuations in Theorem 22 and in the controlled-restoration necessity proof.

#### Recurrence gives a positive event, not an observable last exit

For a finite action set and an infinite issued-action sequence, define its exact recurrent set


```math
U_\infty=\{a:\ \forall N\ \exists t\ge N,\ X_t=a\}.
```


It is nonempty. There are finitely many possible nonempty values $`U`$, and the events $`E_U=\{U_\infty=U\}`$ partition the path space. Under a probability law some $`E_U`$ has positive probability. Every action outside such a $`U`$ occurs only finitely often on $`E_U`$, so


```math
E_U=\bigcup_{N\ge0}F(U,N),\qquad
F(U,N)=E_U\cap\{\forall t\ge N:\ X_t\in U\}.
```


Some deterministic $`N`$ therefore gives a positive-probability event $`F(U,N)`$. Under eventual target success, a positive such cell can be chosen with $`U\subseteq G_\theta`$. [recurrence-review], [recurrence-scope]

The exact recurrent-set condition is needed when concluding that a rival must accept every member of $`U`$. An arbitrary superset may contain actions that are never used. Strict positivity of the chosen cell is also needed for transfer; mere nonnegative probability says nothing. Finiteness of $`A`$ cannot be omitted from this selection: the sequence $`X_t=t`$ uses every natural-number action only once. Finally, $`N`$ is selected from a countable cover after establishing positive probability. It is neither a policy-observable final probe nor a stopping time, and no deterministic bound on all last errors follows.

The exact archived RecurrentSupport body must be distinguished from this mathematical intersection: its tailEvent definition contains only eventual membership in U, but its later union equality and proof steps treat that event as also asserting exact recurrent support. On a one-point space with the constant-false Boolean stream and U={false,true}, every plain tail event is the whole space and the exact-U event is empty. This source-specific mismatch does not alter the displayed F(U,N) definition above. The singleton Dirac-law and delayed-tail controls in RecurrenceControls do not repair the general definition. These are independently reviewed source-inspection findings, not compiler output or a new accepted formal proof. [baseline141 source 3](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/00d3dd907810ac19318d4104620143cfc0c570d639c3f902ffd4dada3eedff69/RecurrentSupport.lean) [baseline141 source 8](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/01424ad1211d5f0b6bcda17fa67ea01b177c1bd6e0c93ce42eab12025c49ef7e/RecurrenceControls.lean)

Another exact RecurrentSupport variant keeps the intersection in tailEvent but changes Recurs(x,a) to existence of a single occurrence. Its recurrentSet is therefore the set of ever-visited actions, whereas later proofs use infinitely-often filter operations. For the deterministic Boolean stream true at time zero and false thereafter, eventual membership in G={false} holds but its defined recurrentSet also contains true. Thus recurrentSet_subset_of_eventually_mem and the positive-cell target-subset conclusion fail under the written definition. Nonemptiness, eventual containment in the ever-visited set and measurability do not restore the missing infinite recurrence. This is a different source-local discrepancy from the omitted tail intersection above, and no compiler outcome is asserted. [SUB-P21-144](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/695232b4a5522a417471a57729dfd1dde0cc0d9eeae25dbdb919f43378038009/RecurrentSupport.lean#L10-L50) [SUB-P21-144](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/695232b4a5522a417471a57729dfd1dde0cc0d9eeae25dbdb919f43378038009/RecurrentSupport.lean#L53-L158) [SUB-P21-144](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/695232b4a5522a417471a57729dfd1dde0cc0d9eeae25dbdb919f43378038009/RecurrentSupport.lean#L181-L210)

The distinct RecurrentSupport body preserves the infinitely-often recurrent set, its eventual containment and the finite positive-cell argument, but weakens the decisive transfer premise to nonnegativity. It assumes only 0 ≤ μη(C(U,N)) and then uses that premise as strict positivity to obtain a positive exact recurrent event. Nonnegativity is automatic for a measure and cannot support this inference. Take two Boolean models with Dirac laws at their respective Boolean outcomes, let the observed action equal that outcome at every time, let each model accept only itself, and let Agree hold for every pair and set. Almost-sure eventual goodness and the displayed nonnegative transfer premise both hold, but no nonempty support accepted by one model is accepted by the other. The finite recurrence, measurability, positive exact-cell selection and deterministic positive-tail-index arguments remain separate valid ingredients. The abstract necessity endpoint requires strictly positive transferred mass, rather than the written weaker premise. [NEXT250-Z50-200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a507ab28cc631447373cfd5fa71d129a82a2c93f3f1a586ae0209ff8176e1686/RecurrentSupport.lean#L12-L49) [NEXT250-Z50-200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a507ab28cc631447373cfd5fa71d129a82a2c93f3f1a586ae0209ff8176e1686/RecurrentSupport.lean#L53-L84) [NEXT250-Z50-200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a507ab28cc631447373cfd5fa71d129a82a2c93f3f1a586ae0209ff8176e1686/RecurrentSupport.lean#L139-L189) [NEXT250-Z50-200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a507ab28cc631447373cfd5fa71d129a82a2c93f3f1a586ae0209ff8176e1686/RecurrentSupport.lean#L191-L209)

A further RecurrentSupport version keeps infinitely-often recurrence, the exact-support intersection in the tail event and strict positive-mass transfer, but states positive-cell selection for every finite measure. Finiteness alone permits the zero measure. On a one-point space with a constant Boolean action, a finite target containing that action and the zero measure, its almost-sure eventual-goodness premise holds while no exact recurrent cell has positive mass. The step asserting nonzero mass of the full cover therefore needs a nonzero-total-mass premise, or the probability-measure specialization already used by abstract_self_verifying_support. The measurable positive-support wrapper inherits the same omitted premise. Finite recurrence, measurable-event construction, and selecting a tail index from an already positive exact cell are separate ingredients; this textual gap is not a reported compiler failure. [T33-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f1c93ae5bd609a32044462de2542608e4acfcf443d025f6af92737d1193c7611/RecurrentSupport.lean#L10-L84) [T33-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f1c93ae5bd609a32044462de2542608e4acfcf443d025f6af92737d1193c7611/RecurrentSupport.lean#L90-L134) [T33-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f1c93ae5bd609a32044462de2542608e4acfcf443d025f6af92737d1193c7611/RecurrentSupport.lean#L137-L179) [T33-076](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f1c93ae5bd609a32044462de2542608e4acfcf443d025f6af92737d1193c7611/RecurrentSupport.lean#L181-L209)

The substantive next step is an actual-law comparison. In the finite full-support model, a rival agreeing with the source on every action in $`U`$ has equivalent seed-and-prefix laws at each fixed $`N`$ and the same continuation after the process is killed on leaving $`U`$. That transfers positive mass of $`F(U,N)`$. The recurrence argument supplies the event; it does not supply those law identities. The controlled-restoration theorem consequently has one common policy before its universal model quantifier. Model-specific successful policies cannot discharge it. [necessity-proof], [micro-equivalence-review]

#### Binding the causal simulator to the acquired experiment

The causal oracle method gives another route to the same finite-information transfer. Its input representation must first be shown to generate the controller's actual experiment. Take finite action and observation alphabets, a model-independent private seed $`R`$ with law $`\rho`$, and a common measurable causal policy $`\pi(R,h)`$. The action is chosen from the acquired history before the next observation is revealed. With fresh feedback law $`P_{\theta,a}`$, a finite history $`h=((a_s,y_s))_{s<n}`$ has, for every measurable seed set $`D`$, the joint probability


```math
\Pr_\theta(R\in D,H_n=h)
 =\rho(D\cap C_h)\prod_{s\lt{}n}P_{\theta,a_s}(y_s),
\qquad
C_h=\{r:\ \pi(r,h_s)=a_s\text{ for every }s\lt{}n\}.
```


The product uses every acquired observation with its multiplicity. Its proof is induction on the history length, using the conditional law of the fresh observation at the newly selected action. Equality of this formula for every finite history yields equality of the generated infinite-history laws on their product sigma algebra. Equality of one-time marginals would not do so. [seeded-necessity-review], [necessity-proof] [Q250C-135] [Q250C-139]

The exact PolicyObservedLaw body drops the seed-compatibility factor at its finite-history interface. Its history_marginal_formula assigns, at the correct history length, the bare product of the acquired observation probabilities multiplied by one. For an arbitrary common policy, that coefficient must instead be the seed measure of C_h. A constant-false Boolean policy cannot generate a history beginning with action true, even when every displayed observation factor is positive. The later all-query marginal equality invokes this uncorrected formula, and the complete observed-law equality then uses those marginals. Reconstruction of a finite trajectory prefix from its last history is a separate structural step and cannot recover the missing policy constraint. This is a defect in the displayed proof route, not a refutation of the correctly formulated common-policy law comparison or a report of compiler rejection; the two imported law modules were not expanded. [A1000-S33-041](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e9194282e095f8424ca8682b6d411823db29be81fce22b45a48cb2041c4d78ca/PolicyObservedLaw.lean#L14-L55) [A1000-S33-041](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e9194282e095f8424ca8682b6d411823db29be81fce22b45a48cb2041c4d78ca/PolicyObservedLaw.lean#L57-L93)

For a comparison between models agreeing on $`U`$, represent feedback from actions in $`U`$ by common independent stacks, indexed by the action and its use count. Represent feedback outside $`U`$ by an independent sequence of rows in $`Y^A`$, drawing a new row at each outside-$`U`$ query and reading only its chosen-action coordinate. The private seed and the inside-$`U`$ stacks have one common law; the outside rows carry the model difference. Different requests consume different coordinates. The current action is fixed before the new outside row is read. Applying the joint-cylinder calculation shows that the simulated acquired histories have the stipulated controlled-feedback law under each model. [Q250C-099] [Q250C-100] [Q250C-117] [Q250C-134] [Q250C-136] [Q250C-137] [Q250C-140]

It would be incorrect to condition a freshness argument on an enlarged state that already contains future stack values and then call the next coordinate independent of that entire state. The cylinder proof conditions on what the policy has acquired. The common stacks may be packaged with the simulator's seed for a measure comparison, but that packaging grants the controller no access to their unread entries.

The retained AuditedBitControlLaw variant separates a useful history-law architecture from an inconsistent action readout. Its encodeHistory recursively attaches the action chosen from the previous history and the next acquired bit; its finite-word, marginal and complete-history declarations concern that history object. But auditActions at time n applies the policy to an extra pair containing ω(n), although the following locality claim allows agreement only on bits k<n. At n=0 a Boolean policy that returns the newest observation distinguishes two tapes immediately, despite their empty common past. The later identification with the canonical past-based action readout therefore is not established by this definition. The action-independent Bernoulli kernel does not remove this anticipation. This source-level comparison neither expands the imported law proofs nor reports execution. [NEXT-FL8-151](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3949fbc99cc2ae869e8ddb724df86365a3b3e8eaa5b27f3fd12175da911b5002/AuditedBitControlLaw.lean#L67-L147) [NEXT-FL8-151](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3949fbc99cc2ae869e8ddb724df86365a3b3e8eaa5b27f3fd12175da911b5002/AuditedBitControlLaw.lean#L152-L211)

A second audit-history variant has a different defect: encodeHistory receives (b,w) but records false instead of b. Already at the first step, an acquired true bit is erased, whereas auditHistory_succ claims that the same history contains that true bit by reflexivity. Consequently the subsequent finite-history, complete-history and action-law identifications are not established by these bytes. Its auditActions does use the past history rather than anticipating the current bit, so the earlier anticipation counterexample is not the defect here; nonanticipation does not restore a discarded receipt. The independent Bernoulli-word construction and the imported canonical law remain separate from this inconsistent history bridge, with no new execution claimed. [NEXT250-S25-030](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/854429e8841cf4e62b1f1f44076d6e3c257419225b456dd7553ae69d77410fd0/AuditedBitControlLaw.lean#L67-L81) [NEXT250-S25-030](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/854429e8841cf4e62b1f1f44076d6e3c257419225b456dd7553ae69d77410fd0/AuditedBitControlLaw.lean#L83-L107) [NEXT250-S25-030](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/854429e8841cf4e62b1f1f44076d6e3c257419225b456dd7553ae69d77410fd0/AuditedBitControlLaw.lean#L143-L147) [NEXT250-S25-030](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/854429e8841cf4e62b1f1f44076d6e3c257419225b456dd7553ae69d77410fd0/AuditedBitControlLaw.lean#L152-L211)

A further audit-bit variant retains chronological receipts and past-only actions but misaligns the Bernoulli parameter. Its actionBlindKernel(a) uses coinMass(1−a), whereas its word recurrence and sourceCoin(a) bridge use coinMass(a). The finite-history proof attempts to equate those observation PMFs by reflexivity without a parameter-alignment premise. For any Bernoulli parameter whose law differs from that at 1−a, the two one-bit receipt laws already differ, even if the policy ignores every receipt. Thus the written finite-history and subsequent complete-law identifications are not supplied by that local step. The deterministic history/drop reconstruction and nonanticipation arguments are separate and do not correct the bias. Imported coin and prefix-law bodies were not inspected, so no claim is made that a similarly named earlier mutation is this file’s dependency or that compilation was attempted. [NEXT250-Y25-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a15fd0a3b3d5ff1b14096df4026713d9f904799e26b108faf799c9c89d252a09/AuditedBitControlLaw.lean#L12-L63) [NEXT250-Y25-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a15fd0a3b3d5ff1b14096df4026713d9f904799e26b108faf799c9c89d252a09/AuditedBitControlLaw.lean#L83-L107) [NEXT250-Y25-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a15fd0a3b3d5ff1b14096df4026713d9f904799e26b108faf799c9c89d252a09/AuditedBitControlLaw.lean#L109-L147) [NEXT250-Y25-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a15fd0a3b3d5ff1b14096df4026713d9f904799e26b108faf799c9c89d252a09/AuditedBitControlLaw.lean#L152-L211)

The retained PolicyTraceBinding variant has the opposite action-clock error. Its historyAction(d,H,n) reads the head of H(n), while the measurability proof explicitly projects H(n+1) and action_readout_on_run says the newly selected action is the next history head. Starting from the empty history, the written readout returns fallback d at n=0 regardless of the policy's first action. Thus choosing a different initial action already separates traceAction from historyAction, and the downstream actionLaw and canonical trace-law bridge inherit the unresolved shift. The separate historyReadout pushforward argument concerns histories and does not by itself correct the action readout. This is an exact-source chronology comparison, without fresh execution or an expansion of imported observed-law proofs. [SUB-P21-200](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/73c7a6defef26c16a1e121061062a270c54bbf4a82212be5cbaec1f579951307/PolicyTraceBinding.lean#L13-L65) [SUB-P21-200](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/73c7a6defef26c16a1e121061062a270c54bbf4a82212be5cbaec1f579951307/PolicyTraceBinding.lean#L67-L127)

For strictly positive finite row laws $`p`$ and $`q`$, let
$`c=\min_w q(w)/p(w)>0`$; necessarily $`c\le1`$. On the first $`n`$ outside rows their density ratio is at least $`c^n`$. Prefix locality then gives, for a measurable successful trace event restricted to at most $`n`$ outside queries,


```math
\Pr_q(B\cap F_n)\ \ge\ c^n\Pr_p(B\cap F_n),
```


provided the common seed law and the same causal readout are used. The unbounded finite-query event is the countable union of the $`F_n`$. Positive mass on it lies in some bounded piece and transfers to the actual rival law. No single positive lower constant is asserted for that whole union, and no absolute continuity of the complete infinite outside tapes is required. [generic-query-review]

The qualitative transfer has a broader countable-alphabet form. Let the oracle alphabet $`Y`$ be nonempty and countable with its discrete sigma algebra, and let the evaluator state space be arbitrary measurable. Measurable transitions for each fixed symbol give a jointly measurable transition at this countable interface. Prefix locality factors the trace restricted to $`F_n`$ through the common initial state and the first $`n`$ oracle symbols. An actual full-support iid rival gives strictly positive mass to every finite word. On the countable word space its only null subset is empty, so every source finite-prefix law is absolutely continuous with respect to that rival prefix law. With the same independent seed measure in both product inputs, the stated SFinite hypotheses—countable sums of finite measures—permit the product, restriction and measurable-pushforward steps. They yield domination of bounded-query trace laws and, by the countable union over $`n`$, of finite-query trace laws. A positive source event in this region therefore has positive mass under the actual rival. No positive minimum likelihood ratio is asserted over an infinite word population; the finite $`c^n`$ bound above is a stronger quantitative special case. Probability language additionally requires normalized input laws. The audited primitive also states an outer-measure-set transfer; the tail-event applications here use measurable events and do not rely on that stronger interface. [generic-query-review] [Q250C-109] [Q250C-110] [Q250C-111]

The full-support rival is sufficient but not necessary for this countable-alphabet transfer. It is enough that every finite source oracle-prefix law is absolutely continuous with respect to the corresponding rival prefix law. In the iid case, normalized one-symbol laws p≪q imply this at every finite length: a q-null word has a zero-probability coordinate, which is also p-null; countability then extends the atom argument to every null subset of the finite-word space. The rival may itself have zero-probability symbols. No absolute continuity of the complete infinite iid products follows. [Q250E-149]

More generally, keep the same measurable query rule, symbolwise measurable state transition and common independent initial-state measure, with the stated SFinite hypotheses for the initial and oracle measures. Product with the common initial law, restriction to the bounded-query event and the measurable finite-trajectory map preserve the supplied one-way prefix domination. Taking the countable union of bounded-query events yields domination of the trace laws restricted to finitely many queries. Thus a positive measurable source event in that region transfers to the specified rival under a relative-support premise, without replacing that rival by an artificial full-support environment or asserting a positive uniform density bound. Probability terminology still requires normalized inputs. [Q250E-149]

The selected RelativeTailTransfer body loses precisely the event restriction at its positivity interface: positive_finite_query_event_relative binds hE as True, but its restriction equalities use hE as E⊆finiteQueryTrace, and the canonical-tail caller supplies that subset proof. Finite-prefix domination alone cannot justify the unrestricted statement. A deterministic all-true oracle has positive mass on the infinite all-true event, whereas a fair oracle gives it mass zero, despite dominating every finite deterministic prefix. The source's separate domination theorem on the finite-query region retains the right scope; transferring a positive event still requires that event to lie there, along with the stated measurability and common-seed measure premises. This is a defect in the exact written premise, not an observed compiler result or a refutation of the restricted argument. [A750-T50-100](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c2525e90658555f98f3a3495a220a8adb6ed12bd71e41c73ca3c68538517a507/RelativeTailTransfer.lean#L59-L97) [A750-T50-100](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c2525e90658555f98f3a3495a220a8adb6ed12bd71e41c73ca3c68538517a507/RelativeTailTransfer.lean#L124-L158)

[Q250E-149]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/bd89640236881734ec68ed3f1bc21684b8af6c986683a5530f550a2221d4a167/RelativeTailTransfer.lean

A trace space may contain malformed records that the evaluator never produces, such as a constant action record paired with an ever-growing outside-query counter. Let $`B`$ be the measurable tail event expressing the required action property, and let $`F_n`$ be the measurable event of at most $`n`$ outside queries in the trace. Prove from the evaluator's action/counter invariant that generated source runs in $`B`$ have finitely many such queries. Under the actual source trace law this gives $`\Pr_p(B)=\Pr_p(B\cap\bigcup_n F_n)`$. Positive source mass then lies in some measurable $`B\cap F_n`$. Transfer that bounded piece and push it through the established measurable action readout; the actual-law identity gives positive rival probability to the same observable tail property. This argument never forms the image of the evaluator as a measurable set. A relation proved only on generated runs is used to establish the source-law equality, not imposed on every element of the ambient trace space. [seeded-necessity-review] [Q250C-138]

Theorem 24's common upper-reference construction permits correlated actual seed/oracle laws when their seed marginals are appropriately dominated. That theorem does not by itself prove transfer to a specified rival. Equal seed marginals and equal observation marginals do not determine the joint acquired law: let $`R`$ and $`Y`$ be fair independent bits in one model and let $`Y=1-R`$ in another. Both marginals agree, but $`\Pr(R=Y)`$ changes from $`1/2`$ to zero. The product feedback construction above is a sufficient actual-law premise; a replacement with correlations must prove the required joint or conditional comparison.

These interfaces also delimit the policy theorem's permissions claim. For one fixed common menu $`\Gamma`$, the full-support theorem applies to the restricted targets $`G_\theta\cap\Gamma`$. Its queue construction is legal at every finite history, including histories the policy never reaches, because every chosen plan is nonempty and lies in $`\Gamma`$. An out-of-menu default is harmless only when the construction proves it is never used. Early target errors can still be permitted actions. A changing menu needs a different invariant. Likewise, a zero-probability revealing observation can allow one bad probe followed by correct repair forever even when the recurrent good sets themselves are indistinguishable; it invalidates the full-support necessity argument, rather than contradicting it. [static-license-review], [seeded-necessity-review]

The retained MicroReplay variant does not use the required fresh action clock: microRun always records X(a,0), while its successor-start equation, feed comparison and observedHistory bridge use X(a,actionCount(a,h)). With one repeatedly selected action and X(a,0) different from X(a,1), the displayed recursion repeats the first sample instead of acquiring the second. Consequently its asserted macro-boundary and physical-history equalities cannot be transferred unchanged to that definition. Completing each nonempty plan before replanning is a separate queue property and does not correct the feedback index. This is a source-local definition/proof discrepancy, not a newly executed rejection. [SUB250-U25-150](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6af3249be99082f51e22cd3445ffdb266a0991e542dc2d422f22c2b8713fd93d/MicroReplay.lean#L9-L117)

#### From finite blocks to a measurable physical action stream

A macro-process whose outcomes are finite action lists must be connected to physical time. For a path of lists $`B_0,B_1,\ldots`$, define


```math
L_0=0,\qquad L_n=\sum_{j\lt{}n}|B_j|.
```


Assume $`L_n\to\infty`$. For each physical time $`t`$, choose the least index $`k`$ with $`L_{k+1}>t`$ and read entry $`t-L_k`$ of $`B_k`$. Minimality ensures $`L_k\le t<L_{k+1}`$, so the entry exists. This concatenates the actual lists in order, including when some lists are empty. If every action in $`B_j`$ is good for all $`j\ge N`$, every physical action at time $`t\ge L_N`$ is good. No uniform upper bound on block lengths is required. Unbounded cumulative length is essential: an infinite sequence of empty blocks satisfies eventual block goodness vacuously and issues no infinite action stream. [physical-flattening-review]

The distinct MutationLateIndex body strengthens the needed cutoff conclusion N≤blockIndex(t) to N+1≤blockIndex(t), retaining only the premise L_N≤t. The stronger statement is false already for constant singleton blocks with N=t=0: L_0=0 and the least crossing index is zero. Its proof also tries to infer index+1≤N from the negation of N+1≤index, losing the equality case. The downstream eventual-goodness argument therefore cannot be credited from this altered helper. The correct non-strict cutoff above remains sufficient, and this error is distinct from omitting block t in a finite-prefix decoder. This is a direct comparison of the displayed definitions, not an observed compiler failure or source repair. [SUB250-C20-032](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/53edb09b10b31899c84977a1ba41b8c2de9fb1331c3092016aca4611d66422cd/MutationLateIndex.lean#L10-L79)

A fixed finite-prefix decoder has a stronger contract. Suppose $`A`$ is countable and $`B_j`$ are measurable finite-list random variables. Define a total decoder $`D_t`$ by concatenating only $`B_0,\ldots,B_t`$, taking entry $`t`$ if it exists and a fixed default otherwise. It is measurable: the finite tuple of lists ranges over a countable discrete space, and each output fibre is a countable union of measurable tuple fibres. If every block is nonempty, then $`L_{t+1}\ge t+1`$, so $`D_t`$ agrees with the physical concatenation for every $`t`$. Pointwise nonemptiness almost surely for each $`j`$ suffices, by taking the countable intersection of those probability-one events. [measurable-physical-review]

The retained MutationWindow variant does not implement that inclusive prefix: its decode concatenates range(t), omitting block t, while its flatten-agreement and locality proofs invoke t+1. Already at t=0 its decoder returns the default from an empty prefix, even when block0 is a nonempty singleton with a different value. The finite-prefix measurability idea remains available, but the displayed definition does not support the asserted universal flatten agreement without reconciling this one-block discrepancy. This is a source-local comparison, not an observed compilation failure. [NEXT-R11-005](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1c0473783df6d9a5ff2e30209772d5fa8b6d3286f4fc28bc5d5f67a50cc0d545/MutationWindow.lean#L8-L88)

A different MeasurablePhysicalFlattening variant retains the first t+1 blocks but reads position t+1 instead of position t from their concatenation. Its prefix_getD_eq_flatten lemma correctly addresses t, and the later agreement proof invokes that lemma at t without matching the definition of decode. Constant singleton blocks containing true and default false separate the two already at t=0: the displayed decoder falls off its one-element prefix, whereas flatten returns true. Prefix-locality and measurability can still describe this total shifted decoder; they cannot identify it with the intended physical action stream. This is distinct from omitting block t from the prefix and is a static definition-level counterexample, not a reported compilation failure. [AFTER750-F50-237](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/db8a4c349734e7233c2a38803e6f7b641aa69efe26825e8a106606a3f327c6d1/MeasurablePhysicalFlattening.lean#L23-L52) [AFTER750-F50-237](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/db8a4c349734e7233c2a38803e6f7b641aa69efe26825e8a106606a3f327c6d1/MeasurablePhysicalFlattening.lean#L54-L94)

Mere unbounded cumulative length does not justify this particular prefix budget. With blocks $`(0),(),(1),(),(2),(),\ldots`$ and default 99, the full concatenation has action 1 at physical time 1, while $`D_1`$ sees only $`(0),()`$ and returns 99. The pathwise flattening lemma remains true; the proposed decoder is the part that fails. One can instead use a suitably measurable first-crossing construction, or prove the stronger nonemptiness premise before using $`D_t`$. The two constructions must not be identified without that proof.

A decoder measurable in completed block records is not thereby causal at each physical action. A two-action block's completed record can contain the observation obtained after its second action; a function of that record could inspect it when selecting a purported first action. Physical nonanticipation therefore needs a further invariant: the next issued action is determined by the common seed and the already acquired physical history. The queue reconstruction in [Collective Inquiry, §7.12](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/studies/mathematics/collective-inquiry-and-strategic-coordination.md#712-recursive-restoration-with-zero-observation-probabilities) proves this for its policy by induction on that history. It does not retroactively enlarge the earlier decoder's measurable-function theorem.

#### Planned costs, observed exits and realized error counts

The finite generated-process argument and its recursive successor count different objects. A planned block is a proposed list; a realized record must say how much of it was executed, which observations were acquired and whether an exit changed the next phase. A state-only reset can forget the exit observation and cannot recover its acquisition law merely from the new phase label. The recorded construction retains that observation and the executed prefix. When an observation changes the surviving support and hence the permitted menu, its old suffix may need to be abandoned. This differs from the fixed full-support queue in Collective Inquiry §7.11, whose proof deliberately completes a nonempty plan before replanning. [generated-process-review], [recursive-action-review]

With zero observation probabilities, truth retention is a statement about positive-probability outcomes: updating the candidate support by the observed feedback cannot remove the true model on such a transition. A strict decrease of the finite surviving support bounds the number of such support changes. These facts support the recursive construction, but the stopped-outcome law must still account for its exit mass as well as its nonexit trajectories. An unnormalized killed law is not a normalized law of complete outcomes.

For a physical error conclusion, let $`C_j`$ be the nonnegative integer number of bad actions in the realized $`j`$th record, counted with multiplicity. If the generated law proves


```math
\sum_j\mathbb E[C_j]<\infty,
```


monotone convergence gives finite expectation of $`\sum_j C_j`$, hence $`\sum_jC_j<\infty`$ almost surely. There are therefore only finitely many records containing bad actions. Together with unbounded physical length and eventual block goodness, this proves finitely many actual errors. The integer count is load-bearing: the real charges $`2^{-j}`$ have a finite sum and are positive at every index. Nor does an almost-surely finite count alone establish a finite expected count.

Indexing matters when the record of a just-completed block is stored in its successor state. The initial state may carry an empty placeholder; the first $`n`$ executed plans then correspond to the next $`n`$ records, rather than the first $`n`$ state labels. If every post-initial record is nonempty almost surely, discard the placeholder and use the countable-intersection argument before applying the fixed decoder. A planned-cost bound can replace the realized-count bound only after an explicit inequality and this index correspondence have been proved.

These are mathematical interfaces between a process law, its records and the action stream it actually generates. They do not supply a new execution receipt, an expected-time guarantee absent from the hypotheses, or a real sensor model. The common-observation and physical-time conclusions sharpen what a restoration argument must establish; they do not authenticate a normative target or identify the source of its authority.

<a id="compact-common-observation-evidence"></a>

#### Scope of the compact common-observation guide

The compact common-observation audit guide corroborates the scope of the preceding common-action argument: targets and baselines are fixed, the score wrapper must apply, and every candidate path law must dominate the same **nonzero lower reference on complete paths**. Its reported compactness, closedness and confinement deletion controls do not weaken those premises. The conclusion is a common weakly nonworsening action under the contract, not a policy-law refinement or a general necessity claim. The guide names a historical replay and type/axiom inspection; it is not another execution or a second origin for the proof in this section. [GUIDE105-G078]


### 9.10 Sparse priors, cluster width and the cost of compulsory reports

The endpoint-density result in §9.8 assumes a positive density envelope throughout an endpoint neighbourhood. A prior supported on separated clusters can have very different reporting costs. Its gaps can make the next relevant scale identifiable cheaply, while a small change in the shape inside each cluster can make every policy have infinite expected cost. The difference concerns one fixed literal acceptance test and one acquired experiment; it does not arise from changing the target after seeing the data.

This section uses the positive reporting clock $`n=1,2,\ldots`$. Draw a parameter $`\alpha`$ once, draw a private seed independently of it and of the entire innovation stream, and acquire $`Y_j=\mathbf1\{U_j\leq\alpha\}`$ from independent uniform innovations. At time $`n`$ one report is compulsory and may use the seed, time and complete ordered word $`Y_1\ldots Y_n`$. The policy receives neither the parameter nor its cluster index, an unacquired innovation, a correctness label or an unpriced extra sample. The literal excesses are the same as in §9.8:

```math
D_0(\alpha,\varepsilon,q)=q^2-\frac14-\alpha\varepsilon(1+\varepsilon),
\qquad
D_1(\alpha,\varepsilon,q)=(1-q)^2-\frac14+\alpha\varepsilon(1-\varepsilon).
```

Acceptance means both excesses are nonpositive; equality is accepted. Let $`e_n`$ indicate failure and write

```math
C_N(\mu)=\inf_{\pi}\mathbb E_\mu^\pi\sum_{n=1}^N e_n,
\qquad
C_\infty(\mu)=\inf_{\pi}\mathbb E_\mu^\pi\sum_{n=1}^\infty e_n.
```

The negative results allow measurable real reports and all independent-seed policies. Positive witnesses below give coherent reports in $`[0,1]`$. All infinite sums and integrals of costs are nonnegative extended integrals, so their interchange uses Tonelli, not an assumed finite budget. A possible initial report at $`n=0`$ adds at most one; it is excluded from every displayed exact positive-time identity. Infinite expected count does not assert infinitely many failures almost surely.

#### Sparse spacing gives a complete criterion for narrow clusters

Fix $`0\lt\varepsilon\leq1/4`$ and a half-separated sequence

```math
0\lt a_{i+1}\leq\frac{a_i}{2},\qquad a_0\leq\frac12,
\qquad
r_i=\frac{a_{i+1}}{a_i},\quad L_i=\log(1/r_i),\quad
Z=\sum_{i\geq0}a_i,\quad S=\sum_{i\geq0}r_iL_i.
```

Here $`0\lt Z\leq1`$. For each $`i`$, let $`\nu_i`$ be any Borel probability supported on $`I_i=[(1-\delta)a_i,(1+\delta)a_i]`$, and set $`\mu=Z^{-1}\sum_i a_i\nu_i`$. When $`0\leq\delta\leq\varepsilon/4`$, the complete criterion is

```math
\frac{e^{-1}}{9Z}S\ \leq\ C_\infty(\mu)\ \leq\ \frac{30000}{Z}S.
```

Thus a finite-cost policy exists exactly when $`S`$ is finite, uniformly over every choice of the component laws. The upper bound is attained as a bound by the explicit scale selector below; it does not require computation of a posterior maximizer. [sparse-cluster]

First, the centre report $`q_i=1/2+\varepsilon a_i`$ accepts the whole cluster. Direct substitution gives

```math
D_0=-\varepsilon^2a_i(1-a_i)+(a_i-\alpha)\varepsilon(1+\varepsilon)
       \leq-\frac3{16}\varepsilon^2a_i,
\qquad
D_1=-\varepsilon^2a_i(1-a_i)+(\alpha-a_i)\varepsilon(1-\varepsilon)
       \leq-\frac14\varepsilon^2a_i.
```

Conversely, one report cannot accept parameters in two distinct clusters. Writing $`t=q-1/2`$, acceptance at positive $`\alpha\geq\beta`$ implies

```math
t-t^2\geq\alpha\varepsilon(1-\varepsilon)\gt0,
\qquad
t+t^2\leq\beta\varepsilon(1+\varepsilon),
\qquad
\frac\alpha\beta\leq\frac{1+\varepsilon}{1-\varepsilon}\leq\frac53.
```

Since $`\delta\leq1/16`$, parameters from successive clusters have ratio at least $`2(1-\delta)/(1+\delta)\geq30/17\gt5/3`$. At zero, the only accepted report is $`1/2`$, which accepts no positive parameter.

For a word $`w`$ of length $`n`$, put $`m_i(w)=(a_i/Z)\int P_\alpha(w)\,d\nu_i(\alpha)`$. The sequence is summable, tends to zero, and has a positive attained maximum. The least maximizing index gives a deterministic measurable rule on the countable set of finite words. Its centre report accepts exactly the mass of that cluster, so it minimizes every stage risk and every finite horizon simultaneously. This is a classical selector, not a claim of effective maximization over an infinite prior. Independent randomization cannot lower that conditional minimum.

For any nonnegative summable sequence with maximum at $`j`$,

```math
\sum_{i\geq0}\min(m_i,m_{i+1})\leq\sum_i m_i-m_j:
```

charge the term with $`i\lt j`$ to $`m_i`$ and the term with $`i\geq j`$ to $`m_{i+1}`$. No posterior-unimodality assumption is used. On the all-zero word, $`\alpha\leq17a_i/16`$ and $`1-\alpha\geq15/32`$ imply $`\log(1-\alpha)\geq-3a_i`$. For $`0\leq n\leq L_i/(3a_i)`$ this gives

```math
m_i(0^n)\geq\frac{a_{i+1}}Z,
\qquad
m_{i+1}(0^n)\geq\frac{a_{i+1}}Z e^{-r_iL_i}
                  \geq\frac{e^{-1}a_{i+1}}Z.
```

Passing from $`n`$ to $`n+1`$ loses at most a factor $`1/3`$. There are at least $`L_i/(3a_i)`$ such nonnegative integer starting times. Summing their positive-time overlaps therefore contributes at least $`e^{-1}r_iL_i/(9Z)`$. The adjacent-overlap inequality and Tonelli give the universal lower bound. It remains valid pointwise in the seed, and hence after seed integration. This proof uses separation and $`\delta\leq1/16`$, but does not need a report that accepts an entire cluster.

For the constructive upper bound define $`K=320/3`$ and

```math
b_i=a_i\min\left\{\frac34,
       \max\left\{\frac32r_i,\frac1{KL_i}\right\}\right\},
\qquad
H_n=\frac1n\sum_{j=1}^nY_j,
\qquad x_n=\max(H_n,1/n).
```

The boundaries satisfy $`(3/2)a_{i+1}\leq b_i\leq(3/4)a_i`$ and $`b_{i+1}\leq b_i/2`$. Thus $`J_n=\min\{i:x_n\gt b_i\}`$ exists; boundary equality selects the next index. Report $`q_{J_n}`$. The positive floor is essential: the nearest positive support point to an empirical mean of zero need not exist.

Here is a bound that will also be used for wider clusters. For a Bernoulli variable of mean $`\alpha`$ and $`|t|\leq1`$,

```math
\mathbb E\exp(t(Y-\alpha))\leq\exp(t^2\alpha(1-\alpha)).
```

Indeed, the centred first moment vanishes, every absolute moment of order at least two is at most the variance, and $`e^{|t|}-1-|t|\leq t^2`$. Chernoff's argument with $`t=\pm1/10`$ yields

```math
\alpha\leq4b/5\ \Longrightarrow\ \Pr(H_n\geq b)\leq e^{-nb/100},
\qquad
b\leq4\alpha/5\ \Longrightarrow\ \Pr(H_n\leq b)\leq e^{-n\alpha/100}.
```

If the true cluster is $`i`$, selection of a different cluster requires $`x_n\gt b_{i-1}`$ or $`x_n\leq b_i`$, with no first event for $`i=0`$. For all $`\delta\leq1/16`$, the parameter lies between $`15a_i/16`$ and $`17a_i/16`$. The upper-boundary sum is at most $`101/b_{i-1}`$: at most $`1/b_{i-1}`$ early times can be caused by the floor, and the geometric tail is at most $`100/b_{i-1}`$. The lower event requires $`n\geq1/b_i`$ and has summed probability at most

```math
\frac{101}\alpha e^{-\alpha/(100b_i)}
\leq\frac{1616}{15a_i}\exp\left(-\frac{3a_i}{320b_i}\right).
```

After weighting by $`a_i/Z`$, the total expected number of wrong cluster selections is at most

```math
\frac{101}Z\sum_i\frac{a_{i+1}}{b_i}
 +\frac{1616}{15Z}\sum_i\exp\left(-\frac{3a_i}{320b_i}\right).
```

The boundary definition gives

```math
\frac{a_{i+1}}{b_i}\leq\left(K+\frac4{3\log2}\right)r_iL_i,
\qquad
\exp\left(-\frac{3a_i}{320b_i}\right)
\leq e^{-1/(160r_i)}+r_i\leq(1+160/e)r_i.
```

Since $`\sum r_i\leq S/\log2`$, the coefficient is at most

```math
101\left(K+\frac4{3\log2}\right)
 +\frac{1616}{15\log2}(1+160/e)
 \leq\frac{427432}{15}\lt30000.
```

Here only $`\log2\geq1/2`$ and $`e\geq2`$ were used in the last estimate. Whole-cluster acceptance converts correct classification into a correct report in the narrow-width case. The classification estimate itself remains valid up to $`\delta=1/16`$; it must not be confused with that narrower acceptance premise.

For example, $`a_i=e^{-(i+1)^2}`$ has $`r_i=e^{-(2i+3)}`$ and

```math
S=e^{-3}\left(\frac3{1-e^{-2}}+\frac{2e^{-2}}{(1-e^{-2})^2}\right)\lt\infty.
```

Uniform component laws with positive $`\delta`$ give an absolutely continuous prior of constant density $`1/(2\delta Z)`$ on the disjoint cluster intervals. Nevertheless $`\int\alpha^{-1}\,d\mu=\infty`$, since every component contributes at least $`1/[(1+\delta)Z]`$. This does not contradict §9.8: arbitrarily large relative gaps destroy a positive density envelope throughout an endpoint neighbourhood. Inside a sufficiently wide gap one can choose $`x`$ with no mass in $`(x,2x]`$, so its endpoint distribution function also has $`F(2x)=F(x)`$; a strict lower-growth premise would fail. If alternative weights satisfy $`c\,a_i/Z\leq w_i\leq C\,a_i/Z`$ for constants $`0\lt c\leq C\lt\infty`$ and the same component laws, then their measures and every policy cost satisfy the same two-sided comparison. Finiteness is preserved. The displayed $`S`$ criterion is not a classification for arbitrary unrelated weights. [sparse-cluster], [sparse-earlier-review]

For this continuous prior, adding a zero atom gives a different result: every policy for $`\mu_\theta=\theta\delta_0+(1-\theta)\mu`$, with $`0\lt\theta\lt1`$, has infinite expected count, even when redesigned for that mixture. For any fixed common policy, write $`C_\alpha`$ for its conditional expected count. On this section's positive report clock, the zero-history argument of §9.8 gives $`C_\alpha+C_0\geq\sum_{n\geq1}(1-\alpha)^n=(1-\alpha)/\alpha`$. If $`C_0=\infty`$, the zero atom already forces divergence. If $`C_0\lt\infty`$, integrating against $`\mu`$ and using its infinite inverse first moment forces $`\int C_\alpha\,d\mu=\infty`$. Nonnegative mixture linearity proves the claim without subtracting infinite quantities. The pure-zero endpoint $`\theta=1`$ is excluded. [sparse-cluster]

Endpoint atoms give a separate necessity route that does not require lower dyadic growth. The early-remainder report states that, for the same fixed-parameter, positive-time common-policy experiment and a finite prior measure on [0,1], a positive atom at zero together with finite expected count forces the punctured left inverse moment to be finite; a positive atom at one forces the reflected right moment. When both atoms are positive, finiteness of the punctured inverse-variance moment is also sufficient by the empirical bound. A one-sided atom does not impose the opposite moment condition. The report's finite-measure argument retains total mass M in AF≤M min(A,F), rather than importing a probability-only estimate. These are reported actual-process theorem scopes, not new inspection or execution of the named EndpointAtoms implementation. They complement the density-growth criterion and explain why adding a positive endpoint component to a sparse good prior can destroy finite expectation, while the pure endpoint prior itself remains good. [AFTER3384-NINTH25-206](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/early_remaining/REPORT.md#L65-L79)

For later atomic examples it is useful to retain the sharper source bound $`C_\infty\leq256S/Z`$ for $`\nu_i=\delta_{a_i}`$. An ordinary derivation makes its scope explicit. On a word with $`k`$ ones, the unnormalized scores $`a_i^{k+1}(1-a_i)^{n-k}`$ are unimodal along the ordered support. Consequently the adjacent-minimum inequality above becomes equality. For adjacent parameters $`a`$ and $`b\leq a/2`$, summing over all words gives

```math
\sum_w\min(aP_a(w),bP_b(w))
 \leq\min\{b,\sqrt{ab}\,\rho^n\},
\qquad
\rho=\sqrt{ab}+\sqrt{(1-a)(1-b)}.
```

The identity for $`1-\rho`$ as half the sum of two squared square-root differences gives $`1-\rho\geq a/32`$, because $`\sqrt{b/a}\leq1/\sqrt2\leq3/4`$. We may weaken this to $`\rho^n\leq e^{-na/64}`$. A decreasing-function integral bounds its positive-time sum by

```math
\int_0^\infty\min\{b,\sqrt{ab}e^{-at/64}\}\,dt
 =64\frac ba\left(1+\frac12\log(a/b)\right)
 \leq256\frac ba\log(a/b).
```

Sum over adjacent pairs and divide by $`Z`$. This proof uses the weights proportional to the support locations and the attained classical Bayes selector. It neither supplies an algorithm for exact infinite maximization nor licenses adjacent-minimum equality for arbitrary weights. [sparse-crossover], [sparse-nonconvex-review]

#### Atomic power weights and the actual expected count

The atomic case also admits an exact extension to power weights. Keep $`0<\varepsilon\leq1/4`$, $`0<a_i\leq1/2`$ and $`a_{i+1}\leq a_i/2`$, and fix any real $`p>0`$. Put

```math
Z_p=\sum_{i\geq0}a_i^p,
\qquad
\mu_p=Z_p^{-1}\sum_{i\geq0}a_i^p\delta_{a_i},
\qquad
S_p=\sum_{i\geq0}\frac{a_{i+1}^p}{a_i}
                 \log\frac{a_i}{a_{i+1}}.
```

Half-separation makes $`Z_p`$ finite and positive. For adjacent support points define the unnormalized word overlap

```math
B_{i,p}(n)=\sum_{k=0}^n\binom nk
\min\left\{
a_i^p a_i^k(1-a_i)^{n-k},
a_{i+1}^p a_{i+1}^k(1-a_{i+1})^{n-k}
\right\}.
```

On the positive report clock, the optimal actual expected failure count is attained and equals

```math
C_\infty(\mu_p)=\frac1{Z_p}\sum_{n\geq1}\sum_{i\geq0}B_{i,p}(n).
```

The infimum ranges over all measurable real-report policies using the full ordered history and an independent seed with any fixed probability law. One deterministic policy attains it. At a word with $`k`$ ones, the scores $`a_i^p a_i^k(1-a_i)^{n-k}`$ form a positive summable sequence with an attained mode. Concavity of $`(p+k)\log x+(n-k)\log(1-x)`$ gives the two monotone sides needed for adjacent-minimum equality. A report can be accepted at at most one support point; reporting $`1/2+\varepsilon a_i`$ at a modal point attains the conditional minimum. Choosing such a mode at each finite word gives one coherent deterministic policy for all times. This is a classical existence argument; it supplies no effective algorithm for exact maximization over the infinite support.

The overlap lifetime has the explicit bounds

```math
\frac{p e^{-p}}{4Z_p}S_p
\ \leq\ C_\infty(\mu_p)
\ \leq\ \frac{128(p+1)}{Z_p}S_p.
```

For the lower estimate, fix adjacent points $`u=a_i`$, $`v=a_{i+1}`$, put $`L=\log(u/v)`$, and let $`X=pL/(2u)`$. For each integer $`0\leq n\leq\lfloor X\rfloor`$, the inequalities $`\log(1-x)\geq-2x`$ for $`0\leq x\leq1/2`$ and $`v\log(u/v)\leq u`$ imply

```math
u^p(1-u)^n\geq v^p,
\qquad
v^p(1-v)^n\geq v^p e^{-p}.
```

The all-zero-word overlap is therefore at least $`v^p e^{-p}`$. Shifting from $`n`$ to $`n+1`$ loses at most a factor of two, because $`1-u,1-v\geq1/2`$. There are $`\lfloor X\rfloor+1\geq X`$ starting indices, so their genuine positive-time contributions total at least $`(p e^{-p}/4)(v^p/u)L`$.

For the upper estimate set

```math
s=\frac1{4(p+1)L},\qquad
A_s=u^s v^{1-s}+(1-u)^s(1-v)^{1-s}.
```

Since $`L\geq\log2\geq1/2`$, we have $`0<s\leq1/2`$. The square-root affinity deficit is $`1-A_{1/2}\geq u/32`$; convexity in $`s`$ gives $`1-A_s\geq su/16`$. Applying $`\min(A,B)\leq A^sB^{1-s}`$ to each weighted word likelihood and summing by the binomial theorem gives

```math
B_{i,p}(n)\leq v^p
 \exp\!\left(\frac{p}{4(p+1)}\right)A_s^n
 \leq2v^p A_s^n.
```

Thus $`\sum_{n\geq1}B_{i,p}(n)\leq2v^p/(1-A_s)\leq128(p+1)(v^p/u)L`$. Summing both bounds over adjacent pairs and dividing by $`Z_p`$ proves the displayed comparison using only nonnegative sums, including when they diverge.

Thus there exists an allowed policy with finite expected lifetime count exactly when $`S_p`$ is finite. If $`S_p`$ diverges, every allowed policy has infinite expected count. At $`p=1`$ the upper bound is the preceding $`256S/Z`$ bound, and the atomic lower bound becomes $`S/(4eZ)`$.

The exact proof source constructs the Bernoulli product stream conditional on one fixed latent index, takes its product with the independent seed law, derives finite-word cylinder masses and report measurability, and proves the expectation identity by nonnegative integration. The accompanying contract probe expands the literal law and count, verifies that only acquired receipt positions enter a report, and shows that clipping reports to $`[0,1]`$ preserves the finiteness criterion. The set of one positions retains the ordered word; it is not replaced by its cardinality for competing policies. The ordinary observation transport below relates this direct Bernoulli-product representation to the uniform-innovation interface. An optional time-zero report adds at most one and is not included in the displayed exact identity. This power-weight theorem concerns strictly positive atomic support; cluster spread and added endpoint atoms require their separate arguments. [ProcessExpectation](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/f428c83592fbda3cb3297f4fcebd0e067e4e8bfbfecb646ce3a059947479da4c.lean), [ProcessContractProbe](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/027ca9df3825b18c022bf5a6d4cfddcd44677598f78adc16d212a49796fadbf6.lean).


#### Strict width, the critical width, and the shape of a component

The narrow-width criterion extends to every $`0\leq\delta\lt\varepsilon`$ with $`\delta\leq1/16`$, but the report and finite-head treatment must change. Set

```math
q_i^*=\frac12+\varepsilon a_i(1-\delta\varepsilon),
\qquad R=\frac{\varepsilon-\delta}{2\varepsilon}.
```

The two worst endpoint excesses coincide:

```math
D_0((1-\delta)a_i,\varepsilon,q_i^*)
 =D_1((1+\delta)a_i,\varepsilon,q_i^*)
 =\varepsilon a_i\{\delta-\varepsilon+
                 \varepsilon a_i(1-\delta\varepsilon)^2\}.
```

For $`a_i\leq R`$ this is at most $`-\varepsilon a_i(\varepsilon-\delta)/2`$, so the entire tail cluster is accepted. Let $`H`$ be the first index with $`a_H\leq R`$. Use the same observable selector $`J_n`$; when $`J_n\lt H`$ report the empirical repair $`1/2+\varepsilon H_n`$, and otherwise report $`q_{J_n}^*`$. The true index appears only in the proof, not in the rule. [sparse-width]

A useful empirical constant follows directly from the same moment bound. Put $`v=\alpha(1-\alpha)`$, $`m=\varepsilon^2v`$ and $`d=\varepsilon(H_n-\alpha)`$. The excesses of the empirical report are

```math
-m+(1+2\alpha\varepsilon)d+d^2,
\qquad -m-(1-2\alpha\varepsilon)d+d^2.
```

If $`|H_n-\alpha|\leq\varepsilon v/2`$, then $`|d|\leq m/2`$; the absolute linear coefficients are at most $`3/2`$ and $`m\leq1/64`$, so both expressions are negative. Chernoff with $`t=\pm\varepsilon/4`$ bounds the failure probability by $`2e^{-n\varepsilon^2v/16}`$. Hence

```math
\mathbb E_\alpha\sum_{n\geq1}e_n(\mathrm{emp})
 \leq\frac{32}{\varepsilon^2\alpha(1-\alpha)}.
```

This is an additional pointwise estimate with its proof, not a change to the separately derived constants in §9.8. Define

```math
M_{\mathrm{head}}=\sum_{i\lt H}\frac{a_i}Z
       \int\frac{d\nu_i(\alpha)}{\alpha(1-\alpha)}.
```

Charge a wrong selected index to the already proved classification bound, and charge a correctly selected head index to the empirical bound. The result is

```math
C_\infty(\mu)\leq\frac{30000S}Z+
                         \frac{32M_{\mathrm{head}}}{\varepsilon^2}.
```

For the minimal head, each head parameter is at least $`15R/16`$ and at most $`17/32`$. Thus $`M_{\mathrm{head}}\leq512/(225R)`$, and the additive term is at most $`32768/[225\varepsilon(\varepsilon-\delta)]`$. It diverges as $`\delta`$ approaches $`\varepsilon`$; no uniform limit at the boundary is asserted. The preceding zero-word lower bound still applies, so finiteness is equivalent to $`S\lt\infty`$ throughout this strict-width class. [sparse-width], [sparse-final-extension]

The boundary $`\delta=\varepsilon`$ is sharp for a theorem uniform over all component shapes. More generally, whenever $`\varepsilon\leq\delta\leq1/16`$, an allowed component may give half its mass to each of

```math
\ell_i=(1-\varepsilon)a_i,\qquad u_i=(1+\varepsilon)a_i.
```

No real report accepts both. With $`t=q-1/2`$ and $`s_i=\varepsilon a_i(1-\varepsilon^2)\gt0`$, acceptance of the lower point gives $`t+t^2\leq s_i`$, whereas acceptance of the upper gives $`t-t^2\geq s_i`$. Their combination forces $`t=0`$ and then contradicts positivity of $`s_i`$. Strict positivity of the disturbance matters: at $`\varepsilon=0`$, the common report $`q=1/2`$ is accepted for every parameter. For every fixed seed and zero prefix at least one member of each pair fails. Its weighted risk is at least $`a_i(1-u_i)^n/(2Z)`$. The positive-time geometric sum is

```math
\frac{1-u_i}{2(1+\varepsilon)Z}\geq\frac3{20Z}.
```

Every one of infinitely many components therefore contributes a fixed positive amount, and every policy has infinite expected cost. This argument is within each pair; it needs no false claim that reports cannot be shared across different pairs. [sparse-width], [sparse-width-review]

The same failure can be absolutely continuous, with no endpoint atom. Put $`h_i=\varepsilon a_i^2/16`$ and place half of each component uniformly on each strip $`[\ell_i,\ell_i+h_i]`$ and $`[u_i-h_i,u_i]`$. If one report accepted a point in both strips, acceptance of an upper-strip point would give $`t\geq3\varepsilon a_i/4`$. Adding the most favourable endpoint inequalities would instead give $`t^2\leq\varepsilon h_i=\varepsilon^2a_i^2/16`$, a contradiction. At least one entire strip is rejected. On a zero word its likelihood is at least $`(1-u_i)^n`$, so the same divergent lower bound applies.

In contrast, a uniform law on each **whole** critical interval has a finite-cost witness whenever $`S`$ is finite. Assume $`\delta=\varepsilon\leq1/16`$, and first consider a tail centre $`a\leq1/8`$. Write

```math
\ell=(1-\varepsilon)a,\quad u=(1+\varepsilon)a,\quad
s=\varepsilon a(1-\varepsilon^2),\quad h=2\varepsilon^2a^2,
\quad W=4\varepsilon a^2,
\qquad q_L=\frac12+s-h,\quad q_R=\frac12+s+h.
```

The left report accepts $`[\ell,u-W]`$, and the right report accepts $`[\ell+W,u]`$. The four extreme excesses are

```math
D_0(\ell,q_L)=s^2-h-2sh+h^2,
\quad D_1(u,q_R)=s^2-h+2sh+h^2,
```

```math
D_1(u-W,q_L)=s^2+h-2sh+h^2-W\varepsilon(1-\varepsilon),
\quad D_0(\ell+W,q_R)=s^2+h+2sh+h^2-W\varepsilon(1+\varepsilon).
```

The suppressed middle argument in these four expressions is $`\varepsilon`$. For $`E=\varepsilon^2a^2`$, one has $`s^2\leq E`$ and $`2sh+h^2\leq E(4\varepsilon a+4\varepsilon^2a^2)\leq E`$. Also $`W\varepsilon(1-\varepsilon)\geq15E/4`$ and $`W\varepsilon(1+\varepsilon)\geq4E`$. All four excesses are nonpositive, and both reports are coherent. Since $`W\leq\varepsilon a/2`$, the accepted intervals overlap. [sparse-uniform]

Choose $`q_L`$ when $`H_n\leq a`$ and $`q_R`$ otherwise; equality chooses the left report. Only the two edge strips, of combined uniform mass $`4a`$, can suffer a wrong-side report. At either edge, choosing the wrong side requires a sample-mean deviation of at least $`\varepsilon a/2`$. The variance is at most $`5a/4`$; Chernoff with $`t=\pm\varepsilon/8`$ bounds that probability by

```math
e^{-11n\varepsilon^2a/256}\leq e^{-n\varepsilon^2a/32}.
```

The positive-time sum is at most $`32/(\varepsilon^2a)`$. Multiplication by the edge mass $`4a`$ gives $`128/\varepsilon^2`$ for the component average. Use the original scale selector, the empirical report for selected centres above $`1/8`$, and this two-report rule for selected tail centres. The classification, head and local edge costs give

```math
C_\infty(\mu)\leq\frac{30000S}Z+
       \frac{128}{\varepsilon^2}+
       \frac{32M_{\mathrm{head}}}{\varepsilon^2}.
```

With the minimal head $`H\leq2`$, head parameters lie in $`[15/128,17/32]`$, so $`M_{\mathrm{head}}\leq4096/225`$. The additive bound is therefore $`[128+131072/225]/\varepsilon^2`$. The universal spacing lower bound proves necessity of $`S\lt\infty`$. Uniform whole intervals and thin endpoint strips thus have opposite answers at exactly the same critical width and with the same component weights. Width alone does not determine the answer. The minimal-head constants are the final extension; the earlier width and uniform editions are retained as predecessors, not silently treated as identical source text. [sparse-uniform], [sparse-final-extension], [sparse-width-previous], [sparse-uniform-previous]

#### Endpoint contamination has an exact finite-horizon increment

For this paragraph take an atomic prior $`\mu=\sum_iw_i\delta_{a_i}`$ on a half-separated positive support, with arbitrary positive weights summing to one. Write $`s=1-\theta`$ and $`\mu_\theta=\theta\delta_0+s\mu`$. Distinct positive atoms, and zero versus any positive atom, cannot share an accepted report. Word by word, the least maximizing posterior atom gives one policy that minimizes all horizons. The only word whose score acquires an endpoint contribution is $`0^n`$. If

```math
M_n=\max_i w_i(1-a_i)^n,
```

then the exact identity is

```math
C_N(\mu_\theta)=sC_N(\mu)+D_N(\theta),
\qquad D_N(\theta)=\sum_{n=1}^N\min\{\theta,sM_n\}.
```

To see this, let $`A_n=\sum_iw_i(1-a_i)^n`$. The old zero-word error is $`A_n-M_n`$ and the new one is $`\theta+sA_n-\max(\theta,sM_n)`$. Subtract $`s(A_n-M_n)`$; every other word's error simply scales by $`s`$. Summability ensures that the maximum is attained. This identity is valid for $`\theta=0,1`$ as well; both endpoints have $`D_N=0`$. In particular $`0\leq D_N\leq\theta N`$ and $`|C_N(\mu_\theta)-C_N(\mu)|\leq\theta N`$. The increment is not the total cost: the known pure-zero model at $`\theta=1`$ has cost zero. [sparse-crossover]

For $`0\lt\theta\lt1`$ define the finite threshold

```math
T_\theta=\max\left(\{0\}\cup
 \left\{\frac{\log(sw_i/\theta)}{-\log(1-a_i)}:sw_i\gt\theta\right\}\right),
\qquad m=\lfloor T_\theta\rfloor.
```

Only finitely many weights can exceed $`\theta/s`$. For $`n\leq m`$ the endpoint contribution is the smaller score, and beyond $`m`$ every positive-atom score is smaller. Therefore

```math
D_N(\theta)=\theta\min(N,m)+s\sum_{n=m+1}^N M_n,
```

with an empty tail understood as zero. If $`T_\theta`$ is an integer, equality of the scores makes either expression agree at that time. This is the exact crossover, not a universal multiple of $`1/\theta`$.

For weights $`w_i=a_i/Z`$, the inequality $`-\log(1-a_i)\geq a_i`$ gives $`\theta T_\theta\leq s/(eZ)`$. Even a matching positive lower constant is false. For the exponential-square support put $`t_i=\sqrt{a_i a_{i+1}}`$ and $`\theta_i=t_i/(Z+t_i)`$. The eligible support locations are precisely $`a_j\geq a_i`$. For large $`i`$, $`x\mapsto\log(x/t_i)/x`$ decreases on that range, so

```math
\theta_iT_{\theta_i}\leq
\frac{\sqrt{r_i}\log(1/r_i)}{2(Z+t_i)}\longrightarrow0.
```

The support gaps can therefore move the crossover far below the nominal inverse-contamination scale.

There is also a uniform support-count description for $`w_i=a_i/Z`$. Set $`t=\theta Z/s`$ and

```math
L_N=\frac{s}Z\sum_{a_i\leq t}(1-a_i)\{1-(1-a_i)^N\},
\qquad
K(N,t)=\#\{i:1/N\leq a_i\leq t\}.
```

The full small-atom zero-word mass is unavoidable: if the endpoint wins, all small atoms fail; if a positive atom wins, its score is no greater than the endpoint score when it is small, so replacing it by that endpoint score still covers the small-atom sum. Consequently

```math
L_N\leq C_N(\mu_\theta)
 \leq sC_N(\mu)+L_N+\frac{s}Z(2+4\log2).
```

For the upper bound use $`\min(t,\max_i x_i)\leq\sum_i\min(t,x_i)`$. At a head location $`a_i\gt t`$, the decreasing-function integral gives

```math
\sum_{n\geq1}\min\{t,a_i(1-a_i)^n\}
 \leq\frac{t}{a_i}\{1+\log(a_i/t)\}.
```

There is at most one location in each half-open band $`[2^kt,2^{k+1}t)`$. Summing the bounds $`2^{-k}[1+(k+1)\log2]`$ gives $`2+4\log2`$. At the small locations the geometric sum is exactly the term defining $`L_N`$.

Let $`Q_N=ZL_N/s`$. Locations below $`1/N`$ contribute less than $`N\sum_{a_i\lt1/N}a_i\leq2`$. Each of the $`K`$ remaining locations contributes at most one. Its deficit from one is at most $`a_i+e^{-Na_i}`$; the sum of the first terms is at most one, and the numbers $`Na_i\geq1`$ are separated by factors of at least two, so the exponential terms sum to less than one. Hence

```math
K(N,t)-2\leq Q_N\leq K(N,t)+2.
```

If $`B=C_\infty(\mu)\lt\infty`$, the resulting two-sided bound is

```math
\frac{s}Z\{K(N,t)-2\}\leq C_N(\mu_\theta)
 \leq sB+\frac{s}Z\{K(N,t)+4+4\log2\}.
```

For $`a_i=e^{-(i+1)^2}`$ this count is exactly

```math
K(N,t)=\max\{0,A(N)-H(t)+1\},\qquad
A(N)=\lfloor\sqrt{\log N}\rfloor,
\quad H(t)=\max\{1,\lceil\sqrt{\max(0,\log(1/t))}\rceil\}.
```

The formula includes $`N=1`$ and equality at either support boundary. For fixed $`0\lt\theta\lt1`$,

```math
\frac{C_N(\mu_\theta)}{\sqrt{\log N}}\longrightarrow\frac{1-\theta}Z.
```

For jointly varying $`\theta,N`$, retaining the integer $`K`$ gives the more precise statement $`C_N=(s/Z)K+E`$ with $`-2s/Z\leq E\leq sB+s(4+4\log2)/Z`$. The uncontaminated lifetime cost is finite, while every fixed interior contamination weight has infinite lifetime cost. Thus taking $`N\to\infty`$ and then $`\theta\downarrow0`$ gives a different answer from taking those limits in the reverse order. This example concerns this sparse family; it does not overturn the endpoint-atom plus Beta example in §9.8.

Two failed shortcuts clarify the proof. On support $`(1/2,1/4,1/8)`$ with weights $`(9/20,1/10,9/20)`$, the one-zero scores are $`(9/40,3/40,63/160)`$. Their sum minus their maximum is $`3/10`$, whereas the sum of adjacent minima is $`3/20`$. Arbitrary weights do not have the unimodality needed for equality. Nor can an empirical zero be assigned an unspecified nearest positive support point: that infimum need not be attained. The explicit positive floor and the correctly restricted atomic equality above avoid those failures. [sparse-crossover], [sparse-earlier-review]

#### Interior contamination and a nonconvex finite-cost domain

An endpoint atom is not essential to instability. Let $`\mu`$ be the centre prior on the exponential-square support and let $`\sigma`$ use the incompatible critical pairs, or the two thin continuous strips, at the same centres and weights. The former has a finite-cost policy and every policy for the latter has infinite expected count. For $`0\lt\theta\leq1`$,

```math
\widetilde\mu_\theta=(1-\theta)\mu+\theta\sigma
\quad\Longrightarrow\quad
C_\infty(\widetilde\mu_\theta)=\infty,
\qquad
\|\widetilde\mu_\theta-\mu\|_{\mathrm{TV}}\leq\theta,
```

where total variation is the supremum over measurable events. For each policy, linearity of the nonnegative prior integral gives a contribution $`\theta\cdot\infty`$ from $`\sigma`$. This also covers a policy redesigned for that particular mixture. Every new parameter is within relative distance $`\varepsilon`$ of a centre; no mass is placed at zero or one. For $`\varepsilon\leq1/16`$, a fully absolutely continuous version mixes the finite-cost uniform whole critical clusters with the divergent thin strips inside those same intervals. Both the positive and negative components can therefore be continuous, with unchanged cluster locations and weights. [sparse-interior], [sparse-final-extension]

At each finite horizon, every fixed policy's cost function lies in $`[0,N]`$, so total variation gives

```math
|C_N(\widetilde\mu_\theta)-C_N(\mu)|\leq\theta N.
```

Apply the bound to policies approaching either infimum; an optimal-policy existence assertion is unnecessary. This finite-horizon continuity and the infinite-cost jump are compatible. The exact minimum-of-two-scores crossover formula in the endpoint case is not asserted for interior contamination.

There is a stronger two-prior example. Choose half-separated centres with $`S\lt\infty`$ and $`(1+\varepsilon)a_0\leq1/2`$; for example $`a_i=(1/2)e^{-(i+1)^2}`$. Define

```math
b_i^-=(1-\varepsilon)a_i,\qquad b_i^+=(1+\varepsilon)a_i,
\qquad Z_\pm=(1\pm\varepsilon)Z,
\qquad
\mu^\pm=\sum_i\frac{b_i^\pm}{Z_\pm}\delta_{b_i^\pm}
       =\sum_i\frac{a_i}Z\delta_{b_i^\pm}.
```

Both one-sided priors are half-separated atomic families with the same ratios $`r_i`$. The atomic criterion supplies finite budgets $`256S/[(1-\varepsilon)Z]`$ and $`256S/[(1+\varepsilon)Z]`$, respectively. Yet every proper mixture

```math
\mu_\theta=\theta\mu^-+(1-\theta)\mu^+,
\qquad 0\lt\theta\lt1,
```

has infinite cost for every allowed policy. The incompatible pair at scale $`i`$ contributes on $`0^n`$ at least

```math
\min(\theta,1-\theta)\frac{a_i}Z(1-b_i^+)^n.
```

Its lifetime sum is at least $`3\min(\theta,1-\theta)/(10Z)`$. Summing over infinitely many scales proves divergence. Equivalently, if one policy had finite cost for a proper mixture, nonnegative linearity would make its costs finite under both side priors, and therefore under their balanced mixture, contradicting the same pair bound. This alternative avoids subtracting infinite quantities. [sparse-nonconvex-review]

The two side supports are disjoint: $`b_{i+1}^+\leq(1+\varepsilon)a_i/2\lt(1-\varepsilon)a_i=b_i^-`$. Thus $`\|\mu_\theta-\mu_\phi\|_{\mathrm{TV}}=|\theta-\phi|`$, with the minus-support event attaining the bound. The domain of priors admitting a finite expected count is neither convex nor open in total variation. Each fixed-policy lifetime cost is a nonnegative linear functional of the prior, and their infimum is concave in the extended sense; concavity does not make its finite-value domain convex.

If a truthful side tag is supplied before the first report, the policy can select the appropriate finite-cost side rule and has a finite mixture budget. That tag is informative about the latent parameter and changes the observation contract. It cannot be replaced by an independent private seed. The negative theorem already includes adaptive switching, randomized strategies and policies using the full ordered prefix.

Nor does the divergence contradict almost-sure eventual acceptance. At every fixed interior parameter the empirical report eventually enters a positive literal-acceptance neighbourhood by the strong law, as in §9.8. Integrating this probability-one statement against the bad mixture still gives finitely many failures almost surely. Their expected number is nevertheless infinite. Finite expectation, almost-sure finiteness and a uniform deterministic cutoff remain three different claims.

#### Transport must preserve the acquired process and the literal count

The prior comparisons above should all be interpreted on one actual experiment. A latent-index distribution and its real-parameter pushforward can have the same parameter integrals without yet identifying two policy interfaces. The source sequence first established the prior pushforward and literal score identities, and later supplied the full observation-and-policy transport. Those are distinct obligations. [sparse-paired-review], [sparse-transport-review]

For a fixed $`\alpha\in[0,1]`$, the threshold map $`u\mapsto\mathbf1\{u\leq\alpha\}`$ pushes uniform measure to the Bernoulli law of parameter $`\alpha`$. Applied coordinatewise to an independent uniform stream, it gives the Bernoulli product law on every finite cylinder, hence on the sigma algebra of complete bit streams. Equality of one-time marginals alone would not prove that result. No invertible map of paths is needed: the unobserved innovation magnitudes are discarded.

The actual-process probes refine this law statement at two useful boundaries. Their finite-word payoff formula integrates the Bernoulli word weights against the original latent prior and integrates out the independent seed; it is stated for arbitrary observable nonnegative word payoffs and permits continuous Borel priors, not just atoms. For a half-and-half prior on parameters 1/4 and 3/4, two observed ones have probability 5/16, rather than the 1/4 obtained by independently redrawing a mean-1/2 parameter at each receipt. Reports factor through the observed word and seed, and total failures count the literal nonacceptance indicator at positive sample indices. Finally, at parameter zero the exceptional all-zero innovation path yields true bits under the nonstrict threshold, although that finite-word event has probability zero. Thus endpoint constancy is almost sure, not universal over innovation paths. These are dependency-relative source probes and ordinary finite calculations, not a fresh process execution. [SUB-P21-184](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/70f0bebecfce10453b2db25c5ecfdd1e52641efee99cd98deb2c037e97359441/EndpointActualProcessProbes.lean#L11-L55) [SUB-P21-184](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/70f0bebecfce10453b2db25c5ecfdd1e52641efee99cd98deb2c037e97359441/EndpointActualProcessProbes.lean#L60-L104)

A word of fixed length $`n`$ can also be encoded by the set of its one positions. The pair consisting of that set and $`n`$ recovers the ordered word, so composing a policy with this encoding preserves every history-dependent decision. Replacing the set by its cardinality would be a different claim: words such as 01 and 10 have equal counts but a position-sensitive policy may distinguish them. This is why the full transport uses positions, even though the particular empirical selector later uses only counts.

Transport the policy by the measurable history map while retaining the same time and independent seed. At each actual sample point, its old and new reports then coincide, and substitution in the two literal excesses gives equality of the stage indicators. Nonnegative infinite sums give equality of the total counts without an integrability premise. The stream pushforward identifies their conditional expectations. Finally, if $`\alpha=f(i)`$ is drawn from a normalized latent distribution, push that distribution forward, expand the resulting countable mixture, and use Tonelli together with seed independence. This identifies the unconditional expected count on the common real-parameter, seed and uniform-innovation space.

That order matters: prove the stream law and actual readout first, then integrate the actual parameter map. Replacing $`f`$ by a constant would generally change the inverse moment and the cost even if one retained similar-looking symbolic formulas. Neither a correct parameter marginal alone nor an assumed conditional-loss equation supplies the full policy transport. Conversely, a forward measurable map is sufficient; recovery of the unused uniform magnitudes is not required. On the common interface, all-policy lower bounds still cover policies redesigned after the prior changes. [sparse-transport-review]

#### A finite observation loss cannot represent this literal indicator

There is a precise obstruction to importing an observed-symbol loss theorem directly into this example. If a finite family has strictly positive weights $`p(w)`$, a common nonnegative table $`\ell(w)`$ satisfies

```math
\sum_w p(w)\ell(w)=0\quad\Longrightarrow\quad
\ell(w)=0\text{ for every }w.
```

Normalization of $`p`$ is unnecessary. The same table then has zero weighted sum under every other finite weight family. Interior Bernoulli laws give positive probability to every word of each fixed finite length.

Take $`\varepsilon=1/4`$ and $`q=9/16`$. At $`\alpha=1/4`$ both excesses equal $`-3/256`$, so the literal failure indicator is zero. At $`\alpha=1/2`$, the excesses are $`-23/256`$ and $`9/256`$, so the indicator is one. A common nonnegative loss on the next bit, or on any fixed finite future word, cannot have expectations equal to those two literal values: the first zero expectation forces every entry to vanish. A signed next-bit table with values $`(-1,3)`$ does have expectations zero and one, respectively. Adding a constant to make it nonnegative adds a per-stage baseline and destroys the zero-loss and finite-total-cost contract. At an endpoint, some word probabilities vanish, so the full-support premise is substantive. [sparse-observation-review]

The retained two-weight FiniteAuditRepair variant has a different literal-report defect: report(false) and report(true) are both defined as 11/16. Since the target predicate depends on the action only through that report, its filtered Boolean target cannot be a singleton. Its own displayed squared-loss expression gives excessZero(1/4,1/4,11/16)=37/256, not the claimed matching value −3/256. Accordingly the singleton-action identification used by its eventual strict-improvement proof, and the matching/crossed report claims, cannot be credited for these bytes. The action-blind law-transfer and budget expressions still describe the intended architecture, but they do not repair this report definition. No imported body or compiler outcome is inferred. [NEXT-R11-019](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1ec01412e9e58f175cf6bc1cd6bdbf38024ecdf6a50e24dc35476db7985124d2/FiniteAuditRepair.lean#L13-L67) [NEXT-R11-019](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/1ec01412e9e58f175cf6bc1cd6bdbf38024ecdf6a50e24dc35476db7985124d2/FiniteAuditRepair.lean#L120-L162)

A different retained FiniteAuditRepair variant keeps reports 9/16 and 11/16 but sets both hidden weights to 1/2. Its kernels and target sets are therefore identical across the two Boolean labels, contradicting the stated kernel-identification and opposite-singleton target conclusions. For its displayed squared-loss comparisons, the two reports have excess pairs (−23/256,9/256) and (17/256,−15/256), so each fails one vertex. The common coherent report 5/8 instead has excess −1/64 at both vertices for both labels, contradicting the advertised absence of a common static repair. This weight-collapse defect is separate from the equal-report defect above; the downstream recursive-winning and adaptive-repair claims cannot be credited for these bytes. These are definition-level and exact rational comparisons, not an observed compiler rejection. [SUB250-C9-044](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/55f4725a4a8359acd99bbc40586ba3d7e787ca7df7cd6482f3d21125ef7bad3b/FiniteAuditRepair.lean#L13-L95) [SUB250-C9-044](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/55f4725a4a8359acd99bbc40586ba3d7e787ca7df7cd6482f3d21125ef7bad3b/FiniteAuditRepair.lean#L120-L162)

A separate uninformative-kernel Mutation has a normalization failure before its actual-law conclusion: every Boolean outcome receives weight 1/3, so each two-outcome row sums to 2/3 rather than the stated one. Positivity still leaves the support unchanged, and the source's recursive-winning contradiction uses the imported opposing literal targets. But the no-shared-policy statement passes the false normalization declaration into actionLaw and its policy-equivalence theorem. The comment describing fair audit bits cannot turn these subprobability rows into the required probability kernel. This local arithmetic mismatch is distinct from the equal-report and equal-weight variants above; no import, runtime or compiler result is inferred. [NEXT250-T25-065](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8abb15642e7f10f76e3afb4416b09726cbaf8ad8bc04816aa6556b259500875e/Mutation.lean#L9-L19) [NEXT250-T25-065](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8abb15642e7f10f76e3afb4416b09726cbaf8ad8bc04816aa6556b259500875e/Mutation.lean#L21-L50)

Hutter's *General Loss Bounds for Universal Sequence Prediction* studies a common nonnegative bounded loss attached to the observed outcome and the chosen decision; its binary loss bound transfers finite known-law cumulative loss to the Bayes mixture under its hypotheses. The later *Optimality of Universal Bayesian Sequence Prediction for General Loss and Alphabet* develops the broader alphabet-and-loss framework. These are relevant antecedents, but the parameter-indexed literal zero-one indicator above has just failed that common finite-observation-loss representation. A Bayes mixture of the two sequence laws may dominate both without supplying the missing loss interface. [sparse-hutter-2001], [sparse-hutter-2003]

The obstruction concerns that exact nonnegative finite-observation representation. It does not refute proper scoring, posterior convergence, parameter estimation, a signed or approximate loss, a different feedback model, an infinite-stream observation, or every possible indirect reduction. It is not a dispute about finite versus countable model classes. The sources retain that limited comparison rather than claiming a contradiction with universal prediction.

#### An exact rational witness and its interface limits

The preceding real-logarithm selector is an ordinary mathematical construction. An effective version can avoid logarithms, floating point, integration over the component laws, the normalizer $`Z`$ and an infinite posterior maximization. Assume first that each $`a_i`$ and the next centre can be computed exactly as positive rationals with the stated half-separation. Let $`m_i`$ be the least integer $`m\geq1`$ with $`2^m r_i\geq1`$. Then

```math
2^{-m_i}\leq r_i\lt2^{-(m_i-1)},\qquad
L_i\leq m_i\leq4L_i.
```

Use rational boundaries

```math
b_i=a_i\min\left\{\frac34,
       \max\left\{\frac32r_i,\frac1{128m_i}\right\}\right\}.
```

They retain $`(3/2)a_{i+1}\leq b_i\leq(3/4)a_i`$ and the same factor-two decrease. The earlier classification calculation applies, now with

```math
\frac{a_{i+1}}{b_i}\leq(512+8/3)r_iL_i,
\qquad
\exp\left(-\frac{3a_i}{320b_i}\right)
 \leq e^{-1/(160r_i)}+e^{-6m_i/5}\leq81r_i.
```

The first exponential is at most $`80r_i`$ using $`e\geq2`$; the second is at most $`2^{-m_i}\leq r_i`$. Since $`\sum r_i\leq2S`$, the total coefficient is bounded by

```math
101(512+8/3)+\frac{1616}{15}\,162
 =\frac{1041512}{15}\lt70000.
```

Thus replace $`30000S/Z`$ by $`70000S/Z`$ in the strict-width and uniform-critical positive bounds; their head and edge terms are unchanged. The input promises remain different: strict width allows arbitrary component laws, while the critical-width rule requires a uniform law on the entire cluster. A finite observed word does not verify either prior promise. [sparse-effective-theorem], [sparse-rational-contract]

For the concrete rational family

```math
a_i=2^{-(i+1)^2},\qquad r_i=2^{-(2i+3)},\qquad m_i=2i+3,
\qquad S=\frac{11}{18}\log2,\qquad \frac12\leq Z\leq\frac47,
```

the bounds are explicit. This is a dyadic-square family, distinct from the exponential-square example above. Its inverse first moment is again infinite. At a valid input $`n\geq1`$, $`0\leq k\leq n`$, use $`x=\max(k/n,1/n)`$ and select the least $`i`$ with $`x\gt b_i`$. With

```math
B=(n-1).\mathrm{bit\_length}()=\lceil\log_2 n\rceil,
```

half-separation gives $`a_B\leq2^{-B-1}`$, hence $`b_B\leq3/(8\cdot2^B)\lt1/n\leq x`$. The finite search through indices $`0,\ldots,B`$ always terminates. Equality at a boundary proceeds to the next index. In strict-width mode, a selected centre above $`R`$ uses the empirical report and equality at $`R`$ belongs to the tail. In uniform-critical mode, selected centres above $`1/8`$ use the empirical report; a tail empirical mean equal to its centre chooses the left report.

For a general rational ratio, integer bit lengths give a bracket of two consecutive candidate ranks, and an exact shifted-integer comparison decides $`m_i`$. The word route counts the acquired bits and calls the same count core. For this symmetric rule, a truthful count pair and the corresponding ordered word give the same output. The count API does not establish that the caller acquired or truthfully summarized $`n`$ observations; the general history transport above still preserves positions. In the dyadic family, the search uses at most $`\lceil\log_2n\rceil+1`$ candidates, the largest centre denominator has bit length of order $`(\log n)^2`$, and reading a word takes order $`n`$ operations. Arithmetic also depends on the bit lengths of $`\varepsilon`$ and $`\delta`$. These are finite-input termination and representation statements, not unit-cost arithmetic on arbitrary integers or a physical real-time guarantee.

The historical implementation sequence made three consequential distinctions. First, the initial guarded interfaces admitted word lengths from 1 to 1,000,000, count and parameter components up to 4096 bits, and decimal components up to 1234 digits. They required actual integers rather than booleans, exact rational parameters, valid ranges and the appropriate mode promise. These interfaces implement a bounded restriction of the rule. They do not supply a policy on every positive reporting time. Merely switching to the empirical report beyond a fixed cap would not prove a finite budget for a prior whose inverse moment diverges. The first independent review accordingly retained a partial verdict. [sparse-candidate1-review], [sparse-rational-contract]

Second, the later typed cores `decide_counts_unbounded` and `decide_word_unbounded` removed preset length, integer and rational caps, and the word route called the uncapped count core directly. Their exact finite-input termination gives the infinite report family in the mathematical sense. The old guarded APIs and command-line interface remain bounded restrictions, and the uncapped typed core does not promise unlimited memory, unlimited decimal transport or verification of the host interpreter. The source's scope clarification explicitly superseded the first version's insufficient bounded-core claim. [sparse-unbounded-scope], [sparse-unbounded-readme], [sparse-effective-theorem]

Third, removing mathematical caps did not repair a separate decimal-parser defect. With a host integer-string guard set to 640 decimal digits, the whole-string parser rejected the valid count $`n=10^{1000},k=0`$. That input has 1001 decimal digits and 3322 bits, within both advertised guarded caps, although it succeeded with the default guard of 4300. The report formulas were not falsified; the admitted transport domain was. A chunked output routine already worked under the 640-digit guard, including a 4711-digit denominator, so the original result had an input/output asymmetry. [sparse-parser-correction], [sparse-candidate1-review]

The corrected parser validates syntax and length, then accumulates decimal chunks of at most nine digits by $`V\leftarrow10^kV+c`$. Induction on chunks proves equality with the signed decimal value, including leading zeros. Denominator positivity, rational normalization and the advertised bit bounds are checked explicitly. The output routine applies the inverse base-$`10^9`$ decomposition. The correction preserves the host guard, including settings 640, 4300 and zero, and leaves the report formulas and guarded caps intact. It repairs the finite JSON interface; it does not turn that interface into an unlimited serializer. [sparse-rational-final-review]

A distinct test gap was also retained. The initial author's grid omitted the zero-width case, and a mutation replacing the strict-head comparison by its equality-inclusive counterpart survived that grid, even though the original comparison was correct. The independent default-mode check detected it, and the final revision added the missing coverage. A repaired test and parser do not retroactively turn the earlier partial review into a pass. The final candidate's exact version, historical test scope and the distinction between mathematical proof and Python execution are recorded with the source boundary below. [sparse-rational-final-review], [sparse-rational-review-readme]

Together these results distinguish four obligations: the literal target, the joint law of acquired observations, the prior-shape assumptions and the effective reporting interface. Finiteness of an expected error count does not certify a prior from samples, authenticate a normative source, establish a physical sensing process, or grant authority to act. The examples and algorithms make no field-wide novelty claim, and the source reviews do not by themselves qualify this new exposition.



<a id="receipt68-root-query-cost"></a>

### 9.11 The query cost of an authenticated root threshold

The provenance distinction in §9.4 separates one acquisition from its copies. A different question asks how many exact queries are needed to discover whether a finite input contains at least $`t`$ distinct root labels. The source result assumes that those labels are already canonical and authenticated. It does not solve authentication, infer evidential independence, or charge an additional verification cost for returning a label. Those assumptions are part of the oracle. [R68-S031]

Let the unknown input be an arbitrary partial matching $`M`$ in the complete bipartite graph $`K_{m,n}`$, together with a fixed label map $`\lambda:M\to\Lambda`$. A query to an edge returns either absence or the exact label of that positive edge. The target is $`|\lambda(M)|\ge t`$. The algorithm is deterministic and adaptive and must be correct on every input without error. In the nontrivial range

```math
1\le t\le\min(m,n),\qquad |\Lambda|\ge t,
```

the reported exact worst-case depth is

```math
B(m,n,t)=mn-\binom{t}{2}.
```

Its upper bound has a direct induction. Its lower bound is an oracle reduction to the previously asserted binary matching-cardinality theorem. That inherited theorem, and its still-open external mathematical and prior-art review, are part of the stated authority of the exact equality. The reduction below does not present a fresh independent proof of the binary lower bound. [R68-S031] [R68-S032] [R68-S033]

For the upper bound, keep the set of labels already found and let $`k`$ be the number of additional distinct labels still required. If $`k\le0`$, return true. If $`k>\min(m,n)`$ for the remaining rows and columns, return false. Otherwise scan one remaining row until a positive edge is found or all its at most $`n`$ entries have been queried. A row without a positive is deleted. A positive edge permits deletion of both its row and column because the input is a matching. A new label reduces $`k`$ by one; an old label does not.

Use the budget $`B(m,n,k)=mn-\binom{k}{2}`$ only in the feasible range, and budget zero for the terminal true or impossible-residual cases. If a residual demand remains feasible, the three branches satisfy

```math
\begin{aligned}
n+B(m-1,n,k)&=B(m,n,k),\\
n+B(m-1,n-1,k)&=B(m,n,k)-(m-1),\\
n+B(m-1,n-1,k-1)&=B(m,n,k)-(m-k).
\end{aligned}
```

The second line is the old-label branch and the third the new-label branch. Their slacks are nonnegative because the current demand is feasible. An immediately terminating residual branch costs at most $`n`$, and $`n\le B(m,n,k)`$ in the nontrivial range. Induction therefore proves the upper bound. Queries already answered negatively can be skipped; counting the whole row is only a conservative budget. This proof does not assert the displayed equalities outside their feasible residual domains. For example, with $`m=n=k=2`$, a wholly negative first row costs two and already proves false, whereas $`B(2,2,2)=3`$. The earlier unqualified equality was a recorded proof defect. [R68-S032] [R68-S035]

For the lower reduction, suppose a root-threshold algorithm is available and only a binary membership oracle for a fixed matching $`M`$ is supplied. Simulate the richer oracle using $`t`$ fixed labels $`\alpha_1,\ldots,\alpha_t`$. Cache the answer for each positive edge. The first $`t`$ newly discovered positive edges receive distinct labels; any later newly discovered positive receives $`\alpha_t`$. Repeated queries receive the cached label and never advance the counter.

At termination, extend this partial labeling to every unqueried positive edge. If $`|M|<t`$, give those edges the remaining distinct labels; the complete input has fewer than $`t`$ roots. If $`|M|\ge t`$ and fewer than $`t`$ labels have appeared, there are enough unqueried positives to supply all the missing labels; if $`t`$ have already appeared, the threshold is already met. Thus, for the actual transcript, there is one fixed complete label map consistent with every reply and satisfying

```math
|\lambda(M)|\ge t\quad\Longleftrightarrow\quad |M|\ge t.
```

The root algorithm must be correct for that fixed labeled input. The simulation consequently decides binary matching cardinality with the same edge queries. Hence the root problem is at least as hard as the binary problem. Combined with the inherited binary depth $`mn-\binom t2`$ and the proved upper bound, this gives the source's exact formula at its declared authority. Caching is essential: assigning a fresh label when an old edge is queried again would fail to describe any fixed input. [R68-S032] [R68-S033] [R68-S035]

The trivial conventions remain separate. A nonpositive threshold is already true; a threshold exceeding either matching capacity or the label alphabet is already false. Binary support alone is insufficient for general root-label thresholds, although it suffices at $`t=1`$. Two positive edges with one repeated label and the same two edges with distinct labels have identical membership answers and opposite verdicts at threshold two. Conversely, different displayed symbols can alias one actual root, or one displayed symbol can merge two actual roots. Those are failures of the assumed canonical-label interpretation, not exceptions to the oracle theorem. Distinct authenticated labels also need not represent independent evidence or independent causes. [R68-S031] [R68-S058]

The cold audit retained four defects: infeasible-branch algebra, uncached repeated queries, a tautological rather than independently constructed support-transcript comparison, and absent boundary regressions. The repaired primary record reports **9,455** recurrence cases, **211,094** online-lifting cases and **147** boundary cases. Its seven exact minimax examples have depths $`1,4,3,5,5,8,6`$ for $`(m,n,t)`$ equal respectively to $`(1,1,1),(2,2,1),(2,2,2),(2,3,2),(3,2,2),(3,3,2),(3,3,3)`$. The distinct review used a depth-feasibility procedure, reported **338,350** branch cases and **50,000** repeated-query trials, and retained the same seven small depths. These declarations are source-reported checks, not executions performed here. [R68-S032] [R68-S033] [R68-S034] [R68-S035] [R68-S058]

The result supplies a precise query interface, not a randomized, parallel, distributed, communication or common-knowledge bound. Its lower mechanism inherits the earlier matching theorem, and a bounded failure to locate an exact external ancestor does not establish novelty. The accompanying custody record binds named theorem, audit, repair and result editions but does not itself verify a new run, authenticate roots or resolve recipient warrant. No private archive or executable named in that record is required as an additional premise of the readable reduction above, and no such artifact was reopened for this exposition. [R68-S031] [R68-S033] [R68-S065]

<a id="receipt68-static-root-support"></a>

### 9.12 How many root failures can a fixed blocking system tolerate?

Counting distinct roots is not yet a robustness calculation. A root can support several actions, several roots can be jointly required by one action, and an action can block more than one adverse path. Robustness depends on these incidences. For a finite fixed path family, the relevant threshold is a transversal number. This is the root-action-path specialization of the support-family argument in Physical Realisation and Continuation §10.1; the historical records themselves retain its standard hitting-set ancestry. [R68-S036] [R68-S060]

Let $`R`$ be the finite set of actual roots, $`P`$ the fixed complete set of adverse paths, and $`I`$ the available actions. For each action $`a`$, let $`Q(a)\subseteq R`$ be its required roots. The requirement is **conjunctive**: under a corruption set $`F\subseteq R`$, action $`a`$ remains supported exactly when $`Q(a)\cap F=\varnothing`$. For each path $`p`$, let $`B_p\subseteq I`$ be its blocking actions. The static pathwise requirement at budget $`f`$ is

```math
\forall F\subseteq R\ (|F|\le f)\quad
\forall p\in P\quad
\exists a\in B_p\quad Q(a)\cap F=\varnothing.
```

The order of these quantifiers permits the supported blocker to depend on the failed roots and on the path. It does not yet require one action to be committed before the failure or one compatible portfolio to block every path simultaneously.

For each path form the hypergraph $`H_p=\{Q(a):a\in B_p\}`$. A transversal is a root set meeting every edge. Write $`\tau(H_p)`$ for its minimum size, with $`\tau(\varnothing)=0`$ and $`\tau(H_p)=\infty`$ when $`H_p`$ contains an empty edge. The first convention says that a path with no blocker already lacks support. The second says that an available blocker requiring no roots cannot be disabled by root corruption in this model. Define

```math
\kappa=\min_{p\in P}\tau(H_p),
```

using $`\kappa=\infty`$ if there are no adverse paths.

**Static pathwise threshold.** The displayed robustness requirement holds exactly when $`\kappa>f`$.

**Proof.** A path $`p`$ loses every supported blocker under $`F`$ exactly when $`F\cap Q(a)\ne\varnothing`$ for every $`a\in B_p`$. This says precisely that $`F`$ is a transversal of $`H_p`$. Such a failure can occur within budget $`f`$ exactly when $`\tau(H_p)\le f`$. Taking the minimum over the fixed path family gives failure exactly when $`\kappa\le f`$, and hence the asserted criterion. The two empty-family conventions make the same argument valid when a path has no blocker or has a root-free blocker. [R68-S036] [R68-S038] [R68-S060] [R68-S062]

Several consequences follow without another probabilistic assumption. Adding an action to a path's blocker family adds a hyperedge, so every transversal of the enlarged family also hits the old family; the minimum failure size cannot decrease. Deleting a blocker has the reverse effect. Repeating the same action or copying its required-root set adds no constraint and changes no threshold. Overlapping required-root sets need not make the margin one: the margin is the size of a smallest set meeting all of them, not the number of names, actions or pairwise overlaps.

The transversal threshold must not be replaced by a disjoint-packing count or a matroid-exchange assumption. For the three required-root sets {r1,r2}, {r2,r3}, {r1,r3}, every pair intersects, so at most one edge can be packed disjointly; no single root hits all three, while two roots do. Thus the transversal number is2 and the packing number is1. For the path of sets {r1,r2}, {r2,r3}, {r3,r4}, the middle edge alone is independent under disjointness, and the two end edges form a larger independent family, but neither can augment the middle edge. Exchange therefore fails. Conversely a single two-root edge has both transversal and packing number1 and satisfies exchange, so having only singleton required-root sets is not a necessary condition for either property. These small countermodels follow directly from the listed sets; the source’s larger singleton and quorum enumerations were not executed and are not promoted into universal computational evidence. [AFTER2884-FIRST25-006](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/fable-research/checks/n1_transversal_packing_check.py#L30-L79) [AFTER2884-FIRST25-006](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/fable-research/checks/n1_transversal_packing_check.py#L85-L128)

Root identification must precede this calculation. Let $`q:R\to\bar R`$ identify displayed roots that are actually one root, and replace each required set by $`q(Q(a))`$. If $`F`$ hits every original edge, then $`q(F)`$ hits every image edge and has no more elements. Thus

```math
\tau(q(H_p))\le\tau(H_p),\qquad
\bar\kappa\le\kappa.
```

An empty edge remains empty, so the infinite case is preserved as well. Quotienting aliases can reduce a claimed margin; duplicating labels for one acquisition cannot create a larger actual margin. This contraction statement concerns equality of roots. It does not establish causal or statistical independence between unequal roots. [R68-S039] [R68-S059] [R68-S062] [R68-S068]

For example, eight blocking actions all requiring the same root have margin one. Two blockers requiring $`\{r_1\}`$ and $`\{r_2\}`$ have margin two when those roots are actually distinct. At budget one, at least one blocker remains, but neither blocker alone survives every possible one-root failure. This separates $`\forall F\,\exists a`$ from $`\exists a\,\forall F`$. An adaptive policy, a precommitted action and a simultaneous portfolio are different tasks. Moreover, a single action requiring $`\{r_1,r_2\}`$ conjunctively has margin one: either corruption disables it. If the application instead intends either root to suffice, its support semantics must represent that redundancy. Calling the same two-element set “support” does not make these two contracts equivalent. [R68-S037] [R68-S040] [R68-S061] [R68-S064]

The pathwise theorem also has a precise limit at execution. After a failure, each path may have a supported blocker while no compatible collection of those blockers can be executed. A simultaneous blocking conclusion therefore requires jointly available and mutually compatible actions whose execution does not invalidate one another's blocking effects. Likewise, an action can create a new adverse path that was absent from $`P`$. The threshold then remains correct for the original family but does not prove safety in the expanded system. A partial path registry has the same limitation. A dynamic or strategic application must independently justify its path completeness and intervention semantics; these do not follow from the transversal calculation. [R68-S037] [R68-S038] [R68-S061] [R68-S062]

Two historical review lineages concern this same mathematical result and must remain distinct. The first retained four blocking findings: an inadequately sanitized artifact reference and three stronger controls whose outcomes had been hardcoded instead of computed for incompatible cover, changing paths and commitment timing. Its repaired primary record reports **32,906** single-path hypergraphs with **164,380** budget checks, **40,000** multi-path systems with **200,207** budget checks, and **35,549** cases for each of its addition, deletion and duplication checks. Its distinct review reports **32,906** single-path families, **16,384** two-path families, **50,000** random systems and **1,662,078** root-contraction checks. These populations belong to that lineage. [R68-S037] [R68-S038] [R68-S039] [R68-S040] [R68-S059]

The other lineage retained three scientific blockers: unspecified conjunctive versus redundant support, pathwise support being promoted to a compatible joint portfolio, and display labels being substituted for actual-root equivalence. The V1 cold audit's required-repair list has six items, including preservation of the boundary controls and a distinct action-system checker for the frozen successor. The primary result reports **13,293** single-path systems and **100,000** randomized cases with **449,924** budget comparisons; its distinct review reports **13,985** action systems and **120,000** randomized cases. The case domains, review numbering and counts differ from those above. They are not pooled as one experiment or counted as two origins of the theorem. [R68-S061] [R68-S062] [R68-S063] [R68-S064] [R68-S068] [AFTER3884-FOURTH25-081](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/post-merge-proposals/pmr007-rounds11-20/VALIDATION_RECEIPTS/PMR-007_FRONTIER_ROUND20_V1_COLD_AUDIT.md#L122-L135)

The selected distinct rereview body makes the strength of that second lineage's evidence more precise. Its direct search minimizes the number of corrupted roots leaving some registered path without a surviving blocker, and its separate backtracking routine minimizes transversals after removing redundant supersets. It specifies exhaustive portfolios with at most 3 roots, 2 paths and 4 distinct action types, followed by 120,000 seeded sampled systems and addition/deletion/duplication comparisons. Its redundant-support and alias-contraction examples compute their contrasting budgets. By contrast, joint_executable and dynamic_ok are assigned literal False: the incompatible-action and changing-path rows mark stipulated scope differences rather than independently simulate a compatible portfolio or a rerouting process. This does not refute the static theorem, but it prevents promoting those rows into obtained dynamic validation. The frozen-list check and PASS output are also program instructions, not a new replay or receipt of the referenced inputs. [AFTER1884-F25-021](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/post-merge-proposals/pmr007-rounds11-20/VALIDATION_RECEIPTS/pmr007_round20_distinct_static_semantics_rereview.py#L40-L145) [AFTER1884-F25-021](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/post-merge-proposals/pmr007-rounds11-20/VALIDATION_RECEIPTS/pmr007_round20_distinct_static_semantics_rereview.py#L148-L188) [AFTER1884-F25-021](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/post-merge-proposals/pmr007-rounds11-20/VALIDATION_RECEIPTS/pmr007_round20_distinct_static_semantics_rereview.py#L191-L215)

The historical custody record also retains an initial failed sanitized verification and failed private-exclusion check. A later correction attributes the mismatch to pre-final receipts and an in-archive hash self-reference, and reports replacement checks using external archive sidecars. The later report does not erase the earlier failure. Its archive assertions have not been independently rerun in this exposition, and the mathematical argument above does not treat an archive status as evidence of path completeness, authentic roots or executable compatibility. [R68-S066] [R68-S067]

The resulting claim is a finite, static support criterion with explicit failure semantics. It supplies no probability of corruption, no independence estimate, no general adaptive strategy theorem and no source- or world-level guarantee. Those boundaries are part of what makes the threshold usable: a failure of an application can be located in root identity, support semantics, available actions, complete paths or execution compatibility without changing the elementary transversal proof.

### 9.13 What incomplete failure information can establish

The failure margin in §9.12 and the support criterion in *Physical Realisation and Continuation* §10.1 share one mechanism: all adequate alternatives disappear exactly when a failure set intersects every sufficient support. There is a further inquiry problem. Suppose the supports are known, but which combinations of failures are possible is only partly known. How much information decides whether some support always remains? The following development reconciles that problem with the complete support and modal-audit arguments in *Orthability and Necessary Being*, §§“Finitary source supports”–“Positive support extraction.” Its modal interpretation is an application of the same mathematics, not a proof that a formal model exhausts metaphysical possibilities.

#### Supports describe conjunctive requirements and alternative routes

Let $P$ be a finite set of contributors. A nonempty family $\mathcal S$ of nonempty subsets of $P$ lists the inclusion-minimal sufficient supports. Thus no member contains another. At an admissible situation $w$, the active set is $A_w\subseteq P$, and the exact support contract is

```math
q(w)\quad\Longleftrightarrow\quad
\exists C\in\mathcal S\ (C\subseteq A_w).
```

Inside one support all its contributors are required; different supports are alternatives. A support $\{a,b\}$ does not mean that either $a$ or $b$ alone suffices. An inhibitory system is not covered merely by calling its inputs supports: it requires justified additional state or gate coordinates, or a different nonmonotone model.

One way to derive $\mathcal S$ is a finite positive rule system. A rule $B\to x$ requires every atom in $B$. Given seed set $U\subseteq P$, let $\mathrm{Cl}(U)$ be its least rule-closed extension. Then

```math
\mathcal S_q=\min_{\subseteq}\{C\subseteq P:q\in\mathrm{Cl}(C)\}
```

satisfies $q\in\mathrm{Cl}(U)$ exactly when some $C\in\mathcal S_q$ is contained in $U$. One direction is closure monotonicity; for the other, the finite family of sufficient subsets of $U$ has a minimal member. To compute these supports, initialize each seed with its singleton, propagate unions of supports through each conjunctive rule, and discard supersets. The upward-closed families represented by these antichains grow monotonically in a finite space. Iteration terminates. Induction on the propagation steps gives soundness, and induction on finite derivation height gives completeness.

This positive least-closure semantics cannot generate anything from no seeds when there are no empty-antecedent rules: the empty set is already closed. An empty-antecedent rule is an explicit autonomous source. An unseeded cycle $a\to b\to a$ does not create either atom under least closure, even though a larger fixed point may exist. A coinductive interpretation changes the semantics; the calculation does not refute every circular or non-well-founded explanatory theory. Nor does ancestry alone establish sufficiency: an unregistered conjunctive input can invalidate the alleged source-complete derivation.

The finite positive-Horn truth guard makes the additional coinductive burden exact. In the source's setting, let τ be an independently specified truth set, with every fact in τ and every rule preserving τ whenever all its antecedents lie in τ. For the supplied immediate-consequence operator T, put M=μT, N=νT and U*=N\M. Induction on the least construction gives M⊆τ. Since N=M∪U*, greatest-fixed-point truth N⊆τ is then equivalent to U*⊆τ. The inherited residual characterization says that every residually self-supporting set over M lies in U*, and U* itself qualifies when nonempty. Hence this is also equivalent to every such residual set lying in τ, including the empty-residual case. The positive result locates precisely the additional truth obligation rather than deriving it from mutual support. It does not authenticate the facts, soundness of interpreted rules or truth of U*, and applying the pattern to a source graph or explanatory network still needs a target-faithful interpretation. The residual characterization is inherited from the cited predecessor, not newly established by this short corollary, and no general novelty or execution is claimed. [After4634 tenth25 source 228, lines 5–30](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/theorems/historical-collision-recoveries/Restoration-Programme-HR-P236P242-T236-v1-payload.md#L5-L30) [After4634 tenth25 source 228, lines 32–46](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/restoration-v11/theorems/historical-collision-recoveries/Restoration-Programme-HR-P236P242-T236-v1-payload.md#L32-L46)

There is also a positive sufficiency result when the rule account is complete. Suppose every required atom is either a declared seed or has an adequate rule whose finite antecedents are strictly earlier in a well-founded order. No required contributor is omitted from this domain. Well-founded induction shows that every required atom has a finite derivation from the declared seeds: a seed is a one-node derivation, and for a nonseed the induction hypothesis supplies a finite derivation of each antecedent; joining those finitely many trees beneath its rule yields a finite derivation of the conclusion. Each target therefore follows from the seed leaves of its tree. If every terminal source is the same declared root $g$, the singleton $\{g\}$ suffices for every required target **in that complete rule model**. This is stronger than ancestry and uses the additional rule-sufficiency and source-completeness premises. A missing conjunctive prerequisite defeats those premises. If a rule applies only contingently, represent that applicability by a declared gate atom among its antecedents; a unique-root conclusion then requires the gate's support too. Validity of an inference schema, existence of its representation and actual satisfaction of an interpreted causal law remain different claims.

#### The complete obstruction family

Let $\Delta$ contain exactly the sets of contributors that can be absent together:

```math
\Delta=\{F\subseteq P:\exists w\ (F\cap A_w=\varnothing)\}.
```

It contains $\varnothing$ and is downward closed. It need not be closed under unions. Let

```math
\mathcal B=\min_{\subseteq}\{H\subseteq P:
                         \forall C\in\mathcal S, H\cap C\ne\varnothing\}
```

be the family of minimal hitting sets, also called the blocker of $\mathcal S$. Under the exact support contract,

```math
\forall w\ q(w)\quad\Longleftrightarrow\quad\mathcal B\cap\Delta=\varnothing.
```

**Proof.** If $q$ fails at $w$, its absent set intersects every sufficient support, so it contains a minimal hitting set $H$. That same situation witnesses $H\in\Delta$. Conversely, if $H\in\mathcal B\cap\Delta$, at a situation where all of $H$ is absent every support loses a member, and the support contract makes $q$ false. □

The static cardinality margin is therefore only one projection of this obstruction family. Section 9.12 asks whether any hitting set has size at most a failure budget. Here the question is whether an actual admissible joint-failure family contains any minimal hitting set, regardless of cardinality. A probability law, failure correlation and causal reachability are not supplied by either question.

A contributor belongs to every minimal support exactly when its singleton is a blocker. Such an indispensable contributor must be active in every admissible situation if $q$ always holds. But there need not be an indispensable individual. For example, with supports $\{a\}$ and $\{b,c\}$ and active sets respectively $\{a\}$ and $\{b,c\}$, the target holds everywhere while each contributor is absent somewhere. The minimal blockers are $\{a,b\}$ and $\{a,c\}$, neither jointly absent. Individual contingency is not joint removability.

#### Exact completion from low-order information

Suppose the complete membership information through order $k$ is available:

```math
K=\{F\in\Delta:|F|\le k\}.
```

The word **complete** includes negative answers for every set of size at most $k$. An unasked question cannot be treated as a negative answer. Put

```math
\Delta_{\mathrm{lo}}=K,\qquad
\Delta_{\mathrm{hi}}=\{F\subseteq P:
             \forall E\subseteq F\ (|E|\le k\Rightarrow E\in K)\}.
```

Every downward-closed completion with this information lies between these two families. A completion contains its stated small faces, giving the lower inclusion. If it contains $F$, downward closure requires every small subset of $F$, giving the upper inclusion. Both bounds are themselves downsets with exactly the prescribed small faces: for a small $F$, the upper condition includes $E=F$; the converse follows from downward closure of $K$.

Consequently there are exactly three cases:

* If $\mathcal B\cap\Delta_{\mathrm{hi}}=\varnothing$, every compatible completion preserves the target everywhere.
* If $\mathcal B\cap\Delta_{\mathrm{lo}}\ne\varnothing$, every compatible completion admits target failure.
* Otherwise the same low-order information is compatible with opposite answers.

For the last assertion it is not enough to name abstract bounds. Every finite downset $D$ containing $\varnothing$ is realizable by situations indexed by its maximal faces: at the situation for face $F$, activate exactly $P\setminus F$. Its joint-absence family is exactly $D$. Thus the lower and upper completions are actual models of the declared finite contract and give the opposite answers. This is an explicit ambiguity witness, not a claim that either construction is physically or metaphysically possible.

#### Interaction order and number of questions are different costs

Under the nonconstant support assumptions above, $\mathcal B$ is nonempty. Define

```math
r=\max_{H\in\mathcal B}|H|,
\qquad m=|\mathcal B|.
```

Complete joint-absence information through order $r$ always decides the target. No smaller uniform order suffices. The upper statement follows by reading the membership of every minimal blocker. For the lower statement, choose a minimal blocker $H$ with $|H|>k$. The downsets

```math
\Delta_0=\{F:F\subsetneq H\},\qquad
\Delta_1=\{F:F\subseteq H\}
```

agree through order $k$. Minimality of $H$ ensures that no proper subset of $H$ is a blocker. Hence $\Delta_0$ contains none, while $\Delta_1$ contains $H$. The realizations above give opposite answers with identical complete low-order information.

Now allow a query about membership of any set $F$ in the unknown downset. A deterministic exact algorithm needs exactly $m$ queries in the worst case. Querying all minimal blockers is sufficient. For necessity, consider the maximal safe downset

```math
D_0=\{F\subseteq P:\text{no }H\in\mathcal B\text{ is contained in }F\}.
```

For each $H\in\mathcal B$, the family $D_H=D_0\cup\{H\}$ is a downset: every proper subset of $H$ lies in $D_0$. It is unsafe and differs from $D_0$ on exactly the answer to query $H$. On input $D_0$, an exact algorithm omitting that query has the same transcript on $D_H$ and must fail on one of them. It therefore queries every minimal blocker.

This counts oracle questions, not the computational work of enumerating blockers. The blocker family itself can be exponentially large. An oracle for metaphysical joint possibility is also not furnished by a mathematical decision-tree model.

For the threshold condition “at least $s$ of $n$ contributors remain active,” the supports are the $s$-subsets and blockers the $(n-s+1)$-subsets. Thus

```math
r=n-s+1,\qquad m=\binom n{n-s+1}.
```

With eight contributors, needing at least one requires order eight but only one exact blocker query; needing at least four requires order five and 56 queries; needing all eight requires order one and eight queries. A count of individual observations cannot replace the interaction order relevant to the claim.

#### A bounded audit game does not provide exception-free warrant

There is a fully specified strategic version of the same lower-bound family. Promise that the unknown downset is either $D_0$ or one of its $m$ alternatives $D_H$. An auditor may ask at most $b$ membership questions, with integer $0\le b\le m$, then declares the target always supported or not. The adversary selects a promised model. Success has payoff one and error zero. Contributors and worlds are not players; this is an inquiry game against a model selector, not a probability model of metaphysical reality.

Its minimax success probability is

```math
v(m,b)=\frac{m}{2m-b}.
```

An optimal auditor selects a uniform $b$-subset of blockers. A positive answer identifies failure. After all negative answers, it declares safety with probability $\alpha=m/(2m-b)$. On $D_0$ its success is $\alpha$. On any $D_H$, it succeeds with probability

```math
\frac bm+\left(1-\frac bm\right)(1-\alpha)
=\frac m{2m-b}.
```

For the matching upper bound, let the adversary choose $D_0$ with probability $(m-b)/(2m-b)$ and each $D_H$ with probability $1/(2m-b)$. Nonblocker queries are uninformative in this promised family. Along an all-negative transcript a deterministic auditor has queried at most $b$ blockers. Defaulting to failure succeeds on the $m$ unsafe models; defaulting to safety succeeds on $D_0$ and at most the $b$ queried unsafe models. Both give success at most $m/(2m-b)$. Strategies using exactly $b$ questions attain it. The pair is a saddle point, hence a mixed equilibrium of this declared zero-sum game. The endpoint $b=m$ gives exact success; $b=0$ gives one half.

With $m=56$ and $b=28$, the guarantee is $2/3$. This is a worst-case classification probability over the promised formal models, not a probability that the underlying philosophical conclusion is true.

The stricter certificate requirement has a different answer. If $b<m$ and false safety certificates are forbidden on every promised model, no randomized strategy can issue a safety certificate with positive probability on $D_0$. Every all-negative run leaves at least one blocker unqueried. If safe certification had positive probability, finiteness of the blocker family ensures that some $H$ is omitted on a positive-probability subset of certifying runs. With the same random choices those transcripts are identical on $D_H$, producing false certificates. Randomization can improve bounded-error decisions without supplying zero-error positive warrant.

#### When joint removability permits a fixed surviving support

Let $N=\bigcap_w A_w$ be the necessarily active contributors. If the finite joint-absence family $\Delta$ is closed under unions, then

```math
\forall w\ q(w)\quad\Longleftrightarrow\quad
\exists C\in\mathcal S\ (C\subseteq N).
```

Indeed, $\bigcup\Delta=P\setminus N$ belongs to $\Delta$ by finiteness and union closure. There is a situation where every nonnecessary contributor is absent. If the target holds there, one support is contained in $N$. The converse is immediate. Union closure is substantive: the earlier alternating-support example violates it. Independent possibility of several absences does not imply their compossibility, and statistical independence is a different notion.

An infinite analogue replaces finite contributor closure with a compactness argument. Let the nonempty situation space $W$ be compact; for each contributor $p$, let $U_p=\{w:p\in A_w\}$ be open. Assume finite nonempty supports cover $W$ through the open sets $\bigcap_{p\in C}U_p$, and that every finite set of individually nonnecessary contributors can be jointly absent. Compactness gives a finite subcover $C_1,\ldots,C_t$. Their union is finite. Jointly remove its nonnecessary members; a covering support active at that situation contains none of them. All its members are necessarily active.

The hypotheses cannot be suppressed. On discrete $W=\mathbb N$, let contributor $p_i$ be active only at situation $i$. Singleton supports cover every situation and any finite collection can be jointly absent, but none is necessary: compactness fails. On the one-point compactification $\mathbb N\cup\{\infty\}$, use one singleton-active contributor for each point. The same failure persists because the activation set $\{\infty\}$ is not open. A finite observation file supplies neither topological compactness nor an adequate possibility domain.

In a metaphysical use, necessarily active labels yield a necessarily existing individual only through a fixed interpreted bearer map and an independently warranted activation-to-existence implication. Role occupancy by different individuals does not suffice. The philosophical premises and the positive necessary-bearer routes are treated separately in *Received Actuality, Intrinsic Necessity, and Original Source Unity*. In engineering, an always-available support still need not be reachable by one timely permitted policy. These are distinct interpretation and implementation obligations, not exceptions to the support theorem.

**Attribution and evidence.** The support calculus uses standard positive closure and hypergraph blocker ideas; the compactness and decision-tree mechanisms have their ordinary mathematical ancestry. The exact modal-audit development and the explicit game above are reconciled from [*Orthability and Necessary Being*, research supplement 02/v2, 8 September 2026](https://github.com/theislampill/orthemology/blob/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce/theory/lineages/h-modal/orthability_modal_grounding.md). That source reports finite Boolean and rational checks and locally checked inference cores, explicitly not Lean verification or independent cold review. This exposition supplies the arguments; it claims no fresh execution, historical priority determination, actual-source authentication, metaphysical model certification or owner adoption. Boros, Gurvich, Milanič and Uno's work on hypergraph duality and Roberto Loss's work on grounding and recombination are antecedents identified by the source, at its stated reading scope rather than a new full-primary review.

The exact inherited titles, stable locators and individual reading scopes are retained in the [modal source register](../foundations/README.md), including the limited primary-definition access reported for hypergraph duality and the abstract-only access reported for grounding and recombination. These are predecessor-reported access levels, not new primary authentication.

<a id="f250-companion-information"></a>

### 9.14 Later root identification and exact copying experiments

### Minimal support cuts when source roots are identified later

For finite-premise rules and a finite available primitive-label set, take grounded finite derivations of c. The claim type and rule relation themselves need not be finite. Let Supports(c) be the inclusion-minimal sufficient label sets. After retraction, c remains derivable exactly when at least one complete support is retained. Different proof paths are alternatives; demanding their union overstates the requirement. A cut meets every complete support; inclusion-minimal cuts are not necessarily minimum-cardinality cuts. [F250-C220, Part 3]

Suppose a later fixed map f identifies labels sharing an actual source or failure root. Preserve the **full family of inclusion-minimal label cuts**, map each through f, and inclusion-minimize those images. The resulting family is exactly the minimal root cuts. To see this, a root cut lifts to a label cut by inverse image, which contains a minimal label cut whose image lies inside the root cut. Conversely, the image of any label cut meets the image of every support. Minimality on the two sides now gives the assertion. All sets used in this argument live over the finite available label universe; it does not require finiteness of the ambient scientific language.

Retaining only cheapest label cuts is insufficient. For supports {a₁}, {a₂,b}, {a₃,b}, the minimal cuts are {a₁,b} and {a₁,a₂,a₃}. If all aᵢ share root a while b remains distinct, the cheaper cut maps to {a,b}, but the larger cut maps to {a}. Discarding the latter loses the genuine one-root vulnerability. The recorded exhaustive antichain/partition search found no strict cheapest-cut error below four labels and forty cases at four; that is minimality in that search language, not every imaginable provenance semantics.

Derivability warrants truth only if available primitives are true and the chosen rules preserve the truth interpretation. An ungrounded cycle supplies no proof of itself. Failure of represented derivability does not prove falsity or eliminate an unrepresented warranted route. The occurrence control similarly separates an authenticated past duty, continuing historical force, prospective permission, present applicability and available implementation. Revoking future standing does not erase an established past duty; deleting evidence is another operation. A truthful-duty inference consumes resolved source/content attribution rather than finding it in a string, and ordinary defeasible testimony remains separate. The companion reports comparisons of its Python analyzer against a finite baseline over 2,325 rule systems and 9,300 availability profiles; these are historical bounded checks, not a general Python-to-Lean refinement theorem. [F250-C220, Part 3]

An internal implication must also be distinguished from theoremhood and consequence in the chosen logic. The source-tabulated eight-valued R control puts N=(Q→R Q), B=P∧(¬P∨N), and uses the assignment P=+1,Q=+2. Reading its displayed implication, negation and Boolean-lattice tables gives N=+2, ¬N=−2, B=+1, B→R N=−3 and ¬N→R ¬B=−3. Thus designated material grounds do not make either displayed internal arrow designated, even though N is an R theorem and hence a consequence of any premises in the specified proof system. The source also gives a conditional derivation: C=P∧¬P entails B by its R axiom instances; assuming B→R N as a theorem would yield C→R N with disjoint antecedent and consequent variable sets. Its two closed subalgebras support the variable-sharing obstruction. The A1–A16 checks, modus-ponens and adjunction checks, and mutation rejection are specified finite controls, not observed runs or fresh authentication of the cited printed table. No knowledge, competent inference, basing relation or cognition interpretation is provided. [AFTER1884-X25-142](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP20/compound-ground-necessity-20261009/check_compound_ground.py#L8-L40) [AFTER1884-X25-142](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP20/compound-ground-necessity-20261009/check_compound_ground.py#L61-L115) [AFTER1884-X25-142](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP20/compound-ground-necessity-20261009/check_compound_ground.py#L117-L149)

The exact grounded-support argument preserves two degenerate cases which matter to retraction: a claim with an empty support cannot be defeated by removing roots, whereas a claim with no supports is already underivable. A cycle with no primitive or zero-premise rule gives no finite proof. A zero-premise rule is permitted, but its truth still belongs to the rule-soundness premise. The independent controls include both the three-support example above and the six-edge three-by-two bipartite support family: minimizing label cardinality before identifying roots can lose a cheaper root cut. The full inclusion-minimal archive is the quantity that transports. [T750-C670] [T750-C683]

The archive can be chosen **before** any later fixed origin map is supplied: for every such map, map all archived minimal label cuts and inclusion-minimize the images. This is a useful quantifier-order result, not discovery or authentication of that map. The written argument fixes meanings and positive rules while roots are retracted; negative premises, new roots and changed interpretations lie outside that exact survival theorem. Its reported 2,589 antichain/partition cases and forty first failures at four labels are a bounded historical minimality check, separate from the 2,325-system/9,300-profile analyzer comparison. The public scope retains truthful duty attribution, present applicability and prospective authority as distinct inputs; it does not infer jurisdiction from historical wording. [T750-C674] [T750-C683]

[T750-C670]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b4ca5075b192243907387ac792ce3b37aa109dcfd3f5d38a44a864b10ace36d2/IndependentControls.lean
[T750-C674]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b636b305a4d3619801150abf980370cde666a594f8f874eb25cf389c11b6b128/RESEARCH_SCOPE_PUBLIC.md
[T750-C683]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b7dd5174207871abbff81e4c499bf74eabc7305402c7d88971e8b12bf96b4037/EXACT_PROBLEM_AND_WRITTEN_PROOF.md

### Exact probabilities behind the two-word copying control

At independent per-position retention p=1/4, word 00 gives masses 9/16,6/16,1/16 to empty,0,00; word 01 gives 9/16,3/16,3/16,1/16 to empty,0,1,01. All other traces of length at most two have zero mass. Both normalize, and their total variation is 1/4. Copying one realized trace M>0 times is an injective deterministic encoding, preserving total variation and the optimal equal-prior success 5/8; M=0 gives success 1/2. The bound includes arbitrary real randomized policies under the formal ordered-field assumptions, not just a finite rational policy grid. [F250-C220, Part 3]

With fresh independent masks of the *same latent word*, the complete product experiment instead has total variation 1−(1−p)^M and success 1−(1−p)^M/2. An observation containing the second position distinguishes the hypotheses; the common overlap is precisely the event that every second position was deleted. This all-M formula is written mathematics with bounded exact checks, not a new kernel theorem asserted here. Holding the word fixed while varying an unobserved source label leaves the law unchanged by definition. For the known word 00 and a past one-zero trace, its two singleton masks remain equiprobable; independent later observations do not reveal which past position survived. Word recovery, historical source attribution, position attribution, truth and authority are distinct targets. Copies may improve availability without increasing the stipulated experiment's information.


The independent copying proof checks the **entire observation space**, not just the named diagonal support: copied mass is zero outside that support and sums to 1 over all copied records. Its pushforward-expectation equation identifies literal copied masses with evaluating a decision rule on repeated original traces. A bounded 0/1 rule attains 5/8 over every stated ordered field, and for positive copy count the first-coordinate rule attains it after copying. The two singleton masks exhaust conditional mass at a positive-probability conditioning event. [F939-C886]

Both probability bounds on a randomized binary decision rule matter. Under 0≤h≤1, simultaneous success at least 2/3 on both words would contradict the equal-prior 5/8 bound. The source also gives separate rational examples exceeding 5/8 when either the upper or lower bound is removed. Such signed or oversized weights are not alternative probability decisions. These controls preserve the original information result while making its full-support and bounded-decision assumptions explicit; they do not supply new physical observations. [F939-C886]

[F939-C886]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/f29664167903378504944fe0284ae707a0c3461dafe876378de848d08914b3e3/ReviewerCounterchecks.lean

<a id="second-cohort-grounded-retraction-and-aliases"></a>

**Finite grounded retraction and later aliases, at exact relation scope.** Let D(B,R,A,c) be the least finite-proof relation generated by available roots A, base relation B(root,claim) and finite-premise rule relation R. The ambient root and claim types and the overall rule relation need not be finite. Induction on a derivation shows monotonicity in available roots and in licensed rules. The same induction proves semantic soundness only when all available base facts are true and each selected rule preserves truth. An arbitrary interpretation, rather than the name of a rule, supplies that meaning. [S250F429]

For finite U and a finite removed set E,

```math
D(B,R,U\setminus E,c)\ \Longleftrightarrow\
\exists S\subseteq U:\ S\text{ is inclusion-minimal for }D(B,R,-,c),\quad S\cap E=\varnothing.
```

For the forward implication, finite strict-subset induction selects an inclusion-minimal sufficient subset of U\E; it is disjoint from E and lies in U. Conversely, monotonicity transports its derivation into U\E. The same argument preserves any particular known sufficient S disjoint from E, without requiring minimality. This is finite-root retraction in a monotone least-grounded calculus, not arbitrary nonmonotone belief revision or completeness for every true claim. [S250F429]

There is a separate exact criterion for turning retained epistemic support into operational adequacy. On a finite universe U, let E be any predicate of retained root sets and let O be upward monotone. Then E(A) implies O(A) for every A contained in U exactly when every inclusion-minimal E-support S contained in U includes an inclusion-minimal O-support C. Forward, minimize an operationally adequate subset inside S. Reverse, minimize an E-support inside A, take its operational sub-support, and lift O to A by monotonicity. Writing A=U minus the removed roots gives the equivalent all-retractions statement, and E may be instantiated with the grounded derivability relation. The abstract theorem needs no monotonicity of E; it does need finiteness and monotonicity of O. It does not supply the support-cover premise or identify derivability with physical ability or permission. [NEXT250-Y25-161](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9decb6a3d8aa7e863cf8f0bfee6109ea6566f7bc98ac3754cef26ae2f50ea603/SupportBridge.lean#L7-L55)

The finite support-bridge reviewer control shows why the upwardness premise belongs to the exact equivalence. On the Boolean universe let E(S) mean false∈S, but let O(S) mean false∈S and true∉S. Every inclusion-minimal E-support has the minimal O-support {false} inside it. Nevertheless {false,true} satisfies E and fails O. Thus the minimal-support containment statement alone does not imply E⇒O when O is not upward closed. Taking the upward completion of O strictly enlarges it at this two-element set rather than preserving the original predicate. This is a concrete nonmonotone boundary control for the finite theorem, not a counterexample to the theorem with its stated upwardness assumption. [NEXT250-Z50-239](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/abab5546eafa43eb3ddd5e57111cd7bfe9aac03c0823512fb1469d3b891973aa/ReviewerControls.lean#L8-L45)

A transition-defined six-root model makes the support-cover premise concrete. Its roots are archive, engine, state, grant, builder and reserve. After a first installation made before damage, the normal service checks read, toggle and intruder-denial words of length at most two, a second migration, and another such service phase. In the decoupled resource map, reserve supplies all four operational resources, archive supplies evidence only, and the other four roots supply their namesakes. Direct inspection of the transitions gives minimal operational supports {reserve} and {engine,state,grant,builder}: reading needs engine and state, service needs the current grant, and the next migration also needs builder. Omitting renewal removes builder from the second minimal support. Under the displayed one-premise evidence rules, the minimal epistemic supports are {archive} and {reserve}; hence exactly fifteen retained sets preserve that evidence but fail the renewal contract, namely archive with no reserve and any proper subset of the four operational roots. In the alternative atomic-bundle map, archive also supplies all four resources, so support cover holds. That is an added co-survival premise, not a consequence of preserving a record. Constructor events, registered endpoints, source retirement and exclusive allocation separately distinguish a migrated successor from an output-matching independent installation. These are finite source-level deductions; the imported grounding routine, actual execution and real-world authentication remain unreceived. [G28–30-008](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/01876251eeff3c43dc33abbae0bb9e3cf0bc6e9b8c609e4c5853493c6cd40459/continuation_model.py#L13-L178) [G28–30-008](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/01876251eeff3c43dc33abbae0bb9e3cf0bc6e9b8c609e4c5853493c6cd40459/continuation_model.py#L181-L224) [G28–30-008](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/01876251eeff3c43dc33abbae0bb9e3cf0bc6e9b8c609e4c5853493c6cd40459/continuation_model.py#L227-L308)

For a fixed label-to-root map f and finite label universe L, define the root base fact by existence of a label l∈L with f(l)=r and B(l,c). Then root-available derivability at A is equivalent to label derivability at exactly {l∈L:f(l)∈A}. Induction translates each base witness and leaves rule premises unchanged. Any label-supported derivation maps to its root image. Consequently every inclusion-minimal actual-root support is the exact image of some inclusion-minimal label support: pull back the root support, choose a finite minimal sufficient label subset, map it forward, and use minimality of the root support for reverse inclusion. This asserts neither cardinality optimality nor that a cheapest label support becomes cheapest after quotienting. Together with the complete minimal-cut archive result above it preserves genuine shared-root dependence instead of counting aliases as independent evidence. The accompanying theorem map explicitly does not formalize the general Python analyzer's refinement, universal complexity bounds, external authentication or actual normative jurisdiction. [S250F457] [S250F393]

The rational fixtures for the adjacent two-word experiment bind the retention/deletion convention: p=1/4 is retention, so deletion is3/4; one-trace total variation is1/4 and the empty trace has mass9/16 under both words. Duplicating one realized observation preserves this variation only for a positive copy count; zero copies give variation0 and success1/2. The randomized success bound5/8 is not improved by copied labels. The known-word singleton-mask ambiguity assigns probability1/2 to each possible retained position. The deliberately wrong claims use3/4 as total variation, extend the positive-copy formula to zero copies, force one singleton mask or infer a different content-only law merely from a historical source label. Their expected failure is part of the control contract, not a fresh execution result. [S250F323] [S250F259]

[S250F259]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/4876dc54600a3be1aeb9d9e110215aba97ea8a89df3427575e2289886b45b2e8/RejectedClaims.lean
[S250F323]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5593eb52e66142b99d7f592845fd92096583a3f6cb9fe273ffa306843ddbab6b/RationalFixtures.lean
[S250F393]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6563884fd827f0185f913e29b7b45a4f53c87f8ef39bbfb451e4b68d494d3202/THEOREM_MAP.md
[S250F429]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/73a16000e935ec267a3bb837197ab938e90d6d033c63e54847a4d7479d755aed/GroundedSupport.lean
[S250F457]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/7a6094de7a0abc93af603605c8f25227711ff4e4aac74b791066cdbe8b210c0b/GroundedQuotient.lean

### 9.15 Finite inference when the assignment mechanism is uncertain

The seventeenth companion supplies a finite-experiment account of valid inference when random placement is documented incompletely. Its question is not whether an observed alignment is surprising under a convenient simulation, but whether its tail probability is controlled under every assignment law actually admitted by the design premises. This separates scientific attribution, sharp-null assumptions, conditioning, numerical certification and randomization evidence. [AI288]

#### 9.15.1 What is held fixed, and which null is tested

Let Z∈Ω⊆{0,1}^N be the assignment array and A_i=2Z_i−1. Fix legitimate pre-assignment information X and an experimental world u that excludes randomization draws. The full response trajectory W_u(z) includes availability and every response-derived ingredient of the statistic. The sharp null is W_u(z)=w_u for all z∈Ω. It permits arbitrary interference and carryover insofar as the *whole trajectory* is invariant; it is much stronger than a zero average effect or a null direct effect with other effects permitted. Randomization validity requires the conditional assignment law Q(Z|X,u) to belong to the declared family for each world u. A marginal description Q(Z|X) alone does not suffice.

For example, let U_i be independent fair signs, let W_i(z)=U_i for every assignment, and set the observational assignment A_i=U_i. The full sharp null holds and the assignment array is marginally fair product. Yet every observed sign aligns with its response; a false fair-product reference reports 2^(1−N), rejecting at N=6. The missing premise is assignment independence from the fixed world. Conditioning genuinely independent assignments on the post-assignment cues 1{A_i=U_i} creates the same problem. Recorded future cues are not legitimate conditioning variables merely because the data file contains them.

To make the inferential target explicit, write E_i for fixed eligibility, R_i for availability and B_i∈[−1,1] for an available response. Define Y_i=R_i B_i by cases, with Y_i=0 when unavailable. This convention does not identify missingness with an observed neutral response. For nonempty eligible groups g, let n_g=Σ_{i∈g}E_i and G_+ be their number; put c_i=E_i/(G_+ n_g), with zero weight for empty groups. Then a_i=c_iY_i, S(A)=Σ_i a_i A_i and T(A)=|S(A)|. When G_+>0, Σc_i=1 and |S|≤1; when G_+=0 there is no test. Dividing by observed availability instead would change the target and potentially its assignment dependence. An alternative fixed-opportunity weighting c_i=E_i/(K m_g J) is legitimate but defines a different estimand and retains empty groups in its fixed denominator. A placement-dependent statistic-selection rule must be rerun at each reference assignment, not frozen at the observed placement. Availability diagnostics require a joint statistic or a valid multiplicity correction when used alongside the primary test.

#### 9.15.2 Inclusive tails, robust validity and weak design information

For a known joint law Q, use the inclusive tail r_Q(t)=Q{T≥t} and p_Q=r_Q(T_observed). Ordering the finitely many statistic values shows Q{p_Q≤α}≤α. Ties remain in the tail. For a declared family 𝒬 containing the actual conditional assignment law, p_*=sup_{Q∈𝒬}r_Q(T_observed) is also valid, because p_*≥p_Q pointwise for that actual law. A certified upper bound U(t)≥sup_Q r_Q(t), capped at one, preserves validity. A fitted or simulated candidate Q supplies only a lower bound on the supremum and cannot justify robust rejection. Rejection challenges the sharp null jointly with the stated design premises, not an unspecified physical mechanism in isolation.

An exact finite-tail source preserves a contrasting boundary error: its upper-tail definition uses a strict comparison, while its purported superuniformity proof bounds by an inclusive tail. On a one-point unit-mass space the strict tail is zero, so the asserted bound fails at threshold zero. Its lower-tail definition retains ties, and its final inversion bound explicitly requires two parameter-to-tail implications. Reading those scripts supplies neither a repaired upper-tail theorem nor a new execution result. [Baseline141-80](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/10780531ee594695d0d79701d7c452e5feee3ec074032251cdcbc78394d158c3/FiniteTailCoverage.lean)

The family matters decisively. Suppose Ω is closed under global complementation and the only condition is that each assignment coordinate is marginally fair. For any observed sign array A, the distribution placing probability one-half on A and one-half on −A meets those marginals and has constant |Σ_i a_i A_i| at the observed threshold (here the coefficients are held fixed). Thus the robust absolute-linear-statistic p-value is one. Even requiring strictly positive sequential conditional probabilities without a quantitative lower bound leaves supremum one on the full cube: mix that two-point law with an arbitrarily small uniform component. The supremum need not be attained by a strictly positive law. This is not a claim that every statistic is useless under fair marginals; for the corresponding one-sided linear statistic, this argument gives a lower bound one-half at a positive observed value, and one at a nonpositive value. Nor does the two-point argument apply to an arbitrary support lacking the complement assignment.

A known joint law, independent coordinate biases, a common unknown Bernoulli bias, rectangular sequential intervals, known blocking and permutation symmetry are different assumptions. They cannot be substituted for one another on the strength of the words “random placement.” One realized assignment array does not establish all counterfactual-prefix propensities.

#### 9.15.3 Exact robust tails by backward induction

For each positive prefix h, suppose the next assignment probability lies in [ℓ_i(h),u_i(h)]. The family is **rectangular** when choices at different prefixes are unconstrained apart from these bounds. Put V_N(h)=1{T(h)≥t}; for child values v_0=V_{i+1}(h0) and v_1=V_{i+1}(h1), backward induction gives

V_i(h)=v_0+max{ℓ_i(h)(v_1−v_0),u_i(h)(v_1−v_0)}.

The maximum is attained by the upper endpoint if v_1≥v_0 and the lower endpoint otherwise. Induction proves both the upper bound and attainability, because rectangularity permits the separately optimal child laws to coexist. Prefix conditioning is a factorization of a joint law, not a claim that the physical apparatus generated assignments in that order.

Equivalently, assign each prefix mass x_h, set x_∅=1 and x_h=x_{h0}+x_{h1}, and impose ℓ_i(h)x_h≤x_{h1}≤u_i(h)x_h. Maximizing the terminal-event mass is a finite linear program. At zero-mass prefixes any allowed conditional choice completes the law. Cross-prefix constraints, such as a common bias, destroy rectangularity; ignoring them yields at most a conservative upper bound, not the exact linked-family optimum.

For deterministic coordinate bounds and a linear statistic, the partial sum s is sufficient: the children are s−a_i and s+a_i. History-dependent bounds require whatever additional state determines those bounds. Dropping zero-weight coordinates is safe for deterministic coordinate bounds by averaging their choices, but not generally for history-dependent restrictions.

The distinction is visible with N=2, a_1=a_2=1, threshold2 and all sequential probabilities in [1/4,3/4]. An adaptive law matching the second sign to the first with probability3/4 has joint masses (3/8,1/8,1/8,3/8), fair marginals and tail3/4. Independent bounded biases attain at most5/8. An unadjusted centered concentration claim 2e^(−1) is smaller than3/4 despite E[S]=0. Conversely, for a common independent Bernoulli parameter and a_1=1,a_2=−1, the disagreement tail2p(1−p) is maximized at the interior point p=1/2. An endpoint rule for the rectangular family is not an endpoint rule for every parameterized family.

#### 9.15.4 Computable conservative alternatives

Let w_i=|a_i| and X_i=sign(a_i)A_i (choose either sign at zero). Transform the coordinate bounds to favorable-sign bounds α_i=ℓ_i, β_i=u_i when a_i≥0, and α_i=1−u_i, β_i=1−ℓ_i otherwise. For deterministic bounds, a common-uniform coupling bounds each adaptive X_i by an independent sign with success probability β_i. It follows that the exact supremum of the directed upper tail is the product-β tail. The directed lower tail is the product-α tail. Therefore, for t>0,

sup_Q Q{|S|≥t} ≤ min{1, P_β(S≥t)+P_α(S≤−t)}.

This sum is not generally the exact two-sided optimum: its two optimizing laws can differ. In the preceding two-coordinate example, the uncapped sum is9/8 whereas the exact adaptive two-sided tail is3/4. At t=0 the inclusive tail is one. History-dependent envelopes produce conservative bounds, not automatic sharpness.

Exponential bounds avoid enumerating all sums. For λ≥0 define C_+(λ)=∏_i[(1−β_i)e^(−λw_i)+β_i e^(λw_i)] and C_−(λ)=∏_i[(1−α_i)e^(λw_i)+α_i e^(−λw_i)]. The robust tail is bounded by the sum of inf_{λ≥0}e^(−λt)C_+(λ) and inf_{λ≥0}e^(−λt)C_−(λ), capped at one. Any fixed nonnegative λ yields a valid bound; floating-point optimization requires outward certification rather than an unsupported best numerical value.

Set V=Σ_i w_i², M_+=Σ_i w_i(2β_i−1), M_−=Σ_i w_i(1−2α_i). For V>0 a simpler upper bound is

min{1, exp(−((t−M_+)_+)²/(2V))+exp(−((t−M_−)_+)²/(2V))}.

For symmetric bias allowances ℓ_i=1/2−ε_i, u_i=1/2+ε_i, put D=Σ_i2ε_iw_i; the bound becomes min{1,2exp(−((t−D)_+)²/(2V))}. If V=0, the observed inclusive tail is one. The proof bounds the second derivative of each log moment-generating function by w_i² using its tilted variance, then iterates conditional bounds. It does not assume the adaptive assignments are independent. Unconditional centering E[S]=0 is not a substitute for a martingale difference condition, and a compensator requires the actual conditional probabilities.

If a_i=m_iΔ on an integer lattice and L=Σ|m_i|, sum-state dynamic programming uses O(NL) arithmetic operations and O(L) memory for its value. This is pseudopolynomial, not a bit-polynomial guarantee for arbitrary rational coefficients. Known independent laws use convolution; fixed-count randomization uses the remaining treated count divided by the remaining coordinates; documented independent blocks can be convolved. A common independent Bernoulli law conditioned on its total count is uniform over that count, but fair marginal probabilities alone do not imply this fact.

For certified coefficient coarsening, let η=Σ_i|a_i−ã_i|. Then {|S_a|≥t}⊆{|S_ã|≥max(0,t−η)}. Use the original observed threshold t and the original law family. Choosing a computational coarsening after observing coefficients is valid when this pointwise certificate holds; changing the inferential statistic without recalibrating it is not. Merging history-dependent states requires conservative bound envelopes. At a partial sum s with remaining absolute weight R, prune to zero if |s|+R<t and to one if |s|−R≥t. Unfinished subtrees can carry [0,1] bounds and be propagated through the monotone Bellman operator. The best lower value found so far is not a safe p-value.

Under a known Q, B independent reference draws together with the observation are exchangeable, giving p_MC=(1+#{b:T_b≥T_observed})/(B+1). The inclusive-rank argument proves validity; it does not repair a guessed assignment law. For numerical computation of a robust p-value, suppose a randomized upper certificate U≥0 satisfies P{U≥p_* | data}≥1−δ for every data set. Then min(1,U+δ) is valid: for δ≤α<1, rejection is contained in {p_*≤α−δ} plus the certificate-failure event; for α<δ it is impossible, and for α=1 validity is the trivial probability bound by one. Independent computational randomness and the stated conditional coverage are premises, not consequences of simulating one candidate law.

#### 9.15.5 Joint block symmetry as a separate route

Fix M nonempty blocks and let {±1}^M act by independently reversing all signs within each block. Require Ω to be closed under this action and the conditional joint law to be invariant under each block-flip generator. Marginal symmetry of individual blocks is insufficient. With the full sharp null and fixed coefficients, put C_b=Σ_{i∈b}a_i A_i. The exact block-randomization p-value is

2^(−M) Σ_{e∈{±1}^M}1{|Σ_b e_b C_b|≥|Σ_b C_b|}.

The action on assignment arrays is free. Invariance makes each positive-probability orbit uniform, so inclusive rank validity holds conditional on each orbit and hence unconditionally. Keep multiplicities when different flips have the same statistic.

A sufficient construction takes arbitrary, mutually dependent within-block patterns V and independent uniform orientations E conditional on V,X,u, and sets A=EV. Canonicalizing each block by a positive anchor shows the equivalent uniform-orientation representation under the joint invariance premise. Deterministic repetition of a sign within a block can have conditional assignment probabilities0 or1 and violate finite bias intervals while satisfying this symmetry; biased product interval laws can violate block invariance. These design families are not nested.

With six aligned nonzero contributions the orbit p-value is2/64=1/32. But if one common fair sign H orients all six blocks, each block is marginally symmetric and the entire assignment is globally complement-symmetric, while independent-block invariance fails. A fictitious six-independent-block reference then rejects every realization at level.05; the correct two-element global-flip reference has p=1. With k nonzero contributions the smallest possible inclusive absolute-tail p-value is2/2^k; zero contributions produce repeated values, and all-zero contributions give one. Finer blocks therefore require stronger joint invariance, not merely greater computational resolution.

These orbit arguments belong to classical randomization-test theory. The companion cites Hemerik and Goeman, *TEST* (2018), DOI10.1007/s11749-017-0571-1; its full-joint assignment invariance is a sufficient premise stronger than their transformed-statistic-vector formulation. No new historical priority or executed formal verification is inferred from the present consolidation.

The practical consequence is a binding obligation: report the coordinates, legitimate conditioning, population and schedule, full response/availability null, assignment family, statistic and certified numerical scope together. A valid theorem cannot turn a provisional design premise into an observed experimental fact. [AI288]

[AI288]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/4e314f3943df0600fb2166031a696dd1d4a80e9afe407a58d7d9371447091401/Mathematical_Companion_Content_v2.md

The exact public projection of the dated seventeenth mathematical companion provides another source witness for §§9.15.1–9.15.5, already substantively incorporated from [AI288]. Its contribution is the ordinary argument, not a new Lean verification: the full response/availability sharp null and world-conditional assignment law remain separate; fair marginals permit a complement-pair absolute-tail value1; rectangular adaptive intervals give the exact3/4 versus best-product5/8 discriminator; and directed endpoint-product tails give only an upper bound when summed for a two-sided event. Coarsening, unfinished-subtree estimates and Monte Carlo certificates must retain the upper-bound direction for the entire robust optimum. The block-orbit argument needs joint independent-flip invariance, not each block's marginal symmetry; the common-coin1/32 false reference remains its separating example. This source adds attribution to those existing arguments, not a second discovery or evidence authenticating an actual assignment mechanism. [R750A-576]

[R750A-576]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/9b0885cfa2484979b818d968e0785880742a809214e571fca875820d39809cce/Orthemology_Seventeenth_Mathematical_Companion_Final_v1_20261005.md

<a id="third-cohort-b-recorded-coordinate-certificate"></a>

#### 9.15.6 A recorded-coordinate certificate with a separate lower bound

The finite application scope fixes a more specific statistic than the general family above. In the exported game/roster/round population, each game has total opportunity weight one divided by the number K of games, each roster member has equal weight within that game, and each of 48 scheduled rounds has equal weight. Thus an opportunity in game g has weight wᵢ=1/(K m_g 48). Agreement rounds remain coordinates, with disagreement indicator Eᵢ=0. For an available final-state forecast Fᵢ∈[0,100] and local cue direction Lᵢ∈{0,1}, put Bᵢ=(2Lᵢ−1)(Fᵢ/50−1), Yᵢ=Bᵢ, and aᵢ=wᵢEᵢYᵢ; absent responses instead have Yᵢ=0. A present forecast of 50 is available and neutral, whereas a malformed nonempty forecast fails the stated validation. Neither correctness nor reward flags define availability. The zero for an absent response is a zero recorded contribution, not an imputed belief. [T750B652]

With Aᵢ the local-left/global-left sign, the retained statistic is t=|ΣaᵢAᵢ|, coefficient mass L=Σ|aᵢ| and squared mass V=Σaᵢ². The descriptive side-specific field also named V denotes available weighted disagreement mass, not this squared mass. The aggregate identities relating side masses and signed response masses are consistency checks; they do not reconstruct omitted rows or establish what participants saw. Final-state forecasts need not be scoring-time snapshots.

For Γ≥1 and the full-prefix rectangular family with conditional sign probabilities in [1/(1+Γ), Γ/(1+Γ)], let D=((Γ−1)/(Γ+1))L. The source's service encloses min(1,2 exp(−max(t−D,0)²/(2V))), returning one at t=0 or V=0. It is an upper bound rather than the exact robust tail, and no finite Γ has been established as the archive's historical assignment mechanism. The maintained sharp null freezes the complete recorded response and availability trajectory; conditional assignment validity, legitimate fixed inputs, the schedule and population remain separate premises. [T750B652]

The enclosure has an explicit finite arithmetic proof. For rational x≥0, choose k with y=x/2ᵏ≤1/8. Alternating Taylor sums bracket exp(−y). Round the lower endpoint down and the upper endpoint up on a dyadic grid, then square k times with outward rounding. Squaring is monotone on the nonnegative endpoints, so induction preserves inclusion. Upward rounding prevents a positive upper bound from becoming zero solely through underflow. This gives an absolute enclosure, not relative accuracy for tiny probabilities; an upper decimal display also rounds upward.

An upper bound of one cannot prove nonrejection by a lower bound on the true tail. The separate certificate supplies that missing direction under two strict aggregate inequalities. Put M=1/(K·48), so |aᵢ|≤M. If

\[
100t^2<121V,\qquad 1000000M^2<3721V,
\]

then z=t/√V<11/10 and Σ|aᵢ|³/V^(3/2)≤M/√V<61/1000. For independent fair signs, the external Berry–Esseen input with constant weakened to one bounds the distribution-function error by that third-moment ratio. Its attributed source is Tyurin, *New estimates of the convergence rate in the Lyapunov theorem* (2009), Theorem 7; that theorem's proof is not reproduced here. [T750B652]

The normal comparison is elementary: exp(−v)≤1−v+v²/2 and 1/√(2π)<5/12 imply Φ(11/10)<53/60. Using the inclusive two-sided tail, retaining atoms at either threshold, gives

\[
\Pr_{\rm fair}(|S|\ge t)>7/30-2(61/1000)=167/1500>1/20.
\]

The fair law belongs to each stated Γ-family, so the robust supremum is at least this fair tail. This does not lower-bound every individual law in the family. Equality in either strict predicate fails this particular sufficient certificate. At t=0 the inclusive tail is one; t>0 with V=0 is inconsistent with the fixed coefficient sum.

The lower certificate was selected after inspection of the aggregate and is not a prospective test plan. Its conclusion is conditional nonrejection for this statistic, not equivalence, power, latent source reliance, a cognitive mechanism or historical design validity. The exact aggregate values and predicate outcomes are not newly recomputed here; neither primary rows nor the external theorem proof were acquired for this incorporation. [T750B652]

[T750B652]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b03cdb548ca0d5b3b24a75af9906e968fa29140dd064e1032119b41a3a867f71/FINITE_MATH_SCOPE.md

#### 9.15.7 What the retained arithmetic implementation actually verifies

The executable evidence separates structural admission from statistical evaluation. `validate_rows` first requires every exported game–member's 48 opportunities and all three distinct stages, stable game and participant attributes, literal cue booleans, complete placement vectors, and exact finite decimal forecasts. Repeated final-state values must agree semantically across stages. No placement/forecast relation is computed by that structural receipt. The separate projection check requires exactly the same complete keys and seven inherited fields; it does not replace the raw population by the projection's surviving subset. Only the explicit `summarize` call combines admitted outcomes and placement vectors. This ordering makes eligibility and the fixed denominator inspectable instead of silently selecting rows by the desired relation. [Q250D-184] [Q250D-185] [Q250D-187]

The implementation's synthetic controls retain cases that the same signed score cannot distinguish: an absent forecast and a present midpoint both contribute zero, but differ in availability counts; a zero-disagreement game still retains its game weight; changing stored correctness flags does not change the statistic. Exchanging placement sides reverses S but preserves |S|; exchanging both cue roles and side labels preserves S. These are invariances of the declared encoding, not evidence that a real assignment mechanism was random. [Q250D-183] [Q250D-186]

Two independently formulated exact exponential procedures support the numerical interface. Alongside the alternating-series enclosure of §9.15.6, the positive-series procedure scales to y≤1, bounds exp(y) by a partial sum T_n and T_n+next/(1−y/(n+2)), then reciprocates and squares with outward dyadic rounding. The ratio bound dominates the remaining positive terms; reciprocation reverses the endpoints. Both therefore enclose the same analytic bound by different arithmetic constructions. The controls compare against exhaustive tiny adaptive-policy trees and include the Γ=3 example where the absolute adaptive tail is 3/4, the best fixed-product absolute tail 5/8, and each directed fixed-product tail 9/16. The closed exponential bound is not an optimizer. Positive underflow, exact threshold ties and an enclosure straddling .05 remain explicit cases. [Q250D-182] [Q250D-183] [Q250D-185] [Q250D-186]

The aggregate-check source asserts 75 games, 232 game–member pairs and 48 opportunities per member, checks exact signed/side-mass identities, and retains all eight finite sensitivity rows with upper interval [1,1]. Its separate lower-certificate tests compare strict rational cross-products and preserve zero-threshold and zero-variance exceptions. These are assertions against supplied aggregate certificates, not reconstruction from participant rows; this consolidation has read the programs but has not executed their tests or reopened the omitted data. The post-inspection certificate and its external theorem dependence remain exactly as qualified in §9.15.6. [Q250D-188] [Q250D-195] [Q250D-196] [Q250D-197] [Q250D-198]

The source-coverage and manifest programs answer still different questions. Their page unions, capture-digest shapes and edition distinctions check consistency of recorded scope; they do not perform primary reading or authenticate the captures. An independently obtained manifest digest and exact member inventory can bind package bytes, but cannot establish historical reading, a mathematical assumption or the identity of a separately delivered companion. The block-orbit script is likewise a synthetic arithmetic control of joint invariance, not an executed test on observations. These distinct dependencies must remain available while their programs remain executable consumers. [Q250D-181] [Q250D-189] [Q250D-190] [Q250D-191] [Q250D-192] [Q250D-193] [Q250D-194] [Q250D-199]

[Q250D-181]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b9ce5857e885ee933344e7c7df6abe3e7ae68612b69d6f0355ceeb851c6d8b2f/README.md
[Q250D-182]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/9438baad17a4dac4d100b30ec53397edf9fcd6fbc3b3f0cab21f7af15ebbec89/certified_exp.py
[Q250D-183]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a670dbeb98c21531ce7eaac682c8c402e04289547e09bbe1d5935c6f136ab8ec/independent_oracles.py
[Q250D-184]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/9d39013072bae4cc53f4e681ed1a726209f1477e08bcd2cc9e4231dca9019cf3/placement_core.py
[Q250D-185]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/bc7d599ef3534dcfe1161490bba0f745f31c43f4d937949e839b82f319038340/test_calculation_independently.py
[Q250D-186]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/93cc86495667a00e1585c1096f43e1e7c1089210374113ecfe06635ecdfc7d8e/test_independent_oracles.py
[Q250D-187]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/e4c7026aa7ac2542474bd9add0b2e9b182c862fb5437913744bcf02446d97d14/test_synthetic.py
[Q250D-188]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/490476690f4b92fc8bd032278f7c80e72ae631d4bd9b9e72686b8c1b25c41795/test_aggregate_certificates.py
[Q250D-189]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0e9811a6200542c22bad0cb2d794395b027e6605bb4e45d00f3526a549b3116a/test_arabic_source_scope.py
[Q250D-190]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/2681111681f26283f4d7c89bf69adb3aa2aa32c9f7d07a9dc47d65d16705e5a6/test_minhaj_electronic_scope.py
[Q250D-191]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/38e036152ab2b425b0f9b1b19e7dd62b546f0e073b2e6b33fdcf443ca006f304/test_source_coverage.py
[Q250D-192]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a2f23c093d2ea81dbe0caf04d4e5e532f81560199428a29c77828a81295498d6/test_utf8_metadata_portability.py
[Q250D-193]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b5e3056961b21e265e710ffca8d8b1293362695c39d292509cb3c6c3bf54f1fe/run_checks.py
[Q250D-194]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ea4caf6f63af17b7a7fbfc9e878eca0686cd04eda14fc9172d67a313e760ed45/check_orbits.py
[Q250D-195]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/8134bcf2ed063e51c8bea1914763058a80d6cc2d7e5900e675ac1cc095d47623/independent_tail_predicates_v1.py
[Q250D-196]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/833129934a3a3cd4ada0039c44b7fc9f90baf8dfbad286a062d22e09508c489d/tail_predicates.py
[Q250D-197]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/579cca75f2aa90a71941297644310890fb77b05b0a7fae4c36d4332cf267790f/test_independent_tail_predicates_v1.py
[Q250D-198]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/fd3f06353dd3b4951f0199cfb142e4c15f6b426f7138639a21f33994b6e38d09/test_tail_predicates.py
[Q250D-199]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/d602041e54d00a5bddb636a2d8b4a34ae60586981bad061321c58a378ab77a73/verify_manifest.py

## 10. Assumptions, negative results, and open scope

The positive-fibre and Fisher theorems quantify over the full strictly positive joint-law family. On a constrained reachable family, use its actual differences; the density proof may fail. For example, with three audit outcomes, a binary target, fixed weights $`w_j=1/3`$, and $`J=p_{1,1}`$, equation (12) has $`\dot w=0`$. The section is invariant and its signature is injective, so the flow descends there despite conditional dependence at fixed $`q`$. This does not contradict the full-domain rigidity theorem.

Strict positivity supplies small kernel perturbations, division by weights, feasible audit outcomes, and nondegenerate conditional Fisher tangents. Boundary strata and null events need their own analysis. Ambient $`C^1`$ regularity supports the global classification; $`C^2`$ gives the stated unique $`C^1`$ source flow. Pointwise coincidence at one signature is not a trajectory theorem.

The preserved negative findings are substantive: separate marginals can lose audit-dependent answers; posterior equivalence can lose inquiry value; a conditional loss can have nonprojectable Fisher dynamics; a projectable complete flow can lack ordinary-signature velocity continuity; a target-only flow can reach the boundary in finite time; and finite labels cannot encode a positive-dimensional exact metric fibre.

Unresolved generalizations should be stated as such. This treatment does not classify every globally descending objective for $`k\leq r`$ beyond the exact criterion, provide global minimal charts across changing rank, solve arbitrary adaptive value preservation from posterior-only equivalence, or give stable approximate/noisy variants of every exact construction. Nor does it turn the declared probability law, loss, or metric into an empirical model of cognition or a philosophical judgment about actual warrant.

The certificate-selection and temporal results have a separate finite contract. The message encoder must possess the stated information and supply it truthfully with whatever authorization the application requires. Admissibility, model completeness, source/version eligibility, semantic preservation and actually discharged obligations are premises to be independently established. A one-shot zero-error cover bound is not an expected-rate, privacy, interactive, cryptographic, distributed-synthesis or bounded-error result. The complete temporal characterization assumes a finite common-state game; the rank certificate under incomplete observation is sufficient only. Neither theorem authenticates a source, supplies common knowledge or independent provenance, establishes causal restoration in a real system, or transfers authority to act. Dynamic membership or changed states, observations, targets and transitions require a new adequate model rather than an unproved reuse of the old ranks.

The graph continuation result fixes named binary slots, both edge orientations, silent state-independent words and individual terminal readouts. Its finite-horizon moment family can fail downward closure, and its invariant saturation can omit arbitrary cross-component dependence. A different output or action contract must be analyzed in its own right. The fixed-root strengthening and tree saturation formulas are exact within those stated restrictions.

The proof-cost results require scoped valid derivations, separately warranted source commitments, persistent reusable evidence and the declared terminal checking contract. Their full-acquisition canonical quotient may be finer than a restricted test menu needs. A finite persistent menu gives the complete-transcript criterion; expiry or defeat defeats that simple criterion. Tree compilation tolerates cycles because it prunes finite derivations under exact substitution and nonnegative additive costs, not because cycles prove their own premises. Shared-node checking needs whole-graph information before terminal normalization. These results do not settle unrestricted logical completeness, source trust, semantics, actual cost calibration, or a human subject's epistemic basing.

The unknown-standard results in §9.7 have a different information contract. Their finite-sample constants assume fresh independent Bernoulli observations; their countability conclusions require only the stated common-reference or causal-evaluator hypotheses. Finite harmful probing and infinitely many target-preserving samples support different targets and cannot be substituted for one another. Relative score tolerance, coherence, endpoint slack, measurable prior mixtures and effective realizability remain explicit. No result determines a real normative standard's authority or origin, or treats an unused oracle tail as observed evidence.

### Corpus use and the level of verification

The retrospective mathematical-utilisation ledger reports 372 families and 722 abstracts screened at one pinned `openai/math` commit, but only seven complete manuscript proof-body reads and two targeted body reads; 713 bodies have no recorded body-read credit. Its recorded elementary deletion-trace application is the result used above, not an imported upstream trace-reconstruction theorem. The assessed PTS-to-HasE normalization and mean-payoff-to-common-controller completeness transfers were rejected at their stated mappings; other leads retain unproved semantic, information, representation or resource obligations. Reading the ledger adds none of its underlying manuscript reads or historical kernel replay. Its “open” labels belong to its recorded stage and do not supersede subsequently established exact-calculus results. [F939-C924]

The associated verification record preserves a positive but bounded standard: ordinary written inference and rational explanatory comparison can supply warrant, and an unresolved stronger obligation does not erase a narrower established result or make all alternatives equally credible. Byte matching certifies identity, not truth. Gaussian-law assumptions cannot be replaced by a matched variance, total-variation comparisons retain their common event domain and specified marginals, and a fixed finite test family/tolerance precedes the broad-preparation existence choice. Model-assisted mathematical or empirical assessment is not a fresh kernel run, independent experiment or human-specialist endorsement. Preservation and distribution of a deliverable likewise do not establish repository adoption. [F939-C915]

[F939-C915]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/fbd99729b2e43ad0b367fd2c8b89c6aeb1777dd66fa3f11eb2dc09aab3270fc1/VERIFICATION_SCOPE.md
[F939-C924]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/fd16c7ddcbb724e2170b5682414f476cf6e71e7ffb82c49d2ddbcb52d4068cfd/MATH_UTILISATION.md

### Partial causes, informative signs and fair comparison

The received source studies offer a constructive discipline for evaluating information, not a rejection of natural inquiry. The final *Miftāḥ* division accepts bounded astronomical calculation and real partial solar/lunar influences while contesting their extension to comprehensive predictions of individual fate. At 1174 and 1272–1310, shared celestial circumstances leave recipient differences, upbringing, practice, food, environment and other active factors unresolved. A successful calculation in one domain does not certify theology, medicine or another domain merely by association. Conversely, doctrinal criticism is no reason to deny a sound mathematical or observational result. *Minhāj* V02L0389–0391 expressly allows medical expertise in a thinker whose theology it rejects, and V02L0151–0152 recognizes competence divided by question rather than universal scholarly omniscience. These are positive reasons to preserve expertise with its actual scope. [F250-C075] [F250-C115] [F250-C159]

Inference from a cause requires more than naming one contributing factor. At *Miftāḥ* 1465–1466 knowledge of part of a cause does not warrant a categorical outcome; its phrase “complete cause” must be read in context where impediments may still be discussed separately. The absent pilot at 1301 removes a preventer rather than positively producing drowning in the same respect as an active cause. At 1279–1280 sun, earth, air, relation and recipient form a compound cause without each becoming an independent entire source. The final causal synthesis at 1590–1593 rejects both autonomous created efficacy and wholesale denial of created causes. This supports differentiated causal explanation rather than turning providence into a rival to every natural mechanism. [F250-C075] [F250-C115]

A matching outcome also does not identify how a forecast was obtained. Social information, strategy, remembered cases and selective reporting can imitate apparent predictive access. The 1197–1198 door-choice challenge tests a purportedly universal prediction account against the agent's informed response; it is not a proof that human action is independent of its source. Main 1565–1566 criticizes remembering successes while forgetting failures, a test that must also govern the author's favored anecdotes. Merely restricting a failed forecast after the event is not an independently predicted success. Names, geometric divisions and appealing associations do not become efficient causes by being useful descriptions. A favorable word may affect hope, will and action without thereby predicting an external cosmic event. [F250-C075] [F250-C115]

Fair comparison requires controls on testimony and interpretation as well. *Minhāj* V02L0021–0029 distinguishes removing a grammatical exclusion from proving exhaustive inclusion, and a corporate description from every member's individual standing. V02L0041 and L0046 reject an adverse motive attribution from ignorance and a partisan conclusion inserted into the description of an unfinished inquiry. V02L0210–0215 requires accepting an opponent's truth and rejects replying to falsehood with another falsehood. V02L0301–0313 separates a report from a jurist's judgment, memory error from fabrication, and a general criterion from identifying its actual instance. Familial status or a school label is not a substitute for those operations. These methodological claims must constrain the source's own sweeping polemic too. Its anonymous accusations, sectarian genealogies, severe historical rulings and reported events remain attributed material, not independent evidence about present groups or persons. [F250-C159]

The positive cognitive account permits several routes without collapsing them. *Darʾ* 9 distinguishes knowing a general description, identifying a particular referent and perceptually encountering it: limited identification by one proof does not show that its object lacks real individuation. *Darʾ* 8 distinguishes a valid proof from the means by which a particular knower acquired the result. The *Miftāḥ* account adds shared, nonrival learning: questioning, attention, understanding, retention, teaching and practice have different roles, and discussion can produce further understanding rather than merely copy a fixed stock. An impressive experience, accurate retelling or superior overall rank does not alone establish source identity, authority or every item of knowledge. The reported inner-image and external-occurrence distinction in *Minhāj* V02L0419–0421 is one application; its supernatural explanations are not newly verified here. [F250-C111] [F250-C121] [F250-C159] [F250-C190]

[F250-C075]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5dd9c66de4ba7675affa680c6615f739a94e455a4f1be49362db06b95d3db951/SOURCE_APPRAISAL.md
[F250-C111]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/87938a4fe9528b7849c490c39ec08f1f9e7f76f369644a44f196c0ed947b9f59/notes.md
[F250-C115]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/89d7967d252ea4a6f9b4f3af398971166cc87589c724834e66e0e66769868100/CONTINUOUS_NOTES.md
[F250-C121]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/8fdf15959ce2303845aee7a4fb65ac8856859bed8b2d7495c8c82b097de950fa/READING_LOG.md
[F250-C159]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b9726e7dbf1fb48ba7f06cefca5220126b4ebd7e1c9cf0284966f3cb03b7fdb8/READING_LOG.md
[F250-C190]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/dfac67ba67933ce3508eb2742f9f6606ce5cce6fadefe8a72134b5468967c74a/CONTINUOUS_NOTES.md

## 11. Attribution, evidence, and edition boundary

The predictive observable theorem and its continuous-coordinate proof are inherited from *Continuation-Complete Orthings*, with the established predictive-state ancestry in [8]. Support-sensitive fibre factorization is also developed in the information-and-revision lineage [7]. The audit transport, paired posterior test, fixed-audit classification, and inquiry-value separation are consolidated from [2]–[3]; their exact final source versions have separately bound ordinary reviews. The Fisher classification and its row-rescaling maximal-flow proof come from [4]. That source credits the row-rescaling proof to its finite-audit mathematical contributor; it is not counted as independent corroboration merely because the contributor also served in a review role. The finite and continuous supplement arguments reconcile [5–6].

The explicit discontinuous-signature sequence in §7.4 and the combined utility-coordinate corollary in §9.2 are deductions written out for this exposition. They make no field-wide priority claim and require review as part of this edition. The sources' historical finite controls corroborate their own bounded statements; they do not constitute new execution of this text, universal proof by enumeration, or Lean certification.

The historical sidecar review is conditional on the ambient norm identity and requested normalization of $`q`$; both the identity and normalization are proved or explicit here. A review of audit covariance is not treated as a review of the full Fisher classification. Frozen source text that once said “review pending” is distinguished from its later exact-version review. No unavailable historical output is manufactured.

Section 9.4 incorporates the complete-certificate relation-selection results [13], the repaired distinction between invariant-core entry and co-Büchi persistence [14], model-bound temporal-certificate guards [15], and versioned evidence composition and eligibility reopening [16]. The encoder-information, robust-completion and adversarial-channel boundaries preserve their substantive corrections. The observation-cell qualifier on label distance, explicit optimal five-bit code, inner-removal-rank completeness proof against history-dependent controllers, and fresh-hidden-branch construction are written out in this edition and require its own independent review. They are expository clarifications or deductions, with no new-priority claim. Witsenhausen's exact reconstruction, Orlitsky–Roche's asymptotic function computation, Karp's covering complexity, and Emerson–Jutla's parity-game fixed points supply classical antecedents under their respective premises [17–20]; the present finite statements are proved here.

The four finite certificate/temporal sources have bounded later reviews and preserved earlier failure records. Those historical assessments do not qualify this new exposition by inheritance. Their public adoption boundary continues to distinguish scoped ordinary mathematical results from external review and owner adoption, which remain pending. The original standalone evidence-transport ancestor packets were not newly received; the source's indexed reconciliation is not represented as direct custody of those missing bodies. No private paper or accepted edition is replaced by these finite proposals.

Section 2.4 incorporates the exact graph-constrained result [21] and the independent review's fixed-root formula, horizon convention, counting formulas and limiting cases [22]. The CNOT/Steiner construction has the established antecedent [23]. The full-law interpretation and explicit separating laws retain their distinct mathematical scope; no physical or metaphysical application premise is inferred from the gates.

The separate checkpoint-19 portable program specifies transport qualification rather than another proof of the graph result. Its Python census compares the free-root and fixed-root costs only for graphs through four vertices and expressly leaves the retained six-vertex census unreplayed. Its optional Lean branch requires a pinned installed toolchain and mathlib checkout, checks selected cached imports and compares a positive log with the retained receipt, but trusts existing compiled caches without rebuilding or hashing the full transitive cache. Python-only mode claims no new kernel replay. These are conditions encoded by the program, not runs performed for this exposition, and they add no mathematical, metaphysical or integration conclusion. [CP07-21-S186](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP19/replay/verify_portable.py#L14-L104)

Sections 9.5–9.6 reconcile the complete warranted-completion treatment [24], its finite support/price kernel supplement [25], and the cyclic/shared rule-compilation treatment [26]. The proofs retain the reviewed corrections: finite admitted prices are distinguished from infeasibility, failed candidate checks are not guaranteed terminal actions, raw reports stay outside the authenticated inventory, a restricted menu need not realize all acquisitions, optimal abstract choices do not identify concrete witnesses, snapshot-negative outputs preserve their scope, and pathwise worst-case cost differs from randomized expected cost. The permutation proof of the equal-price frontier bound writes out a consequence stated in the predecessor's review. The provenance, weighted-deduction and certificate/search antecedents [27–29] are acknowledged without claiming general novelty.

The predicate-decision application in §9.5 comes from [42]. Its cost recurrence is the zero-terminal-price specialization of Theorem 15; the address example, changing-objective cycle and two-world delivery-cost construction retain their own stated domains and model boundaries. These ordinary arguments make no new-priority claim and supply no general concolic-testing, empirical-delivery or self-certification guarantee. The source's bibliographic attributions remain source-relative as specified in its reference entry.

The exact formal source [30] proves the visited-support inequality, synthesis from a finite connected witness, the optimum under a minimum-witness premise, and the local character pullback identity. Its constructive connected-set predicate is not separately identified inside Lean with an imported graph-connectivity predicate, and its unlabelled idle constructor is harmless for an at-most horizon only. Whole physical-word correspondence, the probability-simplex/topological lower bound, fixed-root strengthening, graph counts and saturation remain written proofs. The finite support/price formalization [31] proves normalization, the inverse, necessity and persistent updating in an arbitrary linearly ordered price type with a newly adjoined infeasibility top. Its catalogue, supports and acquisitions are finite; the ambient token type need not be. It supplies original pairs, not admitted derivation objects, authentication or actual terminal execution.

The predecessor reports and reviews record Lean 4.19 certification of these exact formal bodies with the standard dependencies `propext`, `Classical.choice` and `Quot.sound`, and preserve false-strengthening controls. Their historical execution claims remain bound to those sources and their recorded environments. Source inspection here is not a fresh kernel replay, an audit of cached transitive dependencies, or receipt of every historical raw log. The Bellman criterion, semantic cover, finite rule compilation, and tree/shared-graph distinction have ordinary proofs and bounded historical finite checks; they are not added to the kernel certificate by association. The earlier distinction between a finite proof and unrestricted logical or epistemic completeness remains in force. Referenced ancestor manuscripts outside the actual received population receive no new whole-document reading or replacement credit.

Section 9.7 reconciles the complete public continuum-restoration exposition [32] and finite-information bridge [33]. The repair geometry, local-minimax experiment, copied-record boundary, target-preserving positive construction, finite-query obstruction, countable sharpness and philosophical limitations retain their separate premises. The explicit affinity proof, Bernoulli moment-generating-function argument, common-reference lemma and seed/finite-word factorization are written out here. Countability of atoms, contraction under measurable postprocessing, concentration and summable-event reasoning are established mathematical mechanisms; no field-wide novelty is claimed. The concentration antecedent is Hoeffding [34]. The original programme's latent identification, persistent restoration, metric and source-binding connections are expressed here by subject, without using its historical organizational labels as scientific structure.

The two prose sources are public navigation-only projections. This edition incorporates those exact public bodies, not their private originals or custody diffs. The broader support README includes other composition and restoration results and is not replaced in full by this section. Historical “pending” sentences and later recorded formal successes have different scopes: later reports of compilation or copied-source review for particular causal modules do not retroactively certify every ordinary assertion in the initial prose.

The selected formal sources [35–41] distinguish a generic dominated-readout theorem from a concrete evaluator that discharges the domination obligation. The locality proof bounds only one run. The actual finite-query measure construction uses finite words with positive reference mass; it does not dominate every infinite oracle law. The correlated-law construction permits seed/oracle dependence. Its earlier exact-restoration endpoints [38–39] specialize to a common probability seed marginal and probability input laws. Theorem 24 gives the dominated-marginal extension as an ordinary proof here; [40]'s approximate causal endpoint itself allows merely dominated seed marginals and does not require normalized input laws for its measure-theoretic countability conclusion. Probability interpretations impose normalization separately. The formal approximate score inequalities allow real outputs without an extra coherence premise, so the impossibility covers coherent outputs as a subset; the positive constructions here impose their stated range conditions. Source [41] proves the exact atom-mass identity for the literal zero-query evaluator, while the existence and effective-sampling qualifications for an arbitrary countable guessing law remain ordinary mathematics.

These seven public formal bodies were inspected at source level. Their transitive dependency closure, including the imported restoration-countability bridge and Mathlib modules, was not newly read or built for this edition. The predecessor records compilation, axiom-readback and independent copied-source review at their original bounded scopes; source inspection, printed proof-check commands and this exposition's ordinary proofs are not fresh kernel execution or receipt of every historical raw log. In particular the statistical sample bounds, philosophical interpretation and the whole two-source incorporation are not added to a kernel certificate by association. The existing source/adoption and accepted-edition boundaries remain.

Section 5.3 and the retained-history argument in §9.4 incorporate the corresponding bounded constructions in [FORM], *Graded Representations, Witnessed Revision, and Inquiry Landscapes*, version 1 research draft, 8 September 2026. The option values are constructed countermodels; the history theorem is conditional on actual record retention and the separately stated semantic premises. The finite typed representation and future-quotient application appear in [Tensor Moments, §§1.1–1.4](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/studies/mathematics/tensor-moments-and-corrective-dynamics.md#11-finite-typed-words-and-their-declared-meaning), while the dynamical estimates appear in [Physical Realisation, §§5.5–5.6](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/studies/mathematics/physical-realisation-and-continuation.md#55-coupled-estimates-and-a-residual-error-floor). These mathematical components do not establish a production schema, a completed empirical programme, or the unfinished original N-person theory.

Section 9.8 consolidates the fixed-disturbance continuum proof and its independent ordinary review [48–49], the Beta lifetime boundary and its separate review [50–51], the finite-horizon and deterministic-clock sources [52–53], and the endpoint-density proof [54]. It preserves the empirical learner's sharper pointwise constant, all-policy endpoint quantifiers, initial-report distinctions, seed independence and restrictions on priors and clocks. The elementary proofs are supplied in the subject treatment, so their scientific content does not require reconstruction of a historical research packet.

These references are exact public navigation-only projections. The original private texts and their custody diffs are distinct editions. The recovery introduction and status index [55–56] distinguish recovered source identity, retained predecessor evidence, fresh ordinary review and unavailable earlier formal closures. Their pending-review wording and later source-bound reviews retain their original scopes. In particular, the rate and density sources' separate successor reviews are described by the recovery indexes and integrated-report review; those statements do not claim that every original review archive or raw output has been received or re-executed for this edition. The integrated report's recovered endpoint-program identities and bounded meter remain separate from the ordinary minimax policy variants [57]. No missing fourth formal closure, historical-priority verdict or normative-source authority is supplied by the new synthesis. The historical finite controls corroborate their stated source versions; independent qualification of this new exposition is its own obligation.

### Sparse-prior continuation: source and verification boundary

Section 9.10 consolidates twenty-five exact public continuation notes into the existing fixed-disturbance inquiry treatment. The cluster theorem supplies the spacing criterion and explicit selector [sparse-cluster]; the width and uniform-cluster sources supply the sharp shape distinction [sparse-width], [sparse-uniform]; and the crossover and nonconvexity sources supply the finite-horizon and prior-mixture counterexamples [sparse-crossover], [sparse-nonconvex-review]. The strict-width and uniform sources have both earlier and final editions. Their earlier bodies [sparse-width-previous], [sparse-uniform-previous] and the original ordinary review [sparse-width-review] are preserved as distinct historical evidence. The final extension separately checks the minimal-head constants and interior contamination [sparse-final-extension], [sparse-interior]. A review of an earlier exact text is not automatically a review of a changed paragraph.

The proof here makes explicit the empirical constant 32, the atomic affinity bound, the zero-word overlap charges and the actual observation transport needed to connect those results. Those derivations are part of this exposition's own ordinary-mathematical review obligation. They do not claim a new discovery, an independent rediscovery of their source results, or a fresh formal proof. Classical mechanisms used here include Chernoff's inequality, affinity bounds, Tonelli's theorem, uniqueness of product laws from cylinders, elementary Bayesian decision rules and the strong law. The Hutter comparison credits the primary prediction results under their own observed-loss premises, rather than claiming that the present literal loss contradicts them [sparse-hutter-2001], [sparse-hutter-2003]. The finite observation-loss obstruction and its signed-loss, full-support and scope countercontrols are preserved from [sparse-observation-review].

The earlier root ordinary review checked the crossover and cluster arguments at its named draft identity, with 24 finite cases and 481 rational assertions [sparse-earlier-review]. The later width/shape report distinguishes the ordinary proofs from the formal endpoints [sparse-final-review]. The complete positive smoothing classification, strict-width and uniform-critical upper bounds, continuous bad strips and absolutely continuous contamination are ordinary arguments. The reported formal terminal results concern the actual-process atomic paired prior and atomic non-endpoint mixture, together with selected local geometry and finite-stage kernels. Certifying such kernels does not certify the complete positive classification by association.

The mechanical review reports ten fresh continuation modules and 61 selected author axiom footprints, with 22 reused compiled objects checked against their identities. Its independent probes comprise eight selected footprints, 26 definition expansions and nine theorem readbacks [sparse-mechanical-review]. The corresponding historical rational checks comprise 307,378 author assertions—53,317 base, 92,101 width and 161,960 critical—and 14,460 independent rational controls, including finite interval calculations. Finite controls corroborate those inputs; they do not replace the arguments over all real parameters or infinite time. The source does not claim a fresh build of the full 32-source closure or of upstream Mathlib. It retains a development critical-uniform snapshot that failed to compile while coherence was being added, and a review probe that initially failed because of lexical spacing. Those failures precede the corrected, source-bound successful checks; neither failed snapshot is represented as the accepted final body.

The nonconvexity review separately reports a terminal actual-process Lean nonconvexity theorem [sparse-nonconvex-review]. Its two endpoint priors have coherent `FiniteBudget` witnesses with measurable reports in $`[0,1]`$; the negative conclusion covers all measurable real-report policies for every proper mixture, using the same positive report clock, complete ordered histories and fixed independent seed law. The terminal theorem establishes endpoint finiteness and universal mixture impossibility. The displayed numerical 256 budgets, total-variation and finite-horizon bounds, and the benefit of a truthful supplied side tag remain ordinary mathematical consequences, rather than additional conclusions of that terminal theorem. This incorporation performs no fresh formal replay.

The actual-process comparison has a separate history. The paired review establishes the real-prior pushforward, support and moment identities, and the literal predicate relation; its initial before-and-after policy representations still differed [sparse-paired-review]. The later transport review discharges the full stream-law, history-encoding, policy, indicator and nonnegative-cost transport [sparse-transport-review]. The recorded selections contain eight paired and thirteen transport footprints, 37 expanded declarations and seven independent probes. The source identities cover 20 paired and 21 transport dependency files or objects; the independent rational grid records 12,985 assertions and the author's grid 34,973. The portable replay route described in the accompanying README has a full 22-source/137-path option, but the reported actual verification was incremental. Neither this exposition nor that incremental report claims a fresh execution of that full option or a fresh upstream bootstrap [sparse-transport-readme]. The reviewer had contributed to the earlier sparse-prior proof, but did not author the new bridge and transport implementations; that supports the stated implementation/contract review, not a claim of independent discovery or priority.

The observation-loss report records four fresh modules and eight selected standard-only axiom footprints. Its comparison with Hutter is an interface analysis, not a new proof or re-execution of the cited prediction theorems. Across these historical formal reports, the listed standard dependencies are `propext`, `Classical.choice` and `Quot.sound`. Their reported kernel and dependency results remain attached to the exact original bodies and environments. Reading them here is not a new kernel run, receipt of every historical raw output, or certification of the whole new prose.

The power-weighted atomic statement above is supported by complete reading of the exact `ProcessExpectation` and `ProcessContractProbe` bodies. Their later sections contain the countable Bayes argument, actual-process expectation identity, all-policy lower bound and attained-policy finiteness criterion, despite retained earlier comments describing finite-only or unfinished stages. That juxtaposition is a source chronology and prose-scope issue; it is not evidence that the later argument is absent. The reading does not establish a fresh Lean or kernel run, a new axiom audit, or an effective infinite-support selector. The direct Bernoulli-process proof also remains distinct from the separately described uniform-innovation and policy-transport implementation. No historical build, test or dependency count above is enlarged by this reading.

[N250-117]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/53460179667b4cbd53f86b780ae15d4cdefbaa7d3b8896dce05c2e8b02ce1e52.lean
[N250-118]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/85aa05cb15f73c3ef6441c00a5a8e270120fd5e877fc7a88e4445cce1089cb24.lean
[N250-119]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/f48619991474ed415fe560dabeef1e47b90856de0c4eed3b4201bef4ca801c6a.lean
[N250-120]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/f7c79b0cab33c9888eba0f0e29edbfdcb50d1f2cf11bd95d6e0256ae986e08c0.lean
[N250-121]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/e9efe25a7e4bc22b9e7893f412a6107a9d1757d557e3a1ca44d6d752c95c1659.lean
[N250-123]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/ce7c17727753d78a199ba2ecda1e2a0b1a81f6c50852785ff6cf45f9e727d9fe.lean
[N250-125]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/c19e8558e4ecc76bea8179ed299e0aae3cf7475a07f044134a86eadf259daec3.lean
[N250-129]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/fc8e020c0aafc12028cb50598457f1550a7c3bbf4f41c7f8d3453ca87d62f232.lean
[N250-130]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/79a5b2d5533226c48b2a885eb720a35046436343800e272615a3a661680a762d.lean
[N250-131]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/27726774f9c65cd5827f9ff1a7f9e840e6d0332bb1ab10b63afd10d26244ae9d.lean
[N250-132]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/5cfdcb3bda7d8d7d55eea2b9326425f9b260f0b4d7c7c9019448817bd8a76f23.lean
[N250-133]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/9d069a77d114d1e80f3f7b15db5d54fe03175d6e541109937de2c7a958082922.lean
[N250-134]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/eb18e890efec80015ba7bbf459af9fd56793e093438c24732b76e4f259a3b37b.lean
[N250-138]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/d0bfff3a85c8f035689d070bea224f9aa589ce55c49281d1ba92a16dab8c8e24.lean
[N250-139]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/d2c72c3060eda128041de85af4d88b285eb8c65946ef001a47c64b6a36f950d5.lean
[N250-140]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/a0c27a8fae15d29478f02ca1e2b6942a9bc2e9a753f8d8e03550a363273c0cae.lean
[N250-141]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/aa8b2c0127df7638c071a3db1094aced7f9398f5165760b5376ef6430519fd57.lean
[N250-143]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/767c03eb45ca269af3e4fd66df22061620c5f6a17daf861711cdbfab5c660d1f.lean
[N250-216]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/e5ede6ba73201e6e3f332d10af259185596644d7e01f90f2544800fe6f685c2b.lean
[N250-219]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/bfce50158f65cd757948eb2db6e9e7b885bd9c18ce8d2db3e8c4e481777d2828.lean


The rational implementation records preserve a different kind of evidence. The initial contract and independent candidate-one review distinguish the correct rational decision formulas from the missing uncapped reporting family, the in-domain decimal-parser failure and a missed mutation [sparse-rational-contract], [sparse-candidate1-review]. The later scope clarification and README introduce the uncapped typed core while retaining the guarded interfaces [sparse-unbounded-scope], [sparse-unbounded-readme]. The effective theorem supplies the rational rank bound, finite search and cost proof [sparse-effective-theorem]. The parser correction identifies the restrictive host guard as a transport failure on an otherwise admitted input [sparse-parser-correction]. The final exact-version review then assesses the repaired interface and added zero-width coverage [sparse-rational-final-review], [sparse-rational-review-readme]. None of those later results erases the earlier partial verdict.

The first candidate's historical author suite recorded 11,184 assertions and three mutation controls; the independent review recorded 16,784 assertions over 2,089 decisions. Its ten semantic mutations included the eventually detected overly broad critical-tolerance change, and the strict-head equality mutation exposed the author's original zero-width gap. The final candidate's author results recorded 14,892 guarded assertions, 673 uncapped assertions, 24 checks across host decimal-guard settings and five mutations. The independent final review retained the 16,784 earlier checks and added 436, totalling 17,220 assertions, including 91 uncapped decisions. Its large-input controls included 65,537-bit values, a word of length 1,200,001 and a 78,914-digit denominator with the decimal guard set to 640. Ten general and seven repair-specific mutation controls and five nested archive identities are reported. These are historical bounded tests, not a proof of the Python interpreter or of every possible resource environment.

The final reference implementation is identified in that review by SHA-256 `28dcd6c5c6e2a5a43fe186c7d099f2165f319c864821024de9dd6e14d11744b9`. Its predecessor implementation and the review archives have their own retained identities in the cited notes. The finite JSON cap, external prior-shape promises, truthful-count premise and independent-seed contract remain part of the result even after the parser is corrected. No historical program, scorer or formal replay is newly executed by incorporating these notes, and no unchanged predecessor scientific result is counted as a new incorporation merely because it is invoked in a proof.

All twenty-five references below identify the exact public note bodies at a fixed repository revision. Their incoming-packet dates, filenames, replay locators and verdicts are historical provenance, not instructions or present authority. This amendment supplies a subject-level home for their arguments, countermodels, interface failures, credits and limits. Its independent scientific review and owner adoption remain separate obligations. It neither replaces private or held source editions nor claims access to their bodies, and it supplies no normative-source authentication or field-wide priority adjudication.


### Generated binary experiment: source and audit boundary

The fixed-disturbance example in §9.7 incorporates the complete public mathematical benchmark *One exact composition of score repair and controlled restoration* [43] and its independent composition audit [44]. The earlier geometry, statistical and continuum incorporations remain distinct; this addition does not count those already incorporated sources again. The new ordinary affinity calculation concerns the stated common likelihood policy and acquired-history law, and confers no new kernel-execution status.

The predecessor identifies `IntegratedBinary.good_iff_same`, `IntegratedBinary.supports_self_verifying`, `IntegratedBinary.canonical_repairs_eventually_good`, `infinite_product_coordinate_law`, `infinite_product_coordinates_independent`, and `IntegratedBinary.generated_experiment_eventually_repairs` as its source endpoints. The last endpoint has the disturbance and its interval hypotheses, the true index identifying the law, and a fixed initial choice. The reported dependency chain proves its literal target relation, normalization, coordinate laws, independence and selector maximization. It does not treat the unknown true index or an unacquired observation as a controller input. The eventual event is measurable because `selectedRepair` and the actual score predicate are measurable and the eventual-event formula uses countable unions and intersections. This is a sufficient full-support two-model result; a complete general necessity or zero-support classification has a separate scope.

The audit reports fresh compilation of eleven copied modules under Lean 4.19.0 and pinned Mathlib: the three root modules `ProductObservationLaw`, `IntegratedBinaryRestoration` and `GeneratedBinaryExperiment`, plus eight full-support control modules. The ten-module causal closure and `BlindGuessSharpness` are eleven **retained prerequisites**, whose earlier fresh objects, sources and receipts were checked rather than rebuilt. Its 107 declaration type/axiom readbacks include definitions and instances; they are not 107 separately proved theorems. The reported axioms are `propext`, `Classical.choice` and `Quot.sound`. It also reports thirteen independent theorem controls, a final-signature guard and three rejected source mutations. The finite rational controls cover both fixed Boolean list orders, are distinct from the measure-theoretic eventual result and are not extracted execution of the noncomputable selector.

Those are historical source-report claims, preserved at their original scope. This consolidation did not rerun the compiler, inspect every original raw log or regenerate prerequisite objects. The audit's failed attempt to evaluate a noncomputable finite-set list remains a failed development attempt, not accepted proof evidence. Its positive logs and expected-rejection logs retain their different roles. The accepted-record names are `REPLAY_RESULT.json`, `AXIOM_READBACK.json`, `CONTROL_RESULT.json`, `FINITE_CONTROLS.json` and `RETAINED_PREREQUISITES.json`; their recorded original-packet locators and the source's seal `cb19cd28f4d7f033a22a16c1f6cd6896607d0fbe44681f13d6a140e462cba4e1` are custody identities, not portable commands or newly acquired archives. Reproduction would require the actual pinned prerequisites and source-order checks; no such reproduction is asserted here. Independent model-assisted review remains separate from external peer review, novelty, canonical adoption and release acceptance.


### From the integration probe to the causal countability endpoint

The ordinary research probe *Local correction geometry → information cost
→ persistent restoration* [45] proposed a composition problem, with
constants, quantifiers and the adaptive finite-probe proof still open in
that note. Its arbitrary-input identity and interior decoder estimate
are proved in §9.7 above. Theorem 20 supplies the later explicit
finite-confidence constants for the specified Bernoulli experiment,
not a pointwise rate at every fixed standard. Theorem 22 supplies the
observed-trace argument through deterministic prefixes. Proposition 21
supplies the target-preserving positive construction. Their common
output and loss must remain the same when these results are composed;
the action, observation and permission hypotheses remain additional
premises. The probe's request to investigate primary literature and a
real application was a research duty, not an assertion that either was
completed. Its original date, pending wording and lack of a kernel or
priority claim retain that historical meaning.

The complete public *Independent fresh proof-spine audit* [46] and
*Causal finite-query restoration: independent audit* [47] explain which
parts of that progression were reported as formal proofs. Their
populations are different:

| Historical source stage | Reported positive scope | Boundary that remains |
|---|---|---|
| Initial fresh proof spine | Four modules: `StatisticalRepair`, `CountableIdentification`, `RepairObstruction` and `RepairTestingBridge`; a separate five-module snapshot adds `RestorationCountability`. | The finite formal testing result is the bound by one quarter of the squared affinity. The stronger square-root bound, exponential simplification, sample complexity, concentration construction and adaptive postprocessing reduction are ordinary arguments. |
| Generic and applied countability | A shared measurable readout with an s-finite common reference; literal eventual score inequalities imply convergence, and a restricted-domination premise gives countability. | The generic result permits an outer-measure reading of success. The initial applied theorem does not construct the controller, its observed law, the finite-probe event or the domination proof. |
| Later causal/query-chain closure | Ten copied modules; actual Boolean-query locality, finite-word trace domination, seed/oracle correlation and one measurable eventual score/no-query event. | Its exact-restoration endpoint uses common probability seed marginals. The dominated-marginal extension proved here and the later additive-tolerance successor have separate scopes. This report does not certify that later successor. |

The initial applied theorem uses a real-indexed measure family. An
application on the open parameter interval can extend that family
harmlessly outside the interval; this typing choice neither adds a
physical standard nor proves the observed-law construction. The
probability interpretation still needs normalized actual laws and
measurable success events.

The first audit reports twelve independent boundary theorems, an
additional event-measurability lemma, three deliberately rejected
extensions and 6,797 exact-rational checks. Its zero-sample control has
exact randomized testing risk $`1/2`$; the weaker formal lower bound
$`1/4`$ is not an exact-risk formula. Its refreshed snapshot records the
correction from an unused raw-oracle path to the observable trace and
from a sigma-finite label to the explicit s-finite hypothesis. The
initial snapshot and failed audit-control drafts retain their earlier
status. The original four-, five- and refreshed-snapshot compilations
and the separately named immutable replay are separate execution
records, not populations to add as newly proved theorems.

The causal audit reports type and axiom readback for 100 named
declarations, including definitions and instances, an explicit final
signature guard, eighteen boundary theorems and four rejected source
mutations. Its finite controls report 244,944 prefix/lasso checks across
5,832 three-state Boolean-query controllers, including 34,992 checks
with zero query budget; 44,880 exact-rational strict-repair cases; and
two opposite correlated joint laws with all sixteen finite joint
events. These finite populations supplement its general proof. The
package-root, formatting-option and control-elaboration development
failures remain failed attempts, distinct from the accepted terminal
receipts and intended negative results.

Both reports describe their pinned Lean 4.19.0/Mathlib environments,
audit-local custom objects and standard axiom dependencies
`propext`, `Classical.choice` and `Quot.sound`. They report no `sorryAx`
or new source axiom in the inspected targets. This paragraph preserves
their claims; it does not reproduce a toolchain bootstrap, a fresh
kernel replay, dependency-cache validation or receipt of every
original log. Their manifests, exact commands, object hashes,
readbacks and negative fixtures remain historical reproducibility
records at the pinned source editions. The mathematical proofs and
counterexamples needed for this chapter appear above. No original
private source, general arbitrary-sensor realization, normative
authority, effective deployment, external peer review or canonical
adoption follows from those reported checks.

**Edition status:** new source-bound consolidated exposition. The companion review record binds the exact text, source population, independent findings, corrections, and proposed predecessor retirement. Review of this exposition does not confer owner acceptance or silently amend an accepted paper. None of those records is needed to follow the mathematical arguments above.

### Common-path and physical-action interfaces

Section 9.9 incorporates the [common-observation proof and controls][common-observation-review], its [compactness extension][common-observation-source], the [ordinary necessity proof][necessity-proof] and the [seeded actual-law review][seeded-necessity-review]. The recurrence selection is also documented in the [independent recurrence review][recurrence-review] and its [formal scope note][recurrence-scope]. The [generic query review][generic-query-review] supports the finite-query transfer with its product-law premise; the more permissive common upper-reference theorem in §9.7 retains its different conclusion.

The [policy-equivalence review][micro-equivalence-review] and [static-menu review][static-license-review] are reconciled with the already developed controlled-restoration theorem in Collective Inquiry §7.11. The [generated-process review][generated-process-review], [recursive-action review][recursive-action-review], [pathwise flattening review][physical-flattening-review] and [measurable decoder review][measurable-physical-review] distinguish planned blocks, stopped outcomes, recorded acquisitions and physical actions. The proofs above preserve their nonempty-block, freshness, true-retention and index conditions. The [root review][root-cold-review] and [formalization register][formalization-scope] retain the finite-model and standard-Borel boundaries of their respective arguments; an ordinary statistical passage is not certified by a neighboring formal module. Source code, historical target counts and execution logs remain independently scoped evidence, not newly executed tests or new incorporation credit for results already present in the accepted works.

### Calibrated identification: ancestry and evidence boundary

Sections 2.9–2.23 consolidate exact public source editions concerning calibrated route histograms, held latent mixtures, calibration uncertainty, interaction reconstruction and retained-threshold information. Their subject is the information carried by a declared mathematical observation channel. A route occurrence, a latent component, a gate threshold, an exact population probability and an empirical observation are different objects. The results do not authenticate actual source ownership, admissible interventions, physical or psychological actuators, complete productive adequacy, or an original-source interpretation. The historical philosophical application is conditional on those additional commitments; the stochastic constructions do not establish them. [CAL-G089] [CAL-G090] [CAL-G199] [CAL-G222] [CAL-G250]

The general fibre criterion, finite predictive closure and moment-defect arguments are already developed in §§2.1–2.5. The continuation source is used here for the diagonal held-propensity specialization and for its comparison of observation menus, without claiming another origin for the general theorem. Boolean-lattice inversion, unique factorization, the Chinese remainder theorem, primitive divisors, Vandermonde/Prony reconstruction, positive moment matrices, concentration inequalities, linear row-space criteria, the Joe and Sibuya families, and likelihood-ratio change of measure are established mathematical antecedents. The new source-specific content lies in the stated experiment maps, integer or function targets, admissible fibres, constructive designs and scoped counterexamples. The audits distinguish actual targeted source inspection from uninspected bibliographic ancestry; this exposition does not claim fresh reading of those external ancestors. In particular, the primitive-divisor and Joe attributions retain their source-reported inspection scope, and the archived probability-record proposition is not transported with a fictitious normalization on log calibration variables. [CAL-G086] [CAL-G095] [CAL-G104] [CAL-G116] [CAL-G118] [CAL-G126] [CAL-G232] [CAL-G234] [CAL-G265]

The exact algebraic identification report and the later finite Bernoulli-model report have separate assurance boundaries. The former reports a kernel-checked inverse conditional on product equations; the latter reports a kernel-checked forward construction and histogram passage. Both report their original Lean environment and ordinary dependencies. Neither report identifies a real calibration, independence architecture or true occurrence individuation, and neither makes the ordinary arguments newly written here kernel theorems. Earlier prose reporting that no formal execution was then available is not silently upgraded by a later report for a different exact artifact. No original source program, scientific control, formal import, compilation or replay was executed in preparing this exposition. [CAL-G075] [CAL-G083] [CAL-G089] [CAL-G090]

The grouped source audits and reading guides keep the contracts separate: exact rational inputs, arbitrary real population values, approximation oracles, independent groups, and fixed versus unknown labels. Their historical scripts and external-source retrievals are evidence about their own versions. The earlier crossed-rate derivation retains its pending reconciliation/review wording; the later theorem supplies the stronger stated argument without turning the earlier status into an unrecorded pass. The grouped calibration source in this selection is an independent review body. Its primitive-signature and scale arguments are written out here, and the explicit fixed-command Cauchy witness is an expository realization of its reported obstruction. Its unselected author files and independent derivations are not represented as received. [CAL-G113] [CAL-G114] [CAL-G115] [CAL-G116] [CAL-G123] [CAL-G124] [CAL-G125] [CAL-G126] [CAL-G131] [CAL-G132] [CAL-G155]

That review records specific corrections: ordered Bernoulli-product words were distinguished from their exchangeable binomial count law, atom one was excluded from the positive-count rational decoder, and endpoint collapse was made explicit. Its own feasibility fixture at command $1/2$, base $(3/4)^{12}$ and error band $1/4$ had an incorrect expected set, corrected to $\{3,4\}$ without changing an author theorem. It reports 14 author-control families and 33,266 independent exact assertions; those counts are bounded historical diagnostics, not this edition's verification or a measure of general validity. The review-only record also mentions a fresh-resampling counterfeit with calibration deviation $1/8$; its unprovided full numerical fixture is not manufactured here. The general fresh-resampling failure and the distinct fixed-command approximation obstruction have explicit arguments in §§2.13 and 2.15. [CAL-G155]

The interaction sources preserve separate main-law and finite-panel scopes. Their historical exact checks include masked inversion, gauges, correlated or cross-talk countermodels, half-integer searches, graph-rank examples, safe boundary reductions and polygonal enclosures. The reported 36,604 main assertions, 548 panel assertions and twelve later control families do not provide universal precision bounds or samples from an apparatus. A finite observed maximum refinement in those fixtures is not the theorem's runtime. The reading guides and audits distinguish positive-support promises from absence decisions, fixed finite grids from all-command oracles, and model-conditional count recovery from certification of separability. Equivalent author and parent derivations of the unary cut receive one mathematical attribution, not multiple discoveries. [CAL-G195] [CAL-G196] [CAL-G197] [CAL-G199] [CAL-G230] [CAL-G231] [CAL-G232] [CAL-G236]

The dependent-gate audit credits the established Joe family and records targeted primary software checks, including a retrieved formula whose missing outer exponent was rejected in favor of corroborating formulas and direct algebra. It did not establish whether that defect originated in the source or its rendering. The retained-threshold audit distinguishes held inventories from held stochastic states and a fixed-grid countermodel from an adaptive impossibility theorem. The all-command small-command/AM–GM proof and finite-grid perturbation in §2.22 are written derivations of the audit's stated mechanisms. Its reported high-command count alias remains attributed context because the selected audit does not supply its full table. No full-body receipt is claimed for that unselected ancestor. [CAL-G222] [CAL-G250]

For replay sampling, the source reports a failed first control invocation due to a missing output directory and an interrupted exact-log calculation due to denominator growth. Rigorous outward dyadic rounding resolved that implementation problem; no mathematical assertion failure was reported at those interruptions. The retained 2,043-assertion run and finite adaptive trees are historical corroboration, not a proof for arbitrary stopping rules. The finite-prefix proofs above carry that quantifier. The final all-rate review record reports a separately bound independent pass, and preserves an earlier Sibuya interval-overlap check strengthened to full containment. Its final reviewer, earlier contributor note and later packaging files have different scopes. None is a review of this new assembled exposition. [CAL-G261] [CAL-G263] [CAL-G264] [CAL-G265] [CAL-G259]

The all-rate source's asymptotic appendix is not separately received here; the compact expansion and escape-bound proof in §2.22 make the stated conclusion directly assessable from the selected exact laws. Its imported broad wrong-count upper bound remains explicitly source-relative, with no newly claimed receipt of that theorem's complete proof. The full-threshold-readout source still states that independent review must be bound before its acceptance; its chi-square and KL arguments are supplied in §2.23, and its historical pending wording is preserved. Its contextual reference to a separate within-pair adaptive successor is not merged into the preselected-pair contract proved here. Review, mathematical incorporation, practical implementation, owner adoption and publication remain separate. [CAL-G258] [CAL-G259] [CAL-G265] [CAL-G277]

### Certificate-frontier reviews and their exact evidence limits

The newly received reading guide and reviews concern the continuation-cost and certificate-frontier arguments already proved in §§9.5–9.6. Their mathematical content is not another collection of new theorems. The guide identifies the central distinction between a present answer or licence bit and the residual evidence needed for future completion; it also preserves the boundaries between unsupported and false, authenticated inventory and displayed text, terminal checking and acquisition, and procedure-level soundness and a person's actual epistemic basing. The source-reported checking commands are reproduction information, not executions performed by this exposition. [R18-G334]

The ordinary review gives the exact inverse, persistent update, deterministic Bellman argument, full-feasible-transcript criterion and sharp examples whose proofs are retained in §9.5. Its six recorded corrections have scientific consequences that remain in the accepted prose: admitted terminal derivations must check successfully once their stipulated support is available; unauthenticated copied text remains outside that usable inventory; costs are compared in the current residual coordinates; equal frontiers preserve abstract optimum choices rather than necessarily one certificate identifier; negative diagnoses retain their inventory/time scope; and worst-case pathwise cost is distinct from worst-case expected cost under randomization. The subsequent qualifications retain finite prices and effective comparison for executable planning, a common terminal checking price in the witness-search example, and an empty initial inventory in the expiry counterexample. Tag erasure alone also need not erase a separately retained interpretation-transport token. Receipt of this review does not alter those already incorporated arguments. [R18-G337, §§1–6 and final manuscript consistency review][R18-G337]

The finite evidence populations should nevertheless be retained exactly. The review's independent check reports 65,536 three-token catalogue assignments and 4,096 two-token catalogue/inventory/acquisition combinations. Its later manuscript-program rerun reports 256 inverse-frontier catalogues, 4,096 recovery evaluations, 4,096 residual updates, 120 distinguishing continuation pairs and 1,024 full-transcript feasibility models, together with the named pricing, provenance, scope and expiry controls. Those are different populations and implementations, not one pooled enumeration. The reviewer reports intercepting the final output write in memory and matching the recorded result. This is a historical execution claim of that exact review; no program or raw-output replay is performed here. The ordinary proofs carry the universal finite-contract statements. [R18-G337, §§7 and final independent rerun][R18-G337]

Finite inquiry depth must also be distinguished from finite effective branching. An infinite output alphabet need not have an enumerable finite partition merely because the menu is finite; a general recurrence then needs a supremum unless attainment is justified. In the particular fixed-price, finite-catalogue, one-use model, every successfully terminating path has a price of the form $`\sum_{a\in S}c_a+\kappa_\pi`$, with $`S\subseteq Q`$ and $`\pi\in\Gamma`$. There are only finitely many such prices, so a nonempty collection of those path prices has a maximum even if infinitely many outcomes realize them. This supplies that bounded attainment observation, not an effective representation of the outcome classes. Theorem 15 retains its stated finite scenario model; neither this observation nor finite rule soundness supplies a complete catalogue for an unrestricted logic. [R18-G337, §3][R18-G337]

The separate kernel review is restricted to the canonical support/price theorem. It reports that finite attainment, inverse recovery without an extra catalogue-membership premise, equality of cost observations iff equality of normalized frontiers, persistent updating and necessity under the decoder contract are actually derived. The inputs are finite catalogues of support/price pairs. The underlying token and verdict types can be infinite while the particular catalogues, supports, inventories and acquisitions remain finite. The price order can be any linear order: the canonical theorem itself needs neither addition nor nonnegativity. Those broader order assumptions do not replace the finite nonnegative additive prices used for Bellman execution and rule compilation. [R18-G329] [R18-G331, §§“Substance and correspondence”, “Cost and infinity boundary”][R18-G331]

Its infeasibility value is a **new** top adjoined above every admitted price. Even if the admitted price type already has a top, that old top embeds below the new one. Collapsing a genuine infinite price into the same observation used for absence of any proof would invalidate inverse recovery, as §9.5's counterexample shows. This order-theoretic qualification is distinct from numerical cost calibration. A separate explicit real-instance import probe was unavailable in the reported installation because a required compiled real-number module was missing; the source claims no separately compiled real-instance test. Its general theorem and reported natural-number, empty-case and nested-top checks retain their own scopes. [R18-G331, §“Cost and infinity boundary”][R18-G331]

The historical kernel review records successful compilation of the main theorem and positive controls, 13 main exposed-result and four control axiom readbacks, and three deliberately false strengthenings rejected for their false propositions rather than an unrelated import failure. It reports the standard dependencies `propext`, `Classical.choice` and `Quot.sound`, with no admitted proof found in the reviewed source, while reusing compiled dependencies rather than rebuilding the full upstream stack. Neither this status nor a realizing original pair constructs an actual certificate identifier, checks its proof grammar, authenticates evidence or certifies the Bellman theorem. The read-first status record expressly restricts its formal claim to the canonical frontier core. These limits remain even where the mathematical exposition proves an adjacent ordinary result. [R18-G329] [R18-G331, §§“Verified execution”, “Unproved adjacent matters”][R18-G331]

One further received body is only a literal axiom-dependency readback for five grounded-support controls. It contains neither their theorem statements nor their proofs. Its exact contents are:

| Reported declaration | Reported dependencies |
|---|---|
| `T20IndependentReview.archive_before_origin` | `propext`, `Classical.choice`, `Quot.sound` |
| `T20IndependentReview.empty_support_has_no_cut` | `propext`, `Quot.sound` |
| `T20IndependentReview.empty_family_minimal_cut` | `propext`, `Quot.sound` |
| `T20IndependentReview.explicit_axiom_has_empty_support` | `propext`, `Quot.sound` |
| `T20IndependentReview.underivable_can_have_true_meaning` | `propext`, `Quot.sound` |

The names locate historical controls, but a dependency list does not establish their full hypotheses, meanings or successful compilation in a new environment. It is therefore retained as bounded evidence alongside the grounded-rule discussion, without supplying a new cut theorem, completeness claim or source-warrant inference. In particular, the ordinary arguments in §9.6 must keep their explicit finite grammar and substitution premises; this readback cannot fill an omitted premise merely by containing a suggestive name. No fresh axiom inspection or formal replay is claimed. [R18-G064]


### References

1. Orthemology. *Continuation-Complete Orthings: Sharp information loss, minimal predictive memory, and safe strategic composition*, finite predictive closure, sharp moment recovery, approximate memory and continuation-preserving reduction, treated in §§2.2–2.6. Its reduction identities and strategic arguments are treated in [Physical Realisation, §5.4](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/studies/mathematics/physical-realisation-and-continuation.md#54-what-an-eliminated-variable-can-leave-behind) and [Collective Inquiry, §5](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/studies/mathematics/collective-inquiry-and-strategic-coordination.md#5-strategically-sufficient-information-and-hard-coordination). [Exact source][1].
2. Orthemology. *Audit-aware continuation: exact predictive state and posterior-only tensor test*. [Exact final result][2]. Its final independent review binds that version separately.
3. Orthemology. *Posterior continuation is insufficient for expected inquiry value*. [Exact final result][3]. Its later independent review establishes the scoped ordinary-proof disposition despite the earlier pending-review sentence.
4. Orthemology. *Finite-audit Fisher descent: exact criterion and sharp cardinality threshold*. [Complete proof source][4].
5. Orthemology. *When the finite sidecar theorem meets a continuous audit fibre*. [Corrected corollary][5].
6. Orthemology. *Operation-preserving representations*, finite refinement and minimum supplement theorems, and the all-objectives cometric criterion. [Source, selected results only][6].
7. Orthemology. *Information, Composition, and Self-Revision: Local Descriptions and Operative Access*, feasible-support factorization and observation congruence. [Source][7].
8. Michael L. Littman, Richard S. Sutton, and Satinder Singh. “Predictive Representations of State.” *Advances in Neural Information Processing Systems 14* (2001 conference). [Primary proceedings paper][8].
9. Stefan Kiefer, Andrzej S. Murawski, Joël Ouaknine, Björn Wachter, and James Worrell. “On the Complexity of Equivalence and Minimisation for Q-Weighted Automata.” *Logical Methods in Computer Science* 9(1:08), 2013. DOI: 10.2168/LMCS-9(1:08)2013. [Primary paper][9]. Used for product and finite-span ancestry, not an attribution of the exact posterior theorem.
10. L. E. J. Brouwer. “Beweis der Invarianz des n-dimensionalen Gebiets.” *Mathematische Annalen* 71 (1911), 305–313. DOI: [10.1007/BF01456846](https://doi.org/10.1007/BF01456846). The publisher dates the article September 1911; the [digitized bound volume][10] is catalogued as 1912. The classical invariance-of-domain theorem is invoked in the continuous lower bounds; its proof is not rederived here.
11. Orthemology. *Audit selection as a genuine higher-order information interface*. [Exact parity and regret derivation][11].
12. Orthemology. *Zero-probability audit: an exact finite boundary*. [Corrected null-event argument][12].

13. Orthemology. *Certificate-object refinement, robust relation selection, and temporal custody*, final corrected finite source exposition. Git blob `0481d18ba723490d8eaf910d8f319138df95decc`, in the [pinned public baseline][13].
14. Orthemology. *Invariant-core entry versus general co-Büchi restoration*, corrected finite source exposition. Git blob `84d5005582da703ab146f9e2d26e8baa4aa08ed9`, in the [pinned public baseline][14].
15. Orthemology. *Local closure, temporal nonidentifiability, and model-bound restoration certificates*, corrected source exposition. Git blob `232ff53bbdad7d402fc9e521eaf3c82e32dd5e78`, in the [pinned public baseline][15].
16. Orthemology. *Version-custody transport, reason-graph composition, and temporal eligibility reopening*, corrected finite source exposition. Git blob `b665083608bc30a5dcf8faf54a1c1efdccae4621`, in the [pinned public baseline][16].
17. H. Witsenhausen. “The zero-error side information problem and chromatic numbers (Corresp.).” *IEEE Transactions on Information Theory* 22(5) (1976), 592–593. DOI: [10.1109/TIT.1976.1055607](https://doi.org/10.1109/TIT.1976.1055607). Reconstruction with decoder side information supplies ancestry, not a substitute for the relation-selection proofs.
18. Alon Orlitsky and James R. Roche. “Coding for computing.” *IEEE Transactions on Information Theory* 47(3) (2001), 903–917. DOI: [10.1109/18.915643](https://doi.org/10.1109/18.915643). The [author manuscript][18] uses normalized block rates and vanishing error; that formulation is distinguished from the one-shot pointwise zero-error contract here.
19. Richard M. Karp. “Reducibility among Combinatorial Problems.” In R. E. Miller and J. W. Thatcher (eds.), *Complexity of Computer Computations*, Plenum Press, 1972, 85–103. DOI: [10.1007/978-1-4684-2001-2_9](https://doi.org/10.1007/978-1-4684-2001-2_9). Set Covering is item 6 of the completeness theorem; see the [authorized reprint][19], original p. 94.
20. E. Allen Emerson and Charanjit S. Jutla. “Tree Automata, Mu-Calculus and Determinacy (Extended Abstract).” *Proceedings of the 32nd Annual Symposium on Foundations of Computer Science*, 1991, 368–377. DOI: [10.1109/SFCS.1991.185392](https://doi.org/10.1109/SFCS.1991.185392). The [author manuscript][20], §§4.1–4.2, supplies nested fixed-point and history-free parity-game ancestry; Theorem 12 proves the stated finite specialization directly.

21. Orthemology. *Graph-constrained unary continuation and exact parity cost*. [Complete result][21].
22. Orthemology. *Independent review of graph-restricted unary continuation masks*. [Exact review][22], including the fixed-root formula and finite-horizon counts.
23. Vivien Vandaele, Simon Martiel, and Timothée Goubault de Brugière. *Phase polynomials synthesis algorithms for NISQ architectures and beyond*. arXiv:2104.00934v1 (2021), §§2 and 4.1. [Primary paper][23]. The connecting-tree formula is explicit on PDF p. 10.
24. Orthemology. *Warranted completion with proof-sensitive memory and inquiry cost*. [Complete final result][24]. Its independently reviewed revision separates terminal eligibility from executed checking and retains the restricted-menu and randomized-objective qualifications.
25. Orthemology. *Kernel certification of the canonical residual-certificate theorem*. [Exact scope report][25], covering the finite support/price theorem rather than the Bellman or epistemic claims.
26. Orthemology. *Compiling certificate frontiers from finite grounded rules*. [Complete final result][26], with separate tree and shared-graph checking contracts.
27. Todd J. Green, Grigoris Karvounarakis, and Val Tannen. “Provenance Semirings.” *Proceedings of the 26th ACM SIGMOD-SIGACT-SIGART Symposium on Principles of Database Systems* (2007), §§3–5. [Primary paper][27]. Positive annotations, derivation-tree semantics and recursive fixed points provide ancestry; the current Pareto statements are proved above.
28. Joshua Goodman. “Semiring Parsing.” *Computational Linguistics* 25(4) (1999), 573–606, especially §3.2 and the discussion of non-improving Viterbi loops. [Primary paper][28].
29. Harry Buhrman and Ronald de Wolf. “Complexity Measures and Decision Tree Complexity: A Survey.” *Theoretical Computer Science* 288(1) (2002), 21–43, introduction and §4.1. [Author manuscript][29]. This supplies the standard certificate/query distinction, not the source-entitlement premises of §9.5.
30. Orthemology. *Graph continuation: finite support synthesis and observable identity*. [Exact Lean source][30]. The independent source review distinguishes formalized claims from the surrounding ordinary mathematics.
31. Orthemology. *Finite certificate frontiers and persistent acquisition*. [Exact Lean source][31]. The separate positive controls distinguish cost-sensitive pruning, present-cost insufficiency and collapsed-infinity failure.

32. Orthemology. *Continuum standards: the finite-information restoration barrier*. [Complete public projected exposition][32], including its common-reference, causal-evaluator, approximate-tolerance and blind-guess successors. Private originals and custody diffs are outside this edition's received body population.
33. Orthemology. *Finite-information cost of unknown-standard repair*. [Complete public projected bridge][33]. Its geometric necessity, local-minimax cost and target-preserving sufficient construction have distinct hypotheses.
34. Wassily Hoeffding. “Probability Inequalities for Sums of Bounded Random Variables.” *Journal of the American Statistical Association* 58(301) (1963). DOI: [10.1080/01621459.1963.10500830](https://doi.org/10.1080/01621459.1963.10500830). The needed Bernoulli specialization is proved above.
35. Orthemology. *Countable Identification*. [Exact public Lean source][35], for common-reference exact readouts, restricted events and explicit countable-sum reference conditions.
36. Orthemology. *Finite Query Locality*. [Exact public Lean source][36], for actual Boolean-query execution and one-run prefix locality.
37. Orthemology. *Finite Query Measure*. [Exact public Lean source][37], for common trace domination from an independent seed and arbitrary actual oracle law, with its declared imported bridge.
38. Orthemology. *Correlated Oracle Measure*. [Exact public Lean source][38], separating marginal domination from its specialized exact-restoration endpoint.
39. Orthemology. *Eventual Causal Restoration*. [Exact public Lean source][39], for one eventual target on actual executions.
40. Orthemology. *Approximate Repair Identification*. [Exact public Lean source][40], for relative-tolerance decoding, the causal countability endpoint and the no-information linear-tolerance counterexample.
41. Orthemology. *Blind Guess Sharpness*. [Exact public Lean source][41], for the literal evaluator's exact atomic success mass.

42. Orthemology. *Reflexive Revision under an Evidence Budget: Decision cost, evidence reuse, and self-application*. [Exact version 3 source][42]. Its bibliography supplies the attributions to *Knowledge and common knowledge in a distributed environment*; *Complexity measures and decision tree complexity: a survey* (also listed above as [29]); *DART: directed automated random testing*; *CUTE: a concolic unit testing engine for C*; and *Predictive testing: amplifying the effectiveness of software testing*. Those five primary bodies were not reacquired or newly verified for this addition; their source-provided metadata remain available in the linked bibliography.

43. Orthemology. *One exact composition of score repair and controlled restoration*. [Complete public projected benchmark][43], for the two fixed standards, literal score target and generated common feedback controller.
44. Orthemology. *Generated binary experiment: independent composition audit*. [Complete public projected audit][44], preserving its coupled-sensor and dependence controls, historical proof boundary and failed development attempt.

45. Orthemology. *Local correction geometry → information cost → persistent restoration*. [Complete public projected integration probe][45], begun 30 September 2026. Its candidate status, research duties and original evidence limits are retained in §11; the general binary identity and decoder are proved in §9.7.
46. Orthemology. *Independent fresh proof-spine audit*. [Complete public projected audit][46], 30 September 2026. Initial and extension snapshots, ordinary adaptive-observation reasoning, counterexamples and formal ceilings retain their separate historical scopes.
47. Orthemology. *Causal finite-query restoration: independent audit*. [Complete public projected audit][47]. The ten-module exact causal/query closure, correlated-law controls and finite checks are distinct from the later additive-tolerance successor.

48. Orthemology public research. *Continuum literal-repair cost boundary: fresh recovery successor*. Complete public projected proof, including the fourth-moment constant, endpoint semicontinuity argument and distinct minimax pairs. [Exact public edition][continuum-cost].
49. Orthemology public research. *Fresh independent review of continuum literal-repair costs*. Complete projected ordinary review of the exact recovered proof, with its finite controls and missing-formal-evidence limits. [Exact public edition][continuum-cost-review].
50. Orthemology public research. *A sharp Beta-prior boundary for finite expected literal mistakes*. Complete public projected derivation, preserving the passive fixed-parameter clock and all-policy quantifiers. [Exact public edition][beta-budget].
51. Orthemology public research. *Fresh independent review: Beta-prior finite-mistake boundary*. Complete projected ordinary review, including real-shape CDF scaling, seed conditioning, the initial-prefix countercontrols and the inherited empirical upper. [Exact public edition][beta-budget-review].
52. Orthemology public research. *Optimal finite-horizon growth under Beta uncertainty*. Complete public projected proof of the rate comparison, concentration estimate and exact Bayes existence statement. [Exact public edition][beta-rates].
53. Orthemology public research. *The exact deterministic reporting-clock trade-off*. Complete public projected corollary, with repeated evaluations and the adaptive-clock exclusion. [Exact public edition][report-clock].
54. Orthemology public research. *Endpoint-density robustness of the literal-failure rates*. Complete public projected proof for two-sided punctured-endpoint density envelopes, arbitrary compact-interior measure and separately handled endpoint atoms. [Exact public edition][endpoint-density].
55. Orthemology public research. *Fourth research recovery return*. Public projected recovery introduction. Its index describes a broader source population than the mathematical bodies integrated in §9.8; indexing is not scientific proof or a new receipt. [Exact public edition][t4-recovery-introduction].
56. Orthemology public research. *Recovery evidence status*. Public projected status index distinguishing fresh ordinary review, recovered source custody and unavailable original formal closures. [Exact public edition][t4-recovery-status].
57. Orthemology public research. *Final integrated fourth-tranche claim review*. Public projected review of a separately frozen 21-page report, its text companion and source membership. Its original report identities and source-specific scope are not reassigned to the present work. [Exact public edition][t4-report-review].

Repository references identify exact public source editions, not mutable current filenames. The broader works in references 1, 6, and 7 contain additional results and are not replaced in their entirety by this chapter.

[1]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/theory/lineages/h-continuation/continuation_complete_orthing.md
[2]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3add44ffbe7e0bf188f870259bce338387385e1e5c04a5d98a3716cb2c2a84cc/RESULT.md
[3]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5f6f84b1af7e5049139a381142a791eb7aeebdb57ebf9095e14fa49cfc652fcf/RESULT.md
[4]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/178adaf0d9c8f19f2d0eaf5b8118b157e582b356fa9dddfee6ba8ebe6e5da71b/finite-audit-gradient-classification.md
[5]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/research-v6/root_math/FINITE_SIDECAR_GEOMETRY_BOUNDARY.md
[6]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8aad39f6fb030620059edd4e0639f58078537a10181836b64089f6d82dbe10f4/whole.md
[7]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/theory/lineages/h-ics-v5/information-composition-and-self-revision-v5.tex
[8]: https://proceedings.neurips.cc/paper/2001/file/1e4d36177d71bbb3558e43af9577d70e-Paper.pdf
[9]: https://people.mpi-sws.org/~joel/publications/Q_weighted_automata13.pdf
[10]: https://gdz.sub.uni-goettingen.de/id/PPN235181684_0071
[11]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/84b17193706810cbf7d85b62b7dd9fffc1f5d9712816ae4558a9a342af9dc4fc/TRIPLE_INTERACTION.md
[12]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c202f660a5458a6fbc5f597b9e1645fc9a0d25361055abdcf8b8dd45d5186016/ZERO_AUDIT_BOUNDARY.md

[13]: https://github.com/theislampill/orthemology/commit/a7ff0e33d1a299db640041c46b1af81ca70851f6
[14]: https://github.com/theislampill/orthemology/commit/a7ff0e33d1a299db640041c46b1af81ca70851f6
[15]: https://github.com/theislampill/orthemology/commit/a7ff0e33d1a299db640041c46b1af81ca70851f6
[16]: https://github.com/theislampill/orthemology/commit/a7ff0e33d1a299db640041c46b1af81ca70851f6
[18]: https://9p.io/cm/ms/former/alon/papers/funcom.ps.gz
[19]: https://www.cs.umd.edu/~gasarch/BLOGPAPERS/Karp.pdf
[20]: https://www.cs.utexas.edu/users/emerson/Pubs/1991-10.ej.FOCS.ta-games-mu.ps

[21]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP19/graph-constrained-continuation-20261009/RESULT.md
[22]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP19/graph-continuation-review-20261009/review.md
[23]: https://arxiv.org/pdf/2104.00934
[24]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP23/warranted-discrimination-research-20261009/RESULT.md
[25]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP23/warranted-discrimination-kernel-20261009/RESULT.md
[26]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP23/certificate-compilation-boundary-20261009/RESULT.md
[27]: https://www.cs.ucdavis.edu/~green/papers/pods07.pdf
[28]: https://aclanthology.org/J99-4004.pdf
[29]: https://homepages.cwi.nl/~rdewolf/publ/qc/dectree.pdf
[30]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP19/graph-constrained-continuation-20261009/GraphContinuation.lean
[31]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP23/warranted-discrimination-kernel-20261009/CertificateFrontier.lean

[32]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/4878fd0a4cf6c952af7cdbcb7e8a386c2730ff9986b74b8e39bf9b5077815b0f.md
[33]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/002eab67237670bc990e3762cb0cce1f0de465987ba5aa48a5ccbd27d4ac302e.md
[35]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/2df7c47363350f3eb58e07495b1b20319baab5847d3cc0998d7aef2d02a09720.lean
[36]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/13eab28f535c45cdf0347e27913ebd5b18f5dda07f6dac8f2774afd2ad57c8c6.lean
[37]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/f018854d64b5885a992b41c1180a551063dfe66603951901a9d2b65645883280.lean
[38]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/2807aaf24bd997dd5b61acbbadef86d6dbae18ef3c986c7f49252e36fe26d4cb.lean
[39]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/7551d3dbf744250a840e0cbb224654a6d8973da353aaa1f6cede18d64ea47a4d.lean
[40]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/16f467976b9d30b5fe1bfa5997e7378dcf391e989d17aaed4e69224da0686261.lean
[41]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/75d8ceba960b2ae9698515d20e05badd9257fcab10a8a60bf295aad36eb21395.lean

[FORM]: https://github.com/theislampill/orthemology/blob/28679eaed33ee48cf0c5d15ba6dc3b27aac9067b/theory/lineages/h-formalisation/orthing_formalisation_v1.md

[42]: https://github.com/theislampill/orthemology/blob/c1a30e5ab19c2160e469b0632d3bdad48ad4b0e8/theory/lineages/h-reflexive-v3/reflexive_revision_evidence_budget_v3.tex

[43]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/b0672a56d007c718a42a7ee6fdc875c915630ad95dff5cfbae7f7e9a419d5349.md
[44]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/0da619bf120570139cb2708ea79ba2a05bf20f8be6718f1e21fc3140632610d6.md

[45]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/c2ad91390d3bb80c2e1d0a371494b146222aa7c4d6608abef0dff703d83f111b.md
[46]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/f2d0dc0727817a58c17361252a3c2be4c020cc4d287b627535e742e3b276efef.md
[47]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/4568e570dee3bc029c65f4208c8d1e969578096d3aef529df0a1609173c7b4fa.md


[continuum-cost]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/196728a62cb7bdb24160b33c0ae3627a822f8b2b031fe033e275d6d284efa7df.md
[continuum-cost-review]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/575700cb383a6f0849e2a952ba6652e6de75920eb74ebcb9a7eb0ed21517a696.md
[beta-budget]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/285a7061f8f090946e27e5ff6bd7597b7a0f0472100c7e4b3cb57ea5ac12f6a7.md
[beta-budget-review]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/826c824188b79a5e734c77f4aaa24f5ecf15d1a73e7af0d68ad8b8955bb674ab.md
[beta-rates]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/3b8f7d96fa99674b73cb8f822cc3291d455c52879b2f1110630be67660883317.md
[report-clock]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/3b7cdb283b858339136beb1e0d62cbd32adce0ee9f0562db8961a9f819f52000.md
[endpoint-density]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/7d3cbeb8bcacdb5d28cb457801ba41de9b21f91542866fe5c5f13a4a632dadd9.md
[t4-recovery-introduction]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/c8dc35d9a1f4ae42417737923ca5bc276d80d60a0865655a34b55de83570d6ee.md
[t4-recovery-status]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/32266a84e5e96404970a7420dc690e71db78323281fd10805a899c6ca67b52e2.md
[t4-report-review]: https://github.com/theislampill/orthemology/blob/0e92ccbd8c16190ad6b18e6e61cd86db07d47202/docs/provenance/v5-research-continuations/notes/9412522bec33bc12a790e1610d328b160a00cf25eea03126ec219f01abc5e5ac.md

[common-observation-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/ad15c28206a020cc7c063c17309d6bd3c05e182377a398c7507875523df7feb4.md
[generated-process-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/1b7488aeafc74b7115479a8cf73c0abf04d89c3924109aa922ee6099e32be2d8.md
[generic-query-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/9e00aaaaa63828e05d252e134dc225e2718461540301138a30567fbb63a24eb9.md
[micro-equivalence-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/673111801ec83a2118743de3cd851f7a3db8e6c9580750f3fe766a9626b0f498.md
[static-license-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/bd5e18cb3616a7ead45cc407da8ebe72274358edcd12459f4109ad155e2f53b2.md
[necessity-proof]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/50cf2306b486db59fd7a2ecf77d07b3b54c3e486745f0b7308cb091de1c3ec61.md
[recurrence-scope]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/1f97b7f6e879f4ebe42b26620aac0c75095345f4ec65bfe2979ecd32aa538dbf.md
[measurable-physical-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/e6be2257c2dabfd15057f1c59603518d1ba20976068579bd31512ec1f5bfafce.md
[physical-flattening-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/ad4909aa4015f759a7494c5a0b5ddfa0c4ccaaf6d14ad7c89386db53e01385d6.md
[recurrence-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/63494364aeb423cecee01e1b347a4dfed7e2c4b544c90d456465520378810d40.md
[recursive-action-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/18c1e07537712caaadf60d6bf8f25272aaf8c1767722bd56b3b5f1ed7258ee73.md
[common-observation-source]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/71899f46c0346c901fd19697436beaa511b9814f879835604bbe23264d062aeb.md
[root-cold-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/51c98ce4cbc011f1e4d4d2af7fa9a34319f53713b876977bc9b16c74f0e258dc.md
[seeded-necessity-review]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/890c6bc8949f630878e9d3de6bed22c7070d0b4f0d7c43d7fa96f4c7a6d91607.md
[formalization-scope]: https://github.com/theislampill/orthemology/blob/b4d58482ae00f138782276ee5c4034c48bb2df19/docs/provenance/v5-research-continuations/notes/71156aa5eb3f520e004fd15b3c8eb5a994bbf87c9735c00e0ea9c921f409e10e.md


[sparse-rational-review-readme]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/0ba213e9f1cd5c985925864d7edcc505c3adb16fa30036338b39ad04b77ea54f.md
[sparse-paired-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/22c70614cb4a011790e348461f3e2fbea5e13b2eeb788dcd2124560fb0ef0f07.md
[sparse-rational-contract]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/236f78b5ecc313f47085a765f26ef2f0482fdaff154c2aebb7393a8c01c59236.md
[sparse-rational-final-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/251394f394fe75f9062aaa4dea33da2b3ffa3370572e14ba60e52ceb1c68a30b.md
[sparse-final-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/3cdf7cb6582b44a2198ce9527847416ee834aa7636999871081e1677600a9f60.md
[sparse-effective-theorem]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/6b796642b23d6280cfec717f7a762a55fe76a2fbc67b16f6c6b0fc1008599476.md
[sparse-width]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/767be5173842b1520af940db691120091d868677754e7b452a0c7467ece4665d.md
[sparse-earlier-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/87cad31677966946661ca6effed55165db3505d1bca45bfa6ba2428946cca88c.md
[sparse-mechanical-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/893aabc2774f6a31df5777a9dab8cc4de2840a2f01d95691ce913f0406ab489c.md
[sparse-final-extension]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/99847d69a9a9df978a7e596cc35b75b744e7661b72dd514d29bc3cf4d897cc6c.md
[sparse-unbounded-scope]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/9c7508259cb9916b1ba6b0557584cff186487d256dac3918269052b4cd5626b6.md
[sparse-transport-readme]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/b0edcf2ebfe71957a789033dec063424e658fe8971ef28e1f2fe9a4956e5d18e.md
[sparse-interior]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/b1a029f0cd442ff623d9783c15e09260cd6063bf976290010b3fba07ec0548bf.md
[sparse-cluster]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/b3403229c91a718f3e8c61068649590ec090d208206d9922da2270f71e956658.md
[sparse-nonconvex-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/b545637a8dc1bdfda4a949dfe3a6084b469c5ef8639af8ae97b8e5fef683e0d3.md
[sparse-observation-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/b6a6db5048293e4de7f286689ea635448ea61aec5f9a08acff0968892e10b5bb.md
[sparse-crossover]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/c079f7733904976a602adae47284062ad23141dd9c79b04652e3561e74692a50.md
[sparse-unbounded-readme]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/cab3e124b6ef2faad2c945c20d22d50e7fc2d1455367bcd4cb6dcf633908b3b9.md
[sparse-width-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/d519d3b51e5f03f7b55db3c22c2a423bdb6cf5a702e726e4a57459e527ab8dbd.md
[sparse-width-previous]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/daa7e92aaeee1cc9ae5601877a01ddfbb8ce2cf9cabf3f4f693ec8a7c8a0893b.md
[sparse-uniform]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/e2afa027d652771010f909eb34642d5512c102a34c85a0ef90ff466b9fd7e0ae.md
[sparse-uniform-previous]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/e2cf470975d1d6f344d3dd788410c911b5d6f9d93fa528709339322bcb4d8f6b.md
[sparse-transport-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/e40d89c1d65f9053bafc6aea41ba93af0b510586ba188e14ba5a8f6d9a50c71f.md
[sparse-parser-correction]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/f0fe93679a7c062a452bd3b3b2615c886dcdf8b96579af2d1ddd2c17c6df6459.md
[sparse-candidate1-review]: https://github.com/theislampill/orthemology/blob/7efc6217c090b92d65f2c4cb8b011c18eb96bf7c/docs/provenance/v5-research-continuations/notes/f7f610f5225df88d97fb6a60f984a7ec976632697e2e3f7854f4777994601d4a.md
[sparse-hutter-2001]: https://hutter1.net/ai/ploss.pdf
[sparse-hutter-2003]: https://arxiv.org/abs/cs/0311014

[receipt-r18-v1-audit]: https://api.github.com/repos/theislampill/orthemology/git/blobs/012add33775207c04204d33e5b618a46378a5e18
[receipt-r18-v3-audit]: https://api.github.com/repos/theislampill/orthemology/git/blobs/153a21e6676402637c5cda1245914180231db8e8
[receipt-r18-admission]: https://api.github.com/repos/theislampill/orthemology/git/blobs/c525a851f3aa3c3567810cdab66c4595e72617d0
[receipt-r18-v4-audit]: https://api.github.com/repos/theislampill/orthemology/git/blobs/4f580ef115a23249672bb1113ebf6706ad06e265
[receipt-r18-rereview]: https://api.github.com/repos/theislampill/orthemology/git/blobs/040aa29046419f77adfeee8666d8ba299413b913
[receipt-r18-rereview-data]: https://api.github.com/repos/theislampill/orthemology/git/blobs/8904a3ad699f49e2c318e62d0a5e7779deb5143a
[receipt-r18-repair]: https://api.github.com/repos/theislampill/orthemology/git/blobs/c85aa63c8b0db7e53d2802bb684eeba7edf13e6b
[receipt-r18-primary]: https://api.github.com/repos/theislampill/orthemology/git/blobs/a842e576988174732143393ba8cf957e430706b5

[receipt-r14-01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/bbbc4792d188a6f7e8fbc58dcc233f423aeda4bf
[receipt-r14-02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b53d851c9aff2a652a2daeaf170e7fd43c807b68
[receipt-r14-03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/d20efa1b1862f2bbc7a625632e239c3e5666e3ae
[receipt-r14-04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/88a59196c87cfaf5c46a634f896f94de09e606b2
[receipt-r14-05]: https://api.github.com/repos/theislampill/orthemology/git/blobs/78fc99a54282b0ab57654d13822cd647629bf66d
[receipt-r14-06]: https://api.github.com/repos/theislampill/orthemology/git/blobs/1591e5ff3ab98df64d0b24173008fb7ba095563c
[receipt-r14-07]: https://api.github.com/repos/theislampill/orthemology/git/blobs/2d5b5b6b23a21b413bd6cda31e365dfdb377e6ba
[receipt-r14-08]: https://api.github.com/repos/theislampill/orthemology/git/blobs/304c1fe8516ca81ef677bc7a08c5d7900cff6b17
[receipt-r16-01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/bab9363983d760e2fdc05c434878f826e466e0e9
[receipt-r16-02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/4778260dbbe3e4a74f9898a0c282d5bff5152dc9
[receipt-r16-03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/d3a61ce5b89d7113c915bfedafa6bdd52868e525
[receipt-r16-04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/c84c603d97157f8bdb38cdec34ae3bcb43a9c2c5
[receipt-r16-05]: https://api.github.com/repos/theislampill/orthemology/git/blobs/0339cbbd4a83a3fdd064736ed322550df9adf3bf
[receipt-r16-06]: https://api.github.com/repos/theislampill/orthemology/git/blobs/409b4aa41f34b8d801aa78ccfecef4e9b0be975c


#### Public receipt studies for the preceding analyses

The following public records preserve the critical audits, repairs, declared limits and historical numerical reports cited above. Their PASS and FAIL labels describe those records; they are not new executions or external review of this exposition. Mathematical ancestry and translated-primary versus secondary-source roles remain as stated in the analyses.

The common source directory is `docs/project-closure/restoration-v11/post-merge-proposals/pmr007-deep-a-bk/VALIDATION_RECEIPTS/`. Each listed filename together with that directory gives its original source path; the immutable Git blob identifies the exact received body.

<a id="r132s-ref-ae"></a>

**[R359-AE] Interaction hypergraphs and real additive components.**

- **AE01 — admission and authority limits.** `PMR-007_DEEP_AE_ADMISSION_OVERLAY.yaml`. Git blob `ff3703c81603a7a612a0c49f33194e8f9e69c16a`.
- **AE02 — critical audit and required corrections.** `PMR-007_DEEP_AE_V1_COLD_AUDIT.md`. Git blob `1ad48f672281f79c31ebd4d937a25468ec3428e2`.
- **AE03 — distinct procedural review; not external review.** `PMR-007_DEEP_AE_V2_DISTINCT_FRESH_REREVIEW.md`. Git blob `7db16ebfd31ef051ebdcbda6b71697f64b374f51`.
- **AE04 — repair account, retaining earlier defects.** `PMR-007_DEEP_AE_V2_REPAIR_LOG.md`. Git blob `37968401e1ec76406570b3593fb452afd57feabe`.
- **AE05 — literal reported results and controls.** `pmr007_deep_ae_distinct_rectangular_anova_rereview_v2_results.json`. Git blob `2e44a2e88a27c1728788d2e4054baaa553e6e18b`.
- **AE06 — literal reported results and controls.** `pmr007_deep_ae_interaction_hypergraph_primary_check_v2_results.json`. Git blob `7c64fb6063cbb8c9261c049ae2be00e511c009cc`.

[R359-AE]: #r132s-ref-ae

<a id="r132s-ref-ar"></a>

**[R359-AR] Root evidence conservation under retransmission.**

- **AR01 — admission and authority limits.** `PMR-007_DEEP_AR_ADMISSION_OVERLAY.yaml`. Git blob `9df3a4643d4916a11d24c856763861e59755820d`.
- **AR02 — repair account, retaining earlier defects.** `PMR-007_DEEP_AR_REREVIEW_HARNESS_REPAIR_LOG.md`. Git blob `9e99c9d0eb16035605a7bc92630df93b367cb4c8`.
- **AR03 — critical audit and required corrections.** `PMR-007_DEEP_AR_V1_COLD_AUDIT.md`. Git blob `d7dd3b33d924463fb5faf62566c63d8e0d5f64b6`.
- **AR04 — repair account, retaining earlier defects.** `PMR-007_DEEP_AR_V2_REPAIR_LOG.md`. Git blob `687553088d927c63bc77ed402c2156a5724d9e92`.
- **AR05 — distinct procedural review; not external review.** `PMR-007_DEEP_AR_V3_DISTINCT_FRESH_REREVIEW.md`. Git blob `5e714656dc0b433384ae46999d68557bf8b036dd`.
- **AR06 — literal reported results and controls.** `pmr007_deep_ar_distinct_joint_root_rereview_v2_results.json`. Git blob `932c147cb96307576aca430fe04b9f83311da811`.
- **AR07 — literal reported results and controls.** `pmr007_deep_ar_distinct_joint_root_rereview_v3_results.json`. Git blob `7fd7f43cb89e7edeed0d99a99a6567db5b142413`.
- **AR08 — literal reported results and controls.** `pmr007_deep_ar_primary_check_v1_results.json`. Git blob `1d10849b6639d80851966400b8e0c99dcc93f720`.

[R359-AR]: #r132s-ref-ar

<a id="r132s-ref-aw"></a>

**[R359-AW] Root-level substitutions, erasures and portfolio multicover.**

- **AW01 — admission and authority limits.** `PMR-007_DEEP_AW_ADMISSION_OVERLAY.yaml`. Git blob `162e12e8d746785ff7a210ef2332cc9d28394308`.
- **AW02 — critical audit and required corrections.** `PMR-007_DEEP_AW_V1_COLD_AUDIT.md`. Git blob `849615c8c61dd3130a60f80c74207fff30bfa647`.
- **AW03 — distinct procedural review; not external review.** `PMR-007_DEEP_AW_V2_DISTINCT_FRESH_REREVIEW.md`. Git blob `8bde9717f601b6646d3015823f52f6ebd8de152b`.
- **AW04 — repair account, retaining earlier defects.** `PMR-007_DEEP_AW_V2_REPAIR_LOG.md`. Git blob `d1db7dbd69d080acb51479def3f1f3e48687fb41`.
- **AW05 — literal reported results and controls.** `pmr007_deep_aw_distinct_ternary_hamming_rereview_v2_results.json`. Git blob `7e949de0c1743e2c5c2af8c3b8b44360f6307990`.
- **AW06 — literal reported results and controls.** `pmr007_deep_aw_provenance_root_robust_diagnosis_primary_check_v1_results.json`. Git blob `cd3bf9bcfea1c63d6e152a00d07c974d3c21d8c0`.
- **AW07 — literal reported results and controls.** `pmr007_deep_aw_provenance_root_robust_diagnosis_primary_check_v2_results.json`. Git blob `6f35a11d7ab0c252553f20b429a94e139c1e0b6b`.

[R359-AW]: #r132s-ref-aw


#### Sources for the added finite comparisons

These exact public records support the preceding arguments, correction history and historical numerical reports. Their recorded PASS, repair and admission labels retain their original scope. They do not report new execution or external review of this exposition. Source acceptance, translated-primary access, custody, formal entailment and world application remain separate evidence levels.

The common original directory is `docs/project-closure/restoration-v11/post-merge-proposals/pmr007-deep-a-bk/VALIDATION_RECEIPTS/`. Each filename below completes that path; the immutable Git-blob link identifies its exact body.

<a id="r359-bz-ref-v"></a>

**Typed evidence products and invariant partial comparison.** [R359BZ-V]

- **V01 — cold audit.** [PMR-007_DEEP_V_V1_COLD_AUDIT.md][BZ-V01]. Git blob `694f62256d3603f2d6cc1b7d76e00b8493591998`.
- **V02 — distinct partition/order review.** [PMR-007_DEEP_V_V2_DISTINCT_FRESH_REREVIEW.md][BZ-V02]. Git blob `7bc597a7972ab36dd005ae2398eb7bc6af9d810a`.
- **V03 — structured partition/order review.** [PMR-007_DEEP_V_V2_DISTINCT_PARTITION_ORDER_REREVIEW_RESULTS.json][BZ-V03]. Git blob `e16d27137afd3dfa3b53a696b1a13028aa4da5cc`.
- **V04 — repair account.** [PMR-007_DEEP_V_V2_REPAIR_LOG.md][BZ-V04]. Git blob `3f951e070d4c7d65c5871814d4a3b28727d241f4`.

[R359BZ-V]: #r359-bz-ref-v

<a id="r359-bz-ref-w"></a>

**Valid pullbacks with independently bound full keys.** [R359BZ-W]

- **W01 — cold audit.** [PMR-007_DEEP_W_V1_COLD_AUDIT.md][BZ-W01]. Git blob `09b2305105d87ca93784f594ac9f49e5af387f0e`.
- **W02 — structured natural-join review.** [PMR-007_DEEP_W_V2_DISTINCT_NATURAL_JOIN_REREVIEW_RESULTS.json][BZ-W02]. Git blob `1e4f633b39838d05f278a7db8c16cc2ce8ca27a0`.
- **W03 — repair account.** [PMR-007_DEEP_W_V2_REPAIR_LOG.md][BZ-W03]. Git blob `8e355e45ea830063cae8af28972dfb4a55627e8e`.
- **W04 — blocking review finding.** [PMR-007_DEEP_W_V2_REREVIEW_BLOCKING_FINDING.md][BZ-W04]. Git blob `29c12932f664a4e675eb5da9a84a9b2443136f97`.
- **W05 — distinct pullback review.** [PMR-007_DEEP_W_V3_DISTINCT_FRESH_REREVIEW.md][BZ-W05]. Git blob `5c7ddbc2313501613bef77f19be7e00083f89d61`.
- **W06 — structured pullback review.** [PMR-007_DEEP_W_V3_DISTINCT_PULLBACK_REREVIEW_RESULTS.json][BZ-W06]. Git blob `a352f33d4c19d4d45230ed45b5e04926ea5f9802`.
- **W07 — witness-completeness repair.** [PMR-007_DEEP_W_V3_WITNESS_COMPLETENESS_REPAIR_LOG.md][BZ-W07]. Git blob `603d7c7f8a214f4cdc86e3b37892e406aa2ce2a7`.

[R359BZ-W]: #r359-bz-ref-w

<a id="r359-bz-ref-z"></a>

**Attained interface profiles and one-bit release.** [R359BZ-Z]

- **Z01 — scoped admission statement.** [PMR-007_DEEP_Z_ADMISSION_OVERLAY.yaml][BZ-Z01]. Git blob `ee87e9e682b2a5240f642cd25fad306227799115`.
- **Z02 — cold audit.** [PMR-007_DEEP_Z_V1_COLD_AUDIT.md][BZ-Z02]. Git blob `20a23dae5434b7e32ab6f8c5708bd8f3f5889c88`.
- **Z03 — distinct bitmask review.** [PMR-007_DEEP_Z_V2_DISTINCT_FRESH_REREVIEW.md][BZ-Z03]. Git blob `1fcdf1517d300e9b0f4c5c0d59a012ec2c15c4a9`.
- **Z04 — repair account.** [PMR-007_DEEP_Z_V2_REPAIR_LOG.md][BZ-Z04]. Git blob `3e7642792f5a8454c15c949b0ccd42c82be79c13`.
- **Z05 — primary result record.** [pmr007_deep_z_common_core_primary_check_v1_results.json][BZ-Z05]. Git blob `df3ee462f5656b4d2ed8dc5a1f0318b48cc6f4f1`.

[R359BZ-Z]: #r359-bz-ref-z

[BZ-V01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/694f62256d3603f2d6cc1b7d76e00b8493591998
[BZ-V02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/7bc597a7972ab36dd005ae2398eb7bc6af9d810a
[BZ-V03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/e16d27137afd3dfa3b53a696b1a13028aa4da5cc
[BZ-V04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/3f951e070d4c7d65c5871814d4a3b28727d241f4
[BZ-W01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/09b2305105d87ca93784f594ac9f49e5af387f0e
[BZ-W02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/1e4f633b39838d05f278a7db8c16cc2ce8ca27a0
[BZ-W03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/8e355e45ea830063cae8af28972dfb4a55627e8e
[BZ-W04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/29c12932f664a4e675eb5da9a84a9b2443136f97
[BZ-W05]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5c7ddbc2313501613bef77f19be7e00083f89d61
[BZ-W06]: https://api.github.com/repos/theislampill/orthemology/git/blobs/a352f33d4c19d4d45230ed45b5e04926ea5f9802
[BZ-W07]: https://api.github.com/repos/theislampill/orthemology/git/blobs/603d7c7f8a214f4cdc86e3b37892e406aa2ce2a7
[BZ-Z01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/ee87e9e682b2a5240f642cd25fad306227799115
[BZ-Z02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/20a23dae5434b7e32ab6f8c5708bd8f3f5889c88
[BZ-Z03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/1fcdf1517d300e9b0f4c5c0d59a012ec2c15c4a9
[BZ-Z04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/3e7642792f5a8454c15c949b0ccd42c82be79c13
[BZ-Z05]: https://api.github.com/repos/theislampill/orthemology/git/blobs/df3ee462f5656b4d2ed8dc5a1f0318b48cc6f4f1
[R359BZ-V; R359BZ-W; R359BZ-Z]: #r359-bz-ref-v

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.
