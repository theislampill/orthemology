# Persistent Repair Under Unknown Standards

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical packets.

[Studies Index](../README.md) · [Section Index](README.md) · ← Previous: [Certificate Selection and Completion Costs](certificate-selection-and-completion-costs.md)

---

### 9.7 Unknown standards: the information needed for persistent repair

The earlier results ask what information a representation must retain once its prediction, value, geometry, or certificate contract is supplied. A different question arises when the rule governing correct repair is itself unknown. Selecting an admissible action need not generally identify a hidden state (§9.4). In the following family, however, increasingly exact repairs force the output to identify the standard. Finite information then limits not only confidence at one opportunity, but the probability of indefinite eventual correctness. The two source treatments [32–33] distinguish that obstruction from a positive construction when informative observations can be acquired without violating the target.

#### Repair geometry and its decoding requirement

Fix a supplied parameter *α* in (0,1), two truth vertices *v*<sub>i</sub> = (*i*,1−*i*) for *i* = 0,1, and the quadratic loss

```math
L_\alpha(x,v)=\alpha(x_1-v_1)^2+(1-\alpha)(x_2-v_2)^2.
```

At an opportunity with disturbance 0 < *ε* ≤ 1/4, the input is *b*<sub>ε</sub> = (1/2+*ε*,1/2). A coherent repair has the form *c* = (*q*,1−*q*), with 0 ≤ *q* ≤ 1. It is **good** if it weakly improves the loss at both truth vertices. This simultaneous requirement is stronger than improvement in an average taken under a declared distribution of truth states. The parameter is the supplied standard in this model; an observation channel related to it is an additional premise.

Put *r*<sub>α</sub> = 1/2+*αε* and *D*<sub>α</sub> = *α*(1−*α*)*ε*². Completing the square gives, for each *i*,

```math
L_\alpha(b_\epsilon,v_i)=(r_\alpha-i)^2+D_\alpha,
\qquad
L_\alpha(c,v_i)=(q-i)^2. \quad\text{(26)}\quad
```

Thus a known standard permits the exact repair *q* = *r*<sub>α</sub>, with common improvement *D*<sub>α</sub>. It is strictly positive in the interior, and zero at the endpoint standards 0 and 1.

**The same calculation for an arbitrary binary disturbance.** The earlier integration probe [45] starts from an arbitrary incoherent input $`x=(x_1,x_2)`$, rather than the particular $`b_\epsilon`$. Put

```math
\Delta=x_1+x_2-1\ne0,\qquad
r_\alpha(x)=x_1-(1-\alpha)\Delta,\qquad
k_\alpha=\alpha(1-\alpha).
```

For either truth vertex, write $`u=x_1-i`$. The other input error is $`\Delta-u`$, and

```math
\alpha u^2+(1-\alpha)(\Delta-u)^2
 =\bigl(u-(1-\alpha)\Delta\bigr)^2+k_\alpha\Delta^2.
```

Thus $`L_\alpha(x,v_i)=(r_\alpha(x)-i)^2+k_\alpha\Delta^2`$, while a coherent output still has loss $`(q-i)^2`$. Since $`0\le q\le1`$, the complete set of weak improvements at both truth vertices is exactly

```math
\left[
 1-\sqrt{(1-r_\alpha(x))^2+k_\alpha\Delta^2},
 \ \sqrt{r_\alpha(x)^2+k_\alpha\Delta^2}
\right]\cap[0,1].
```

Both endpoint inequalities are needed. If $`r_\alpha(x)\in[a,1-a]`$ for $`0\lt{}a\le1/2`$, a member of this interval satisfies

```math
|q-r_\alpha(x)|\le\frac{k_\alpha\Delta^2}{2a},
\qquad
\widehat\alpha=\frac{q-x_1+\Delta}{\Delta},
\qquad
|\widehat\alpha-\alpha|
 \le\frac{k_\alpha|\Delta|}{2a}
 \le\frac{|\Delta|}{8a}.
```

For $`q\ge r_\alpha(x)`$, subtracting the zero-vertex losses gives
$`2r_\alpha(x)(q-r_\alpha(x))+(q-r_\alpha(x))^2\le k_\alpha\Delta^2`$.
For $`q\le r_\alpha(x)`$, the one-vertex inequality gives the corresponding
linear coefficient $`2(1-r_\alpha(x))`$. Both coefficients are at least
$`2a`$. Dropping the nonnegative square proves the first bound; the exact
identity $`q-r_\alpha(x)=\Delta(\widehat\alpha-\alpha)`$ proves the decoder
bound for either sign of the nonzero disturbance. In the particular family
$`x=b_\epsilon`$, one has $`\Delta=\epsilon`$ and
$`r_\alpha(x)=1/2+\alpha\epsilon\in[1/2,3/4]`$. Taking $`a=1/4`$ gives the
bound in the next lemma. The more general formula does not by itself supply
an observation model, a uniform statistical rate over arbitrary inputs, or
a dynamic restoration theorem.

**Lemma 19 — A good repair decodes the standard.** Every good repair satisfies

```math
|q-r_\alpha|\leq 2D_\alpha\leq\epsilon^2/2,
\qquad
\left|\frac{q-1/2}{\epsilon}-\alpha\right|\leq\epsilon/2. \quad\text{(27)}\quad
```

If *q* ≥ *r*<sub>α</sub>, goodness at *i* = 0 gives

```math
2r_\alpha(q-r_\alpha)+(q-r_\alpha)^2\leq D_\alpha.
```

If *q* < *r*<sub>α</sub>, goodness at *i* = 1 gives the same inequality with the linear term $`2(1-r_\alpha)(r_\alpha-q)`$. Since 1/2 ≤ *r*<sub>α</sub> ≤ 3/4, the relevant linear coefficient is at least 1/2. Discarding the nonnegative square proves the first bound; $`\alpha(1-\alpha)\leq1/4`$ and division by *ε* prove the rest. The calculation also holds for endpoint standards and for real *q* before imposing coherence. ∎

Let *G*<sub>α,ε</sub> be the set of good coherent repairs. If two standards are separated by more than *ε*, their good-repair sets are disjoint: an output in their intersection would, by (27), decode within *ε*/2 of both. Equation (27) is a **necessary** condition. An arbitrary estimate within *ε*/2 need not produce a good repair; a separate sufficient bound is given below.

**Checking the exact target rather than only its decoder.** The source audits
[46–47] distinguish three boundaries by literal loss calculations. At
$`\alpha=1/2`$, $`\epsilon=1/4`$ and $`q=21/32`$, the center is $`r_\alpha=5/8`$.
The decoded error is exactly $`1/8=\epsilon/2`$, so the necessary bound (27)
holds. Nevertheless the zero-vertex excess loss is

```math
q^2-\bigl(r_\alpha^2+D_\alpha\bigr)
 =\frac{441-400-16}{1024}
 =\frac{25}{1024}>0.
```

This output is not good. The sufficient tolerance used in (30) consequently
cannot be replaced by the larger necessary decoder radius.

A fixed disturbance also leaves genuine common repair cells. At
$`\epsilon=1/4`$, the input losses are
$`1/4+5\alpha/16`$ at the zero vertex and $`1/4-3\alpha/16`$ at the one vertex.
The following two source controls therefore follow by direct substitution:

| Fixed output | Admitted standards | Input loss minus output loss at the two vertices |
|---|---|---|
| $`q=5/8`$ | $`\alpha\in[9/20,7/12]`$ | $`(20\alpha-9)/64`$ and $`(7-12\alpha)/64`$ |
| $`q=9/16`$ | $`\alpha\in[1/4,5/16]`$ | $`(80\alpha-17)/256`$ and $`(15-48\alpha)/256`$ |

Each displayed pair is nonnegative throughout its stated interval. One
constant output can thus repair a nontrivial interval of standards at a
fixed positive disturbance; no exact limiting identification follows until
the shrinking-disturbance premise is supplied. At $`\epsilon=0`$,
$`q=1/2`$ is a common weak repair for every standard. At an endpoint standard
and within the admitted disturbance range, $`D_\alpha=0`$ and the two weak
inequalities force $`q=r_\alpha`$, so strict improvement at both vertices is
impossible there. The interior strict-repair construction and these weak
endpoint statements have different domains. These computations explain
the controls; they do not claim a new execution of the historical audit
fixtures.

The endpoint uniqueness has a quantitative, asymmetric form. For $`0<\epsilon\le1/4`$, a good report at $`0<\alpha\le1`$ satisfies $`1/2<q\le1/2+\alpha\epsilon(1+\epsilon)`$. At $`0\le\alpha<1`$ it satisfies $`1/2+\epsilon-2\epsilon(1-\alpha)\le q<1/2+\epsilon`$. The endpoints themselves admit only $`q=1/2`$ and $`q=1/2+\epsilon`$, respectively. Thus the successful cells approach the endpoint oracle reports through punctured neighborhoods, in the same score units and with coherence retained. The constants cannot be casually tightened: at $`\epsilon=1/4`$, $`\alpha=1/2,q=63/100`$ is good but exceeds $`1/2+\alpha\epsilon`$; $`\alpha=99/100,q=747/1000`$ is good but lies below $`1/2+\epsilon-\epsilon(1-\alpha)`$. These are countercontrols to those two replacements, not a claim that every displayed bound is globally optimal. [Endpoint cells](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/48fa3944856cc27e03bdf6bd43de8634710ac38bf990d2b5836684e799d5146b.lean#L5-L64); [literal controls](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/9773ca285989ab98561575eaed3fbc14c7951813af4e456073f8ee9a80f46df9.lean#L15-L27).


#### A finite-sample lower bound and the meaning of a fresh observation

For the next result, each informative probe returns a fresh independent Bernoulli(*α*) observation. Before issuing its repair, an algorithm may obtain at most *N* such observations at adaptively chosen times. Its other information and private randomization contain no additional parameter information. Equivalently, its transcript and output are a common measurable postprocessing of *N* independent probe outcomes and parameter-independent randomness. Any additional informative feedback requires a different, explicitly specified experiment.

**Theorem 20 — Local finite-confidence cost.** For 0 < *ε* ≤ 1/4, put $`\alpha_- = 1/2-\epsilon`$ and $`\alpha_+ = 1/2+\epsilon`$. Every algorithm in this experiment has

```math
\begin{aligned}
\max_{\alpha\in\{\alpha_-,\alpha_+\}}
 P_\alpha\{q\notin G_{\alpha,\epsilon}\}
&\geq \frac{1-\sqrt{1-(1-4\epsilon^2)^N}}{2}\\
&\geq \frac{(1-4\epsilon^2)^N}{4}
 \geq \frac14\exp\!\left(-\frac{16}{3}N\epsilon^2\right).
\end{aligned} \quad\text{(28)}\quad
```

Consequently a guarantee of failure at most *δ* < 1/4 uniformly over $`\alpha\in[1/4,3/4]`$ requires

```math
N\geq \frac{3}{16\epsilon^2}\log\frac{1}{4\delta}. \quad\text{(29)}\quad
```

**Proof.** Use the output as a test: choose the minus alternative when $`q\in G_{\alpha_-,\epsilon}`$ and the plus alternative otherwise. The minus testing error equals the minus repair failure. Since the two good-repair sets are disjoint, the plus testing error is at most the plus repair failure. For any decision event *A* and transcript laws *P*<sub>−</sub>, *P*<sub>+</sub>, the sum of testing errors is

```math
P_-(A^{\mathsf c})+P_+(A)
=1-(P_-(A)-P_+(A))
\geq 1-\mathrm{TV}(P_-,P_+),
```

where total variation is the supremum of the absolute difference on measurable events. The larger repair failure is at least half this sum.

Predrawing *N* coins is legitimate even if the algorithm actually stops earlier: unused coins are discarded by the same postprocessing rule under both alternatives. Common randomization and measurable postprocessing cannot increase total variation. For probability densities *p*, *s* with respect to a common dominating measure, write their affinity as $`F=\int\sqrt{ps}`$. Cauchy–Schwarz gives

```math
\mathrm{TV}(P,S)
=\frac12\int|\sqrt p-\sqrt s|(\sqrt p+\sqrt s)
\leq\sqrt{1-F^2}.
```

The one-coin affinity for the symmetric alternatives is $`\sqrt{1-4\epsilon^2}`$. Independence multiplies affinities, so $`F_N^2=(1-4\epsilon^2)^N`$. This proves the first line of (28), including *N* = 0. For 0 ≤ *u* ≤ 1, $`1-\sqrt{1-u}\geq u/2`$ gives the second bound. Finally,

```math
-\log(1-4\epsilon^2)
\leq\frac{4\epsilon^2}{1-4\epsilon^2}
\leq\frac{16}{3}\epsilon^2,
```

which gives the exponential bound and (29). ∎

The first expression in (28) is an exact formula for a universal **lower bound**, not an assertion that it is the optimal testing risk. The finite Bernoulli experiment's actual optimal testing risk can be obtained from its binomial probabilities, including exact rational arithmetic for rational parameters; no new numerical experiment is asserted here. The alternatives vary with *ε*. This is a local minimax result, not a pointwise rate for every fixed standard or a general empirical law of cognition.

The testing reduction includes private randomization of arbitrary
cardinality. On each finite word $`w`$, let $`K_w`$ be one probability
law on real repair outputs, shared by both standards. The probability
of accepting the minus hypothesis is then
$`K_w(G_{\alpha_-,\epsilon})\in[0,1]`$. Applying the finite testing
bound to these acceptance probabilities and integrating the failure
events gives the same repair lower bound. No finite list of random
seeds is required. A parameter-dependent output kernel would instead
give the algorithm information absent from the experiment.

The initial formal source [46] treats those real-valued randomized
tests on the finite word space and proves the bound by one quarter of the squared affinity for $`0\le\epsilon\le1/2`$. The affinity calculation
and $`1-\sqrt{1-u}\ge u/2`$ remain valid on that wider interval.
Its literal repair bridge uses $`0\lt{}\epsilon\le1/4`$, the same
output law $`K_w`$ under both standards, and measurable acceptance
sets. Allowing every real repair output strengthens the obstruction
relative to restricting outputs to $`[0,1]`$; it does not provide a
positive coherent-output construction. The square-root and
exponential refinements proved above remain ordinary mathematics
in the historical audit's division of formal and informal results.

RepairTestingReduction identifies the separation premise before invoking testing. For 0≤l≤u≤1 and 0≤e≤1/4, common coherent repairs exist exactly when robustValue≤0; positive value makes the two good-report sets disjoint. For any shared deterministic report into an arbitrary report type, disjointness forces pointwise combined failure mass at least the smaller of the two word masses, and finite summation yields the pairError lower bound. Own-report and selected-common-report constructions also exhibit why distinct standards need not require discrimination when their good sets overlap, including zero-disturbance controls. This finite deterministic report theorem is distinct from the randomized output-kernel result above. It relies on the imported robust-value and likelihood facts and does not let the report depend on the hidden model. [A750-T50-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c86a552e28c596255b14bfaca8ef99c155ec5000a52301c127fbc12bc3e77de5/RepairTestingReduction.lean#L8-L63) [A750-T50-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c86a552e28c596255b14bfaca8ef99c155ec5000a52301c127fbc12bc3e77de5/RepairTestingReduction.lean#L65-L113)

Copies do not increase the sample count. If *k* records are functions of *N* original fresh outcomes and independent randomness, they remain a postprocessing of the same experiment, so (28) counts *N*, not *k*. A provenance label alone establishes neither authenticity nor independence. Additional conditionally informative observations must be evaluated using their actual conditional law.

**Conditional information in acquired feedback.** The integration probe
[45] also points to the adaptive version of the copied-record distinction.
It has a precise finite-horizon form. Consider two candidate standards
and $`n`$ acquisition stages. The initial information has the same
law under both. Given the complete acquired history $`h`$, the
action-choice kernel is shared. The acquired feedback, including any
informative provenance field, has conditional laws
$`K_0(\,\cdot\,\mid h,a)`$ and $`K_1(\,\cdot\,\mid h,a)`$.
Suppose these laws are mutually absolutely continuous and their
likelihood ratios have a jointly measurable version
$`r(y\mid h,a)=dK_0/dK_1`$. Standard Borel histories with the stated
measurable kernels provide the usual setting; an unmodeled side
channel is additional information.

Induction through the successive conditional kernels gives the
likelihood ratio of the complete acquired transcript:

```math
\frac{dP_0^{H_n}}{dP_1^{H_n}}
 =\prod_{t=0}^{n-1}r(Y_t\mid H_t,A_t).
```

The common initial and action-choice factors cancel. Taking the
logarithm, integrating under the first law, and conditioning each
summand on its acquired history and chosen action gives

```math
D(P_0^{H_n}\Vert P_1^{H_n})
 =\sum_{t=0}^{n-1}
    \mathbb E_0
    D\!\left(K_0(\,\cdot\,\mid H_t,A_t)
       \Vert K_1(\,\cdot\,\mid H_t,A_t)\right).
```

The identity is valid as an extended nonnegative entropy. For each
conditional ratio, its negative log part under the first law is
bounded in integral by
$`\int_{\{r\lt{}1\}}-r\log r\,dK_1\le1/e`$.
Thus a finite sum introduces no undefined cancellation even if a
positive part has infinite expectation. This supplies the elementary
justification for the logarithm and conditional-expectation argument.

A deterministic copy of an already acquired record has the same
conditional point law under both standards and contributes zero to
this sum. A shared random formatting or copying rule likewise has
zero conditional divergence. A genuinely additional sensor
observation is governed by its actual conditional law; matching
one-time marginals does not establish freshness or independence.
This identity describes the full transcript experiment. It does not
assign an independent-sample interpretation to an arbitrary adaptive
channel, authenticate provenance, or replace the stipulated Bernoulli
experiment in (28).

The retained correction gives a concrete warning about conditioning on an adaptive choice sequence. Take the two four-state laws above, whose Θ and D marginals are both fair, and draw a fresh independent episode for each one-coordinate query. Sequentially, the selected outcome is fair conditional on the past and current query. A common deterministic policy therefore gives probability 2^(−n) to each consistent full query–outcome transcript of length n, and zero to inconsistent transcripts; common randomized action factors preserve equality of the two protocol laws. This does not make the outcomes independent fair bits conditional on the entire future choice record. For example, query Θ first and query D second exactly when the first outcome is one, otherwise query Θ again. The choice sequence (Θ,D) has probability 1/2 and reveals that the first outcome was one. Conditional on those choices, the pair (1,1) has probability 1/2, not 1/4, although each consistent unconditioned full transcript has probability 1/4 under either candidate law. The correction replaces the broader conditional claim while preserving protocol indistinguishability. Its finite enumeration and normal/optimized-run statements remain historical claims in an inert diff, not newly observed verification; no paired same-episode data or source-warrant conclusion follows. [G34–36-019](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/032c644176c166eafd9eeecc47ba1c67c1566b1817da7883a629f7986806bdd9/CORRECTION.diff#L5-L17) [G34–36-019](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/032c644176c166eafd9eeecc47ba1c67c1566b1817da7883a629f7986806bdd9/CORRECTION.diff#L106-L134)

#### Positive correction when acquiring information preserves the target

There is a matching order of growth for finite-confidence repair away from the degenerate endpoint standards. Fix 0 < *a* < 1/2, suppose $`\alpha\in[a,1-a]`$, and define *A* = *a*(1−*a*) and *c* = *A*/4. From *n* independent Bernoulli(*α*) observations, form the sample mean and clip it to [*a*,1−*a*], giving $`\widetilde\alpha`$. Return $`q=1/2+\epsilon\widetilde\alpha`$, which is coherent.

On $`|\widetilde\alpha-\alpha|\leq c\epsilon`$, set *d* = *q*−*r*<sub>α</sub>. Then $`|d|\leq c\epsilon^2`$. Equation (26), with $`|r_\alpha-i|\leq1`$, shows that the improvement at either truth vertex is at least

```math
\begin{aligned}
D_\alpha-2|d|-d^2
&\geq \epsilon^2(A-2c-c^2\epsilon^2)\\
&\geq \epsilon^2(A/2-A^2/256)>0.
\end{aligned} \quad\text{(30)}\quad
```

The causal source audit [47] also records the corresponding pointwise
sufficient tolerance. At one fixed interior standard, put
$`k=\alpha(1-\alpha)`$. If
$`|\widehat\alpha-\alpha|\le k\epsilon/4`$, then
$`d=\epsilon(\widehat\alpha-\alpha)`$ satisfies
$`|d|\le k\epsilon^2/4`$. The same two loss comparisons give improvement
at each vertex of at least
$`\epsilon^2(k/2-k^2/256)>0`$.
Also $`|\widehat\alpha-\alpha|\le\min(\alpha,1-\alpha)/16`$,
so the estimate is interior and the issued output is coherent.
The uniform constant $`A=a(1-a)`$ used in (30) makes this condition
available without knowing the exact interior standard. Neither
sufficient bound is the necessary decoder radius (27).

Clipping cannot increase error when the true parameter is in the clipping interval. The Bernoulli concentration bound therefore gives

```math
P_\alpha\{\text{repair fails to improve both states strictly}\}
\leq 2e^{-2nc^2\epsilon^2}. \quad\text{(31)}\quad
```

For completeness, this bound does not depend on an unproved normal approximation. For one Bernoulli variable *X*, the log moment-generating function $`K(\lambda)=\log\mathbb E e^{\lambda(X-\alpha)}`$ has $`K(0)=K'(0)=0`$ and second derivative equal to a tilted Bernoulli variance, at most 1/4. Hence $`K(\lambda)\leq\lambda^2/8`$ for either sign of *λ*. Independence and the exponential Markov inequality, optimized at $`\lambda=4u`$, give $`P\{\overline X-\alpha\geq u\}\leq e^{-2nu^2}`$; applying the same argument to the lower tail proves (31). This is the bounded-sum concentration argument associated with Hoeffding [34].

**Proposition 21 — Eventual strict correction with target-preserving samples.** Let the disturbance sequence $`0<\epsilon_t\leq1/4`$ be deterministic, and choose $`0<\delta_t<1`$ with $`\sum_t\delta_t<\infty`$. At opportunity *t*, use at least

```math
n_t=\max_{0\leq s\leq t}
\left\lceil\frac{\log(2/\delta_s)}{2c^2\epsilon_s^2}\right\rceil \quad\text{(32)}\quad
```

fresh observations from a common growing sample, and apply the preceding estimator. If these observations can be obtained through licensed actions that preserve the specified target, almost surely all sufficiently late issued repairs strictly improve both truth states.

Indeed, (31) bounds failure at opportunity *t* by *δ*<sub>t</sub>. For every *T*, the probability of any failure after *T* is at most $`\sum_{t\geq T}\delta_t`$, which tends to zero. Thus only finitely many failures occur almost surely. Reusing a growing sample makes failures at different opportunities dependent; the summable union bound, or first Borel–Cantelli lemma, needs no independence between those failure events. ∎

The availability and target-preservation premises matter. Equation (32) does not make harmful exploration harmless or grant access to a sensor. It concerns the correctness of issued actions at the declared opportunities. If every recurring disturbance itself counts as a bad physical state, infinitely many disturbances already prevent eventual uninterrupted physical coherence. Sampling and interstage latency must likewise be classified by the actual target contract.

A different policy can certify the reports it issues without promising that it will issue a report at every opportunity. Fix one real selector parameter $a\in[0,1]$. Let the actual receipt stream have the infinite product Bernoulli($a$) law, and at opportunity $n\ge0$ use exactly its first $n+1$ bits. Choose a rational budget $0\le\delta<1$ and set

\[
\beta_n=\frac{\delta}{2(n+1)(n+2)}.
\]

At a word with $k$ ones, require rational endpoints $0\le l_n\le u_n\le1$ satisfying the exact outward checks

\[
l_n=0\ \text{or}\ \Pr_{l_n}\{K_{n+1}\ge k\}\le\beta_n,
\qquad
u_n=1\ \text{or}\ \Pr_{u_n}\{K_{n+1}\le k\}\le\beta_n.
\]

Here the tails include ties. For any finite family of nonnegative masses, the mass of observations whose own inclusive upper-tail value is at most $\beta$ is at most $\beta$: choose a minimum-statistic observation in that set, which places the set inside its upper tail. A maximum-statistic observation gives the lower-tail version. Bernoulli product expectations preserve coordinatewise increasing statistics as the parameter increases. Consequently each displayed bracket misses the true $a$ with probability at most $2\beta_n$, including $a=0,1$. The finite-prefix masses are derived from the same infinite product law. Since

\[
\sum_{n<N}2\beta_n=\delta-\frac{\delta}{N+1},
\]

the probability that any bracket ever misses $a$ is at most $\delta$. Reusing prefixes does not require independence between these error events. [N250-117] [N250-119] [N250-120] [N250-121] [N250-131]

The retained AnytimeRepairCoverage variant omits the factor two in this spending denominator: it defines tailSpending(n)=delta/((n+1)(n+2)) but then asserts that twice this quantity equals the same fraction. Already delta=1,n=0 makes that identity read 1=1/2. The corresponding finite sum of doubled budgets is 2delta(1−1/(N+1)), not delta(1−1/(N+1)); thus the displayed union-bound proof cannot deliver its stated delta guarantee from this definition. Its finite-word transfer and downstream certificate transfer are separate imported-premise interfaces. The discrepancy concerns these exact bytes, not the ordinary half-sized spending construction above or a newly observed compiler rejection. [A750-F50-033](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b4d44bf6dc68c6f027619d37c411fff3993a8f376b4daaab38df256b3cba49d8/AnytimeRepairCoverage.lean#L12-L35) [A750-F50-033](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b4d44bf6dc68c6f027619d37c411fff3993a8f376b4daaab38df256b3cba49d8/AnytimeRepairCoverage.lean#L38-L91) [A750-F50-033](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b4d44bf6dc68c6f027619d37c411fff3993a8f376b4daaab38df256b3cba49d8/AnytimeRepairCoverage.lean#L94-L112)

The retained BernoulliPrefixLaw variant has an earlier indexing obstruction in that source-to-prefix bridge. observedPrefix(n+1) stores the new bit omega(n), while prefixDecoder(n+1,w,k) selects that head at k=n+1 rather than k=n. Already for a one-bit true word, the decoder returns false at position zero, so the displayed observedPrefix equality characterization fails. The singleton-preimage argument uses that failed characterization, while the decoder-product argument separately relies on the same misindexed decoder; the final prefix-mass derivation uses both. The product-law and measurable-prefix constructions are separate; they do not fix the decoder offset. This identifies a local proof gap in these bytes, not a counterexample to the ordinary Bernoulli cylinder formula or an observed compiler outcome. [NEXT250-T25-064](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8a929f5f20351e459b38de4656656307d7afcfd2b606352a857f14f3acbd12d8/BernoulliPrefixLaw.lean#L21-L63) [NEXT250-T25-064](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8a929f5f20351e459b38de4656656307d7afcfd2b606352a857f14f3acbd12d8/BernoulliPrefixLaw.lean#L65-L121)

The checks can be met at every finite requested precision by exact rational outward bisection on $[0,1]$: retain a lower endpoint whose upper tail is at most $\beta_n$, and an upper endpoint whose lower tail is at most $\beta_n$, with endpoints 0 and 1 for the degenerate counts. The condition $\beta_n<1/2$ prevents the two certified endpoints from crossing. This proves safety at any chosen number of bisection steps, not a prescribed width or a stopping-time guarantee. Grouping word masses by the count gives the exact binomial polynomial, replacing $2^{n+1}$ word terms by $n+2$ count terms per tail evaluation. The grouped and enumerated procedures agree for every input; arithmetic bit complexity is a separate matter. [N250-125] [N250-132] [N250-134]

The distinct rational reference body returns the wrong component for its lower endpoint. lowerBisect preserves an upper-tail bound at the first coordinate, but referenceLower selects the second; referenceLower_check then tries to use the first-coordinate invariant for that different output. With n=k=1, β=0 and zero bisection steps, the written lower endpoint is 1 and its upper tail is 1, so the claimed endpoint check is false. The rational mass/cast identities and the correctly oriented upper-endpoint invariant are separate. This mismatch prevents the later TailBracket construction from being established by these bytes; it does not invalidate the ordinary outward-endpoint method or provide an observed compiler result. [NEXT250-S25-039](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8651295388ecd5013b94e67e2ab308b81d02f910fda35d82e17d496c507daf50/RationalTailReference.lean#L58-L98) [NEXT250-S25-039](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8651295388ecd5013b94e67e2ab308b81d02f910fda35d82e17d496c507daf50/RationalTailReference.lean#L155-L181) [NEXT250-S25-039](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8651295388ecd5013b94e67e2ab308b81d02f910fda35d82e17d496c507daf50/RationalTailReference.lean#L214-L249)

The exact interval-minimax derivation appears below in the relative-tolerance discussion; here its value is used as a finite certificate. Given that word's rational disturbance $e$ and tolerance $\eta$, first check $0\le e\le1/4$. Set

\[
q_* =\frac12+\frac{l_n+u_n}{2}e-\frac{u_n-l_n}{2}e^2,
\qquad
V=q_*^2-\left(l_n(1/2+e)^2+(1-l_n)/4\right).
\]

Emit the coherent rational report $(q_*,1-q_*)$ only when the endpoint validity checks and $V\le\eta$ hold; otherwise abstain. For valid inputs this test rejects exactly when no coherent real report meets tolerance at both truth vertices uniformly over the whole real interval. Accepted reports are sound whenever $a\in[l_n,u_n]$. Thus for every finite precision schedule and every finite-word-dependent rational choice of disturbance and tolerance, the probability that any issued report ever violates coherence or either stated excess bound is at most $\delta$. No hidden value of $a$ enters the algorithm. [N250-123] [N250-130] [N250-133]

In the retained CertifiedRepairCoverage source, the intended pathwise implication is reversed in its declaration: coverage_subset_sound states AllCertificatesSound ⊆ IntervalCoverage. Its proof consumes a coverage hypothesis as though the opposite inclusion had been stated, and the later complement-measure bound needs precisely that opposite inclusion. Soundness of all issued certificates alone cannot force coverage, since no certificate need be issued. The usable mathematical transfer is coverage implies soundness, followed by failure-of-soundness being contained in failure-of-coverage; it neither establishes statistical coverage nor promises emission. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 37](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/21f6fef1f85b96edcd34f76f0c5884587fd59e5029569e418cf739f60587ff93/CertifiedRepairCoverage.lean)

The retained RationalRepairCertificate body does not implement that displayed inequality in the same direction: its Option checker accepts eta≤rationalValue, while its soundness proof asks the accepted comparison to supply robustValue≤eta after casting. Equality hides the difference, but distinct tolerances do not. Its soundness and rejection declarations must therefore remain tied to this exact source-local comparison discrepancy rather than being treated as an implementation of the V≤eta service above. [Exact retained source](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/1969605abab6e1c91bee2db13f8e4ea9a05c8c08a6de59a8f0fe769624575999/RationalRepairCertificate.lean)

More strongly, each opportunity's incorrect-emission event has probability at most $2\beta_n$. These events are measurable finite-prefix events, so nonnegative integration gives expected total incorrect emissions at most $\delta$. Almost surely only finitely many incorrect reports are emitted. Neither statement promises eventual emission, bounds abstentions or latency, or controls the time of the final error. This is a different contract from the always-issued empirical learner above. [N250-129]

The retained EventualAuditSafety body uses a different event from its prose: AuditStepFailure requires the repair result to equal none and separately quantifies a bad q, whereas its measurability proof and certificate-soundness argument use an emitted some q. Since an incoherent q can witness the separate existential, the written definition counts abstention rather than an incorrect emitted report. Its expected-count and eventual-safety declarations therefore do not establish the issued-report contract just stated for this exact body. In particular abstention must not be silently relabeled either success or an emitted error. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 90](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2e0707f74fde8fd06f0298d275147dac9c0f3fb9e8d06129a8d6e1f0ed56caa3/EventualAuditSafety.lean)

A distinct EventualAuditSafety variant does use an emitted some q in AuditStepFailure, but changes the expected-count integrand to the infinite sum of 1 plus that event indicator. Each summand is at least one, so on the stated probability law the integral is infinite even when no report is incorrect; it cannot be at most the finite delta. The authored proof instead applies the indicator-only summation identity and therefore does not justify its written conclusion. Finite-prefix measurability and the per-opportunity spending bound remain separate interfaces, as does the later summability-based eventual-no-incorrect-emissions argument, which does not use this altered aggregate or promise that reports are eventually issued. This is a static source-local mismatch, not a new compiler rejection. [AFTER750-F50-201](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d27d9e59ddb6291a1710733bc7b663c24f906f228e386de17ae326e7ab092187/EventualAuditSafety.lean#L8-L55) [AFTER750-F50-201](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d27d9e59ddb6291a1710733bc7b663c24f906f228e386de17ae326e7ab092187/EventualAuditSafety.lean#L57-L88)

If a fresh independent selector chooses which complementary truth-coordinate squared error is charged, its conditional expected charge is exactly the weighted score used here; the source product law supplies the joint acquired-word/next-selector identity. The certificate then protects expected charge at each truth state. It need not improve the realized charge on every selector draw, and the mathematical identity does not establish that an external service implements this contract. [N250-118]

The selected AuditContractBinding variant misidentifies that fresh draw. Its joint event uses omega(n−1), but its proof rewrites an event using omega(n) as the next coordinate of the (n+1)-bit prefix. At n=1, a prefix already fixing the first bit true and a request that omega(0)=false give an empty joint event, while the claimed Bernoulli product is a(1−a)>0 for 0<a<1. The expected-charge and regret identities are separate algebraic statements; they cannot make an already observed bit independent of the word containing it. This exact indexing gap does not invalidate the ordinary fresh-selector formula, and no imported product-law execution or compiler result is claimed. [A750-F50-025](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b32a3d4b9a2ddc207082d5980c41d29b5c7091106f009d745f3218b08b92dfe9/AuditContractBinding.lean#L13-L41) [A750-F50-025](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b32a3d4b9a2ddc207082d5980c41d29b5c7091106f009d745f3218b08b92dfe9/AuditContractBinding.lean#L45-L61) [A750-F50-025](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b32a3d4b9a2ddc207082d5980c41d29b5c7091106f009d745f3218b08b92dfe9/AuditContractBinding.lean#L65-L81)

The binomial tails also admit an exact sequential evaluation. Starting from t_0=(1−p)^n, update t_{i+1}=t_i(n−i)p/((i+1)(1−p)) for p≠1 and sum the selected terms for i=0,…,n. At p=1 use the point mass at i=n instead: the ordinary recurrence is invalid there. The inclusive lower and upper tails agree identically with the reference rational tails, so every finite bisection precision and the resulting Option-valued audit repair agree with the reference procedure. Its actual-law anytime and expected incorrect-emission guarantees therefore transfer unchanged, with the same finite-history input contract and possible abstention. This is a source-level arithmetic refinement, not a measured runtime or bit-complexity result. [N250-138] [N250-140] [N250-141]

The retained SequentialBinomialTails source differs from the recurrence displayed here: nextBinomialTerm multiplies by n rather than n−i, although its proof invokes the binomial identity containing n−i. At n=2, i=1 and p=1/2, the current term is 1/2; the written update returns 1/2 while the next binomial term is 1/4. The separate p=1 branch does not repair this interior counterexample. Consequently its sequentialTail_eq and inclusive-tail refinement declarations are not independent validation of the written sweep, and its #eval command is not a newly observed result. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 70](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2876f77cbb591d20013ff9c3c314eace86a570dcc5b9892cc428e963bb13dba9/SequentialBinomialTails.lean)

Two further SequentialBinomialTails bodies fail at different interfaces despite retaining the correct n−i recurrence. One returns zero unconditionally when p=1, although the claimed sum is the selected point mass at i=n; already n=0 with keep(0)=true gives zero against one. The other restores that endpoint branch but adds nextBinomialTerm to the accumulator when keep(i) holds, instead of the current term indexed by i. With n=0, p=0 and keep(0)=true, its sole iteration adds zero rather than the initial mass one. The adjacent-term recurrence proof and the claimed current-term loop invariant therefore do not justify these altered definitions. These are distinct from the earlier variant that replaces n−i by n. Neither the shared filename, the inclusive-tail theorem names nor the final evaluation request establishes equivalence or successful compilation of these exact bytes. [R134-025](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e589cf55c7d761071fac80c386772ab64bb7458c52aa3fcd03fda013b727e110/SequentialBinomialTails.lean#L7-L14) [R134-025](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e589cf55c7d761071fac80c386772ab64bb7458c52aa3fcd03fda013b727e110/SequentialBinomialTails.lean#L36-L96) [R134-026](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e5aee386d21cc0643fa727d64d4cec9d2963a90601d3633844c58055f1813653/SequentialBinomialTails.lean#L36-L96)


#### A shared feedback controller with literal score targets

The preceding estimator assumes that the required observations can be acquired through licensed actions. A concrete two-standard experiment connects that information contract to an actual sequence of repairs [43–44]. It specializes the common-history controller in [Collective Inquiry, §7.11](temporal-learning-and-hidden-standards.md#711-controlled-observations-and-eventual-correctness) to the same quadratic score used above. The standard, action target and observation law have explicit, separate roles.

Fix one disturbance $`0\lt{}\epsilon\leq1/4`$ for the **entire run**, and let the two possible standards be

```math
\alpha_0=\frac12-\epsilon,
\qquad \alpha_1=\frac12+\epsilon.
```

The true index $`\theta\in\{0,1\}`$ is unknown to the controller. Action $`a\in\{0,1\}`$ issues the coherent forecast

```math
c_a=(q_a,1-q_a),
\qquad q_a=\frac12+\alpha_a\epsilon.
```

Its target is the actual pair of inequalities

```math
L_{\alpha_\theta}(c_a,v_i)
\leq L_{\alpha_\theta}(b_\epsilon,v_i)
\quad(i=0,1),
```

called `BinaryGood` in the predecessor. Coherence follows from the displayed bounds on $`\epsilon`$ and $`\alpha_a`$. When $`a=\theta`$, equation (26) gives the strictly positive improvement $`\alpha_\theta(1-\alpha_\theta)\epsilon^2`$ at both truth vertices. When $`a\ne\theta`$, the distance between the issued center and the correct center is $`2\epsilon^2`$, exceeding the necessary $`\epsilon^2/2`$ bound in Lemma 19. Consequently

```math
\operatorname{BinaryGood}(\theta,a)
\quad\Longleftrightarrow\quad a=\theta.
```

Thus the action target is derived from the loss. It is not an extra declaration that two unrelated labels count as good. At $`\epsilon=0`$ the centers coincide and both labels are accepted; the strict positivity hypothesis is necessary for this identification.

The retained IntegratedBinaryRestoration variant changes that literal output: repair(e,a) ignores a and always returns 1/2+α₀e. Consequently, for fixed θ its two action labels have identical score predicates, so they cannot satisfy good_iff_same. At e=1/4 both actions issue 9/16; under θ=true, αθ=3/4 and the second excess is 21/256>0. The observation law can still identify θ, but changing the selected label cannot change this constant repair. The claimed exact_action_good(true), diagonal support and eventual literal-repair conclusion therefore do not follow for this exact body. This is an action-erasure defect in the integrated experiment, distinct from the equal-hidden-weight finite fixture, and not a newly observed compiler rejection or a revision of the historical source reports. [SUB250-R25-231](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7ad3ca93848558f094514be6fff70e43a7c435e26c788c3caf92d01026023452/IntegratedBinaryRestoration.lean#L11-L49) [SUB250-R25-231](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7ad3ca93848558f094514be6fff70e43a7c435e26c788c3caf92d01026023452/IntegratedBinaryRestoration.lean#L60-L99)

After each action, the controller receives a fresh Boolean observation with Bernoulli($`\alpha_\theta`$) law. Both actions are permitted, and this law is the same for either chosen action. In particular the eventual correct action continues to provide distinguishing information. The coupling between the sensor parameter and the scoring standard, freshness of the observations, and permission to use the actions are premises of this mathematical experiment. Frequencies alone do not authenticate them in an application.

**The common controller and its generated history.** One realization uses the normalized independent product of Bernoulli($`\alpha_\theta`$) variables indexed by action and sample number. On the next use of action $`a`$, consume its first unused stack entry. The history at time $`t`$ contains exactly the $`t`$ acquired action/observation pairs; the sum of the two stack counts is $`t`$. Given a finite history, a fixed parameter-independent tie rule chooses a maximizer of

```math
\Lambda_t(j)
=\prod_{s\lt{}t}
  \alpha_j^{Y_s}(1-\alpha_j)^{1-Y_s},
\qquad j\in\{0,1\},
```

and issues action $`a_t=j`$. At time zero the empty products are one, so the fixed tie rule supplies the initial action. The true $`\theta`$ indexes the probability law used to assess the policy; it is not an input to this decision rule.

Induction on the acquired history establishes both nonanticipation and its law. The next choice is a function of the recorded prefix. Altering an unacquired stack entry cannot change that choice. The chosen next coordinate is fresh and independent of the acquired coordinates, with the stipulated Bernoulli law. Therefore every consistent length-$`t`$ action/observation history has the product probability specified by the controller and observation kernels. Because those kernels are action-independent here, the acquired observations themselves have the ordinary independent Bernoulli product law. This connects the policy to its generated observations rather than assuming that a theorem about a different path law transfers to it.

The integration controls make the law alignment consequential. For 0<e≤1/4, the two repair labels are coherent, each is good only at its matching truth label, and no one label repairs both truths. The flipped-sensor theorem assesses truth theta under the generated experiment law for not theta; the imported eventual-repair result for that opposite law then makes the selected repair eventually bad for theta almost surely. Replacing the informative observation relation by True also fails the displayed self-verification condition. Prefix-locality and measurability of the history, selected repair and eventual event remain useful, but they do not identify a mismatched sensor law with the intended experiment. The e=0 control is separately degenerate, and these are dependency-relative mathematical declarations rather than an observed sensor implementation. [AFTER750-F50-230](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d9f1496d59159bc558b544675ada252676c58ae13e132507d489b7f7cee80d7f/IntegrationControls.lean#L8-L64) [AFTER750-F50-230](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d9f1496d59159bc558b544675ada252676c58ae13e132507d489b7f7cee80d7f/IntegrationControls.lean#L66-L123)

Each candidate support is the singleton containing its matching repair. A support block is therefore one repair action in this example. The completed-block clock and the issued-repair clock coincide. In a model with several physical actions per block, that identification would require the separate queue and clock argument given in Collective Inquiry; no such multi-action or continuous-time claim is being imported here.

**Eventual repair and its ordinary expected-error bound.** The common controller eventually issues only `BinaryGood` repairs almost surely under either true standard. A direct affinity argument also bounds its expected number of wrong repairs in this specified model. Put

```math
\rho
=\sqrt{\alpha_0\alpha_1}
 +\sqrt{(1-\alpha_0)(1-\alpha_1)}
=\sqrt{1-4\epsilon^2}\lt{}1.
```

Under true index $`\theta`$, a wrong choice at time $`t`$ requires $`\Lambda_t(1-\theta)\geq\Lambda_t(\theta)`$, regardless of how ties are resolved. All likelihood factors are positive. Markov's inequality applied to the square root of their ratio, followed by the generated product law, gives

```math
\begin{aligned}
P_\theta(a_t\ne\theta)
&\leq \mathbb E_\theta
   \sqrt{\frac{\Lambda_t(1-\theta)}{\Lambda_t(\theta)}}
=\rho^t,\\
\mathbb E_\theta\sum_{t\geq0}\mathbf 1\{a_t\ne\theta\}
&\leq \sum_{t\geq0}\rho^t
=\frac1{1-\rho}
=\frac{1+\sqrt{1-4\epsilon^2}}{4\epsilon^2}
\leq\frac1{2\epsilon^2}.
\end{aligned}
```

The first expectation factors because only fresh acquired observations enter the likelihood. The second line uses monotone convergence for a nonnegative sum. A nonnegative count with finite expectation is finite almost surely, proving the eventual score conclusion. Time zero is included: its error is zero or one for a given true model according to the fixed tie choice, and the bound $`\rho^0=1`$ covers both cases.

This is an ordinary mathematical calculation for the specified common policy and generated law. The predecessor's reported formal endpoint establishes almost-sure eventual repair; its displayed expected-action comparison was not presented as a separately kernel-linked result. The calculation here does not change that historical execution boundary. Likewise the finite-sample lower bound (28) concerns the error of one repair after an observation budget, whereas the last display concerns a cumulative action-error count. Their inverse-square dependence on the fixed separation has a common information source, but the performance quantities and their quantifiers remain different.

**What changes the conclusion.** The source audit isolates the needed premises with substantive countercontrols [44]. If the sensor-to-standard coupling is flipped, the same likelihood rule learns $`1-\theta`$ and eventually issues score-wrong repairs under the intended standard. If both standards instead give the same observation law, the matching singleton actions do not distinguish them; full support by itself supplies no information. Independence is also stronger than correct one-coordinate marginals. Set every stack entry equal to one persistent Bernoulli bit. Each coordinate has the declared marginal, but after any positive number of observations the likelihood rule follows that bit. At $`\epsilon=1/4`$, its eventual error probability is $`1/4`$ under either standard. That infinite constant-tape conclusion is an ordinary calculation; the predecessor's exact-rational controls check finite instances and repeated choices. Its flipped-coupling result has a separately reported compiled-theorem scope.

The audit also rejects source changes that consult the first unused stack entry, reverse the generated sensor's hidden-model index, or collapse both output labels to a single forecast. These affect respectively the acquired-history contract, the sensor/score coupling, and the literal target calculation. Its strictly intermediate finite-error observations concern the tested positive prefix lengths; they do not override the deterministic time-zero tie case.

Within this example $`\epsilon`$ and the two candidate standards remain fixed. Varying $`\epsilon`$ across the family does not describe a drifting true standard or Proposition 21's shrinking within-run disturbance schedule. Early wrong actions are permitted. Almost-sure eventual correctness gives neither correctness on every tape, a deterministic last-error deadline, nor a finite certificate that the last error has occurred. Exact real likelihood comparison defines a measurable mathematical policy; the source's noncomputable definitions supply no extracted executable controller or physical sampler. Rational instances allow exact comparison, but no new implementation or numerical-noise guarantee is supplied here. Sensor authentication, normative authority and application-level action permissions remain independent obligations.


#### Finite harmful probing and eventual exact repair

Now fix a deterministic sequence $`0<\epsilon_t\leq1/4`$ tending to zero. At each round, one shared measurable controller chooses either a **Probe**, which returns a fresh Bernoulli(*α*) result and is target-bad, or **Repair**(*q*), with 0 ≤ *q* ≤ 1. Given the observed history and chosen repair, the subsequent repair-feedback kernel is independent of *α*. Controller randomization is parameter-independent. Histories, actions and kernels are standard Borel; only the permitted observations carry parameter information.

The trace records actual actions and actually received observations, and may include the controller's private seed. It excludes an unused parameter-dependent infinite oracle tail. Distinct infinite Bernoulli-product laws can be mutually singular even when the controller reads no bit; that fact is irrelevant to the information in its actual trace.

Let *E*<sub>α</sub> mean that after some finite random round every action is a good repair. This is one eventual action target. In particular success entails finitely many probes, but the last probe is not presumed to be a stopping time.

**Theorem 22 — Countability of positive eventual success.** For every shared controller in this model, the set

```math
\{\alpha\in(0,1):P_\alpha(E_\alpha)>0\}
```

is at most countable.

**Proof.** Let *F* be the measurable event that only finitely many probes occur, and let *F*<sub>N</sub> be the event of no probe after the deterministic round *N*. Then $`F=\bigcup_NF_N`$. Fix the reference standard 1/2.

For each *N*, the observed prefixes through round *N* have mutually absolutely continuous laws for any two interior standards. At each informative step both Bernoulli probabilities are positive; the controller and other feedback kernels are common. Thus a null prefix event under one law is null under the other, even with adaptive choices and a continuous private seed.

After that fixed prefix, use a killed continuation: an attempted probe is sent to a common cemetery, while repair steps use their common feedback kernels. The event of surviving forever is exactly *F*<sub>N</sub>. Common measurable continuation kernels preserve absolute continuity of prefix measures, so the full trace laws restricted to *F*<sub>N</sub> are mutually absolutely continuous. A countable union gives

```math
P_\alpha|_F\ \ll\ P_{1/2}|_F
\quad\text{and}\quad
P_{1/2}|_F\ \ll\ P_\alpha|_F. \quad\text{(33)}\quad
```

This argument uses deterministic prefix lengths and killed continuations; it does not condition at a random “last probe.”

On a repair round define $`z_t=(q_t-1/2)/\epsilon_t`$ and use any fixed value on probe rounds. By Lemma 19, on *E*<sub>α</sub> the sequence eventually satisfies $`|z_t-\alpha|\leq\epsilon_t/2`$, and hence converges to *α*. Let *Z* be its real limit when it exists and −1 otherwise. The convergence set and this limit are measurable, so

```math
E_\alpha\subseteq F\cap\{Z=\alpha\}. \quad\text{(34)}\quad
```

If the left event has positive *P*<sub>α</sub>-mass, one-way absolute continuity in (33) makes $`P_{1/2}(F\cap\{Z=\alpha\})`$ positive. The pushforward of the finite measure $`P_{1/2}|_F`$ by *Z* has at most countably many positive atoms: for each positive integer *k*, only finitely many disjoint atoms can have mass at least 1/*k*, and their union over *k* contains every positive atom. This proves the theorem. ∎

Three consequences retain their distinct quantifiers. For each controller, Lebesgue-almost every interior standard has **zero**, not merely less than one, probability of eventual correct repair. Every nonatomic prior has prior-averaged success zero, provided the parameter/trace family and success event have the joint measurability needed to form that integral. Finally,

```math
\sup_{\pi}\inf_{\alpha\in(0,1)}
 P_\alpha^\pi(E_\alpha)=0. \quad\text{(35)}\quad
```

The exceptional countable set may depend on the controller *π*. There is no assertion that one fixed parameter defeats every possible controller; a controller supplied that exact parameter can use (26).

#### A common reference is enough

The atom argument uses only one direction of (33). Its general content can be stated independently of the Bernoulli model [35].

**Lemma 23 — Dominated exact readouts.** Let *F* be measurable, *Z* a measurable readout into a parameter space with measurable singletons, and *ν* a common finite measure. If $`\mu_\theta|_F\ll\nu|_F`$ for every parameter and $`E_\theta\subseteq F\cap\{Z=\theta\}`$, then only countably many parameters have $`\mu_\theta(E_\theta)>0`$. The same conclusion holds when *ν* is a countable sum of finite measures.

For a finite reference this is the proof following (34). For the latter case, write $`\nu=\sum_j\nu_j`$ with each component finite. Positive mass of a readout fibre under *ν* entails positive mass under some component. Each component contributes countably many such fibres, so their union is countable. This countable-sum condition is often called *s-finiteness*; it must be established for any proposed component construction. ∎

**A common readout and a finite reference are mathematical premises.**
The generic source theorem [46] does not need the success subsets themselves
to be measurable if their mass is interpreted as outer measure. If
$`E_\theta\subseteq F\cap\{Z=\theta\}`$ has positive outer mass, the containing
measurable fibre must have positive actual mass. Domination then gives
positive reference mass, and the same countability argument applies.
Calling this quantity a probability of success requires a measurable event;
the eventual score events above have that additional property. Likewise,
an arbitrary component representation is not enough: the sum of reference
components must actually be s-finite. An uncountable index in a formal
statement does not remove that explicit requirement.

Two countermodels isolate these conditions. On a one-point probability
space with the same point law for every real parameter, the
parameter-indexed map $`Z_\theta(\omega)=\theta`$ would report exact
identification with probability one for every parameter. There is no
single readout with those values. This is why the readout in Lemma 23 must
be shared, just as the repair policy must be shared.

Alternatively, let the observation itself equal the real parameter, with
actual law $`\delta_\theta`$ and shared readout $`Z(x)=x`$. Real counting
measure dominates every such point law, since its only null set is the
empty set, but it is not s-finite. To prove the failure, each finite
measure has only countably many positive singleton masses; a countable
sum of finite measures therefore does too. Domination of every
$`\delta_\theta`$ would require a positive mass at every real singleton,
which is impossible for such a sum. In particular
$`\delta_\theta`$ is not dominated by Lebesgue measure, which assigns
$`\{\theta\}`$ mass zero. Exact parameter revelation changes the
information contract instead of contradicting the countability theorem.

One-way domination must also be kept separate from equivalence. The two
laws $`\delta_0`$ and $`\delta_1`$ are both dominated by
$`(\delta_0+\delta_1)/2`$ but are mutually singular. One observed symbol
identifies this finite hidden class exactly. This is compatible with a
countable positive-success set, while it defeats the two-model
almost-sure impossibility argument that needs mutual tail absolute
continuity. Actual zero probabilities are therefore allowed by the
common-reference lemma without being allowed by every later use of
two-way transfer.

A useful observation-model condition follows. Suppose informative outputs use one **common countable alphabet** *Y*, and choose a probability *r* with positive mass on every element. An artificial environment can return *r* at each probe, while using the same controller and parameter-independent nonprobe feedback. Whatever the actual parameter-dependent probe kernels, including history dependence and zeros, each finite actual prefix law is absolutely continuous in the required direction with respect to this reference. The killed-continuation proof then gives domination on *F*, and Lemma 23 applies.

The reference need not be a possible true standard. Adaptive real-valued choices of query are allowed when they are actions of the shared controller and all observations, including timing, satisfy the stated kernel contract. Alphabets that are separately countable for different parameters but have uncountable union do not supply a common countable alphabet. An unrecorded parameter-revealing side channel invalidates the model.

More generally the same reasoning works when informative kernels have a common measurable dominating probability kernel, including many continuous noisy channels. A dominating measure alone must be accompanied by the measurable kernel construction needed for the path law. An exact real-valued observation of the parameter is a different case: uncountably many distinct point laws cannot all be dominated by one sigma-finite measure, since that would require uncountably many positive singleton masses. Such a sensor can identify a continuum standard in one query because it deletes the domination premise. Conversely a finite alphabet may reveal a member of a finite class exactly, but cannot create an uncountable positive-success set after only finitely many such queries under the common-reference contract.

#### Domination for an actual causal oracle evaluator

The preceding domination hypothesis is discharged by a concrete evaluator in the sources [36–39]. This is a broader observation model than the independent Bernoulli experiment used for (28). Its result concerns an arbitrary oracle law and does not transfer the Bernoulli sample-cost constants to that law.

Let *S* be a standard Borel state space. A common measurable Boolean function *ask* decides whether the next oracle bit is read. A common transition function *next*, measurable in the state for each fixed bit, maps a state and a bit to a new state; on a nonquery step its bit argument is fixed to false. The initial state contains the private seed. For an infinite binary oracle *ω*, the actual counter *k*<sub>t</sub> starts at zero and the execution is

```math
\begin{aligned}
a_t&=\mathrm{ask}(s_t),\\
u_t&=
 \begin{cases}\omega(k_t),&a_t=1,\\0,&a_t=0,\end{cases}\\
s_{t+1}&=\mathrm{next}(s_t,u_t),
\qquad k_{t+1}=k_t+a_t .
\end{aligned} \quad\text{(36)}\quad
```

All score readouts *q*<sub>t</sub>(*s*<sub>t</sub>) are measurable and parameter-independent. Unlimited autonomous computation between queries is allowed; uncounted reads, a parameter-dependent transition, or an unmodeled informative output are not.

**Theorem 24 — Finite-query trace domination.** Suppose each parameter chooses a joint law *μ*<sub>α</sub> of the seed and oracle whose seed marginal is absolutely continuous with respect to one fixed probability *ρ*. The seed and oracle may be correlated; the actual oracle may be dependent over time, singular or deterministic. The laws of the **actual trace**, restricted to finite-query executions, are all absolutely continuous with respect to the same evaluator driven by a *ρ*-distributed seed and an independent fair binary oracle. Therefore an eventual repair event that decodes the parameter, as in (34), has positive mass for at most countably many parameters.

**Proof.** First prove a deterministic locality statement. If one run makes at most *N* queries, any oracle with the same first *N* bits and the same seed gives the same entire run. Induct on time, carrying equality of state and counter. On a nonquery step both transitions are the same. On a query step the counter in the bounded run is strictly less than *N*, so the common prefix supplies the same bit. The second run's boundedness follows from equality; it is not a second assumption.

For a seed *s* and length-*N* word *w*, execute its extension by zeros. Let $`B_N(s,w)`$ say that this execution never asks beyond the *N* available bits. Locality in either direction shows that this event and the full trace on this event are the same for **every** infinite extension of *w*. Both are measurable: counter-boundedness is a countable intersection of measurable finite-time events, and each finite stage of the zero-extended run is measurable. Thus restriction to the event of at most *N* queries factors through a measurable function of (*s*,*w*).

Let $`\widetilde\mu_{\alpha,N}`$ be the actual joint law of the seed and those first *N* bits, and let *u*<sub>N</sub> be the uniform law on the finite word set. Then

```math
\widetilde\mu_{\alpha,N}\ll\rho\otimes u_N. \quad\text{(37)}\quad
```

To see this without an independence assumption, a set null under the product reference has a *ρ*-null seed section for every word, since every word has positive reference mass. Each actual section has zero mass because the actual seed marginal is dominated by *ρ*. Taking the finite union proves (37). The same reasoning works for a countable word alphabet with a full-support reference.

Restrict (37) to *B*<sub>N</sub> and push it through the measurable trace function. Under the reference product, this is exactly the trace law of the evaluator with a *ρ* seed and independent fair infinite oracle, restricted to at most *N* queries. The reference is the **same** law for all *N*. Countable union now proves domination on the finite-query event.

Finally, the nondecreasing integer counter is bounded exactly when only finitely many increments occur, which is exactly eventual absence of queries. Combining this with eventual goodness makes the target “eventually no query and every output good” a single tail event. Lemma 19 supplies the exact limiting readout for shrinking disturbances, and Lemma 23 proves the conclusion. ∎

The distinct EventualCausalRestoration body writes a disjunction where that tail target needs conjunction. Its left side requires finite queries together with eventual good scores, but its right side says eventually no query OR a good score, while the proof invokes eventually_and. The final countability statement repeats that disjunction. With ask constantly false, its displayed event is the whole input space for every parameter, regardless of the score; under the stated probability laws every parameter in [0,1] then has positive event mass. Shared seed marginals do not rescue the countability claim. The measurable eventual-score lemma and the imported finite-query result remain separate from this incorrect event identification; this is a literal source mismatch, not a new compiler rejection or a defect in the conjunction theorem above. [NEXT250-T25-058](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8a0a0c305fab228ab92f0a258405e470737d73ddeea2588190c1740d75d96572/EventualCausalRestoration.lean#L8-L22) [NEXT250-T25-058](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8a0a0c305fab228ab92f0a258405e470737d73ddeea2588190c1740d75d96572/EventualCausalRestoration.lean#L24-L36) [NEXT250-T25-058](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8a0a0c305fab228ab92f0a258405e470737d73ddeea2588190c1740d75d96572/EventualCausalRestoration.lean#L38-L71)

This proof establishes domination of observed executions on the finite-query event. It makes no claim that the unused infinite actual oracle law is dominated by the infinite fair-coin law. Nor does an artificial reference sensor provide evidence that a real source is authentic. Probability language requires normalized input laws. The underlying domination and positive-mass argument can be formulated for more general measures under the same marginal domination; the corresponding formal endpoints have their own explicit premises, recorded in §11.

The selected FiniteQueryMeasure body defines fairBit as Bernoulli 0, then states that each Boolean singleton has mass 1/2. A degenerate bit law cannot support both one-bit words, so that equation cannot supply the ensuing positive fair-prefix masses. The later fair-domination and causal-repair countability arguments consume that reference-law step. This does not refute the separately stated conditional finite-prefix domination theorem with its explicit hfull premise, or the genuinely fair reference construction above. It identifies the exact local mismatch between the chosen reference measure and the proof's mass formula; measurability, finite-query locality and restoration countability remain imported or separately stated obligations, not newly observed successful checks. [A750-T50-134](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c6ed659c1b5e31e20a587ccb531a062317652c4baf330373d28db7364a7a79b3/FiniteQueryMeasure.lean#L164-L220) [A750-T50-134](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c6ed659c1b5e31e20a587ccb531a062317652c4baf330373d28db7364a7a79b3/FiniteQueryMeasure.lean#L222-L282) [A750-T50-134](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c6ed659c1b5e31e20a587ccb531a062317652c4baf330373d28db7364a7a79b3/FiniteQueryMeasure.lean#L297-L323)

The retained FiniteQueryLocality variant omits that increment: both branches of advance retain counter k, including the branch that reads oracle(k). Starting at zero, its counter stays zero even if ask is always true. At N=0 the prefix-equality premise is vacuous and both runs meet the stated counter bound, yet with Boolean state, next returning its input bit and constant-false versus constant-true oracles, the states already differ after one step. The claimed bounded-prefix locality therefore fails for this definition, and an always-querying run also refutes its bounded-count/eventual-no-query equivalence. The finite-prefix and trace-factorisation arguments above require an actual increment on each read. This is an explicit source-level counterexample, not newly observed execution or a defect in a differently bound evaluator. [NEXT250-Q25-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9160115c4da384c34063ae4e399041bce0f436abd5311d1be93d79e32dd376f7/FiniteQueryLocality.lean#L5-L55) [NEXT250-Q25-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9160115c4da384c34063ae4e399041bce0f436abd5311d1be93d79e32dd376f7/FiniteQueryLocality.lean#L57-L82) [NEXT250-Q25-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9160115c4da384c34063ae4e399041bce0f436abd5311d1be93d79e32dd376f7/FiniteQueryLocality.lean#L94-L145)

The selected second FiniteQueryLocality mutation restores the increment when ask is true but still reads oracle(counter) when ask is false. With ask constantly false, bound N=0, and next(s,b)=b, two constant tapes satisfy the vacuous zero-prefix agreement while producing different states after one step. The false-branch locality proof uses reflexivity where the two oracle terms need not agree. Counter monotonicity and eventual absence of ask flags may survive, but now count requested queries rather than all actual oracle dependence; they cannot justify the subsequent trace factorization. Restoring increment on the true branch therefore does not suffice: the non-query transition must be oracle-independent, or an explicit independence premise must replace that claim. [A750-T50-138](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c75987c225dab9192a78f68853f5feb1d2f9cf421e36a8a105a483f52e141097/FiniteQueryLocality.lean#L7-L55) [A750-T50-138](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c75987c225dab9192a78f68853f5feb1d2f9cf421e36a8a105a483f52e141097/FiniteQueryLocality.lean#L67-L149)

The boundary cases in the causal audit [47] make the reference construction
concrete. For $`N=0`$, the finite-word space has one empty word of reference
mass one, and the entire no-query execution is a function of its initial
state. Two different deterministic unused oracle tapes therefore give the
same trace from that state. For an infinite unused Bernoulli tape, the
sample-mean limit is instead the tape's parameter almost surely; the
events of different limits separate the raw laws. Keeping that tape in
the observed object would assert domination of information the evaluator
never acquired.

Common marginal domination is equally substantive. If the initial state
is set to the true parameter itself, a no-query evaluator can keep that
state and issue $`q_t=1/2+\alpha\epsilon_t`$ forever. Its initial marginals
are the point laws $`\delta_\alpha`$. The preceding singleton argument
shows that a continuum of these marginals admits no common s-finite
dominating measure, and hence no common probability reference of the
kind required in Theorem 24. Dependence between an admissible seed and
its oracle is permitted; parameter information inserted through
inadmissible seed marginals is a different operation.

The final target remains the eventual conjunction of no query and good
output. Boundedness of the integer query counter and eventual absence of
increments are equivalent, including the zero-query case; combining
their eventual index with the eventual-goodness index gives one common
tail. Replacing conjunction by disjunction would accept a permanently
bad no-query policy. Similarly, reading an unused bit, failing to count a
query, or using a degenerate reference that gives some finite words mass
zero removes a premise of the locality or domination proof. The audit's
rejected source mutations test these particular interfaces; they are not
positive proofs of the altered statements.

#### Approximate scores and the scale at which the obstruction changes

Allow nonnegative tolerance *η*<sub>t</sub> in **each** truth-state comparison:

```math
L_\alpha(c_t,v_i)\leq L_\alpha(b_{\epsilon_t},v_i)+\eta_t
\quad(i=0,1). \quad\text{(38)}\quad
```

The proof of Lemma 19 with *D*<sub>α</sub>+*η* in place of *D*<sub>α</sub> yields

```math
\left|\frac{q_t-1/2}{\epsilon_t}-\alpha\right|
\leq \frac{\epsilon_t}{2}+\frac{2\eta_t}{\epsilon_t}. \quad\text{(39)}\quad
```

**Corollary 25 — Sublinear tolerance retains the barrier.** If $`\epsilon_t\to0`$ and $`\eta_t/\epsilon_t\to0`$, eventual satisfaction of (38) still decodes the standard. Thus Theorem 22, or the broader common-reference and causal-evaluator conclusions, holds with eventual approximate goodness in place of exact goodness.

The relative scale cannot be dropped [40]. The constant coherent output *q* = 1/2, without any query, satisfies (38) for every $`\alpha\in[0,1]`$ when *η* = *ε* ≥ 0. At the two vertices its excess losses are respectively $`-\alpha\epsilon-\alpha\epsilon^2`$ and $`\alpha\epsilon-\alpha\epsilon^2`$, each at most *ε*. Hence vanishing absolute tolerance alone does not retain the obstruction. This establishes an order-of-magnitude separation between the sublinear regime and a sufficient linear tolerance. It does not assert that every positive linear coefficient suffices or determine an exact minimax coefficient for arbitrary standard families.

The distinct ApproximateRepairIdentification body changes the decoder hypothesis to η_n/ε_n→1 while still claiming that ε_n/2+2η_n/ε_n tends to zero. With ε_n→0 that bound instead tends to two. Its own linear-tolerance witness supplies a direct counterexample to the decoder conclusion: take a=1, ε_n=η_n=1/(n+4) and q_n=1/2. Both approximate loss comparisons hold and the altered ratio tends to one, but the decoded sequence is constantly zero, not convergent to a. The later countability declarations retain the correct ratio-to-zero premise yet invoke this altered decoder, so that displayed proof chain is not established by these bytes. The independent linear-tolerance witness and eventual-score measurability argument remain separate; no compiler outcome or defect in the sublinear theorem above is inferred. [NEXT250-V25-116](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96602bb78fe532f49e414976e7e7e7ae2520a9da05c634caf2a73b65e67fe58c/ApproximateRepairIdentification.lean#L8-L42) [NEXT250-V25-116](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96602bb78fe532f49e414976e7e7e7ae2520a9da05c634caf2a73b65e67fe58c/ApproximateRepairIdentification.lean#L44-L77) [NEXT250-V25-116](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/96602bb78fe532f49e414976e7e7e7ae2520a9da05c634caf2a73b65e67fe58c/ApproximateRepairIdentification.lean#L85-L148)

The approximate controls also separate tolerance from coherence. At α=1/2, ε=1/4 and η=4, the real output q=−1 satisfies both approximate loss comparisons although q is outside [0,1]. The causal countability interface permits arbitrary measurable real reports and so does not assume coherence of every approximate repair. Its inputLaw(α) may be an arbitrary measure on seed–oracle pairs; only the seed marginal is required to be absolutely continuous with respect to one common probability reference. The conclusion concerns parameters with positive measure of the eventual conjunction of no query and approximate goodness. Equal seed marginals and probability normalization of each input law are not premises. The written examples and imported countability endpoint add no newly received execution result. [SUB250-R17-056](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/58a7ab8b9cbec6374ae2d9a952558ef44b4f43ff7b1ebc81d8fe6c63283b26b8/ApproximateControls.lean#L7-L51)

A closed interval of possible standards admits a sharper, exact robust certificate at a single disturbance. Let $`0\le l\le u\le1`$ and $`0\le\epsilon\le1/4`$. Write the two excess losses as

```math
E_0(a,q)=q^2-\tfrac14-a\epsilon(1+\epsilon),\qquad
E_1(a,q)=(1-q)^2-\tfrac14+a\epsilon(1-\epsilon).
```

Their opposite monotonicities in $`a`$ reduce uniform correctness over $`[l,u]`$ to $`E_0(l,q)\le\eta`$ and $`E_1(u,q)\le\eta`$. The unique coherent minimax report equalizes those two endpoint losses:

```math
q_*=\tfrac12+\tfrac{l+u}{2}\epsilon-\tfrac{u-l}{2}\epsilon^2,
\qquad V=E_0(l,q_*)=E_1(u,q_*).
```

A coherent report meeting tolerance $`\eta`$ for every standard in the interval exists **if and only if** $`V\le\eta`$; $`q_*`$ supplies it. Here a negative tolerance means strict improvement at both truth vertices. This interval-specific finite-disturbance value is distinct from the infinite-event minimax success probabilities discussed below. [Exact robust certificate and uniqueness](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/1762b3ce9b4c3d11826eb724c1d15468d8ddda69666da3e06f332979288b4c31.lean#L17-L114).

For midpoint $`m=(l+u)/2`$ and half-width $`d=(u-l)/2`$,

```math
V=d\epsilon-m(1-m)\epsilon^2-2md\epsilon^3+d^2\epsilon^4.
```

The sufficient width condition $`d\le m(1-m)\epsilon`$ ensures a non-worsening common report. Conversely, $`V\ge(7/8)d\epsilon-(1/4)\epsilon^2`$ implies $`d\le(2/7)\epsilon`$ whenever $`\epsilon>0`$ and $`V\le0`$. These are sufficient and necessary width bounds, not equivalent tests; the exact value test handles the boundary cases. If intervals cover the true standard simultaneously at every outcome and time, applying that test gives the literal loss guarantee even when the reporting time or disturbance depends on the data. The certificate assumes that simultaneous coverage and does not itself supply a confidence sequence, a sampling bound, or a probability-of-coverage theorem. [Covered-time certificate and width bounds](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/1762b3ce9b4c3d11826eb724c1d15468d8ddda69666da3e06f332979288b4c31.lean#L116-L168).

The retained RobustBinaryRepair variant instead defines its report with a positive half-width term, q=1/2+mε+dε², while retaining the crossing identity and the polynomial value for the negative-sign report above. At l=0, u=1 and ε=1/4, its report is 21/32 and its two endpoint excesses are 185/1024 and 57/1024, so they do not cross; the equalizing report 19/32 has excess 105/1024 at both endpoints. Thus the displayed crossing, minimax and value-polynomial chain cannot be credited to this altered definition. The endpoint monotonicity reduction is a separate argument and does not repair that sign. This is an exact source-level algebraic discrepancy, not an observed compiler failure or a defect in the separately bound negative-sign certificate. [NEXT250-Q25-077](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8d500747d5e8be2be009de0ed8ce7eda8985be2e1037670db09680e717e4c023/RobustBinaryRepair.lean#L6-L26) [NEXT250-Q25-077](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8d500747d5e8be2be009de0ed8ce7eda8985be2e1037670db09680e717e4c023/RobustBinaryRepair.lean#L53-L114) [NEXT250-Q25-077](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8d500747d5e8be2be009de0ed8ce7eda8985be2e1037670db09680e717e4c023/RobustBinaryRepair.lean#L116-L168)

A distinct RobustBinaryRepair body keeps the negative-sign minimax report but swaps the endpoints in robustGood_iff_endpoints: it asks for excessZero(u) and excessOne(l), while its own expansions and forward proof use the worst endpoints excessZero(l) and excessOne(u). For l=0, u=1, ε=1/4, q=1/2 and tolerance zero, the written endpoint test gives −5/16 and zero, yet excessOne at the allowed standard a=1 is 3/16. Thus that displayed equivalence is false at an admissible input. Its later minimax and covered-time proofs still consume the unswapped endpoints, so their interface cannot be supplied by the altered lemma. The crossing formula, polynomial value and width calculations remain separately written, and this exact-source discrepancy neither changes the ordinary minimax certificate above nor reports an executed rejection. [T33-077](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f2493eb8923d2fb7cd4510dbec58fa18f7168378a4dba5de6ba53cf7cb2926bb/RobustBinaryRepair.lean#L6-L37) [T33-077](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f2493eb8923d2fb7cd4510dbec58fa18f7168378a4dba5de6ba53cf7cb2926bb/RobustBinaryRepair.lean#L53-L98) [T33-077](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f2493eb8923d2fb7cd4510dbec58fa18f7168378a4dba5de6ba53cf7cb2926bb/RobustBinaryRepair.lean#L101-L168)

For a finite probability mixture of coherent reports q_i with weights w_i, let m=Σ_i w_i q_i and W=Σ_i w_i(q_i−m)². With the disturbance ε fixed as above, either truth-state excess satisfies Σ_i w_i E_j(a,q_i)=E_j(a,m)+W. Thus the interval minimax value V just defined satisfies V+W≤max{Σ_i w_i E_0(l,q_i),Σ_i w_i E_1(u,q_i)}. Finite randomisation cannot improve this minimax expected excess and pays its full variance; this says nothing about the success probability of an individual realised report. [N250-139]

A distinct exact regret source retains the one-variance decomposition but states its final lower bound with twice the variance. The displayed proof adds the mean-report bound only once after the decomposition. That source-local strengthening is not established by the written argument and is not substituted for V+W above; its axiom-print commands are not received verification outputs. [Baseline141-69](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/0e049d60882d1d09263625806cea69649ff127e71797d91c3eee637991fe2e9d/RandomisedRepairRegret.lean)


#### Sharpness and the finite-class contrast

**Proposition 26 — Exact atomic success.** Draw one guess *g* from a probability law *ρ* supported on [0,1], never query, leave the guess unchanged, and issue $`q_t=1/2+g\epsilon_t`$. In the actual evaluator (36), for each true $`\alpha\in[0,1]`$,

```math
E_\alpha=\{g=\alpha\},
\qquad P_\alpha(E_\alpha)=\rho(\{\alpha\}). \quad\text{(40)}\quad
```

If the guess is correct, (26) proves goodness at every round. If eventual goodness holds, (27) forces $`|g-\alpha|\leq\epsilon_t/2`$ eventually and hence *g* = *α*. This proves both identities. The output is coherent because the guess lies in [0,1] and *ε* ≤ 1/4. Arbitrary correlation with the unused oracle changes nothing. Strict improvement holds for a correct interior guess; the endpoint conclusion is weak goodness. ∎

For any specified nonempty finite or countable set $`S\subseteq[0,1]`$, assign a positive atom to each member, with total mass one. The resulting controller has positive eventual success **exactly** on *S*. An enumeration and normalized positive weights give the usual countable construction; the empty exceptional set is realized by always querying. This is an ideal measurable construction. Effective implementation additionally needs an effective sampling representation and sufficient computability and precision for the chosen constants. A finite rational candidate set admits a direct effective version; neither an arbitrary noncomputable set nor a new software implementation is supplied here. The formal source proves the evaluator's exact atom formula, not a separate theorem constructing a measure from every countable set [41].

For two distinct known **interior** candidate standards, the contrast is stronger than blind guessing. A finite Bernoulli batch distinguishes them with error at most any prescribed *δ* > 0: compare the sample mean with their midpoint and apply the two one-sided concentration bounds. Then commit to the chosen candidate's exact repair law forever. The finitely many initial harmful probes do not spoil the eventual target. Its success probability is at least 1−*δ* under both standards.

No single controller can have success probability one under both standards in this harmful-probe model. Such success would put probability one on *F* and on one exact readout value under the first standard; mutual absolute continuity on *F* would force that same value almost surely under the other, contradicting its distinct required limit. Thus the finite two-standard **limit-sure** value is one, while an almost-sure policy for both does not exist. These are probabilities of an infinite eventual event. They are distinct from a finite-horizon error guarantee, and from the continuum minimax value zero in (35).

#### Operational and philosophical scope

The obstruction depends on the combination of shrinking disturbance, simultaneous score correctness, finitely many informative acts forced by the target, and a shared information contract. A known standard admits direct repair. Target-preserving informative feedback permits Proposition 21. A fixed nonvanishing disturbance or finitely many opportunities no longer forces exact identification by the output limit; this removes that proof mechanism without promising every alternative task solvable. Sufficiently relaxed tolerance, an exactly parameter-revealing sensor, or an action valid under every standard can likewise change the problem. Parameter-coded private randomness or a hidden norm oracle violates the original shared-controller premise; in the broader evaluator theorem its admissibility must be tested against the common marginal-domination condition.

The model connects latent-parameter identification, metric-sensitive correction, persistent action targets and the distinction between fresh information and copied records. It does not establish that normative truth is statistically inferred from arbitrary frequencies: Bernoulli(*α*) is a stipulated informative channel for a stipulated loss parameter. An operationally identified metric supplies neither source authority nor an intellectual, personal, necessary or ultimate bearer of that metric. The mathematical conclusion states what an indefinite reliable-repair promise must supply in this model, and which changes of information or performance contract avoid its particular obstruction.
---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored PR #40 owner-work reference definitions -->
[35]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/2df7c47363350f3eb58e07495b1b20319baab5847d3cc0998d7aef2d02a09720.lean
[40]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/16f467976b9d30b5fe1bfa5997e7378dcf391e989d17aaed4e69224da0686261.lean
[41]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/75d8ceba960b2ae9698515d20e05badd9257fcab10a8a60bf295aad36eb21395.lean
[44]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/0da619bf120570139cb2708ea79ba2a05bf20f8be6718f1e21fc3140632610d6.md
[45]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/c2ad91390d3bb80c2e1d0a371494b146222aa7c4d6608abef0dff703d83f111b.md
[46]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/f2d0dc0727817a58c17361252a3c2be4c020cc4d287b627535e742e3b276efef.md
[47]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/provenance/v5-research-continuations/notes/4568e570dee3bc029c65f4208c8d1e969578096d3aef529df0a1609173c7b4fa.md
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
