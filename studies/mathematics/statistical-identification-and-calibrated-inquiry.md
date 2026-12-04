# Statistical Identification and Calibrated Inquiry

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · ← Previous: [Recursive Restoration & Compiled Controllers](compiled-controllers-and-irreversible-changes.md)

*Part 4 of Collective Inquiry: what final judgments identify, linked passive evidence, discrimination limits, and choosing informative inquiries.*

---

## 8. What final judgments identify about evidence use

The previous sections ask what information a strategy or coordination mechanism needs. The converse question is different: what does a successful collective answer reveal about how the answer was produced? A group can produce informative, accurate answers without the available observations identifying each member's causal contribution. The following construction proves this limitation while preserving both a real two-input mechanism and a real one-input alternative. [11][r11]

### 8.1 Two mechanisms with the same complete answer law

Fix a stimulus $`x\in\mathbb R`$, a variance $`v>0`$, a variance ratio $`k>1`$ and an announcer $`a\in\{B,W\}`$ with output-noise variance $`r_a\ge0`$. On each trial let Z<sub>B</sub>,Z<sub>W</sub>,Z<sub>A</sub> be independent standard normal variables, with fresh independent triples across trials. Define the two private observations

```math
X_B=x+\sqrt v\,Z_B,\qquad
X_W=x+\sqrt{kv}\,Z_W,
```

and put

```math
\alpha=\frac{k-1}{k+1}>0,\qquad
\beta=\frac{2}{k+1}>0.
```

Compare two mechanisms:

| Mechanism | Latent score | Announced answer |
|---|---|---|
| Single-input mechanism *L* | $`T_L=X_B+\sqrt{r_a}\,Z_A`$ | $`Y_L=\mathbf1\{T_L>0\}`$ |
| Two-input mechanism *P* | $`T_P=\alpha X_B+\beta X_W+\sqrt{r_a}\,Z_A`$ | $`Y_P=\mathbf1\{T_P>0\}`$ |

The hypothetical unaided threshold readouts of *X*<sub>*B*</sub> and *X*<sub>*W*</sub> have maximum response-curve slopes $`1/\sqrt{2\pi v}`$ and $`1/\sqrt{2\pi kv}`$. These are model quantities, not an assertion that participants formed or reported private decisions, or that human capacities remain stable across experimental conditions.

The two-input weights are deliberately chosen to preserve the observable variance:

```math
\alpha+\beta=1,\qquad \alpha^2+k\beta^2=1.
```

**Theorem 15 (answer-law nonidentification).** For every permitted parameter choice,

```math
T_L\sim T_P\sim N(x,v+r_a),\qquad
\Pr(Y_L=1)=\Pr(Y_P=1)
=\Phi\!\left(\frac{x}{\sqrt{v+r_a}}\right).
```

For any fixed finite schedule of stimuli and announcers, the entire answer-vector law is the same under the two mechanisms. This remains true for any common exogenous joint distribution of that complete schedule, independent of the trial noises.

**Proof.** The single-input score has the stated normal mean and variance. The two-input score has mean $`(\alpha+\beta)x=x`$ and variance $`(\alpha^2+k\beta^2)v+r_a=v+r_a`$. Normality follows from linear combination of independent normal variables. The threshold probabilities therefore agree. Conditional on a fixed schedule $`D=((x_t,a_t))_{t=1}^n`$, fresh noises make both answer laws the identical product of Bernoulli laws with parameters $`\Phi(x_t/\sqrt{v+r_{a_t}})`$. Integrating against the same joint law of *D* proves the final claim. ∎

Thus both mechanisms have the same psychometric curve, the same maximum slope $`1/\sqrt{2\pi(v+r_a)}`$, and, for nonzero stimulus with correct answer determined by its sign, the same accuracy $`\Phi(|x|/\sqrt{v+r_a})`$. Announcer-specific output noise may change these values while preserving the equivalence.

This is not an algebraic disguise of the same causal rule. In *P* both coefficients are strictly positive; changing either input while holding the other fixed changes its score. When $`k=3`$, the two-input mechanism is the ordinary mean of the two observations. The restriction $`k>1`$ matters: at $`k=1`$, $`\alpha=0`$, so the purported two-input mechanism ceases to use both inputs. Zero output noise is permitted and does not break Theorem 15.

The schedule's **joint** law also matters. Equality of individual stimulus marginals does not suffice. Take a fixed announcer, a positive *c* and let $`p=\Phi(c/\sqrt{v+r_a})>1/2`$. A schedule that repeats a common random sign, (c,c) or $`(-c,-c)`$ with equal probabilities, has the same marginal stimulus distribution at each time as a schedule that reverses that sign, $`(c,-c)`$ or $`(-c,c)`$. Yet the first produces answer agreement with probability $`p^2+(1-p)^2`$ and the second with probability $`2p(1-p)`$. The theorem compares complete specified designs, not isolated marginals.

### 8.2 Causal influence is compatible with observational equivalence

An intervention replaces an input equation while retaining the other independent noises. Under $`\mathrm{do}(X_W=w)`$,

```math
\Pr_L(Y=1\mid\mathrm{do}(X_W=w))
=\Phi\!\left(\frac{x}{\sqrt{v+r_a}}\right),
```

whereas

```math
\Pr_P(Y=1\mid\mathrm{do}(X_W=w))
=\Phi\!\left(
\frac{\alpha x+\beta w}{\sqrt{\alpha^2v+r_a}}
\right).
```

The first is constant in *w* and the second is strictly increasing. Likewise,

```math
\Pr_P(Y=1\mid\mathrm{do}(X_B=b))
=\Phi\!\left(
\frac{\alpha b+\beta x}{\sqrt{\beta^2kv+r_a}}
\right)
```

is strictly increasing in *b*. Under *L*, replacing *X*<sub>*B*</sub> changes the answer directly; if $`r_a=0`$ it becomes the deterministic threshold $`\mathbf1\{b>0\}`$. Hence the models differ about genuine causal use even when the entire answer-only record has the same distribution.

A passive record of (X<sub>B</sub>,X<sub>W</sub>,Y) also separates them. With positive output noise, the conditional response under *L* depends only on *X*<sub>*B*</sub>, whereas under *P* it depends strictly on both inputs. With zero output noise, the separating lines $`X_B=0`$ and $`\alpha X_B+\beta X_W=0`$ still differ on sets with positive Gaussian probability. Enlarging the observable record changes the identification problem; it does not contradict the answer-only theorem.

### 8.3 Adaptation cannot manufacture a missing channel

The fixed-design result does not, by itself, assert equality for every adaptive experiment. A later extension supplies explicit conditions under which that equality does persist. [12, §§1–2][r12]

**Theorem 16 (adaptive answer-only equivalence).** At each stage let a common nonanticipating policy choose the next stimulus, announcer or stopping decision from the past recorded designs and answers and a common independent random seed. Keep the model parameters fixed. Conditional on that history and the chosen next design, draw a fresh independent normal noise triple with the law specified above. The policy has no access to hidden observations, model-specific refusal channels or interventions on the input mechanisms. Then the two models give the same law to the entire adaptive recorded experiment, including eventual stopping and the reported result.

**Proof.** Include the common policy randomization in the history. At the initial stage its distribution is the same under both models. Whenever the recorded histories agree in distribution, applying the same policy kernel gives the same distribution for the next design or stop. On continuing, Theorem 15 applied conditionally to the chosen design gives the same next-answer law, because the fresh noise triple is independent of the history. Induction therefore gives equality of every finite transcript. Pad a stopped transcript by an absorbing stop symbol. Equality on all finite cylinder events determines the same probability law on the countable sequence space, so every measurable stopping event and reported-result event has the same probability. ∎

This result allows genuine new answer trials: their conditional likelihood ratios are still one. It is not restricted to reusing the same answer record. But endogenous human designs, interventions, hidden-variable access, model-dependent missingness and retained internal records require a new argument; the conditional-freshness and common-policy assumptions cannot be inferred from the word “adaptive.”

The same reasoning has a simpler static form. If the answer record has common law μ and an analysis or audit uses a common kernel *K*, its output law is

```math
\Pr(\text{analysis output}\in A)=\int K(d,A)\,\mu(dd)
```

under both models. Randomized reanalysis, a summary statistic or an answer-only adjudication cannot distinguish them. An audit that actually receives an additional informative record changes the premise.

For two fully specified candidate models with positive prior probabilities, identical answer likelihoods leave their posterior odds equal to their prior odds. They do not make unequal priors equal. Nor do they make these two models equally warranted in every other respect, prevent evidence from favoring both over a third model, or prove that causal explanation is impossible. For composite models, the same conclusion requires equality of their induced observable laws after integrating their parameter priors; a convenient pairing of parameters is insufficient. The limitation is a precisely identified observational one.

## 9. Linked evidence and the limits of statistical discrimination

The following positive and negative results use the same received collective-evidence construction, including its later finite and sequential arguments. [11][r11]

### 9.1 One additional linked observation can be informative

The observational equivalence can be broken by retaining a within-trial link between an input and the final answer.

The readout is passive: recording *X*<sub>*W*</sub> or its binary threshold is assumed not to change the structural equations. All covariance comparisons below condition on the declared stimulus *x* and announcer *a*. Pooling trials with varying stimuli can create summary–answer or linked-bit–answer association even in *L*: although conditional covariance vanishes there, both conditional means can vary with the common stimulus. Such pooled association alone therefore cannot identify a member's causal contribution. The construction does not establish feasible passive access to an actual person's private state. [11, linked-record analysis][r11] [12, §3.1][r12]

Set $`\sigma^2=v+r_a`$ and let ϕ be the standard normal density.

**Proposition 17 (a linked real-valued record).**

```math
\mathrm{Cov}_L(X_W,Y)=0,\qquad
\mathrm{Cov}_P(X_W,Y)
=\frac{\beta kv}{\sigma}\,
\phi\!\left(\frac{x}{\sigma}\right)>0.
```

**Proof.** In *L*, *X*<sub>*W*</sub> is independent of *T*<sub>*L*</sub> and hence of its threshold. In *P* the pair (X<sub>W</sub>,T<sub>P</sub>) is jointly normal, with covariance $`\beta kv`$. Its conditional mean is

```math
\mathbb E[X_W-x\mid T_P]
=\frac{\beta kv}{\sigma^2}(T_P-x).
```

Therefore the covariance with $`\mathbf1\{T_P>0\}`$ equals $`(\beta kv/\sigma^2)\mathbb E[(T_P-x)\mathbf1\{T_P>0\}]`$. Standardizing $`T_P=x+\sigma Z`$, the latter expectation is
$`\sigma\int_{-x/\sigma}^{\infty}z\phi(z)\,dz=\sigma\phi(x/\sigma)`$, proving the formula. ∎

Even a binary linked record can suffice. Let

```math
Q=\mathbf1\{X_W>0\}.
```

Under *L*, *Q* and *Y* are independent. Under *P*,

```math
g(w)=\Pr_P(Y=1\mid X_W=w)
=\Phi\!\left(
\frac{\alpha x+\beta w}{\sqrt{\alpha^2v+r_a}}
\right)
```

is strictly increasing and lies strictly between zero and one. Write $`\pi=\Pr(X_W>0)\in(0,1)`$ and $`\mu_+=\mathbb E[g(X_W)\mid X_W>0]`$, $`\mu_-=\mathbb E[g(X_W)\mid X_W\le0]`$. The positive Gaussian density and strict monotonicity give $`\mu_+>g(0)>\mu_-`$. Consequently,

```math
\mathrm{Cov}_P(Q,Y)
=\pi(1-\pi)(\mu_+-\mu_-)>0.
```

The conclusion is separation in distribution, not perfect classification of one observed pair. Every one of the four binary pairs has positive probability under both mechanisms, including when output noise is zero. Every finite paired data string is therefore possible under both. The linked record supplies evidence, not a finite error-free selector.

Now let a recording error independently flip *Q* with probability ε. With an independent Bernoulli error *E*,

```math
Q'=Q+E-2QE,\qquad
\mathrm{Cov}(Q',Y)=(1-2\varepsilon)\mathrm{Cov}(Q,Y).
```

For $`0\le\varepsilon<1/2`$ the separation remains positive. At $`\varepsilon=1/2`$, Q′ is a fair bit independent of every pre-error variable; with fresh independent recording errors across trials the entire paired record again has the same law under both models. For $`\varepsilon>1/2`$, reversing the recorded bit restores a positive separation if the error regime is known. Dependent, adversarial or unmodelled errors are not covered by this formula.

The link itself is part of the information. At zero stimulus the unary bit marginals are fair in both models. Authentic observations of Q′ and *Y* taken from disjoint independent trials therefore give the same independent pair law under both models. A within-trial link is needed for the covariance witness. This is not a blanket claim that every shuffle of a finite data array destroys all dependence; different observation procedures must be modelled as such.

### 9.2 A finite guarantee requires a declared separation

Fix one design and independent identically distributed paired trials. Let $`p=\mathbb E Q'`$ and $`q=\mathbb E Y`$, which are common to the paired models, and let

```math
\delta=\mathbb E_P[Q'Y]-pq>0.
```

Under *L* the corresponding covariance is zero. Suppose first that the baseline $`pq`$ and a positive lower bound $`\delta_0\le\delta`$ are known. Select *P* when

```math
\frac1n\sum_{t=1}^n Q'_tY_t
\ \ge\ pq+\frac{\delta_0}{2},
```

and otherwise select *L*.

**Proposition 18 (finite separated test).** Each error probability is at most

```math
\exp(-n\delta_0^2/2).
```

Thus $`n\ge2\log(1/\eta)/\delta_0^2`$ suffices for each error to be at most $`\eta\in(0,1)`$.

**Proof.** If *Z* is Bernoulli with mean *m*, put $`\psi(\lambda)=\log\mathbb E e^{\lambda(Z-m)}`$. Then $`\psi(0)=\psi'(0)=0`$ and $`\psi''(\lambda)`$ is the variance of a tilted Bernoulli variable, hence at most 1/4. Integrating twice gives $`\psi(\lambda)\le\lambda^2/8`$ for every real λ. Independence, Markov's inequality and the choice $`\lambda=4t`$ give

```math
\Pr\!\left(\overline Z-m\ge t\right)
\le\exp(-2nt^2).
```

Using $`\lambda=-4t`$ proves the same lower-tail bound. Under *L* the upper-tail distance is $`\delta_0/2`$; under *P* the lower-tail distance to the threshold is at least $`\delta_0/2`$. These give the asserted bounds. Assigning equality to *P* does not invalidate either bound. ∎

The source supplies a concrete exact case. Set $`x=0,v=1,k=3,r_a=0,\varepsilon=0`$. For independent standard normals U,V,

```math
Q=\mathbf1\{V>0\},\qquad
Y_P=\mathbf1\{U+\sqrt3V>0\}.
```

Rotational symmetry makes the angle of (U,V) uniform. The two positive half-planes intersect in a sector of angle $`5\pi/6`$: in polar coordinates the conditions are $`0<\theta<\pi`$ and $`\cos(\theta-\pi/3)>0`$, so their intersection is $`0<\theta<5\pi/6`$. Hence

```math
\Pr_P(Q=1,Y=1)=\frac5{12},\qquad
\Pr_L(Q=1,Y=1)=\frac14,\qquad
\delta=\frac16.
```

With $`n=216`$, choose *P* when the joint-positive count is at least 72. Each error is at most $`e^{-3}<1/20`$. These are parameters and guarantees of an exact illustrative model, not a report of performed trials or a recommendation for a particular empirical study.

There is no comparable uniform finite guarantee over all positive separations. For binary variables with the same unary marginals, a covariance difference δ changes the four cells by $`(+\delta,-\delta,-\delta,+\delta)`$. The one-pair total variation distance is exactly $`2\delta`$. For *n* independent pairs, the product-law telescoping identity and the triangle inequality give total variation at most $`2n\delta`$. For any possibly randomized test, the sum of its two errors is therefore at least

```math
1-2n\delta.
```

Indeed, writing the probability of selecting *P* as a test function $`f\in[0,1]`$, the sum is $`1-(\mathbb E_Pf-\mathbb E_Lf)`$, and that expectation difference is at most total variation. In the concrete model above, independent recording error gives $`\delta=(1-2\varepsilon)/6`$, arbitrarily close to zero as $`\varepsilon\uparrow1/2`$. Large stimulus magnitude also shrinks the separation. Strictly positive identifiability alone supplies no uniform finite sample size.

### 9.3 A sequential positive witness without a promised effect size

The known baseline and lower separation bound can be removed if the procedure is allowed to continue indefinitely under the null. Retain fixed-design independent identically distributed paired trials and a strictly positive separation under *P*. Define

```math
\widehat p_n=\frac1n\sum_{t=1}^n Q'_t,\qquad
\widehat q_n=\frac1n\sum_{t=1}^n Y_t,\qquad
\widehat b_n=\frac1n\sum_{t=1}^n Q'_tY_t,\qquad
\widehat c_n=\widehat b_n-\widehat p_n\widehat q_n.
```

For $`\gamma\in(0,1)`$ put

```math
e_n=\sqrt{\frac{\log(6n(n+1)/\gamma)}{2n}},
\qquad
\tau=\inf\{n\ge1:\widehat c_n>3e_n\}.
```

On stopping, declare a positive contribution witness, namely *P* within this specified pair of models. The procedure never declares *L*.

**Theorem 19 (time-uniform positive detection).** Under *L*, the probability of ever stopping is at most γ. Under every fixed *P* with $`\delta>0`$, $`\tau<\infty`$ almost surely.

**Proof.** Apply the two-sided bound proved above to each of the three Bernoulli means. At each time, each failure probability at tolerance *e*<sub>*n*</sub> is at most $`\gamma/(3n(n+1))`$. A union bound over the three means and all *n*, using $`\sum_{n\ge1}1/(n(n+1))=1`$, gives an event *G* of probability at least $`1-\gamma`$ on which all three mean errors are at most *e*<sub>*n*</sub> at every time. Since all means lie in $`[0,1]`$,

```math
|\widehat p_n\widehat q_n-pq|
\le|\widehat p_n-p|+|\widehat q_n-q|
\le2e_n.
```

Thus $`|\widehat c_n-\delta|\le3e_n`$ throughout *G*. Under the null $`\delta=0`$, the strict stopping inequality cannot occur on *G*, proving the false-positive bound.

Almost-sure detection requires a separate argument: *G* itself has only probability at least $`1-\gamma`$. For every positive rational tolerance, the fixed-tolerance concentration probabilities are summable in *n*. The Borel–Cantelli argument, applied to the three means and countably many such tolerances, shows their almost-sure convergence to p,q,b. Hence $`\widehat c_n\to\delta>0`$ almost surely, while $`e_n\to0`$. Eventually the strict stopping inequality holds. ∎

This is an exact-real mathematical stopping rule. A numerical implementation needs a certified comparison whose approximation error tends to zero: for example, a certified lower bound for $`\widehat c_n`$ and upper bound for $`3e_n`$. An arbitrarily loose conservative threshold can protect the false-positive bound while destroying eventual detection. No finite uniform detection time follows, and failure to stop is not a negative contribution certificate.

### 9.4 Why a uniformly reliable two-answer procedure cannot always stop

The inability to declare the null after a uniformly bounded amount of ambiguous evidence is structural.

**Theorem 20 (null-termination obstruction).** Fix $`x=0,v=1,k=3,r_a=0`$ and allow independent recording errors $`0\le\varepsilon<1/2`$. There is no single nonanticipating sequential procedure whose terminal decision is either *L* or *P*, with common independent auxiliary randomization, satisfying all three conditions:

1. It terminates almost surely under the single-input model.
2. Its probability of declaring *P* under that model is at most γ.
3. Under every two-input model in this family, its probability of declaring *L* is at most ζ, where $`\gamma+\zeta<1`$.

**Proof.** Under the single-input model, each paired observation is uniform on the four cells, independently of ε; call this common null law *L*<sub>0</sub>. The alternative has the same fair marginals and covariance $`\delta=(1-2\varepsilon)/6\downarrow0`$.

Let *A*<sub>*N*</sub> be the event that the procedure declares *L* by time *N*. Null almost-sure termination and condition 2 give $`\Pr_{L_0}(\bigcup_N A_N)\ge1-\gamma`$. Choose $`\eta>0`$ with $`\gamma+\zeta+2\eta<1`$ and then a finite *N* with $`\Pr_{L_0}(A_N)>1-\gamma-\eta`$. Choose an alternative with $`2N\delta<\eta`$. Its first *N* pairs have total variation distance at most $`2N\delta`$ from the null. Appending the common independent seed and applying the common procedure cannot increase that distance. Consequently,

```math
\Pr_P(A_N)>1-\gamma-2\eta>\zeta,
```

contradicting condition 3. ∎

The argument needs neither almost-sure termination under the alternatives nor a finite expected running time. It rules out this uniform combination of guarantees, not every useful sequential method. A lower bound on effect size, a weaker error demand, an additional measurement channel or permission to withhold a negative answer changes the problem.

## 10. Choosing an informative inquiry and revising its calibration

Identifiability asks whether laws differ. An inquiry decision also needs a loss function, a prior and the cost and availability of obtaining the proposed observation. The source's exact linked-bit example permits these ingredients to be calculated transparently. This calculation concerns the specified two-model decision problem, not an empirical valuation of cognition. [12, §3][r12]

### 10.1 The distinguishing information is an interaction

Continue with $`x=0,v=1,k=3,r_a=0`$ and independent bit error $`0\le\varepsilon\le1/2`$. The linked pair (Q′,Y) has fair unary marginals in both models. Write $`\delta=(1-2\varepsilon)/6`$. In the cell order $`(0,0),(0,1),(1,0),(1,1)`$, the laws are

```math
P_L=
\begin{pmatrix}
1/4&1/4\\
1/4&1/4
\end{pmatrix},
\qquad
P_P=
\begin{pmatrix}
1/4+\delta&1/4-\delta\\
1/4-\delta&1/4+\delta
\end{pmatrix}.
```

Their difference is the interaction $`\delta(1,-1)\otimes(1,-1)`$. It has rank one when $`\delta\ne0`$ and rank zero at $`\varepsilon=1/2`$, where $`\delta=0`$. Summing either index gives zero. Keeping both unary distributions therefore loses exactly the distinction at issue. Preserving the within-trial interaction retains it.

### 10.2 An exact value of information

Give the two models equal prior probability and evaluate an estimate $`a\in[0,1]`$ of the indicator of model *P* by squared loss $`(a-\mathbf1_P)^2`$. At posterior probability *q* the expected loss is

```math
q(a-1)^2+(1-q)a^2=(a-q)^2+q(1-q).
```

Thus the optimal estimate is the posterior itself, with risk $`q(1-q)`$. Before the query the risk is 1/4.

A concordant pair, $`Q'=Y`$, gives posterior

```math
q_{\mathrm{same}}=\frac{1/4+\delta}{1/2+\delta},
```

and a discordant pair gives

```math
q_{\mathrm{different}}=\frac{1/4-\delta}{1/2-\delta}.
```

The predictive probabilities of these events are respectively $`1/2+\delta`$ and $`1/2-\delta`$. Since the expected posterior is its prior 1/2, the reduction in optimal expected squared loss is the posterior variance:

```math
V=\frac14-\mathbb E[q(1-q)]
=\mathbb E[(q-1/2)^2].
```

Substitution gives the exact value

```math
V=
\left(\frac12+\delta\right)
\frac{\delta^2}{4(1/2+\delta)^2}
+
\left(\frac12-\delta\right)
\frac{\delta^2}{4(1/2-\delta)^2}
=\frac{\delta^2}{1-4\delta^2}.
```

| Independent bit-error probability | δ | Posterior after concordance | Posterior after discordance | Value *V* |
|---:|---:|---:|---:|---:|
| 0 | 1/6 | 5/8 | 1/4 | 1/32 |
| 1/4 | 1/12 | 4/7 | 2/5 | 1/140 |
| 1/2 | 0 | 1/2 | 1/2 | 0 |

At zero recording error the posterior expected risk is 7/32, improving on 1/4 by 1/32. If the query costs $`c=1/64`$ in the same loss units, it is beneficial at zero error and not beneficial at error 1/4. An answer-only query has value zero for discriminating this pair under the common observation contract, even if it is an authentic new trial. It can still be valuable for a different target, such as learning the stimulus.

The calculation assumes that the linked record is available at the stated cost and that the two-model prior and loss are appropriate for the decision. It does not establish either assumption, exclude additional candidate mechanisms, or choose the ethically or epistemically correct loss. Positive value in this model is not a global ranking of research programmes.

The same calculation has a general-prior form. For prior a in (0,1), two finite laws p and q and predictive mixture m=ap+(1−a)q, the posterior is ap/m on positive-mixture cells. Its expected squared-loss improvement is a²(1−a)²Σ(p−q)²/m, because the posterior-minus-prior is a(1−a)(p−q)/m and the gain is its predictive variance. Zero-mixture cells contribute zero. In the linked-bit equal-prior example, a price 1/64 gives the exact strict inquiry condition 68δ²>1; equality means indifference. The independent control specifies 61 flip probabilities and four priors, rather than proving the general identity by enumeration. Its finite common-kernel stopping example and alternating state encodings likewise corroborate only their declared finite constructions; neither is an infinite-transcript or computability proof. [AFTER1384-00](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/233dc7efb6cf3f8041b133b4acca1c37dac94cc4305948b848827082f034a1b6/INDEPENDENT_CHECKS.py#L12-L80)

### 10.3 Calibration repair replaces the old contribution

Suppose one concordant paired observation was initially evaluated with $`\varepsilon=0`$. Its likelihood ratio for *P* over *L* is

```math
\frac{1/4+1/6}{1/4}=\frac53,
```

which changes prior odds one to posterior probability 5/8. If justified calibration later changes the same recording channel to $`\varepsilon=1/4`$, the correct likelihood ratio for this **same observation** becomes

```math
\frac{1/4+1/12}{1/4}=\frac43,
```

and its corrected posterior is 4/7. Multiplying both ratios would give odds 20/9 and probability 20/29, falsely treating one record under two calibrations as two independent observations.

The product can be appropriate for two genuinely independent records, one from each specified channel. It is inappropriate merely because a different copy, report or analysis presents the original observation. A root-aware record of what was observed must be joined to a scientific model of dependence; identity alone supplies no likelihood factorization.

Uncertain calibration must also remain coupled to the model and record whose likelihood it changes. A Bayesian treatment can integrate a common calibration model with a declared prior. A robust treatment can retain an admissible set of common calibrations. Choosing a convenient endpoint separately for each hypothesis or multiplying an audit result as independent when it depends on the same observation changes the model. If a calibration audit supplies new information, its appropriate contribution is the joint law of the observation and audit, or a justified conditional factorization of that law.

These corrections preserve the earlier statistical limits. An informative linked channel admits a positive contribution witness under its hypotheses. It does not supply an effect-size lower bound, a finite uniform decision time, or certainty that a persistent lack of evidence establishes absence of contribution.

### 10.4 Recorded scores, active majorities and the scope of an empirical reanalysis

The exact-law examples above separate observable accuracy from the mechanism that produced it. A reported reanalysis of an empirical group-judgment study makes the choice of outcome and weighting similarly consequential. Pescetelli, Rutherford, Rahwan and Kao's 2025 article, *Collective incentives improve group accuracy by reducing reliance on shared news sources*, studies 232 participants making forecasts after receiving both a more accurate shared source and a less accurate independent source on every round. Round-level source preference was inferred from agreement between the participant's binary forecast choice and a source's evidence on rounds when the two sources disagreed; it was not a directly observed round-level source-selection response. The publisher's account attributes improved group accuracy to collective incentives and reduced reliance on shared news. Those are the publication's empirical claims, not conclusions established by the mathematical models in this chapter. [Published study][empirical-pescetelli]

The public derived *Sixteenth Report* describes a reanalysis of the author-linked 2019/2020 archive with 232 people and 75 games. Its scope is that archived dataset and its reconstructed variables; it does not establish identity with the exact analysis files or supplementary information used for the 2025 publication. No participant data have been newly analysed for this composition. The following numerical results retain their status as source-reported historical calculations. [Public report, empirical validation][signed-report]

The report distinguishes the roster, recorded forecasts and correctness flags. Every positive recorded group score corresponds to a correct majority among score-supported responses, but 130 negative scores also have such a correct majority. A further 185 scores are missing at roster-count ties. Thus recorded score and correctness of the active, score-supported majority are different outcomes. A reanalysis must define which one it estimates before comparing incentive conditions.

For its rescoring, the report assigns half-credit to a nonempty tie and zero to empty score support. Across 47 multiplayer games, its prespecified equal-size incentive contrast is **+1.62 percentage points**, with a marginal 95% game-bootstrap interval of **−1.66 to 5.00 percentage points**. Equal-size weighting assigns one third of the total weight to only five fifteen-person games. The contrast therefore answers a particular size-balanced question; it is not numerically interchangeable with a participant-weighted, observation-weighted or equally weighted game contrast.

Dependence also changes the apparent precision. The report's paper-like interaction has standard error 0.077 under one calculation and 0.241 when clustering by game is used. A separate post hoc comparison finds a positive seven-person recorded-score advantage in all six matched batches. This sign pattern is a different, selected comparison, not a replacement confidence interval for the prespecified rescored estimand. The report leaves the source-use and error-dependence contrasts uncertain.

The public report also records author and independent complete replays of that reanalysis with hash-verified inputs and pinned dependency versions, producing byte-identical generated reports. It says that reversing the previously approved narrative metadata changes reproduced the retained historical report hashes while leaving all computed statistical fields unchanged. These are reported reproducibility observations about the archived analysis, not fresh executions here, a new experiment under a matching protocol, or human-specialist validation.

These distinctions support concrete limits on interpretation. The reanalysis does not establish causal mediation by source choice, equivalence of individual performance across incentives, behaviour under a new scoring rule, or exact identity with the publication's analysis and supplementary materials. Its uncertainty interval crosses zero for the stated marginal contrast; that does not prove equality, just as the post hoc sign pattern does not establish every proposed mechanism. Connecting an incentive to a source-choice mechanism would require the corresponding intervention, measurement and dependence assumptions, not accuracy differences alone.

The connection with sections 8–10 is therefore about the evidence needed for a claim. Identical final-judgment laws can conceal different evidence-use mechanisms in the mathematical countermodels; distinct empirical outcome definitions and cluster structures can also change what a numerical comparison supports. Neither observation invalidates the original study as a whole, and neither supplies a new empirical validation of the chapter's exact-law theorems. The useful positive result is an explicit separation of outcome, estimand, weighting, dependence and mechanism so that each inference can be assessed on its own evidence.

#### The scoring rule determines which support is being compared

The retained independently authored analysis makes the support distinction in §10.4 executable. For one game-round let n be assigned capacity, m the observed roster, e the number of nonmissing stored correctness flags, and c the number of those flags that are correct. The declared domain has n ≥ m ≥ e and m > 0. Its reconstruction of the recorded score is

```math
R^*=\begin{cases}1,&c>m/2,\\0,&c<m/2,\\\text{missing},&c=m/2.\end{cases}
```

Three comparison scores use different denominators:

```math
A_{E0}=\begin{cases}1,&c>e/2,\\0,&c<e/2,\\1/2,&e>0\text{ and }c=e/2,\\0,&e=0,\end{cases}
\qquad B_{E0}=\mathbf1\{c>m/2\},\qquad Q_{E0}=\mathbf1\{c>n/2\}.
```

Thus active correctness, roster majority and assigned-capacity majority are not synonymous. With stored flags [true, missing] and capacity three, the reconstruction is missing, active correctness is one and both strict-majority scores are zero. With [true, true, false] and capacity seven, active and roster scores are one while the assigned-capacity score is zero. Empty flag support receives active completion score zero, not tie half-credit. These are the exact synthetic cases specified in the retained tests, not newly executed study observations. [Q250B-061] [Q250B-068]

The estimation program joins the flag reconstruction one-to-one to game-round records and refuses continuation unless it agrees with recorded R on every round, including matching missing values. It separately computes active-minus-roster, roster-minus-assigned and final-forecast-minus-flag-support contrasts; its matched active-minus-recorded comparison restricts both terms to the rounds on which R is available. Replacing missing R by one half or by one is an explicitly separate sensitivity outcome. Final forecasts also have their own vote-based active and quorum calculations, which do not silently replace stored correctness flags. A successful reconstruction would identify a relation among archive variables, not prove the participants' decision rule or the meaning of eligibility. Changing a retrospectively computed score is not an intervention on their behaviour. [Q250B-061] [Q250B-063]

The input gate preserves the observations to which those claims refer. It checks two fixed input digests, unique game/player/round/stage keys, three stage records per response key and agreement of duplicated stage fields. It then checks an exact one-to-one join to the author response export on the key and seven named projected fields, including forecast, stored correctness, group score, size, both cue flags and incentive. Game-round truth/cue/score fields and game-level treatment and batch fields must be internally consistent. Event extraction accepts only literal Boolean values for the two relevant fields and never evaluates an unrelated expression in the event dictionary. These checks make an archive-specific comparison possible; they do not establish identity with the later publication's analysis files. [Q250B-067] [Q250B-061]

#### Game uncertainty and paired-batch sensitivity answer different questions

For metric Y, the primary descriptive estimate in the retained program is

```math
\widehat\Delta_Y={1\over3}\sum_{s\in\{3,7,15\}}
\left(\overline Y_{s,\mathrm{collective}}-
      \overline Y_{s,\mathrm{individual}}\right).
```

It first averages available rounds within each game and gives available games equal weight within each size/treatment cell. The bootstrap resamples games independently within these six cells and recomputes the equal-size contrast, using 20,000 replicates and a fixed seed. An empty cell produces an explicit unavailable result. Size-specific intervals and leave-one-game-out ranges retain their own denominators. These uncertainty calculations condition on the realised task items and scoring support; repeated rounds do not become independent experimental units. A fixed seed makes an algorithm reproducible, not its model assumptions true. [Q250B-061] [Q250B-063]

The logistic diagnostic also exposes the dependence adjustment. For design rows x_i, fitted means p_i and outcomes y_i, write

```math
H=\sum_i p_i(1-p_i)x_ix_i^\mathsf T,
\qquad S_g=\sum_{i\in g}x_i(y_i-p_i).
```

Its game-cluster covariance is H⁻¹(Σ_g S_gS_gᵀ)H⁻¹, multiplied for CR1 by G/(G−1) times (N−1)/(N−k), when those factors are defined. It uses t critical values with G−1 degrees of freedom, while also retaining the ordinary inverse-Hessian diagnostic. Half-credit active outcomes are fractional-logit sensitivities, not Bernoulli-outcome likelihood observations. The program checks design rank, finite input and the fitted score gradient; none of these checks turns a fitted interaction into causal mediation. The synthetic duplication control repeats observations within each existing game and requires the coefficient and CR0 covariance to remain unchanged, directly testing that copies are not treated as new independent clusters. [Q250B-061] [Q250B-063] [Q250B-068]

The explicitly post hoc matched-batch analysis changes the resampling unit and target. Its treatment-metadata gate requires six mixed batches containing paired three- and seven-person arms, and two paired fifteen-person batches. It declares 46 matched games and excludes the unpaired fifteen-person collective game. For each mixed batch it retains the vector of its size-three and size-seven treatment differences; resampling these vectors together preserves their cross-size covariance. Fifteen-person batch differences are resampled separately, and the three resulting size means receive equal weight. The source additionally reports size-specific and overall leave-one-block-out ranges, the two fifteen-person differences, missing contributing games, a design-count-weighted batch contrast and an available-game-equal contrast. Those latter weightings can differ when outcome availability differs. The small paired-batch support is not certified randomisation inference and does not replace the primary game-bootstrap estimand. [Q250B-062] [Q250B-061]

#### Cue dependence, finite tests and complete replay retain their own scope

The pair-correlation calculation requires at least twelve jointly observed rounds and nonconstant correctness vectors. Short-overlap and constant-vector pairs are counted separately rather than assigned correlation zero. It averages eligible pairs within each game before taking the game-level contrast; local/shared cue correlations on the same selected overlap are different from the separate full-vector manipulation checks. The latter inspect all 48 recorded cue positions, shared-cue identity within each game-round, correct-cue counts and both pair-weighted and game-equal cue correlations. They tabulate response correctness for the four local/shared cue-correctness combinations and for cue agreement versus conflict, separately on stored-score and final-forecast support. These are finite-vector descriptive checks. Neither exact recorded sharedness nor a small empirical local correlation proves stochastic independence, causal mediation or a learning trajectory. [Q250B-063] [Q250B-064]

The replay entry point requires both explicit local input files and a new or empty output directory, then runs reconstruction, primary estimation, post hoc batch sensitivity and cue checks in that order. It downloads nothing. The package requests Python 3.12 with NumPy 2.3.5, pandas 2.2.3 and SciPy 1.17.0. Its synthetic test source specifies wrong-digest refusal before estimation, preservation of a nonempty destination, Boolean/capacity guards, selected-overlap rules and covariance/paired-bootstrap identities. Reading those tests is not running them. The source-only package and the pinned libraries remain necessary to reproduce this implementation, and its local intermediate participant records are not redistributed by this exposition. [Q250B-060] [Q250B-065] [Q250B-066] [Q250B-068] [Q250B-069]

The later public empirical status explicitly reports completed author and independent replays after an earlier acquisition blockage was resolved. Its accepted comparison reverses approved narrative metadata substitutions without changing any numerical field. The public terminal records are status-and-digest projections, not the underlying numerical reports. Their completion claim must therefore neither be downgraded to “synthetic tests only” nor promoted into a fresh execution here or a new independent experiment. The original exact data and result bodies have not been acquired for this static source reconciliation. [Q250B-059] [Q250B-058]

[Q250B-058]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a9fbe1d74a790020862fb39a37cb2951131d63f09779e60c9dd57b1c77188408/VERIFICATION_GUIDE.md
[Q250B-059]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/58057a18451ec4f2b995df6b226b1d619f9109423b091769d39d68999b639c22/README.md
[Q250B-060]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/69719284fe2764e2c7a85d223ba4bf7b4e5067ae6efcab544ba547412233a947/README.md
[Q250B-061]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/84d819256b564b4acc8def4602d6882cebfd15417f44e8f9c3b5005d459f8875/analysis_core.py
[Q250B-062]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0e17bc10f0e52c199fece92cd649c6006e7e7b5b9c94dce834b6410d288ab8d0/batch_sensitivity.py
[Q250B-063]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/f9b3153dcad9a21842796a09df7966b26c1348f0785f3863e09177b28f6a3aa3/estimate_contrasts.py
[Q250B-064]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a67a96c885051d5639869b7fe01d5f07a00a8269f50ee9f48f9ec06e8b55a288/manipulation_checks.py
[Q250B-065]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/562d0dd4f09cbd8a3bdba354cdb6b9430f8ca7bfc1e24ca8c5dda37371f25fe6/replay.py
[Q250B-066]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/65b97f7db87e4cdcb0f4157240cfece5b48363b3e6a18fdccf72d6528ebcbf85/requirements.txt
[Q250B-067]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/86bc29fab24a54e5a09efce1a7696b9491f28b95cd23ed4ecee89e076e524baf/run_reanalysis.py
[Q250B-068]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a1be6c6b5a84eeb7d3417fdc8713fcd0d7982d7358ddf0cc78079b2f0ba60a6a/test_analysis_core.py
[Q250B-069]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/fc6def72d222220c4a9da5b443c3e528eede27a4e4bb14bc6a10c74eb7bad151/test_replay_cli.py

### 10.5 Incomplete records of a fixed outcome

A recorded correct answer, a completed finite run and a successful whole inquiry can be different outcomes. The reassessment linking collective diagnosis with committed continuation makes this distinction precise at an original deadline. Fix the task, required components, evidential conditions and deadline before classifying the cases. If success requires their conjunction, an observed failure of one required component makes the whole outcome a failure even when another component is unrecorded. If no required component is known to have failed but the record cannot establish the conjunction, the case remains unresolved. A later repair can be a real success at its later task without changing what occurred by the original deadline. [12, §5][r12]

This distinction is between an outcome and the evidence for it. Missing recording alone establishes neither incompetence nor action without permission. Conversely, an unknown component cannot cancel a known failure of another required component. Calling every recorded favorable output a whole-task success changes the target; calling every unresolved case a demonstrated failure changes what the evidence establishes.

For a nonempty fixed cohort of N cases, let S be the number with established whole-task success, F those with an established failure of the conjunction, and U the unresolved cases. Thus

```math
N=S+F+U,\qquad N>0.
```

Assume the established classifications are sound for that fixed factual outcome. Each unresolved case has a binary actual outcome, even though the available record does not determine it. If z is the number of unresolved cases that actually succeeded, then $`0\le z\le U`$ and the cohort's actual success fraction is $`p=(S+z)/N`$. Therefore

```math
\frac{S}{N}\le p\le\frac{S+U}{N}.
```

The proof uses only the number of unclassified outcomes. With unrestricted binary completions, setting all unresolved outcomes to failure or all to success attains the two endpoints. The possible fractions between them are discrete for a fixed finite cohort; the displayed interval is their exact lower and upper envelope, not a claim that every real point in it is attained. Extra constraints on the missing cases can tighten the bounds. When U is zero, the recorded cohort fraction is determined. Sampling uncertainty about a different population is a separate question, so these bounds are not a confidence interval. [12, §5][r12]

For two cohorts a and b, write their corresponding bounds as $`p_a\in[L_a,H_a]`$ and $`p_b\in[L_b,H_b]`$. Subtracting gives the sound outer bounds

```math
L_a-H_b\le p_a-p_b\le H_a-L_b.
```

Attaining an endpoint requires a **jointly feasible** completion: a completion attaining $`L_a`$ must be compatible with one attaining $`H_b`$ for the lower endpoint, and conversely for the upper endpoint. Separate marginal attainability does not suffice. For example, suppose each cohort consists of one unresolved case and a justified constraint makes their outcomes equal to the same unknown bit. Each marginal permits both zero and one, but their difference is always zero. Combining opposite marginal endpoints would invent an impossible completion. If the two cohorts' admitted completion sets instead form the full product, the endpoint combinations are available. This simple control makes the source's joint-feasibility qualification explicit; it is an expository construction, not a reported dataset. [12, §5][r12]

These calculations concern incomplete records of an already fixed factual outcome. They do not establish a causal treatment effect between the cohorts. [Recognition, Warrant, Defeat and Restoration, §9.6](../epistemology/README.md) addresses the further question of beneficial within-unit change when two potential-outcome marginals are identified under the required comparative assumptions. Its joint-outcome bounds should not be substituted for missing-record bounds, or used to certify a wider restoration conjunction from a proxy alone.

Outcome adjudication must also keep decision time and task type fixed. A known failure of any required component makes the whole endpoint fail; an incomplete evidential record without such a failure leaves it unknown. A missing recording is not itself a certificate of non-delivery, and later reconstruction cannot supply warrant retrospectively. Conversely, a genuinely supported reevaluation delivered before the original deadline is assessed at its own decision time: an earlier unsupported statement is not an irreversible failure if the task permits correction. Warranted deferral can be positively justified, but it does not complete a task that required resolving a resolvable question; warranted uncertainty can complete a task whose correct outcome remains unresolved. Whole-cell compensation does not transfer another member's designated role. These rules determine which observations enter the already defined success/failure/unknown counts. [Q250A-007]

For the proposed four-arm access-by-integration design, keep every assigned case in its original arm. The primary contrast is $`A^+I^+`$ against $`A^-I^-`$; simple access effects are evaluated at each fixed integration level and simple integration effects at each fixed access level. An interaction is secondary. Conditioning on achieved receipt, comprehension or successful integration would change the estimand after assignment and does not identify a mediation effect. The finite missing-outcome bounds above describe feasible arm endpoints and jointly feasible risk differences, not confidence intervals, population estimates, power calculations or a sample-size justification. [Q250A-007]

The source's empirical comparisons show why the outcome has to remain fixed. Its inherited same-data comparison of 15 dyads reports mean sensitivities of 4.15 for immediate discussion and 3.44 for private-vote-first, with $`t(14)=2.704`$, $`p=.0171`$ and a reported 95% interval of 0.147–1.278 for the contrast. This is positive, source-reported evidence of a procedure-relative difference at that study's scope. Missing private responses in the immediate-discussion condition leave individual contribution unidentified. The Gaussian mechanism pair in §8 is an explanatory nonidentification control, not a fitted assertion about those participants. No new cohort or empirical reanalysis is supplied here. [12, §5][r12]

The same reassessment credits Pan's reported finite onward construction and RepliBench's finite construction-role renewal while preserving the non-chain baseline log, incomplete final startup observation, discrepant figure rates, untested further generation and shared inference support in the respective reports. These limits leave the positive finite capabilities intact. Duplicate author-hosted and arXiv PDF witnesses do not become independent corroboration, and different studies cannot be combined into one demonstrated lineage possessing every desired property. The archived group-score reanalysis in §10.4 likewise has its own cohort, outcome and reading scope. None of these observations is made into a new execution or a proof of indefinite supported continuation. [12, §5][r12]

The mathematical continuation result provides a separate exact boundary. [Measure, Computability and Finite Warrant, §§9.1–9.3 and 9.7](measure-computability-and-finite-warrant.md#91-finite-success-and-an-indefinitely-continuing-policy) gives a finite planner at every requested horizon whose corrected plans converge coordinatewise, yet no computable irrevocable infinite lineage exists. Recomputing a provisional plan does not revise an already enacted causal past. The positive repair supplies an effectively accessible pruned region, with the required common support and permission premises preserved. Observed finite success, sound retrospective correction and supported indefinite continuation therefore each retain their own positive content and their own further conditions. [12, §4][r12]


#### What the retained fifteen-dyad reanalysis actually checks

The separately retained reanalysis package is a reproducibility contract for the same fifteen paired dyads, not an additional empirical cohort or a replacement for the distinct 232-participant study in §10.4. It requires separately obtained archive and workbook inputs with mandatory expected hashes, verifies the selected MAT member's identity, and checks the declared 128-row layouts, eight contrast levels with sixteen trials each, response/correctness coding and paired-condition alignment. Missing announcement timing is checked to occur exactly on agreement trials and is not a filter on the choices. Announcer-specific subsets can have unequal level counts; the declared equal-bin fit therefore averages the eight level contributions rather than silently substituting trial-count weights. The weak/strong ordering is reconstructed from private slopes, retaining a negative slope instead of forcing sensitivity nonnegative. [Q250A-043] [Q250A-046]

The two numerical paths implement a common probit target through different optimization checks. The BFGS path uses stable log-CDF calculations, an analytic gradient, three starts and a stationarity tolerance; its rescaled slope is converted by division by $`\sqrt{2\pi}`$. The checked path uses a different predictor scale, an analytic Hessian, trust-region fitting, score-root polishing and a separate Fisher-scoring line search. It requires a small score, positive observed curvature and agreement among starts and the alternate solver. The wrapper requires the two implementations' derived values to agree within $`10^{-6}`$ and both to reconcile the supplied workbook at four decimals before computing the paired immediate-discussion minus private-vote-first contrast with fourteen degrees of freedom. Agreement of algorithms is a valuable numerical check, not independent participants or independent evidence for the mechanism. [Q250A-044] [Q250A-045] [Q250A-046]

The pinned numerical dependencies are NumPy 2.3.5, SciPy 1.17.0, pandas 2.2.3 and openpyxl 3.1.5. The synthetic tests exercise signed slopes, derivative differences, unequal-bin weighting, the paired contrast direction, timing missingness without choice filtering, malformed inputs, hash mismatches and output-overwrite protection, including hard links. They are invented fixtures, not new source trials. The validation wrapper reruns the aggregate calculation and compares exact output keys, Boolean values and numeric values with absolute tolerance $`10^{-7}`$ and zero relative tolerance against its separately retained aggregate reference. It emits aggregate JSON, not participant rows, and grants no permission to redistribute the private inputs. All scripts, pinned dependencies, locked data and reference output remain dependencies of a replay; the present static reconciliation neither ran that replay nor newly verified the inherited numerical estimates. [Q250A-047] [Q250A-048] [Q250A-049]

## 11. Scientific interpretation and remaining questions

The results distinguish four objects often conflated in discussion of collective intelligence: the evidence available somewhere in a group; the information available to each response; the joint mechanism producing an outcome; and the observations from which an investigator tries to identify that mechanism.

The five-state example separates distributed possession from individual or collective integration. The local-policy criterion then identifies the exact informational condition for a proposed response. Finite game theory adds preferences and unilateral incentives, while vector equilibrium makes the adopted improvement relation explicit. A stable profile has neither truth nor hard feasibility built into it: those require specified targets, joint-law constraints and an appropriate mechanism. The parity and Gaussian bounds quantify two different coordination tasks without collapsing either into a general physical law.

Temporal restoration introduces another obligation. An equilibrium of a stationary decision problem is not a convergence proof for repeated practice. Independent randomization can leave failures recurring forever. A valid progress argument supplies a target-preserving dynamic and a rank or potential suited to it. More general dependent deployment requires the actual conditional violation law and a filtration that observes the relevant events. Transferring a restorative policy requires complete probability marginals, implementable information and destination authority; approximation additionally needs control of bad occupancy or a genuine recovery and reentry mechanism. Conversely, an observed pattern of successful final answers may be insufficient to identify the evidence used to generate those answers. Identification requires a channel sensitive to the causal distinction, while a worthwhile inquiry further requires a declared decision problem and acceptable cost.

Finite memory adds a further distinction between repeatedly being accurate and eventually making no more mistakes. Fixed hidden standards can be learned almost surely by an unbounded tally even when every finite homogeneous controller falls short of that guarantee. Fresh, unobserved switching innovations instead impose an irreducible current risk. In both settings the acquisition law and permitted response remain separate from the statistical inference.

Several substantial questions remain open at the intended applied level. Which evidence coordinates and improvement relations are warranted for a particular scholarly task? Which cognitive or institutional operations can be defended as the strategic loci of a model? What actual records mediate coordination, and what dependencies bypass a proposed information cut? Which recording errors and intervention assumptions are empirically supported? These cannot be settled by declaring a tuple, invoking Nash's theorem, measuring an outcome curve or assigning a compression score.

A reproducible application must expose the conditions on which its result depends: coordinate orientation and units; source and extraction identity; inquiry and version; local views and permitted actions; payoffs or comparison cones; the strict-improvement convention; mixture and deployment semantics; and the kind of conclusion claimed. A certificate for one layer cannot certify another merely by changing its name. [5, §§8–9][r5]

The mathematical conclusions here are conditional statements with their proofs and counterexamples, not claims of general novelty, fitted psychological mechanisms or completed empirical validation. The epistemic-profile architecture remains a proposal with corrected mathematical consequences. The accepted Orthemology papers retain their own editions and authority. The unfinished objective of a general n-person noetic field, and any distinct constructive-correction companions, remain separate scientific work; this chapter neither substitutes for that objective nor imports private manuscript bodies.

The stochastic-transfer and recovery sections are ordinary mathematical consolidations of public research and its explicit correction for adversarial exposure of pre-sampled random memory. They preserve the supplied model and authority assumptions. Their finite implementations and historical probe results remain separate evidence; this exposition neither repeats those executions nor upgrades their formal or empirical status.

The learning sections likewise preserve the exact memory, observation, objective and permission hypotheses of their public sources. The common-objective specialization invokes the cited theorem within its stated model; it is not a newly implemented general synthesis procedure. The finite probes remain inspectable historical evidence, while the complete ordinary proofs above establish the stated mathematical conclusions.

The ordinary Markov and retained-rotor reviews [54–55] qualify their own exact predecessor sources, including the completed-event stopping argument, rational allowance and all-counter-vector closure proof. The hidden-priority and posterior-deterministic reviews [56–57] supply distinct ordinary scope: full-pair recurrence, min-even pruning, the actual joint kernel, observable-history equivalence, unshifted cost and priority streams, and almost-sure attainment. These contributions are integrated into §7.14 beside the existing stateful theorem; they are not new kernel executions or qualifications of a production solver. The later literal signed-service results in §§7.15–7.18 keep their own source and implementation identity.

The recovery's integrated-report review [58] expressly separates fresh mathematical arguments and bounded finite controls from missing older formal closures and from historical-priority claims. Its control-and-memory, hidden-objective, clock and attainment distinctions remain operative here. Source-relative finite-check counts remain historical evidence for their exact freezes, not fresh execution of this exposition. Neither ordinary source review nor successful control proves the separate philosophical premises summarized by that report, and the report's bounded application comparison is not empirical validation or external endorsement. This edition's explanatory construction and composition require their own independent scientific review.

### Staged restoration reviews and the scope of their conclusions

The complete public *Independent read of controlled-information
restoration draft* [53] records six successive mathematical and
specification readings on 30 September 2026. The first reviewer is
identified as the source/intentionality bridge contributor, distinct
from the controlled-restoration author. Those readings are not
reported as fresh independent kernel compilations. Their conclusions
belong to the versions and interfaces actually read.

The initial finite positive-law reading supports the ordinary
necessity and sufficiency arguments now in §7.11: recurrent good
actions must sustain the needed discrimination; full-prefix transfer
uses deterministic cuts; and the common seed has the behavioral
reduction proved above. It retains full support, fresh controlled
observations, common licensing, finite model/action/observation sets
and unrestricted memory. The asymmetric good-action example, the
singular-revelation counterexample and the absence of a finite
last-error declaration preserve the source's limits. Its
continuous-space discussion requires the explicit measurable,
standard Borel and common-continuation hypotheses stated in the
broader obstruction. The geometry-to-control composition requires
the same issued output, target and sample contract as the
[binary-repair treatment](persistent-repair-under-unknown-standards.md#97-unknown-standards-the-information-needed-for-persistent-repair).

The second reading identifies the greatest-kernel lemma needed by
the support-elimination argument. The contracting monotone deletion
proof and survival of every self-verifying subset are explicit in
§7.11. The recursive support construction in §7.12 separately
accounts for all positive exits, uses unnormalized continuing
likelihoods and preserves the support-dependent menu. Hardcoding an
acquired prefix into a continuation remains justified only because
the model is fixed, future acquisitions are fresh, and the relevant
state and permissions are represented. Omitted plant state,
exhausted resources, changing versions and unrestricted
history-dependent permissions remain outside that argument.

The third reading inspects a canonical support-block selector whose
inputs are the supplied finite family, support family, fixed initial
candidate and already-used stack prefixes. Its theorem concludes
eventual nonempty good **blocks** under declared joint independence,
correct marginal laws and full support. The ordinary block-to-action
argument and the later explicit queue construction have their own
premises. That historical read does not certify the full ordinary
iff, zero-support recursion, finite memory or an actual sensor and
permission model.

The fourth reading exposes two genuine missing implications:
decreasing rank does not imply permanent exclusion without support
inclusion, and positive charged cost implying badness does not
establish domination of executed bad actions. Both distinctions are
proved explicitly in §7.12. The guarded successor preserves true-model membership along
positive-probability exits from live phases; it need not place the true
model in irrelevant analysis phases. The same reading leaves open the binding
between a finite-tree reset calculation and an actual infinite path
law. The fifth reading checks the later six-module seal
`generated-qualification-20260930T214115Z`, containing
`ResetTrajectory`, `ResetFutureCost`, `MarkovCharge`,
`ResetExpectation`, `TrajectoryBudget` and
`GeneratedLiveController`. It reports the generated Markov law,
the history-mass-times-normalized-cost identity, the zero-mass
case and exact current-state charge indexing. The reset calculation
above makes that identity readable without asserting a fresh formal
replay. `RecursivePhaseExtraction` and `StoppedSupportUpdate`
were inspected outside that earlier seal and are not silently added
to its six-source population.

The sixth reading checks eight principal extraction, recorded-prefix
and decoder sources against the separate seal
`action-decoder-qualification-20260930T221510Z`. It retains
the old execution record on reset, the empty initial placeholder,
nonempty later prefixes, the initial-record cost adjustment and the
total decoder's irrelevant fallback on the proved event. It supports
measurable physical eventual goodness and executed-charge transfer.
It expressly distinguishes that endpoint from physical-action
nonanticipation, as explained above. Later policy-law endpoints in
references 38–43 and their existing chapter proofs retain their
separate qualification; this historical sequence is not a new
combined source closure.

Finite expected error count and almost-sure eventual goodness never
become a claim of integrable final-error time; the explicit late
single-error example in §7.12 separates them. Analysis potentials,
costs and probability laws may be indexed by the true model, while
the selector and public state update must remain common. None of
these readings supplies source authenticity, normative authority,
original representation, consciousness or an ultimate bearer. The
report's dates, named seals and source-hash lists remain historical
provenance; the author's builds and another reviewer's kernel replays
are different evidence. The present additions preserve and explain
those distinctions without executing the historical controls.

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored Reference Definitions -->
[empirical-pescetelli]: https://journals.sagepub.com/doi/10.1177/26339137251372605
[r11]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/experiments/orthemology-v5-successors/source-store/34393b10d6a7447b0d802cb2aa65f6ec93d3f20446d0de97a9c4e292e59081f2/Orthemology_Fifteenth_Mathematical_Compendium_v1_20261005.md#what-final-answers-can-identify-about-collective-evidence-use
[r12]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/93ce02f68f9c20543e8790a4180bd6f5c72520b101456b5b8f50c69f24a92f16/RESULT.md
[r5]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/c67c2fa0a538875a2bbbc0df51ad7877a6a701d11cb1567af4f250ff7c2724ad/research.md
[signed-report]: https://github.com/theislampill/orthemology/blob/7b385e4116b052a0132dd740d07b918d3103f648/experiments/orthemology-v5-successors/source-store/a59f7555e3f32f6869c55c28013a7dc94ee14a744494cf9e4a34eccf9770de78/SIXTEENTH_REPORT.md

<!-- Restored PR #40 owner-work reference definitions -->
[Q250A-007]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/8bb522943f659e2f50a97fe8987f48d851a7fc1577f020995ac43dc31ebfe115/MISSING_OUTCOME_ANALYSIS_v1.md
[Q250A-043]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/55f26bac8864c6e3279debaf821d1c714abbcff6f22f5364a654823ae6a61b70/README.md
[Q250A-044]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/cd6f203e2e79f6113de3cef2e4d98926c3f75fe374ca04b3ea73aeee02301a02/fit_bfgs.py
[Q250A-045]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ebefc609d09bf68296e5a1c5392064effaf4c4d462b82cbb451b1e93340ec376/fit_checked.py
[Q250A-046]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/20110e73fd822e21651064578946cdf910edc493c973953b2c7d1bb74481dd94/reanalyse.py
[Q250A-047]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/41b4c6a14166306b9f593728df115892a3f0a64aa4c153741b9579c14b74270d/requirements.txt
[Q250A-048]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/afb1ba14ecbbf193f07ac81f985be30535abf9771387813e9dbd0bbbfc72fb50/test_package.py
[Q250A-049]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/7d9a4c8d071e2591c8d4568c88c277ab61834e52df21500a1367efb2ac7e060a/validate.py
