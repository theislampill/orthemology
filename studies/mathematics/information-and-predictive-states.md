# Information and Predictive States

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · Next: [Posterior Equivalence & Fisher Dynamics](posterior-equivalence-and-fisher-dynamics.md) →

*Part 1 of Information Retained by Inquiry: what representations must preserve, finite instruments, and exact predictive states.*

---

## 1. What must a representation preserve?

“Preserving information” is incomplete until the required operations and outputs have been specified.

| Contract | Required output |
|---|---|
| Posterior answers | Feasible observation words and the target posterior after each feasible word |
| Full prediction | Those answers and the probabilities of the observation words |
| Decision value | Expected losses, rewards, or costs in the declared decision problem |
| Geometric dynamics | Evolution under the specified source metric, objective, clock, and domain |
| Certified action | An output admitted by the supplied source, version, evidence, and temporal contract |

Full prediction preserves the values of bounded-depth adaptive policy trees when their terminal observables and costs are included. Posterior answers alone need not. Even an objective determined by retained answers can have a source gradient that depends on discarded information. Conversely, an individual objective may descend although an entire metric does not.

These distinctions concern supplied mathematical models. They do not authenticate an actual source, establish its calibration, or equate a numerical loss with epistemic warrant. The graph example in §2.4 concerns operational prediction; §§9.5–9.6 concern the missing premises and checking costs of admitted proofs. Neither converts a coordinate count into an acquisition price or supplies a source entitlement.

A finite relational record makes the difference between compatibility and warrant explicit. Let X be a product of finite nonempty coordinate sets, let the nonempty scopes S cover its coordinates, and let R_S be exact nonempty projection descriptions. Put J=∩_S π_S⁻¹(R_S), and suppose π_S J=R_S for every S, so at least one compatible nonempty relation exists. A compatible relation K with invariant K⊆P exists exactly when π_S(J∩P)=R_S for every S; in that case J∩P is the largest such relation. Every compatible K has that invariant exactly when J⊆P, since J itself is compatible and contains them all. Thus an invariant can be compatible with every stated local possibility without being warranted by those local descriptions. “Optional” here means that some compatible relation guarantees P while another permits a violation, not that another necessarily guarantees its complement. The test preserves exact local possibilities as well as prohibitions; changing it to projection inclusion changes the question. [AFTER3634-FIRST25-007](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/174df8936e13cc7a743d07faddd1b9a2b15fcefce05732a680b28c020ee55e93/information-composition-and-self-revision-v4.tex#L62-L118)

The probability version preserves weights as well as supports. For a nonempty family of joint laws with prescribed marginals, the minimum and maximum of μ(P) determine whether μ(P)≥α holds for every feasible law, some but not all, or none. These extrema exist on the finite compact marginal polytope; intersection with P and renormalization is not an equivalent operation because it can change the marginals. On n binary coordinates, μ_t(x)=2⁻ⁿ[1+t(−1)^(Σx_i)], −1≤t≤1, has the same uniform marginal on every proper scope, while its even-parity probability is (1+t)/2. Summing over any omitted bit cancels the parity term. Interior t even share full support, so identical possibilities need not retain the statistic. This is an established higher-order dependence construction, not evidence of a realized physical coupling or a novel marginal theory. [AFTER3634-FIRST25-007](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/174df8936e13cc7a743d07faddd1b9a2b15fcefce05732a680b28c020ee55e93/information-composition-and-self-revision-v4.tex#L140-L189)

## 2. Finite instruments and exact predictive states

### 2.1 The model

Let the latent space have $`n`$ elements, and fix a finite, explicitly supplied action–observation alphabet $`\Sigma`$. A live unnormalized state is a column vector $`x\geq0`$ with $`ux>0`$, where $`u=(1,\ldots,1)`$. Each symbol $`a\in\Sigma`$ has a nonnegative column-substochastic matrix $`M_a`$. The outcome matrices belonging to one action sum to a column-stochastic matrix. Let $`C`$ be a fixed column-stochastic target readout. The constructions below test every finite word in $`\Sigma^*`$, including the empty word.

For a chronological word $`w=a_1\cdots a_t`$, set

```math
M_w=M_{a_t}\cdots M_{a_1},\qquad M_\varepsilon=I.
```

Its conditional probability and posterior target law are

```math
\Pr_x(w)=\frac{uM_wx}{ux},\qquad
q_w(x)=\frac{CM_wx}{uM_wx}\quad\text{if }uM_wx>0.               \quad\text{(1)}\quad
```

At zero denominator the observation is impossible: no posterior is invented. Nonnegativity implies $`uM_wx=0\Rightarrow M_wx=0`$.

The target, model, and permitted alphabet are fixed. History-dependent permissions require an explicit controller or a separately proved restricted-language construction. If the target concerns an initial label that transitions can change, retain that label in the state.

### 2.2 The invariant observable construction

Define

```math
W_0=\mathrm{span}(\{u\}\cup\mathrm{rows}\,C),\qquad
W_{h+1}=W_h+\sum_aW_hM_a.                                    \quad\text{(2)}\quad
```

**Theorem 1 — Exact predictive reduction.** The sequence stabilizes at the least invariant row space $`W`$ containing $`W_0`$. For a full-row-rank basis matrix $`B`$ of $`W`$, there are unique matrices and coefficients satisfying

```math
BM_a=T_aB,\qquad u=\nu B,\qquad C=LB.                         \quad\text{(3)}\quad
```

For normalized $`x,y`$, equality $`Bx=By`$ is equivalent to equality of every future word probability and every feasible-word target posterior. The reduced state $`z=Bx`$ has admissible cone

```math
K=B\mathbb R_+^n=\mathrm{cone}\{Be_i\}
```

and, on the normalized slice $`\nu z=1`$, exact update

```math
z\longmapsto\frac{T_az}{\nu T_az}\quad\text{if }\nu T_az>0.    \quad\text{(4)}\quad
```

**Proof.** Induction shows that $`W_h`$ is the span of $`uM_w`$ and $`cM_w`$ for words of length at most $`h`$ and rows $`c`$ of $`C`$. Every strict inclusion increases dimension, giving at most $`n-\dim W_0`$ strict increases. Equality at one stage gives invariance, so later growth is impossible. Every invariant space containing $`W_0`$ contains the entire sequence. Invariance and full row rank give (3).

The commuting equations recover probabilities and numerators from $`Bx`$, and therefore the positive-branch posteriors. Conversely, equal probabilities and posteriors give equal target numerators on feasible words; both numerators vanish on impossible words. Thus $`x-y`$ annihilates every generator of $`W`$.

If $`z=Bx`$ with $`x\geq0`$, then $`T_az=BM_ax\in K`$. Also $`\nu z=ux\geq0`$, with zero mass forcing $`x=0`$ and $`z=0`$. Hence impossible successors are zero and cannot be normalized. The same fact proves pointedness: $`z,-z\in K`$ forces $`\nu z=0`$, hence $`z=0`$. Equation (4) follows. $`\square`$

The matrices $`T_a`$ can have signed entries in a chosen basis. Positivity means preserving $`K`$, not a freely substituted coordinate orthant. For live unnormalized laws the predictive equivalence concerns $`Bx/(ux)`$; absolute evidence mass is an additional requirement.

A kernel test must also retain the normalization of its feasible fibre. For A=0 on two states, the compatible probability laws are (t,1−t), 0≤t≤1. The reset row T=(1,1) is constant on that fibre and annihilates every feasible difference (d,−d), but it does not annihilate the raw kernel ker A=ℝ², since T(1,0)=1. Thus replacing feasible differences by an unrestricted kernel needs a mass constraint in the retained row space, or an explicit zero-total-mass restriction; a boundary fibre can additionally remove coordinates from the feasible support. The selected control independently enumerates nonnegative vertices in ten supplied normalized linear-record families, compares their difference span with the lifted kernel on the coordinates occurring positively, and checks every binary output channel on each family. Its mass-in-row-span examples do not require a literal all-ones row, only that normalization be retained. The zero-matrix counterexample gives the missing-premise diagnosis directly. The finite enumeration was not run and is not a proof of an unrestricted polytope theorem or a new qualification of a symbolic solver. [AFTER1884-T25-072](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6d5b2b43023ad5abc54f5fefc4e218ff16716d70003c53ed0f2e624476159142/verify_v2.py#L67-L145)

The corresponding universal finite argument uses the actual feasible support. Let M={μ∈Δ(X):Aμ=m} be nonempty, assume ker A consists of zero-total-mass vectors, and put S=∪_{μ∈M}supp μ. Then span{μ−ν:μ,ν∈M} consists exactly of the vectors in ker A supported on S. One inclusion is immediate. For the other, average finitely many feasible laws witnessing positivity at each point of S; the resulting μ₀ is positive throughout S. Every kernel direction d supported there admits sufficiently small two-sided perturbations μ₀±εd which remain normalized, nonnegative and feasible. A linear output channel T is consequently constant on M exactly when it annihilates this supported kernel. If a feasible law is positive on all X, the support restriction may be dropped. For example, binary singleton marginals concentrated at zero force M={δ₀₀}, so even the identity channel is constant on that fibre although it does not annihilate the unrestricted marginal-kernel vector (1,−1,−1,1). This written proof is distinct from the bounded enumeration described above. [AFTER3634-FIRST25-007](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/174df8936e13cc7a743d07faddd1b9a2b15fcefce05732a680b28c020ee55e93/information-composition-and-self-revision-v4.tex#L200-L217)

Support-level event feasibility is weaker than retaining an event's probability, even when the retained posterior is fixed. The explicit three-column control uses M with rows (1,1,1) and (0,0,1), and likelihood L=(1/4,3/4,0). The retained row-space witness (1,1,0) has the same positive support as L, so for every nonnegative normalized prior event feasibility is determined by whether 1-p2 is positive. On each feasible prior the retained posterior is (1,0). Nevertheless the point masses on the first and second columns have the same retained record and event probabilities 1/4 and 3/4. Giving duplicate columns opposite support status instead destroys feasibility descent. Nonnegativity and retained normalization are essential to this argument; it is a finite source-specified example, not an executed symbolic check, universal posterior-sufficiency theorem, or claim that the surrounding predictive reduction retains only support. [5](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/a4acd0b1ffcad148687ab36d2545dfbea0edcf4b2b87caf514586ffd8ad9b395/independent_controls.py#L53-L234)

Adding finite terminal utilities, costs, or safety observables to $`W_0`$ preserves their corresponding values for bounded-depth adaptive policy trees. Each policy-tree leaf contributes a numerator $`fM_wx`$; summing leaves gives the expectation, and randomized policies add finite convex combinations. Target observations alone do not thereby preserve every reward. [1], [2]

### 2.3 Continuous memory

Put $`m=\dim W`$. On the full normalized simplex, exactly $`m-1`$ continuous real coordinates are necessary and sufficient for this predictive contract, even with arbitrary decoders.

A basis $`u,f_1,\ldots,f_{m-1}`$ gives sufficiency. For necessity select $`m`$ latent states with linearly independent basis-evaluation columns. Their nonconstant evaluation vectors are affinely independent, so all required expectations distinguish every law on the $`(m-1)`$-simplex supported on these states. Any exact encoder is injective there. On its relative interior, a continuous injection into $`\mathbb R^d`$ for $`d<m-1`$, followed by zero-padding, contradicts invariance of domain: the image would be open in $`\mathbb R^{m-1}`$ while lying in a lower-dimensional plane. The zero-dimensional case is immediate. [1], [10]

This counts exact continuous coordinates, not bits, physical degrees of freedom, or finitely many reachable histories. It does not constrain discontinuous encodings of unlimited exact precision.

### 2.4 How a constrained action graph changes the necessary information

The permitted transformations can make a higher-order interaction accessible before a lower-order one. This is a precise obstruction to choosing retained moments solely by their order. It also gives a concrete finite-horizon version of the observable-space construction.

Let $`G=(V,E_G)`$ be a finite simple undirected graph of named slots, with state space $`X=\{-1,+1\}^V`$. For each adjacent pair, both ordered elementary updates are available:

```math
(F_{ij}x)_i=x_ix_j,\qquad (F_{ij}x)_k=x_k\quad(k\ne i).
```

The contract is to predict each **individual terminal coordinate** after any fixed, silent sequence of at most $`h`$ such updates. The word is chosen independently of the hidden state; intermediate states are not observed. An individual sign's expectation determines its law, since its probability of $`-1`$ is $`(1-\mathbb E[x_i])/2`$. The contract does not request the joint law of several terminal coordinates. It counts sequential elementary gates, not parallel layers, physical storage bits, or acquisition cost. [21–22]

For a subset $`S\subseteq V`$, define its Walsh character by $`\chi_S(x)=\prod_{v\in S}x_v`$, with $`\chi_\varnothing=1`$. Direct multiplication, using $`x_j^2=1`$, gives

```math
\chi_S\circ F_{ij}=
\begin{cases}
\chi_{S\mathbin{\triangle}\{j\}},&i\in S,\\
\chi_S,&i\notin S.
\end{cases}
```

Thus an active slot can toggle an adjacent slot in the character's support. Writing $`x_i=(-1)^{b_i}`$ identifies the update with the Boolean operation $`b_i\leftarrow b_i\mathbin{\mathrm{XOR}}b_j`$, a CNOT with control $`j`$ and target $`i`$. This algebraic correspondence carries no quantum or cognitive interpretation. Pulling back a terminal character reverses the chronological order of the state updates. All reversed words are still permitted and have the same length.

For nonempty $`S`$, let $`\tau_G(S)`$ be the minimum cardinality of a connected induced vertex set containing $`S`$. Set it to $`+\infty`$ if no such set exists. Let $`d_G(S)`$ be the minimum number of updates whose pullback turns some unary character into $`\chi_S`$; the terminal coordinate may be chosen freely.

**Theorem 1A — Exact graph-constrained parity cost.** For every nonempty $`S`$,

```math
d_G(S)=2\tau_G(S)-|S|-1.
```

If the terminal coordinate is fixed at $`r`$, the corresponding minimum is

```math
d_{G,r}(S)=2\tau_G(S\cup\{r\})-|S|-1.
```

An infinite connected-superset cost means that the character is unreachable. The empty support is never reached from a singleton.

**Proof.** Consider any support path $`A_0=\{r\},A_1,\ldots,A_\ell=S`$ and its visited set $`U=\bigcup_t A_t`$. Every first appearance of a vertex other than $`r`$ attaches it to a currently active adjacent vertex. Consequently $`G[U]`$ is connected. If $`r\in S`$, each vertex of $`S\setminus\{r\}`$ must be toggled at least once, and each vertex of $`U\setminus S`$ at least twice. Therefore

```math
\ell\geq(|S|-1)+2(|U|-|S|)=2|U|-|S|-1.
```

If $`r\notin S`$, each vertex of $`S`$ must enter, $`r`$ must leave, and every other transient vertex must both enter and leave. This gives the same inequality:

```math
\ell\geq |S|+1+2(|U|-|S|-1)=2|U|-|S|-1.
```

Revisits and steps that leave the character unchanged cannot improve this bound. Since $`U`$ contains both $`S`$ and $`r`$, it proves the stated lower bounds.

For attainment with a freely chosen coordinate, take a smallest connected superset $`U`$, a spanning tree of $`G[U]`$, and root it at some $`r\in S`$. Activate the vertices in parent-before-child order, using $`|U|-1`$ toggles. Then remove exactly $`U\setminus S`$ in decreasing depth, using its tree parent as the active neighbour. That parent remains active: it either belongs to $`S`$ or has not yet been removed. These removals cost $`|U|-|S|`$, giving the claimed total. With prescribed $`r\notin S`$, activate a minimum tree containing $`S\cup\{r\}`$ from $`r`$, then reroot the fully active tree at any member of $`S`$ before performing the same removals. Finally, every elementary gate is an invertible linear transvection on the binary support vector, so it cannot send a nonzero support to zero. $`\square`$

The Steiner-tree cost and fill/eliminate construction are already present in the CNOT synthesis literature. Vandaele, Martiel, and Goubault de Brugière give the same formula for a chosen connecting tree; their practical algorithm approximates that tree. Here $`\tau_G`$ denotes the actual optimum, and the visited-set argument proves a lower bound against every permitted word. Neither the formula nor its synthesis ancestry is claimed as a new discovery. [23]

#### Finite horizons, continuous coordinates, and saturation

Put

```math
\mathcal R_h=\{S\ne\varnothing:d_G(S)\leq h\},\qquad
\mathcal W_h=\mathrm{span}\{\chi_S:S\in\mathcal R_h\},\qquad
\mathcal V_h=\mathrm{span}(\{1\}\cup\mathcal W_h).
```

The last space includes the mass coordinate, as the predictive space in §2.2 does. Walsh orthogonality gives

```math
\dim\mathcal W_h=|\mathcal R_h|,\qquad
\dim\mathcal V_h=1+|\mathcal R_h|.
```

**Corollary 1B — Sharp finite-horizon information.** On the full probability simplex on $`X`$, the smallest dimension of a continuous exact encoder for this terminal-unary contract is $`|\mathcal R_h|`$. The decoder need not be continuous.

**Proof.** Retaining the indicated moments proves sufficiency. For necessity, let $`q=|\mathcal R_h|`$ and, for $`\sum_S|a_S|<1`$, define

```math
p_a(x)=2^{-|V|}\left(1+\sum_{S\in\mathcal R_h}a_S\chi_S(x)\right).
```

These laws are strictly positive and normalized. Orthogonality gives $`\mathbb E_{p_a}[\chi_S]=a_S`$ for every retained support. An exact encoder is therefore injective on this continuously parametrized open subset of $`\mathbb R^q`$. If its dimension were smaller than $`q`$, the zero-padding argument from §2.3 would contradict invariance of domain. The case $`q=0`$ is immediate. $`\square`$

This subtracts one from the **augmented** dimension, not from the raw span. It is an exact continuous-coordinate result for all laws; a constrained reachable law family or a discontinuous encoding needs its own analysis. Moreover, finite-horizon sufficiency is a remaining-horizon hierarchy:

```math
F_{ij}^*\mathcal V_{h-1}\subseteq\mathcal V_h.
```

It need not give $`F_{ij}^*\mathcal V_h\subseteq\mathcal V_h`$. Only saturation supplies the invariant space required for indefinite updating. The convention “at most $`h`$” also matters. If the graph has an edge, one can pad any singleton-starting support word with no-ops by orienting that edge so its first index is not the active singleton. With an edgeless graph and no explicit identity command, positive exact-length words do not exist, although the at-most-horizon contract still includes the initial unary observations.

On the complete graph with $`n=|V|`$, every support is connected, so $`d_G(S)=|S|-1`$ and

```math
\dim\mathcal V_h=\sum_{k=0}^{\min(n,h+1)}\binom nk.
```

On a path, the connected hull of a support has $`L`$ vertices, where $`L=\max S-\min S+1`$. Its cost is $`2L-|S|-1`$. Counting supports by their two extreme vertices gives the exact profile

```math
\dim\mathcal V_h
=1+n+\sum_{L=2}^{n}(n-L+1)
\sum_{k=\max(2,2L-h-1)}^{L}\binom{L-2}{k-2},
```

where an inner sum with lower endpoint above $`L`$ is zero. There are $`n-L+1`$ intervals of length $`L`$ and $`\binom{L-2}{k-2}`$ supports of size $`k`$ whose hull is that interval; Theorem 1A gives the lower endpoint on $`k`$.

For the four-vertex path $`1-2-3-4`$, the augmented dimensions at horizons $`0,1,2,3,4,5`$ are $`5,8,10,13,15,16`$. The full support costs only three gates, whereas the endpoint pair $`\{1,4\}`$ costs five. The accessible supports are therefore not downward closed. Chronological words $`F_{34},F_{23},F_{12}`$ and $`F_{12},F_{23},F_{34},F_{23},F_{12}`$ make the terminal first coordinate respectively the full parity and the endpoint parity.

This distinction has an exact probabilistic witness. The two laws

```math
p_\pm(x)=\frac1{16}\bigl(1\pm\chi_{\{1,4\}}(x)\bigr)
```

are nonnegative and normalized. Every horizon-three moment agrees between them, including the full four-way moment, because the endpoint character is orthogonal to every accessible character. The five-gate endpoint readout instead has negative-sign probabilities $`0`$ and $`1`$. Any prediction based only on the common horizon-three data has worst-case absolute error at least $`1/2`$ on these two laws; the constant prediction $`1/2`$ attains that bound.

For a star, a support containing the centre costs $`|S|-1`$; a singleton leaf costs zero; a support of $`k\geq2`$ leaves costs $`k+1`$. This follows immediately by including the centre in the minimum connected hull. The four-vertex star consequently has augmented profile $`5,8,11,15,16`$ through horizon four.

More generally, if a tree $`T`$ has $`n\geq2`$ vertices and $`L_T`$ leaves, its saturation horizon is exactly

```math
h_{\rm sat}(T)=2n-L_T-1.
```

To prove the upper bound, let the hull of $`S`$ have $`m`$ vertices. An original leaf of $`T`$ lying in this minimal hull must belong to $`S`$, while at most $`n-m`$ original leaves lie outside it. Hence $`L_T\leq |S|+n-m`$ and

```math
d_T(S)=2m-|S|-1\leq n+m-L_T-1\leq2n-L_T-1.
```

Taking $`S`$ to be all original leaves attains equality: every edge of a finite tree lies on a path between leaves, so their hull is all of $`T`$. A one-vertex tree saturates at zero. For any connected graph on $`n\geq2`$ vertices, a spanning tree gives the universal upper bound $`2n-3`$; paths attain it. A connected graph eventually requires all $`2^n-1`$ law coordinates under this full-law contract, even though each individual question requests only one terminal coordinate.

Disconnected graphs preserve a smaller and precisely described part of a law. A singleton-starting support never leaves its connected component, and every nonempty support within one component is reachable. For components $`B`$,

```math
\dim\mathcal V_\infty=1+\sum_B(2^{|B|}-1).
```

The saturated observables are exactly the functions $`c+\sum_B f_B(x_B)`$. Thus two initial laws are indistinguishable exactly when their component marginals agree. This does **not** assume independence: arbitrary cross-component dependence is permitted but invisible to the specified questions. Every tuple of component marginals is realizable by its product law, and Corollary 1B gives minimum continuous dimension $`\sum_B(2^{|B|}-1)`$. Two disjoint edges require six coordinates rather than the fifteen of their full joint law. Simultaneous joint readouts, recorded observations from several components, or feedback can introduce cross-component products and change this conclusion.

The hypotheses identify the application boundary. A fixed terminal coordinate uses the fixed-root formula; directed-only gates, clean auxiliary slots, restoration of other coordinates, reset or noisy gates, hidden state-dependent control, and parallel scheduling specify different problems. The formal source separately proves the visited-set bound, connected-witness synthesis and local character identity. The Walsh geometry, whole-word semantic correspondence, continuous lower bound and saturation arguments above remain ordinary mathematical proofs rather than new kernel claims. [21–22], [30]


### 2.5 Quantifying the information lost by a moment summary

Exact closure answers whether the required expectations can be recovered. When a proposed reduction omits part of the required observable space, there is also an exact answer to how much prediction error it necessarily permits. The answer supplies both an approximation that attains the best uniform error and two indistinguishable reference laws that prevent any decoder from improving it. This concerns uncertainty about a law on a fixed finite state space; it is not a claim about the memory needed to store one fully observed state. [1, Theorem 1][1]

#### Exact error and a pair of indistinguishable laws

Let $`X`$ be finite and nonempty, and let $`\mathcal V\subseteq\mathbb R^X`$ be a linear space containing the constant function one. Choose a basis $`1,\phi_1,\ldots,\phi_d`$ and retain only

```math
m_{\mathcal V}(\lambda)
  =\bigl(\mathbb E_\lambda\phi_1,\ldots,
          \mathbb E_\lambda\phi_d\bigr),
\qquad \lambda\in\Delta(X).
```

The mass coordinate is already known to equal one. For a required real function $`f`$, put

```math
\delta_{\mathcal V}(f)
  =\min_{g\in\mathcal V}\|f-g\|_\infty.
```

**Theorem 1C — Sharp recovery error from retained moments.** On the full probability simplex,

```math
\begin{aligned}
\delta_{\mathcal V}(f)
&=\frac12\max_{\substack{\lambda,\lambda'\in\Delta(X)\\
           m_{\mathcal V}(\lambda)=m_{\mathcal V}(\lambda')}}
       \left|\mathbb E_\lambda f-\mathbb E_{\lambda'}f\right|\\
&=\inf_\psi\sup_{\lambda\in\Delta(X)}
       \left|\mathbb E_\lambda f-
                 \psi\bigl(m_{\mathcal V}(\lambda)\bigr)\right|.
\end{aligned}
```

The decoder $`\psi`$ ranges over all real-valued functions on the attained summary image. It need not be linear or continuous. In particular, exact recovery for every law is possible if and only if $`f\in\mathcal V`$.

**Proof.** If two laws have the same retained moments, then for every $`g\in\mathcal V`$,

```math
\left|\mathbb E_\lambda f-\mathbb E_{\lambda'}f\right|
 =\left|\mathbb E_\lambda(f-g)-\mathbb E_{\lambda'}(f-g)\right|
 \leq2\|f-g\|_\infty.
```

Also, $`\mathbb E_\lambda g`$ is an affine function of the retained moments, with error at most $`\|f-g\|_\infty`$ for every law. A best approximation exists because this is a finite-dimensional approximation problem. These observations give the two upper bounds.

Finite-dimensional norm duality, equivalently the finite linear-programming dual below, gives

```math
\delta_{\mathcal V}(f)
 =\max\left\{\sum_{x\in X}v(x)f(x):
        v\perp\mathcal V,\ \sum_{x\in X}|v(x)|\leq1\right\}.
```

If the maximum is positive, a maximizer has $`\|v\|_1=1`$: a smaller norm could be scaled up to increase the positive objective. Orthogonality to the constant gives $`\sum_xv(x)=0`$, so the positive and negative parts each have mass $`1/2`$. Thus $`\lambda=2v_+`$ and $`\lambda'=2v_-`$ are probability laws. They have equal retained moments and their required expectations differ by $`2\delta_{\mathcal V}(f)`$. Any decoder returns the same number on their common summary, so its error on at least one law is at least half that separation. This proves both lower bounds. If the defect is zero, a best approximation equals $`f`$ and all equalities follow directly. $`\square`$

Nonlinear decoding therefore cannot improve the **uniform** optimum for this linear moment record and full-law contract. It can still choose a more informative answer on a particular fibre, and the theorem does not compare this record with arbitrary nonlinear encoders. Nor does it make the full-simplex necessity statement valid on a smaller justified family of laws. The approximation/moment-matching duality has the established antecedent identified in the source's comparison with Han, Jiao and Weissman; this finite application makes no new general duality claim. [1, “Sharp information loss” and Appendix C, P1][1]

#### Finite certificates and a particular retained record

Let $`\Phi`$ have basis evaluations as its rows, including the constant row. The approximation problem has the explicit finite form

```math
\begin{gathered}
\min_{a\in\mathbb R^{d+1},\ t\geq0}t,\\
-t\leq f(x)-\sum_{j=0}^{d}a_j\phi_j(x)\leq t
\quad(x\in X),\qquad \phi_0=1.
\end{gathered}
```

Only $`t`$ is constrained to be nonnegative; the approximation coefficients are unrestricted. A matching countermodel problem maximizes

```math
\frac12\sum_{x\in X}\bigl(\lambda(x)-\lambda'(x)\bigr)f(x)
```

subject to $`\Phi\lambda=\Phi\lambda'`$, nonnegative law entries and unit mass for both laws. Interchanging the two laws supplies either sign. Theorem 1C proves that its optimum equals the approximation optimum. Rational finite data admit rational optimal certificates; an approximate optimizer can propose coefficients and laws, while their stated inequalities, normalization and objective equality require their own exact verification. No execution is needed for the general proof above. [1, “An executable specification”][1]

For a particular attained record $`y`$, the compatible laws form the nonempty compact polytope

```math
\mathcal P(y)=\{\lambda\in\Delta(X):m_{\mathcal V}(\lambda)=y\}.
```

For a declared failure observable $`b\in[0,1]^X`$, its lowest and highest compatible risks are

```math
\underline r(y)=\min_{\lambda\in\mathcal P(y)}\mathbb E_\lambda b,
\qquad
\overline r(y)=\max_{\lambda\in\mathcal P(y)}\mathbb E_\lambda b.
```

Both are finite linear programs. Their midpoint minimizes the largest absolute error on this fibre, with error $`(\overline r(y)-\underline r(y))/2`$: the two endpoint laws force that lower bound, and the midpoint is within it of every value between the endpoints. A positive global defect can coexist with a local upper risk small enough for the declared task. Conversely, a universal guarantee must survive every attained fibre. For any such bounded observable, the constant prediction $`1/2`$ gives $`\delta_{\mathcal V}(b)\leq1/2`$; equality entails compatible laws with risks zero and one. [1, Theorem 1 and “Local certificates”][1]

These intervals are conditional on the supplied state space, observable and actual uncertainty set. Noisy moment estimates must be represented by constraints that contain the possible true moments, such as interval constraints on $`\Phi\lambda`$, rather than equated to exact data. A numerical risk bound is useful only when the actual reference law is covered. It supplies neither the semantic validity of the failure observable nor an independent warrant for the source model.

Two finite countermodels separate raw recoverability, retained moments and prior-weighted decision. On X={−1,0,1}, the raw observation r(x)=x is injective, yet retaining only E[r] loses E[r²]: the laws (1/2,0,1/2) and (0,1,0) both give E[r]=0 and give E[r²]=1 and 0. The constant approximant 1/2 attains the matching uniform error 1/2. In a separate two-state model, distinct stipulated authors share the same wording and constant observation. The author indicator has defect 1/2, whereas the constant wording indicator has defect zero. With identity dynamics, adding the author query requires one extra linear coordinate and adding the wording query requires none. A separately stipulated prior (99/100,1/100) gives Bayes 0–1 risk 1/100, but without distinguishing evidence the randomized minimax risk is 1/2 and the deterministic minimax risk is 1. The latter bounds follow from minimizing max(p,1−p) over the blind guessing probability p. Thus high prior confidence, raw-state recoverability and adequacy of a retained expectation are different claims. These are synthetic finite calculations, not historical authorship evidence or an executed verification of the source. [G28–30-006](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/0142b49c83e81a01222a448775cde40b0a6152e38b809f8c0ced1fdfc90c14c2/check_math_transport.py#L38-L100)

#### A lower bound even when approximate answers are allowed

Return to the complete-graph pairwise sign dynamics of §2.4, on $`X=\{-1,+1\}^n`$, with $`n\geq2`$ and a nonnegative integer horizon $`h`$ counting elementary updates. The already proved exact horizon law requires the nonconstant characters with $`1\leq|S|\leq\min(n,h+1)`$. Write their number as

```math
m_h=\sum_{k=1}^{\min(n,h+1)}\binom nk,
\qquad b_S=(1-\chi_S)/2.
```

Each $`b_S`$ is the negative-sign event for an admitted terminal unary readout. Suppose the retained record consists of linear moments whose span together with constants has dimension $`d+1`$, with a separate arbitrary decoder for each required event probability. Thus $`d`$ counts informative coordinates independently of the known mass.

**Proposition 1D — Approximate linear-moment memory.** If every required $`\mathbb E_\lambda b_S`$ can be recovered with absolute error at most $`\epsilon`$ for every law, where $`0\leq\epsilon\leq1/2`$, then

```math
d\geq m_h(1-4\epsilon^2).
```

**Proof.** Equip functions on $`X`$ with the normalized uniform-law inner product, and let $`P`$ be orthogonal projection onto the retained space $`\mathcal V`$, including constants. The selected Walsh characters are orthonormal and orthogonal to the constant. Their projections therefore use only the $`d`$-dimensional nonconstant part of $`\mathcal V`$. Bessel's inequality gives

```math
\sum_S\|P\chi_S\|_2^2\leq d,
\qquad
\sum_S\|\chi_S-P\chi_S\|_2^2\geq m_h-d.
```

If $`d\geq m_h`$, the claimed bound is immediate. Otherwise some character has squared projection error at least $`1-d/m_h`$. Best uniform approximation error is at least best normalized $`L^2`$ approximation error. Since constants belong to $`\mathcal V`$,

```math
\delta_{\mathcal V}(b_S)=\tfrac12\delta_{\mathcal V}(\chi_S).
```

Theorem 1C applies to the corresponding arbitrary decoder and yields

```math
\epsilon\geq\frac12\sqrt{1-d/m_h}.
```

Rearranging proves the result. $`\square`$

The integer coordinate count requires the ceiling of the displayed bound. For eight slots and horizon at least seven, $`m_h=255`$. Error at most $`0.1`$ on every required event probability therefore needs at least $`245`$ linear moment coordinates, even with nonlinear decoders. At zero error the bound gives $`d\geq m_h`$; at error $`1/2`$ it permits the constant predictions. Intermediate tolerances are necessary bounds, not claimed exact optima. The approximate theorem concerns linear moment acquisition. The stronger allowance of arbitrary **continuous encoders** in the exact theorem of §2.4 does not extend to this approximate statement. [1, Proposition 4][1]

The graph-continuation application replaces the complete-graph degree count by the actually accessible Walsh family. For a finite simple undirected graph G on named slots V with sign states X={−1,+1}^V and nonnegative integer horizon h, admit both orientations of x_i←x_i x_j, at most h sequential updates, no informative intermediate observation or feedback, and individual terminal unary questions. With τ_G(S) the minimum size of a connected induced vertex set containing S, retain R_h(G)={∅≠S⊆V:2τ_G(S)−|S|−1≤h}, excluding infinite-cost masks, and put q=|R_h(G)| and χ_S(x)=∏_(i∈S)x_i. For a fixed linear observable space W containing1 with dimension d+1, suppose arbitrary decoders of its moment vector recover each E_λ[(1−χ_S)/2] to uniform absolute error ε over every λ in the full simplex and every S∈R_h(G). Then d≥ceil(q(1−4ε²)) for 0≤ε≤1/2. The inherited exact defect identity gives dist∞(χ_S,W)≤2ε. Under the probability-normalized uniform inner product, projection onto W therefore has squared norm at least1−4ε² on each selected character; Bessel bounds their sum by d because they are orthogonal to constants. This is the existing proof on the graph-selected orthonormal family, not a new general memory theorem. On the four-slot path, h=3 gives q=12 and ε=1/10 forces d≥12; saturation at h=5 gives q=15 and d≥15. The q=0 and ε=1/2 bounds are trivial. The conclusion counts independent nonconstant linear law statistics, not bits, samples or tensor degree, and is necessary rather than an optimal intermediate-error frontier. Arbitrary approximate nonlinear acquisition, restricted law classes, joint-output recovery, reacquisition and physical costs remain outside this contract. [After4384 source 138, lines 9–30](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/research-v6/early_remaining/graph_continuation/APPROXIMATE_GRAPH_APPLICATION.md#L9-L30) [After4384 source 138, lines 34–62](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/research-v6/early_remaining/graph_continuation/APPROXIMATE_GRAPH_APPLICATION.md#L34-L62)

#### Applying the defect to a future inquiry

For a fixed finite horizon, §2.2 supplies the branch-probability and terminal-numerator functions that must be evaluated on the initial law. Theorem 1C can be applied to each of those functions relative to the actually retained space. A finite declared family $`\mathcal Q`$ of normalized questions has uniform defect $`\max_{f\in\mathcal Q}\delta_{\mathcal V}(f)`$. Taking the maximum over an unrestricted linear span would be inappropriate: scaling any missing function would make its nonzero error unbounded. Likewise, a small error for branch numerators is not automatically a small error for conditional answers. [1, “A continuation-sensitive discharge condition”][1]

To make the latter distinction quantitative, suppose a branch has probability $`p\geq\beta>0`$ and an event numerator $`0\leq N\leq p`$. Assume estimates obey $`|\widehat N-N|\leq\epsilon_N`$ and $`|\widehat p-p|\leq\epsilon_p\lt{}\beta`$. Put $`q=N/p`$. Then

```math
\left|q-\mathrm{clip}_{[0,1]}
                  \left(\frac{\widehat N}{\widehat p}\right)\right|
\leq\frac{\epsilon_N+\epsilon_p}{\beta-\epsilon_p}.
```

Indeed $`\widehat p\geq\beta-\epsilon_p>0`$, and

```math
|\widehat N-q\widehat p|
\leq|\widehat N-N|+q|p-\widehat p|
\leq\epsilon_N+\epsilon_p.
```

Division by the positive lower bound and the fact that clipping cannot increase distance to $`q\in[0,1]`$ prove the assertion. The positive margin is a substantive premise. Section 3.2 separately explains why a null event does not select a unique limiting posterior. [1, “Conditional estimates must retain conditioning margins”][1]

Two exact Bernoulli-mixture controls make the continuation loss visible without a numerical approximation. Let A=(3/4)δ_(1/3)+(1/4)δ_1 and B=(1/4)δ_0+(3/4)δ_(2/3) be laws of a held propensity. Both induce the complete ordered two-trial law (1/3,1/6,1/6,1/3), but their third moments are 5/18 and 2/9. After two successes, their next-success probabilities are therefore 5/6 and 2/3. Equality of the full two-trial record has not preserved that admitted continuation. The same file distinguishes finite exchangeability from a mixture of iid Bernoulli trials: the exchangeable law (0,1/2,1/2,0) has μ=1/2 and ν=0, contradicting the necessary inequality E[P²]≥E[P]². Its separate 21-by-21 rational-grid realization checks illustrate the moment region but do not by finite enumeration prove universal sufficiency or the referenced continuation-limit argument. [G23-203](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/1e4dbf2e997c77e1797ffe19dac15ebd0f441b319d019c6b1a3dab1f533607ff/check.py#L8-L27)

The three-trial extension has exact attainable intervals, independently of the exploratory policy optimizer. For exchangeable bits with μ=E[X₁], ν=E[X₁X₂] and t=E[X₁X₂X₃], each individual pattern with zero, one, two or three ones has mass respectively 1−3μ+3ν−t, μ−2ν+t, ν−t or t. Thus, for 0≤μ≤1, feasibility is exactly max(0,2ν−μ)≤t≤min(ν,1−3μ+3ν); an empty interval means the proposed (μ,ν) is not feasible even for three exchangeable bits. The stronger model of IID Bernoulli trials conditional on one held propensity P∈[0,1] requires μ²≤ν≤μ. For 0<μ<1 its exact third-moment interval is ν²/μ≤t≤ν−(μ−ν)²/(1−μ). Cauchy–Schwarz applied to P^(1/2),P^(3/2), and separately to (1−P)^(1/2),P(1−P)^(1/2), gives the two bounds. The lower endpoint is attained by a propensity law with mass μ²/ν at ν/μ and the remainder at zero. For the upper endpoint put a=(μ−ν)/(1−μ); give a mass (1−μ)²/(1−2μ+ν) and put the remainder at one. Both laws have the required first two moments, and mixing them attains every intermediate third moment. When ν=μ² they coincide at δ_μ; when ν=μ they reduce to the Bernoulli law on {0,1} and t=μ. At μ=0 or1, the bits and propensity are deterministic and ν=t=μ, without using the divided formulas. For μ=1/2,ν=1/3, the intervals are respectively [1/6,1/3] and [2/9,5/18]. This is an ordinary moment calculation with explicit attainment, not an executed search or a claim about optimal inquiry costs from the unread optimizer. [AFTER2384-NINTH25-219](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c10c81b02c12ec5ec30570fe4a42a0904d705bb0ac5a47456705b218543ae8fe/explore_general.py#L1-L14)

A four-trial continuation game separates these model classes even when their first two moments agree. For an exchangeable four-bit law with first moment 1/2 and pair moment 1/3, write t and s for its triple and fourfold moments; each ordered word with k=0,1,2,3,4 ones has mass respectively 1−4t+s, −1/2+3t−s, 1/3−2t+s, t−s, or s. Consider the convex hull of the three valid laws at (t,s)=(1/6,0),(1/4,1/4),(1/3,1/3). After the positive event that the first two bits are one, a policy may pay c=1/10 to see the third bit before predicting the fourth under zero-one loss. In the order skip-zero, skip-one, query-constant-zero, query-follow, query-opposite, query-constant-one, the six pure losses are (3t,1−3t,c+3t,c+6(t−s),c+1−6t+6s,c+1−3t). The best deterministic worst-case loss is 1/2. Privately mixing skip-one with weight 4/5 and query-opposite with weight 1/5 has worst-case loss 21/50; mixing the first two adversarial vertices with weights 17/25 and 8/25 bounds every pure policy’s expected loss from below by that same value, proving the saddle. Revealing the selected private plan before the adversary chooses instead raises this mixture's worst-case average to 31/50, so the timing contract matters. [AFTER1634-N9-222](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5ff72b2da314ecec3525e6c151daac8cbf9ad3693446ed75a0b14f637501b123/independent_controls.py#L46-L85) For iid mixtures with E[P]=1/2 and E[P²]=1/3, Cauchy–Schwarz gives E[P³]≥2/9, so skip-one has conditional risk at most 1/3. The mixture (1/4)δ₀+(3/4)δ_(2/3) attains the lower bound: after two ones the propensity is exactly 2/3 and the optional extra trial cannot reduce the remaining Bernoulli risk below 1/3. These are explicit finite-game and moment arguments, not an executed control suite or a proof of every wider saturation claim in the source. [AFTER1634-S7-171](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/59fdef80c17b4867772502d0d37fd4a17e5a0be52740386e90f30dad62e97810/check_exact.py#L21-L60) [AFTER1634-S7-171](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/59fdef80c17b4867772502d0d37fd4a17e5a0be52740386e90f30dad62e97810/check_exact.py#L147-L184)

The independent continuation review extends that fixed-price saddle to all nonnegative query prices. In the same six-plan menu its exchangeable minimax value is 2/5+c/5 for 0≤c≤1/2 and 1/2 for c≥1/2. The mixture retaining skip-one with weight 4/5 and query-opposite with weight 1/5 attains the first branch; adversarial weights ((3+4c)/5,(2−4c)/5,0) certify its lower bound. For 0<c<1/2, every other plan has strictly positive dual gap and both active adversarial vertices have positive weight, so equalizing their losses uniquely fixes the mixture weight 1/5. This is uniqueness of the distribution on the six complete plans, not of its random-number implementation or unreachable actions in an expanded menu. At the price endpoints the strict-gap argument does not apply. The iid-mixture comparison instead uniquely skips and reports one for c>0, since its least-favourable conditional propensity is 2/3 and a distinct additional reading cannot improve that target’s Bayes risk. Private realization must remain hidden from Nature. At c=1/10, the review also reports a strictly positive perturbed comparison with minimum complete-word mass 1/300, minimax value 207/500 and best deterministic loss 19/40; that is a smaller specified comparison family, not the class of all positive exchangeable laws. These are source-reported analytical and finite-control findings, not a fresh replay. [After4384 source 10, lines 31–43](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/4f7cc32b801d2fd3ad5eca353d6f7bb4a5a403295386c7fa1bab4bbef54ac989/REVIEW.md#L31-L43)

The same review separates this conditioned example from an objective-specific unconditioned saturation theorem. Fix an admissible first and second propensity moment with 0<μ<1 and μ²≤ν≤μ, positive false-positive and false-negative costs, a reserved target coordinate, and at least one available distinct observation. Let R₀ be the optimal no-observation classification risk and R₁ the optimal one-observation risk determined by the fixed pair marginal. Its piecewise least-favourable iid-mixture construction has oracle risk R₁ under the same asymmetric classification loss. That single propensity law is fixed by the parameters, independently of the policy, private coin, history and finite horizon. Given the propensity, the target is independent of every legal adaptive non-target reading and independent private randomization, so no such policy can beat R₁; one legal observation attains R₁ throughout the corresponding exchangeable class. With first-query price c≥0 and nonnegative later costs, a private root choice between skipping and querying cannot improve on min(R₀,c+R₁), attained by a pure root choice. Mean endpoints are deterministic cases rather than substitutions into divided formulas. This result requires the declared classification objective and information contract: pre-root side information, subsidized later readings, model-dependent hidden costs or arbitrary already-conditioned histories are not covered. The review’s finite depth-eight checks corroborate but do not prove the universal oracle argument. Preservation of this minimax value also does not preserve the complete next-horizon law, as the distinct fifth-moment example shows, and neither formal class has thereby been established as an epistemically admissible real process or a PSR defeater. [After4384 source 10, lines 45–57](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/4f7cc32b801d2fd3ad5eca353d6f7bb4a5a403295386c7fa1bab4bbef54ac989/REVIEW.md#L45-L57) [After4384 source 10, lines 63–71](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/4f7cc32b801d2fd3ad5eca353d6f7bb4a5a403295386c7fa1bab4bbef54ac989/REVIEW.md#L63-L71)

Even the complete four-trial law is a horizon-specific record. On propensities k/5, k=0,…,5, give two mixing laws the positive weights w_k^±=[5±(−1)^k]binom(5,k)/192+(1/12)·1_{k∈{0,5}}. Both are normalized and have moments of degrees zero through four equal to (1,1/2,1/3,1/4,61/300), hence identical probabilities for every ordered four-bit word. Their fifth moments are respectively 437/2500 and 219/1250. After four ones, an event of common positive probability 61/300, their next-one posteriors are therefore 1311/1525 and 1314/1525. The lower-moment equality follows from the fifth finite difference annihilating polynomials of degree below five; the nonzero fifth difference supplies the separation. This is a finite, fully positive iid-mixture example, not a boundary-zero artefact or a claim that four-trial sufficiency covers arbitrary continuation. The source's horizon control was read, not run. [AFTER1634-S7-171](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/59fdef80c17b4867772502d0d37fd4a17e5a0be52740386e90f30dad62e97810/check_exact.py#L264-L277)

The resulting options are precise. Retain enough observables for exact recovery; retain a smaller record with a proved task-specific error; acquire missing information through an admitted operation; or reduce the promised future question family. Section 9.2 gives the existing rank argument for the extra continuous coordinates needed for selected expected values on a fixed positive fibre. For a future contract, the required rows must first include its admitted continuation functions, as in §2.2. Neither that coordinate count nor the defect is a price for acquiring the information. A retrievable archive contributes only the information that the declared operations can actually recover, and a risk bound does not replace the independent premises for permission, source authenticity or epistemic warrant.

### 2.6 What a reduction must preserve for the next inquiry

A record can correctly show how an earlier obligation was handled while omitting information needed for an admitted future question. Conversely, a sufficient predictive statistic can omit a source or version condition required for the legitimate use of its answer. The historical record, the future predictive contract and the conditions for an actually usable proof are distinct. Sections 9.4–9.5 already give the robust-certificate and accessible-evidence arguments; the continuation result supplies the additional question of which future quantities survive a reduction. [1, “What changes in witnessed discharge”][1]

Fix the finite model, its declared action–observation instruments and a finite horizon. Let $`W_h`$ be the span of the actual required branch-probability and terminal-numerator functions, as in §2.2, and let $`\mathcal V`$ be the linear span of the constants and the currently retained moment functions. Exact recovery after the reduction is equivalent to

```math
W_h\subseteq\mathcal V.
```

This is the existing predictive criterion applied to the retained space. If containment fails, at least one actual generating question lies outside $`\mathcal V`$; otherwise their span would be contained in it. Theorem 1C supplies two laws with the same retained record and different answers to that question, together with the exact best uniform error. A smaller declared question family or a quantified error tolerance can be sufficient for a different contract. The contract cannot promise the unchanged family at exact accuracy merely by recording that the old representation was transferred, superseded or discharged.

The missing information need not be the entire discarded record. Retaining the existing moments, the exact minimum number of additional **continuous real statistics of the law**, over the full simplex, is

```math
a_{\min}=\dim(\mathcal V+W_h)-\dim\mathcal V.
```

For sufficiency, extend a basis of $`\mathcal V`$ to a basis of $`\mathcal V+W_h`$ using functions in $`W_h`$ and retain their expectations. For necessity, let $`\Phi`$ and $`H`$ have bases of $`\mathcal V`$ and $`W_h`$ as rows. The rank calculation already used in §9.2 gives

```math
\mathrm{rank}(H|_{\ker\Phi})
 =\mathrm{rank}\,\begin{bmatrix}\Phi\\H\end{bmatrix}
        -\mathrm{rank}\,\Phi
 =a_{\min}.
```

Because $`\Phi`$ includes the constant row, these kernel directions preserve mass. At a strictly positive law, a small open neighbourhood in a subspace on which this restricted map is injective stays within one retained-moment fibre. The continuous-coordinate obstruction proved in §9.2 therefore requires at least $`a_{\min}`$ added coordinates for any scheme that works on the full simplex. The basis construction works on boundary laws as well. This applies the existing rank mechanism to the continuation rows; it introduces no additional topological assumption or new proof of invariance of domain. If the rank is zero, no supplement is needed. [1, Proposition 9][1]

The count presumes access to the stated statistics of a law. It is neither the number of measurements needed to estimate them nor the price of a permitted query. An admitted retrieval operation can make an archived component part of the accessible information, while a hash or historical pointer with no usable retrieval path supplies no such access. [Source Context and Reacquisition, §§6.5 and 7.3](../epistemology/README.md) gives an explicit example in which equally authentic retained witnesses leave different future acquisition costs. An operational reduction must consequently be interpreted at its actual model and contract version, available statistic, future menu, horizon and error scope; algebraic contraction alone does not establish these application premises.

There is a further distinction between meeting a reference-model requirement and being able to establish that fact from the retained record. Let $`\mathcal M`$ be a finite family of continuation protocols whose feasibility and permission premises have been separately supplied, and let $`b_c\in[0,1]^X`$ be each protocol's reference-model failure observable. For a risk threshold $`\epsilon`$, define

```math
\mathcal L_\epsilon(\lambda)
 =\{c\in\mathcal M:\mathbb E_\lambda b_c\leq\epsilon\},
\qquad
\widehat{\mathcal L}_\epsilon(y)
 =\{c\in\mathcal M:
       \sup_{\mu\in\mathcal P(y)}\mathbb E_\mu b_c\leq\epsilon\}.
```

If the actual reference law $`\lambda`$ belongs to the declared uncertainty set $`\mathcal P(y)`$, then $`\widehat{\mathcal L}_\epsilon(y)\subseteq\mathcal L_\epsilon(\lambda)`$, since the supremum includes that law. This is the risk-specific application of the robust-completion intersection in §9.4, rather than a replacement definition of physical or logical possibility. The premise that the uncertainty set contains the actual law remains independent evidence, and the risk inequality does not supply permission.

The inclusion can be strict. On the complete-graph sign system, let $`\lambda_+`$ and $`\lambda_-`$ be uniform on the two opposite full-parity classes. Their proper-subset moments agree. The accumulating pairwise continuation from §2.4 has terminal failure observable $`b=(1-\chi_{\{1,\ldots,n\}})/2`$, with expectations zero and one respectively. If the actual law is $`\lambda_+`$ but the retained record consists only of proper-subset moments, both laws remain compatible. For $`0\leq\epsilon\lt{}1`$, this continuation meets the actual reference-model risk bound but cannot be certified from that record. Its actual modelled capability has not disappeared; the available information does not establish it. The same pair gives the hidden-reference-game argument in [Collective Inquiry, §5.2](collective-inquiry-and-strategic-games.md#52-a-hidden-interaction-changes-the-equilibrium). [1, “Objective possibilities versus certifiable possibilities”][1]

A historical witness can therefore remain traceable while the operative summary loses a future distinction. In the other direction, a summary that preserves all declared probabilities may omit a provenance or source-version distinction required for a complete admissible output, as §9.4's same-action/different-certificate example shows. A transfer of custody is not itself a proof that a still-relevant issue has been resolved. These comparisons concern the declared representation and evidence contracts, not whether a subject actually believes or knows the decoded proposition.

These constraints admit constructive alternatives. A full joint-law record always suffices, and a predictive-state record based on the required continuation span preserves the exact contract without retaining every historical detail. A justified restricted law family, shorter horizon or narrower menu can reduce the cost. The source also retains Rudary and Singh’s nonlinear predictive-state examples of exponential compression for deterministic binary predictions; that contract does not encode all arbitrary joint laws on the full simplex assumed here. It identifies Baisero and Amato’s reward-predictive representations as close prior art for adding consequence observables to a prediction model. These positive comparisons prevent a general claim that nonlinearity never helps or that adding consequence functions is itself a new general principle. [1, Appendix C, P8–P9][1]

The positive repair is correspondingly targeted. Form the pulled-back function for the newly required continuation. Its finite approximation or compatible-fibre program can establish the declared error or risk bound. If the uniform defect exceeds the permitted prediction tolerance, the dual supplies an indistinguishable pair on which no common answer meets that tolerance. Added information must distinguish this pair to meet the same uniform contract. Where the declared service supplies the needed access, a repair can retain a missing observable, use a justified informative query, or restore an accessible archive; alternatively, it can revise the affected future menu. A separating query for one pair is not by itself a proof of adequacy for every compatible law; the resulting record must still meet the actual contract. [1, “An implementable certify–refine rule”][1]

Under fixed finite instruments, adding a missing observable strictly increases the retained span, and taking its continuation closure terminates after finitely many strict increases by §2.2. This is termination of a finite algebraic construction, not a guarantee that the required observations can be acquired or that real-world inquiry and restoration terminate. Expanding a menu can increase the required rank within an analysis that already parameterizes that menu; changing the analysis itself is a separate revision. Restricting the menu can lower the information burden while losing useful opportunities, whose value is not their number or their rank. Full-law coverage, exactness, the future menu, reacquisition and memory capacity are consequently explicit premises in any preservation promise. Optimizing retained information, later queries, permitted continuations and tolerated error under a justified model remains a further problem. [1, Corollary 5 and “The next substantive frontier”][1]

<a id="receipt44-interface-states"></a>

### 2.7 Exact interface states in a finite deterministic system

The continuation criterion in §2.6 concerns which functions of a law remain recoverable. A related question can be answered directly for a finite deterministic system: which individual states can be merged while preserving every permitted future interface observation? The answer has a dynamic requirement in addition to the static decoder criterion of §9.1. It is the familiar Moore-machine and Myhill–Nerode construction at a declared controlled interface, not a characterization of intrinsic meaning. [R44-BA01]

Let $`X`$ be a nonempty finite state set, $`A`$ a finite action alphabet, $`\delta_a:X\to X`$ the complete transition for each action, and $`\ell:X\to O`$ the registered current label. For a finite word $`w`$, write $`\delta_w`$ for its successive transitions, including $`\delta_\varnothing=\mathrm{id}`$. Define

```math
x\sim_I x'
\quad\Longleftrightarrow\quad
\ell(\delta_w x)=\ell(\delta_w x')
\quad\text{for every }w\in A^*.
```

Every prefix of an action word is itself a word, so this equality preserves the complete label trace, not merely a selected terminal observation. It is an equivalence relation. It also preserves current labels and is stable under each transition: if $`x\sim_I x'`$, testing every continuation after action $`a`$ gives $`\delta_a x\sim_I\delta_a x'`$. Consequently the quotient $`Q_I=X/{\sim_I}`$ has well-defined labels and transitions, obtained from representatives. Its quotient map realizes the entire registered deterministic interface.

Now let $`r:X\to Y`$ be another deterministic representation with represented transitions and labels satisfying

```math
r\delta_a=\widehat\delta_a r,
\qquad \ell=\widehat\ell r.
```

Induction on a word shows that equal $`r`$-values have equal future labels, so $`\ker r\subseteq\sim_I`$. There is therefore a well-defined surjection $`h:r(X)\to Q_I`$, given by $`h(r(x))=[x]`$, which preserves the labels and transitions. Hence $`|r(X)|\geq|Q_I|`$. If equality holds, $`h`$ is a bijection and an isomorphism of the attained represented systems. Unused or invented states in the ambient carrier $`Y`$ play no part in this minimality statement. [R44-BA02] [R44-BA03]

The reverse implication needs care. A partition finer than $`\sim_I`$ need not itself admit deterministic represented transitions. For example, give three states $`a,b,c`$ the same constant label and one action with $`a\mapsto a`$, $`b\mapsto c`$, $`c\mapsto c`$. All states have the same label trace. The partition $`\{a,b\},\{c\}`$ refines that universal trace class, but its first block has successors in two different blocks. It cannot define one next block for that action. Transition congruence is a separate hypothesis, even when set-level output recovery holds.

This distinction explains a preserved failure in the original record. The first checker tested the false biconditional between refinement and deterministic realization and reported **6,048 failures**. The written one-way implication was not thereby refuted, but the failed checker supplied no verification of it. The repair changed the tested direction and retained the rejected output. It also restricted the minimality statement to attained states and separated operational state from semantic truth, proper function and mentality. [R44-BA02] [R44-BA04]

The equivalence can be found by finite refinement. Start with equal current labels, and repeatedly split a block when some action sends its states into different current blocks. At stage $`k`$, the blocks agree on all words of length at most $`k`$, by induction. A strict refinement increases the number of blocks; a fixed partition is a transition congruence and hence preserves every word. With $`n=|X|`$, at most $`n-1`$ strict increases are possible. Thus words of length at most $`n-1`$ suffice as a safe distinguishing bound for this complete finite system; no sharpness claim is needed. This termination argument does not infer a complete transition table from finitely many experimental samples.

That block-count argument does not apply to every decreasing relation used in a finite-machine check. In a separate two-state control, let X={0,1} and inputs a∈{0,1}; state0 emits0 and moves to a, while state1 emits1 and moves to0. Starting from R₀=X×X, retain (x,y) only when, for every independently chosen input pair a,b, the two emissions agree and the corresponding successor pair belongs to the previous relation. Direct substitution gives R₁={(0,0),(1,1)}, R₂={(1,1)} and R₃=∅: the first step removes unequal-output pairs, the next removes (0,0) because its two inputs can reach (0,1), and the last removes (1,1) because its successor is (0,0). These are three strict deletions on two states, but after the second step the relation is not reflexive on X and is not a partition equivalence. The independent-input quantifier and loss of diagonal pairs distinguish this operator from same-word trace refinement above; this hand calculation is neither a counterexample to the partition theorem nor an executed control result. [AFTER2884-SECOND25-44](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ed497e28a1f99604ef1f9033877472707c0084b702fc27af9f1f1d45803844af/independent_controls.py#L11-L26)

For the full finite Boolean product there is a more explicit characterization when every single-coordinate reset is allowed. Start with coordinates essential to the current output and close backwards under essential dependencies of each coupled update. Agreement on this least closure is exactly equality of all continuation outputs. Sufficiency follows because output and each update depend only on their essential coordinates. For necessity, one common reset word fixes every other coordinate to an essentiality witness; the two Boolean values match that witness in one order or the other. Induction backwards through a dependency chain then constructs a distinguishing continuation. Zero-filling omitted coordinates defines a valid projected summary, and every deterministic output-decoding, same-label-updating summary factors onto this projection, with an arbitrary default on unattained summary values. The theorem is uniform in the finite dimension; it assumes the complete product and all exact resets and does not assert an effective dependency algorithm, extend to restricted state support or license removing those actions. [NEXT-R18-232](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/480520d76d4bef1f080bd4ef925e13840ab81efa4a6ead7cae533eb67166ec11/ResetContinuation.lean#L12-L61) [NEXT-R18-232](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/480520d76d4bef1f080bd4ef925e13840ab81efa4a6ead7cae533eb67166ec11/ResetContinuation.lean#L149-L251) [NEXT-R18-232](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/480520d76d4bef1f080bd4ef925e13840ab81efa4a6ead7cae533eb67166ec11/ResetContinuation.lean#L270-L399)

<a id="after3134-tenth25-reset-length-bound"></a>

The Boolean dependency proof also gives an explicit polynomial distinguishing-word bound. Let I₀ be the essential coordinates of the output and let d be a coordinate's backward-closure depth. Strengthen the induction to any pair that differs at that coordinate, allowing other coordinates to differ as well. At depth zero, at most n−1 common resets place the pair in an output-essentiality witness while preserving the distinguished bit. At the next depth, the same reset construction followed by one coupled action transfers its difference to a coordinate at the preceding depth; the strengthened induction supplies the suffix even if other successor coordinates differ. The resulting length is at most (d+1)(n−1)+d. When I₀ is nonempty, each nonstable closure round adds a coordinate, so d≤n−|I₀| and the bound is at most n²−1 for n≥1. If I₀ is empty, the output is constant and no pair needs distinguishing; the zero-dimensional case likewise has no such pair. Every assignment to the final retained set occurs in the full product, giving 2^|I*| continuation classes and a |I*|-bit lower bound for fixed-width deterministic control-state encodings. This uses the full Boolean product, total actions and both-value independent resets; it is neither an optimal length theorem nor an active-memory bound with a free archive. The cited review is a historical proof analysis, not a fresh control run. [AFTER3134-TENTH25-236](https://github.com/theislampill/orthemology/blob/345f62310fd4895c26a20acb47ffb6b978667258/research/t20-v6-20261012/sources/03f4349692c72952bd2fe5d84dba33c4193826e42859870061b07c3f87f4db6c/REVIEW.md?plain=1#L12-L26)

With multivalued coordinates, exact resets lead to coordinate partitions rather than simply a set of retained Boolean coordinates. On a full finite product, let x∼y mean equality of current and all future outputs, with every single-coordinate reset admitted. Define a≈ₖb when replacing coordinate k by a or b in every common assignment of the other coordinates gives ∼-equivalent states. If x∼y, resetting every other coordinate to any chosen context shows xₖ≈ₖyₖ. Conversely, if all coordinate pairs satisfy these relations, replace the coordinates one at a time; each replacement preserves ∼, so transitivity gives x∼y. This proves the product factorization under the stated reset contract, independently of the source's finite enumerations. Its ternary fixture makes the difference from selecting whole coordinates concrete: with outputs (0,0,1) and resets alone, states 0 and 1 merge while 2 remains separate. Adding the coupled map (0,2,2) separates 0 from 1 on the next output, so the quotient grows from two states to three. Without resets, parity on two bits can merge 00 with 11 although changing either coordinate alone changes the current output; the product argument then fails. The checker specifies all single coupled maps and Boolean output tables on three and four states, plus a selected affine family on six states. Those finite checks were not run and do not establish the universal result by enumeration, characterize partial-support systems, or identify a cognitive implementation. [AFTER1384-S11-213](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/research-v6/root_math/multivalued_reset/check_finite.py#L10-L28) [AFTER1384-S11-213](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/research-v6/root_math/multivalued_reset/check_finite.py#L30-L52)

The multivalued reset review supplies a finite-cover boundary and a sharper proof-level distinction. With finitely many coordinates, dependent nonempty finite alphabets and the full Cartesian state space, the factorization identifies the observational quotient with the product of coordinate quotient sets. Every tuple of classes has a representative; complete resets make every state reachable from any fixed initial state. Consequently the minimum attained state count of a faithful deterministic commuting summary is the product of those coordinate class counts. This is a state cardinality result, not bit cost or computational complexity. Finite coordinate coverage is essential: on infinitely many Boolean coordinates, the observation that infinitely many bits are one is unchanged by every finite reset word, but each single-coordinate universal-context equivalence is universal. Coordinatewise agreement therefore fails to capture that observation. Coupled additional actions are allowed under the finite theorem and need not factor into independent component updates. The review reports kernel checking only for coordinate equivalence, abstract reset-congruent factorization and the instantiated finite-future-word relation, with an explicit finite cover and the empty word included. Quotient construction, the product bijection, minimality, the infinite example and discovery of the coordinate relations are not all kernel-certified by that replay; the first four are separate ordinary arguments and no discovery algorithm is supplied. Its corrected historical replay does not erase the earlier failed linter log, and the 6,616-case finite receipt is bounded corroboration rather than the universal proof. [After4384 source 11, lines 5–15](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/research-v6/type_collective/multivalued_reset_review/REVIEW.md#L5-L15)


Interface strengthening is also conditional on a common underlying system. If actions are added while the old transitions remain fixed, or labels are refined by a map recovering the old labels, the new equivalence refines the old one. Every new-equivalent pair passes the old tests, giving a surjection from the new quotient to the old quotient. If state identity, action meanings, transition laws or versions change, this comparison is not supplied by action inclusion alone.

The distinct historical review used propagation of distinguishable state pairs instead of the primary refinement procedure. It reports **46,656** three-state/two-action/four-label systems, **40,000** larger sampled systems, twenty candidate partitions per larger system, no recorded semantic failures and a maximum observed distinguishing-word length of six. These are separate historical checks. The exact theorem remains finite, deterministic and complete for its stated interface. Stochastic processes, partial observation, learned approximations, noise and uncertain or changing source contracts require additional machinery. [R44-BA03]

The source note relates this construction to empirical state-representation and kernel-alignment studies, while preserving their different objects. A kernel geometry may agree without preserving all controlled traces; quotient-isomorphic systems may use different geometries. Neither the hippocampal comparison nor representation alignment establishes that a measured system realizes this exact minimal quotient. Their role here is motivation for a possible comparison, not reproduction, semantic authentication or a unique mechanism result. The stochastic causal-state literature supplies related ancestry at another contract, not an imported stochastic theorem for the present deterministic construction. [R44-BA01]

The OSM crosswalk makes the empirical motivation more specific. For the reported two-alternative cue-delay-choice study, it records sequence-sensitive latent distinctions despite identical immediate observations, related terminal representations reached by different learning trajectories, and high task performance without the study's measured global representation geometry. Architecture, objective and changed cue/track conditions can therefore matter when comparing routes and mechanisms, not merely final performance. These are the crosswalk's bounded account of the hippocampal study, not new primary-paper reading or reproduction, and a CSCG fit does not identify the brain's implementation. A proposed mathematical unification still needs an exact reduction, typed shared model, interpreted invariant, guarded transfer or matched countermodel. Similar geometry or the word “orthogonalized” supplies neither that bridge nor evidence for human noetic structure, normative proper function or metaphysical conclusions. [AFTER3384-SECOND25-043](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/programs/AR8R-OSM-LEARNING-TRAJECTORY-CONVERGENCE-CROSSWALK-V12.md#L15-L44) [AFTER3384-SECOND25-043](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/programs/AR8R-OSM-LEARNING-TRAJECTORY-CONVERGENCE-CROSSWALK-V12.md#L60-L93)

The dynamic-orthing draft separates four changes that a common endpoint comparison would conceal: episode inference changes the posterior at fixed analysis and model parameters; representation learning changes those parameters; governed repertoire revision changes the admitted distinctions or profiles; and an analysis-version change blocks silent transport of old claims. A world transition is not the learner parameter update. Its ProfileOf_A relation between latent states and orthemic profiles is explicitly many-to-many, rather than a function or bijection. For a fixed declared loss and representation family it proposes the scalar merger contrast Δ_A^merge(z_i,z_j)=inf_{χ∈Rep_A(z_i=z_j)}L_A^*(χ)−inf_{χ∈Rep_A}L_A^*(χ), admitting a split exactly when that contrast exceeds ε_A. This is a proposed analysis-relative admission rule, not evidence that a latent split or orthogonal geometry is already a warranted ortheme; the interpretation, loss, repertoire and threshold remain supplied. Comparisons between CSCG and RNN endpoints use the declared representation-geometry map, not equality of parameters from different model spaces. The draft is an application extension with its historical review gate, not a new core primitive, empirical validation or biological mechanism identification. Its computational analogy supplies no transfer to human noetics, proper function or theology. [After4384 source 186, lines 18–41](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/applications/latent-state-orthing/DYNAMIC-ORTHING-AND-LATENT-STATE-LEARNING.md#L18-L41) [After4384 source 186, lines 76–123](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/applications/latent-state-orthing/DYNAMIC-ORTHING-AND-LATENT-STATE-LEARNING.md#L76-L123) [After4384 source 186, lines 138–162](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/applications/latent-state-orthing/DYNAMIC-ORTHING-AND-LATENT-STATE-LEARNING.md#L138-L162)

The later source-verification note narrows that comparison further. It attributes the modelled world state's Markov property to a fixed-speed idealization, not to every biological resolution. Its account of the tested sensory encodings says that changing visual-cue/reward serialization preserved the final learned transition graph while changing decorrelation order; “same endpoint” here does not mean identical final probabilities or neural states. Pearson population-vector correlations and separately reported angles do not, without the missing exact formula, establish that the angle is a monotone transform of Pearson correlation. Nor does an independent centred-correlation countermodel establish substantial raw overlap in the actual data. The note retires the proposed thirteen-value, approximately3.7-bit capacity bound: the reported evidence also includes continuous timing and longitudinal matrices. It reports no transition matrix estimated directly from neural recordings, and no direct neural stimulation or lesion, in the inspected access copy; those bounded absence claims do not erase the task/environment manipulations or make the observations causally uninformative. These are the note's source-specific verification findings, not a new primary-paper reading, experiment reproduction or biological mechanism identification. [AFTER3634-THIRD25-54](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/docs/project-closure/restoration-v11/post-merge-proposals/pmr007-deep-a-ap/PROPOSED_ORIGIN_AND_ANCESTRY_UPDATES/Restoration-Programme_FABLE_R1_OSM_SOURCE_VERIFICATION_V2.md#L44-L210)

A complete-history realizer supplies an upper construction rather than a minimal quotient. For a deterministic causal interface with a fixed finite horizon, take the state to be the admitted intervention–output transcript, emit the original kernel’s output at that transcript and next input, and append the new pair. Induction over the horizon shows equality of complete traces under the same history-dependent policy. The binary two-step source makes the intervention coordinate necessary: both first outputs are zero, but the second output at input zero is zero after first input zero and one after first input one. Retaining only the prior output would merge these two reachable histories and require different answers from one retained state and next input. Conversely, the five possible active complete histories are not a minimum: constant output has a one-state realization under the stated external-clock convention. If a rival class independently contains such a guard-satisfying realizer for each admitted kernel, these profiles cannot identify a target on which the rivals differ; constructing the history state does not establish that class-membership premise. The source specifies a finite enumeration, but it was not run, and its literal-True infinite-horizon mutation supplies a declared boundary rather than an executed refutation. No architecture identity, resource lower bound or infinite-horizon equivalence follows. [AFTER2634-FIRST25-000](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/checks/check_r11_history_state_twin.py#L17-L82) [AFTER2634-FIRST25-000](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/checks/check_r11_history_state_twin.py#L157-L185) [AFTER2634-FIRST25-000](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/checks/check_r11_history_state_twin.py#L190-L257)

For this fixed finite deterministic causal contract, the complete open-loop trajectory profile and the profile over all common adaptive policies induce the same equivalence. Every fixed input word is itself an adaptive policy that ignores observations. Conversely, if two systems agree on the complete trajectory for every fixed word, run one common history policy on both: before any alleged first discrepancy their histories agree, so the policy chooses the same next input; causality and agreement for that fixed input prefix force the next outputs to agree as well. Induction rules out a discrepancy through the declared horizon. This does not say that one selected baseline policy, terminal outputs alone, or an incomplete word catalogue suffices. Nor does equal partition power mean equal query cost: the static-table example below can still benefit from adaptive selection. The history-state report's finite binary census is corroborative reported evidence, not a new execution or an infinite-horizon argument. Membership of the constructed realizer in a target-different architecture class and any resource lower bound remain separate premises. [AFTER3384-EIGHTH25-185, lines 7–41](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/rounds/SPA-R11_HISTORY_STATE_TWIN.md#L7-L41) [AFTER3384-EIGHTH25-185, lines 43–71](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/rounds/SPA-R11_HISTORY_STATE_TWIN.md#L43-L71)

**Fixed-depth prediction and the clock contract.** The complete-system theorem above should not be confused with counting state identifiers at one prescribed depth. In the binary deterministic horizon-two interface, let $`H_1`$ be the histories actually reachable after the first intervention. For $`h\in H_1`$, define its residual signature by the two possible next outputs,

```math
\sigma(h)=(o(h,0),o(h,1)).
```

At this depth, the minimum number of attained deterministic state identifiers is $`|\sigma(H_1)|`$. Indeed, an encoder $`e:H_1\to S`$ and a common decoder $`D:S\times\{0,1\}\to\{0,1\}`$ satisfying $`D(e(h),u)=o(h,u)`$ cannot give the same identifier to different signatures: the separating continuation would demand two outputs from the same state/input pair. Conversely, one identifier for each attained signature, decoded by its selected coordinate, realizes both continuation outputs. This upper bound concerns the remaining single step; it does not supply the transition congruence or whole-machine minimality proved above. [specialist-a-predictive]

Thus complete-history storage can retain distinctions irrelevant to the remaining prediction. Relabelling or splitting stored states does not change the number of distinct attained signatures. Changing entries at histories unreachable under the same fixed first-step law and intervention protocol does not change it either. This is not invariance under a change in which histories or interventions are admitted.

Deletion can erase a real distinction. For example, take first output $`y_1=a_1`$ and second output $`y_2=a_1u`$, with binary inputs. The two reachable first-step histories have signatures $`(0,0)`$ and $`(0,1)`$. Keeping only continuation $`u=0`$ merges them, although $`u=1`$ distinguishes them. Safety of such deletion is relative to the structural hypothesis class and the retained continuation family, not merely the number of tested inputs.

The depth qualification is load-bearing. Consider instead the interface that outputs $`0`$ at the first step and $`1`$ at the second, regardless of inputs. Every history in $`H_1`$ has signature $`(1,1)`$, so one identifier suffices **at that depth**. Reusing the same sole identifier before and after the first step with one stationary decoder fails: repeating input $`0`$ would require both $`D(s,0)=0`$ and $`D(s,0)=1`$. An external clock permits $`D_0(s,u)=0`$ and $`D_1(s,u)=1`$, but its storage and the termination convention are then part of the machine contract. The local count is not a free whole-machine resource saving.

These two examples make the source's deletion and clock qualifications explicit; they are not additional historical experiments. The source reports checks over **1,024** binary horizon-two tables and seven mutant rejections. Those remain reported execution history, not fresh replay or a premise of the proof. This is the finite deterministic predictive-quotient/Myhill–Nerode analogue, not a novelty or stochastic/measurable extension claim. Any resource comparison still requires a fixed machine, clock, decoder, units and complete rival realization class; the quotient does not identify an architecture or establish a metaphysical conclusion. [specialist-a-predictive]

A fixed predictive profile can have realizers with different resource costs. In a nonempty finite registered class with common units and a fixed compiler, decoder and metering rule, the scalar feasibility summary is the least cost within each profile fibre, not the cost of an arbitrary representative. For vector budgets, retain the attained Pareto frontier instead: any discarded dominated cost has a no-more-expensive retained witness, so this frontier gives exactly the same answers to every coordinatewise upper-budget query. The source's costs (1,10) and (10,1) show why the coordinatewise infimum is insufficient: that infimum is (1,1), yet no registered realizer fits budget (1,1). This is not a failure of the predictive quotient; the quotient and the feasible-cost set preserve different observations. Nor does an incomplete registry establish a class-wide lower bound: a recorded cost 10 fails budget 5 while an omitted same-profile realizer of cost 3 meets it. These are elementary finite constructions, not a scalar ranking without an independently chosen aggregator, an unrestricted implementation lower bound or evidence for a metaphysical architecture. The checker specifies finite scalar/permutation and vector-budget controls, but was not run here. Its architecture-specific-units mutation is marked killed by a literal True, so that row contributes a declared guard rather than an independently discriminating test. [AFTER1384-S12-226](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/checks/check_r3_resource_quotient.py#L14-L44) [AFTER1384-S12-226](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/checks/check_r3_resource_quotient.py#L113-L149) [AFTER1384-S12-226](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/checks/check_r3_resource_quotient.py#L154-L188)

<a id="receipt44-joint-dynamics"></a>

### 2.8 Joint interfaces, dynamic closure and nonproduct support

Suppose several interfaces use the same states and actions but have different label maps $`\ell_i`$. Let $`Q_i`$ be their individual exact quotients and let $`Q_J`$ use the tuple of all labels. Agreement on every joint trace is equivalent to agreement on every component trace, so

```math
\sim_J=\bigcap_i\sim_i.
```

The map $`[x]_J\mapsto([x]_i)_i`$ embeds $`Q_J`$ into $`\prod_iQ_i`$. It is well-defined and injective by this equality of kernels, and every coordinate projection is onto because each $`Q_i`$ consists of attained classes. Its image $`S`$ is therefore a subdirect product: a subset of the coordinate product that still projects onto every coordinate. It is closed under every componentwise action, since an image tuple represented by $`x`$ is sent to the tuple represented by $`\delta_a x`$. These are standard common-refinement and product-automaton facts. [R44-BB02]

The image is the full product exactly when every tuple of coordinate classes has a common representative in $`X`$, equivalently when every such intersection of class preimages is nonempty. At a fixed finite registry one can record the raw deficit

```math
D_{\rm raw}=\prod_i|Q_i|-|S|.
```

A positive deficit excludes the unmodified full-product model at that registry. It is not by itself a measure of explanatory integration. Two identical nonconstant interfaces yield a diagonal image with positive deficit, although the second coordinate merely repeats the first. Splitting or duplicating an interface changes the denominator and the deficit without independently improving an explanation. The original primary check found **4,374** duplicate-interface cases with this behavior. [R44-BB03]

Pairwise tests also miss some joint restrictions. The even-parity set $`\{000,011,101,110\}`$ projects onto the full binary product in every pair of coordinates but occupies only four of the eight triples. Identity transitions make it a closed dynamic example as well. This is a support illustration of the higher-order distinction already exhibited probabilistically in §3.1; it is not evidence of causal direction or one bearer. A proper attained image may instead reflect definitions, omitted states, restricted access, a hidden coordinate or the task's sampling rule.

Consequently a substantive comparison needs independently typed interfaces, a fixed registry, complete admitted state support and action scope, and a warranted full-product null. Even then dynamic closure says that the registered transitions preserve the joint constraint. It does not say why that constraint holds, which coordinate grounds another, or whether a personal, impersonal or distributed mechanism realizes it. The coupled-profile arguments in Objective Normativity retain the separate cost, derivation and interpretation burdens. [R44-BB03] [R44-BB05]

The historical review reports **46,656** exhaustive systems, partitioned into **20,412** full-product and **26,244** proper subdirect images, and **4,000** larger sampled systems with three interfaces. Its successful method used direct word traces and set images. Two preceding review harnesses timed out without producing a result: caching removed repeated work, and the later method reduced the larger sample and action budget while retaining the stated exhaustive small class. Those timeouts remain procedural failures, with no semantic PASS inferred from them and no alteration of the frozen theorem. [R44-BB01] [R44-BB04]

The result adds an exact dynamic support question to the diagnostic products of §9.4. It does not derive one certificate condition from another or close the explanatory question merely because all their states occur in one structured carrier. This is a useful extension of the comparison contract, not an additional origin for the standard quotient and subdirect-product mechanisms. [R44-BB02]

### 2.9 Calibrated endpoint laws and anonymous route multiplicities

An endpoint record identifies a route inventory only relative to a specified stochastic experiment. Let a route occurrence have a nonempty positive root support $P$, a disjoint absence guard $N$, and a nonempty output bundle $T$ in a known finite effect catalogue $E$. An issued profile $S$ enables it when $P\subseteq S$ and $N\cap S=\varnothing$. This test precedes attenuation. At known root rates $x_i$, an enabled occurrence succeeds with probability $\prod_{i\in P}x_i$; distinct occurrences succeed independently, and a success emits the whole bundle $T$. The observed endpoint is the union of emitted bundles. The target is the anonymous histogram of these types, not names or ownership of occurrences. An independently gated whole route with that support-product probability has the same law as independent root incidences; endpoint identification does not select a physical gate architecture. [CAL-G089] [CAL-G090]

For two roots $A,B$, the five possible positive-support/guard types are $A,B,AB,A\mid\neg B,B\mid\neg A$. For each nonempty effect query $U\subseteq E$, let $a,b,c,d,e$ count occurrences of those respective types whose bundle meets $U$. At rates $x_A=1/2,x_B=1/3$, the probabilities of no effect in $U$ at the three nonempty issued profiles are

```math
q_A(U)=2^{-(a+d)},\qquad q_B(U)=(2/3)^{b+e},\qquad
q_{AB}(U)=2^{-a}(2/3)^b(5/6)^c.
```

The product follows directly by summing the normalized finite Bernoulli assignment law: no effect in $U$ means failure of every enabled occurrence meeting $U$; the other success bits sum out to one. Thus the forward probability statement and the inverse arithmetic statement have different premises. For a nonzero rational $q$, write $v_p(q)$ for its signed prime valuation. Then

```math
c=v_5(q_{AB}),\quad b=-v_3(q_{AB})-c,\quad
a=b-c-v_2(q_{AB}),\quad
d=-v_2(q_A)-a,\quad e=-v_3(q_B)-b.
```

These equations recover the hit counts for every effect query. To recover bundles themselves, fix one route type and write $h(U)=\sum_{T:T\cap U\ne\varnothing}n_T$, with $n_\varnothing=0$. The observed quantities determine

```math
F(V)=h(E)-h(E\setminus V)=\sum_{T\subseteq V}n_T,
\qquad
n_T=\sum_{V\subseteq T}(-1)^{|T|-|V|}F(V).
```

Indeed the coefficient of $n_W$ in the second expression is $\sum_{W\subseteq V\subseteq T}(-1)^{|T|-|V|}$, equal to one for $W=T$ and zero otherwise by the binomial theorem. This proves injectivity for arbitrary finite effect catalogues, including empty inventories. It uses ordinary Boolean-lattice inversion, not a new general inversion principle. The earlier algebraic formal report establishes the inverse under its displayed product premise; the later finite-probability report adds the normalized forward model. Their historical kernel claims concern those exact source bodies, not this exposition or an actual apparatus. [CAL-G075] [CAL-G083]

Several losses can now be demonstrated exactly. Omitting the $A$ profile hides an added $A\mid\neg B$ occurrence; omitting $B$ hides its counterpart; omitting $AB$ hides a positive $AB$ occurrence. A common background inventory removes any dependence of these examples on an empty world. These are necessity statements for the unrestricted guarded class and this profile menu, not a theorem that every conceivable encoding requires three measurements. Separate effect marginals also lose information: one $AB$ occurrence emitting both $e_1,e_2$ and two occurrences emitting one each have absence probability $5/6$ for each individual effect, but joint absence $5/6$ and $25/36$ respectively. [CAL-G089] [CAL-G090]

More generally, deleting just the hit coordinate $U_0$ has a separating signed bundle histogram. Put $C=E\setminus U_0$ and, for nonempty $T$, set $\delta(T)=(-1)^{|T|-|C|+1}$ when $C\subseteq T$, and zero otherwise. The same alternating-sum identity gives $\sum_{T:T\cap U\ne\varnothing}\delta(T)=1$ for $U=U_0$ and zero for other nonempty $U$. Splitting $\delta$ into positive and negative parts produces two nonnegative histograms, with an optional common background, differing only at the omitted coordinate. If the full endpoint law is still retained, however, that coordinate can be recomputed; the example concerns the reduced record. [CAL-G090]

Uniform thinning of whole routes instead of root-specific attenuation retains only $a+d$, $b+e$, and $a+b+c$ at each hit query. After the output inversion, the same sums hold bundle by bundle. For each bundle its nonnegative fibre is parametrized by $a\leq a+d$, $b\leq b+e$, and $a+b\leq a+b+c$, with the other three counts determined by subtraction. Reusing one random gate per root across all occurrences erases duplicates and Boolean-absorbed supports. Re-evaluating an absence guard after attenuation changes the experiment again. Unknown calibration also restores an exact ambiguity: one unary route at rate $3/4$ and two independent unary routes at rate $1/2$ both have absence probability $1/4$. None of these alternatives is excluded by endpoint data without its corresponding model premise. [CAL-G089] [CAL-G090]

### 2.10 Finite and countable root signatures

For an unguarded finite root set $R$, a one-effect inventory has

```math
q(x)=\prod_{\varnothing\ne P\subseteq R}(1-x_P)^{n_P},
\qquad x_P=\prod_{i\in P}x_i.
```

At finitely many rational probes with positive failure factors, form a matrix whose columns are supports and whose rows are the prime valuations of those factors at each probe. Unrestricted nonnegative integer histograms are identifiable exactly when this matrix has full column rank over $\mathbb Q$. Full rank recovers the exponent vector from valuations. Conversely, a nonzero rational kernel vector can be cleared to an integer vector and split into positive and negative parts, producing two distinct nonnegative histograms with identical products. A common background is harmless. A bounded subclass may be injective even when this unrestricted criterion fails. [CAL-G086]

Choosing different rational root rates is not by itself enough. At $(1/2,1/3,1/5)$, the factors obey $2/3=(4/5)(5/6)$, and the seven-support valuation matrix has rank five. The reported probe $(1/2,1/3,1/7)$ raises the stacked rank to seven, while $(1/2,1/5,1/7)$ is a single full-rank example. There is also a universal mask design: at a fixed issued profile, set rate $1/2$ on a mask $V$ and zero elsewhere. Then

```math
v_2(q_V)=-\sum_{\varnothing\ne P\subseteq V}|P|n_P.
```

Boolean-lattice inversion recovers $|P|n_P$ and hence $n_P$. With guards, this first recovers the enabled aggregate $m_P(S)$. For $D=R\setminus P$ and $V\subseteq D$, one has $m_P(R\setminus V)=\sum_{N\subseteq V}n_{P,N}$, so a second inversion recovers guards; effect bundles use §2.9. A defective full-profile valuation vector can likewise be lifted to a guarded ambiguity by $\delta(P,N)=(-1)^{|N|}z_P$: every proper issued profile cancels the signed guard sum, and the full profile retains only the valuation-kernel ambiguity. These constructions retain the distinction between issuance and masking. [CAL-G086]

A single rational calibration can be constructed for every known finite signature. For each nonempty support $P$ of size $k$, choose $p_*\in P$ and integers $a_i=1$ on $P\setminus\{p_*\}$, $a_{p_*}=-(k-1)$, and $a_i=k$ outside $P$. Among nonempty subsets, only $P$ has exponent sum zero. An outside index contributes at least $k-(k-1)>0$; within $P$, cancellation requires all its indices. All subset sums have absolute value at most $|R|^2$. Choose a distinct prime $\ell_P$ with $\ell_P-1>|R|^2$ and a primitive residue $g_P$ modulo it. Prescribe root residues $g_P^{a_i}$. Their product is one precisely on $P$. [CAL-G095]

Let $M=\prod_P\ell_P$, $D=M+1$, and use the Chinese remainder theorem to choose $0<b_i<M$ with those nonzero residues. Set $x_i=b_i/D$. Because $D\equiv1\pmod{\ell_P}$, the prime $\ell_P$ divides $D^{|S|}-\prod_{i\in S}b_i$ precisely when $S=P$. Thus $v_{\ell_P}(1-x_S)=0$ for $S\ne P$, while its diagonal value $e_P$ is a positive integer. Consequently $n_P=v_{\ell_P}(q)/e_P$. The diagonal need not equal one. This is a constructive existence theorem, with exponentially many private primes and potentially large encodings; it is not an optimal design or a finite-precision sampling result. Guards and bundled effects still require the preceding profile and joint-output observations. If the entire symbolic polynomial $q(x)$ were supplied instead, unique factorization of the distinct primitive irreducible factors $1-x_P$ would give another inverse. That symbolic oracle is stronger than a few numerical evaluations. [CAL-G086] [CAL-G095]

There is a different single calibration for an unknown finite subset of countably indexed roots. Index roots by $i\geq0$ and take $x_i=4^{-2^i}$. A finite nonempty support has binary code $e=\sum_{i\in P}2^i$, and its failure factor is $f_e=1-4^{-e}$. The primitive-divisor theorem for $4^e-1$ supplies a prime of order $e$ for every $e\geq1$; $e=1$ uses the prime three. The source explicitly attributes this classical input to the primitive-divisor literature. For a finite signed relation among the $f_e$, choose the largest index with nonzero exponent. Its primitive prime divides no smaller numerator and no power-of-four denominator, contradicting equality of products. Thus finite integer histograms, and by clearing denominators finite rational exponent vectors, are identifiable. The prime is triangular with respect to smaller indices, not private against all larger indices. Base two fails: its factors satisfy $f_6f_1=f_2^2f_3=63/128$. [CAL-G104] [CAL-G105]

For a valid reduced readout $q=N/4^H$, the denominator gives $H=\sum e n_e$, hence a finite candidate bound. It does not itself reveal the counts. A factorization-free inverse makes the computational contract explicit. Write $A_e=4^e-1$ and remove from $A_e$, by repeated greatest-common-divisor division, every prime power whose prime occurs in $\prod_{d<e}A_d$. The remaining selector $K_e>1$ has only new primes, is coprime to the previous product, and is coprime to $A_e/K_e$. Descending from $H$, the largest power of $K_e$ dividing the residual numerator gives $n_e$; verify and remove the whole $A_e^{n_e}$, then continue. In valid data all larger factors have already been removed and no smaller one contains a selector prime. Finish by checking residual one, the denominator weight, and reconstruction. An early variant builds selectors until stripping their primes from the input numerator leaves one. [CAL-G101]

The denominator alone has $2H+1$ binary digits, and products of the first $H$ candidate numerators have $O(H^2)$ digits. The number and bit sizes of the indicated integer divisions and gcd operations are polynomial in this **expanded rational input length**. This does not give a polynomial bound in a compressed exponent, the largest root label, the latent description, or the number of observations required to know $q$. A root with large index already requires exponentially many explicit denominator bits. Exhausting a resource allowance yields an inconclusive computation, not an invalid scientific readout. [CAL-G101] [CAL-G104]

The decoder review sharpens the early stopping and certificate conditions. Strip the input numerator successively against A₁,A₂,…, removing every power of each encountered prime. For a nonempty valid finite histogram with largest active exponent E, every numerator prime has appeared by E, while a primitive prime of A_E remains uncovered at every earlier step. The first complete-coverage step is therefore exactly E. For arbitrary input, stop at the denominator-weight bound H and reject uncovered factors rather than searching indefinitely; numerator1 with H>0 is invalid, while q=1 is the empty case. The selector certificate must also retain gcd(K_e,A_e/K_e)=1: divisibility, K_e>1 and coprimality with earlier generators alone do not ensure full prime powers. For example K=3 in A=45 loses a factor3, so maximal K-power counting of A^n returns2n instead of n. With the full-power selector, after larger factors are removed, every selected prime has precisely n_e times its valuation in K_e. An LCM of earlier generators can replace their product because repeated stripping uses only their prime support. These are ordinary integer arguments, not general-purpose factorization or proof of an actually finite inventory from one matching readout. [After4384 source 88, lines 5–19](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/countable-signature-review/GCD_DECODER_REVIEW.md#L5-L19) [After4384 source 88, lines 21–35](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/countable-signature-review/GCD_DECODER_REVIEW.md#L21-L35)

A primitive numerator prime at every exponent is sufficient for this finite-support conclusion, not individually necessary. More generally, put $`f_e(a)=1-a^{-e}`$ for an integer $`a\geq3`$. The positive-base primitive-divisor theorem supplies a new numerator prime for every $`e\geq3`$; descending through the largest nonzero coefficient of a finite multiplicative relation therefore leaves only $`e=1,2`$. If $`a+1`$ is not a power of two, the exponent-two primitive prime eliminates the second coefficient, and a prime dividing $`a-1>1`$ eliminates the first. In the remaining case $`a=2^k-1`$, $`k\geq2`$, one has $`v_2(a-1)=1`$. Choose any prime $`p\mid a`$ and write $`h=v_p(a)>0`$. The valuation matrix on $`f_1(a),f_2(a)`$ is

```math
\begin{pmatrix}1&k+1\\-h&-2h\end{pmatrix},
\qquad \det=(k-1)h\ne0.
```

The initial two factors remain independent despite the missing exponent-two primitive prime. Consequently every integer base $`a\geq3`$ gives finite multiplicative independence; rational exponent vectors follow by clearing denominators. The exceptional-base argument repairs a proof condition rather than adding a new physical identification premise. The base-four decoder above is not thereby an implementation of every base-specific decoder. [Arithmetic boundary, lines 5–18](https://github.com/theislampill/orthemology/blob/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/countable-signature-review/ARITHMETIC_BOUNDARY.md#L5-L18)

For base two the failure is exact, rather than merely a failure of that proof technique. Primitive-prime elimination removes every exponent above six; the exponent-four and exponent-five primes, five and thirty-one, do not divide $`2^6-1=63`$, so those coefficients also vanish. On the remaining indices $`1,2,3,6`$, valuations at $`2,3,7`$ have integer kernel generated by $`(1,-2,-1,1)`$. Hence every finite integer relation is a multiple of

```math
f_1(2)f_6(2)=f_2(2)^2f_3(2)=63/128.
```

These are finite-relation statements. They do not move prime valuations through real limits, rule out the infinite-product aliases in §2.11, justify arbitrary real weights, or supply finite-sample access to an exact rational response. [Arithmetic boundary, lines 20–26](https://github.com/theislampill/orthemology/blob/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/countable-signature-review/ARITHMETIC_BOUNDARY.md#L20-L26)

### 2.11 Finitude, precision and the limits of one exact number

The finite-support promise cannot be read off a rational endpoint alone. Fix $q=f_E$ and start $Q_E=1$. For each $e>E$, choose the largest nonnegative integer $n_e$ with $Q_{e-1}f_e^{n_e}\geq q$, and put $Q_e=Q_{e-1}f_e^{n_e}$. Then

```math
q\leq Q_e<q/f_e,\qquad 0\leq Q_e-q<q/(4^e-1).
```

Moreover $n_e\leq4$. With $t=4^{-e}\leq1/16$, $(1-t)^5\leq1-5t+10t^2<1-4t=f_{e-1}$; the preceding upper bound on $Q_{e-1}$ makes five copies cross below $q$. Infinitely many digits are nonzero, since a finite product of indices larger than $E$ cannot equal $f_E$ by the primitive-prime argument. Yet $\sum n_e4^{-e}<\infty$, and the positive infinite product is exactly $f_E$. Passing from finite products to a real limit invalidates the finite largest-index proof. The source preserves an earlier reversed inequality in this construction as a corrected failed step; the strict inequality used here has the required direction. [CAL-G100]

A second, stronger observation can establish finitude in the unguarded visible independent model. Decode a finite candidate root set $R_0$ from the first exact readout, and compare the absence probability when only $R_0$ is issued. If both probabilities equal the same positive $q$, no successful route can require an outside root: deleting such a route strictly increases a positive product. Inside $R_0$ there are only finitely many support types; infinitely many occurrences would repeat one positive-success type infinitely often and force absence probability zero. The inventory is therefore finite and the exact decoder applies. With guards, an added guarded route can be disabled at the all-root profile and enabled at the restricted one, compensating for deleted routes. Correlated occurrence outcomes also defeat the product argument. Neither completeness of visible routes nor independence follows from the two numbers. [CAL-G100]

Approximate access changes the result. A deterministic procedure that halts after finitely many queries to a certified Cauchy oracle has used only finitely many positive error tolerances. Under the fixed countable calibration, a sufficiently high fresh root has success probability below all of them. Adding its route changes each queried endpoint by at most that amount; the same rational answers can be valid for the original and enlarged inventory. Hence such access does not generally give a finite halting exact decoder. This uses adversarial valid enclosures, not a stipulated canonical rounding oracle, and does not cover a newly enlarged arbitrary-rate instrument. Under a finite-inventory promise, fair enumeration of candidates and increasingly accurate queries can instead select the least candidate still consistent: every earlier false candidate is eventually excluded, so the answer stabilizes, without an observable certificate that stabilization has occurred. [CAL-G103]

Unknown guards have a further finite-query obstruction even with exact values. Across finitely many issued subsets of a countable root set, infinitely many labels share the same membership pattern. Choose two fresh labels with that pattern and add a route requiring one and excluding the other. It is disabled at every queried profile, regardless of their attenuation rates. The construction also applies along one finite deterministic adaptive history; choosing the hidden route after a realized random seed does not prove a fixed-pair randomized lower bound. Conversely, with a known exact first readout and its finite candidate roots, the positive inside-success lower bound bounds the number of inside occurrences. There are then finitely many candidate restricted probabilities and a positive gap above $q$, permitting a finite-precision second comparison. The exact first value and candidate-dependent gap are essential. [CAL-G103] [CAL-G105]

A different counting argument does give a randomized **fixed-budget** lower bound without choosing the rival after the random seed. Fix one visible route with known positive support $`\{A\}`$, known nonzero success law, and exactly one unknown guard index $`j`$ from a fixed set of $`M`$ candidates outside $`\{A\}`$. At each issued-profile query, the exact response has at most two possibilities: the route is disabled, or it has the known enabled response. For each fixed internal random seed, an adaptive protocol using at most $`N`$ queries therefore has at most $`2^N`$ response leaves. Its output at any leaf can correctly name at most one candidate. With the candidate chosen uniformly from this **fixed family**, independently of the algorithm's coins, average success is at most $`2^N/M`$; averaging over those coins preserves the bound. Uniform success of at least $`2/3`$ consequently requires $`2^N\geq2M/3`$. No fixed finite query budget covers an unbounded guard-index family. This does not promote the preceding seed-dependent hidden-route construction into a randomized fixed-pair proof. [Guarded-oracle boundary, lines 15–21](https://github.com/theislampill/orthemology/blob/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/countable-signature-review/GUARDED_ORACLE_BOUNDARY.md#L15-L21)

Nor does it prohibit instance-dependent finite stopping in that narrower promised family. With exactly one known-support route and one unknown guard, exact threshold queries can first bound the guard index and then locate it by membership queries. Each finite index can be found in finitely many steps, without a uniform bound over all indices. In the unrestricted census problem, by contrast, every finite transcript still permits an additional fresh hidden route. The distinction is between a bounded query budget, eventual identification under an explicit completeness promise, and a census without that promise—not between successful and failed proofs of the same task. Pooled-profile oracles, direct route inspection and expected-stopping-time claims remain outside this particular counting argument. [Guarded-oracle boundary, lines 23–29](https://github.com/theislampill/orthemology/blob/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/countable-signature-review/GUARDED_ORACLE_BOUNDARY.md#L23-L29)

Even in the finite unguarded model, real-valued exponents and mixing are different extensions. For arbitrary real coefficients, $f_1=f_2^{\log f_1/\log f_2}$ defeats integer uniqueness. A fresh mixture of an empty inventory with weight $3/7$ and two copies of the first unary route with weight $4/7$ has the same single-trial absence $3/4$ as one copy. More strongly, at every two-root rate pair,

```math
(1-a)+(1-b)=(1-a)(1-b)+(1-ab).
```

Thus the equal mixture of unary $A,B$ inventories and the equal mixture of $A+B,AB$ inventories have identical fresh endpoint laws for every command. Two conditionally independent observations with a held latent inventory separate them: the difference of their second absence moments is $ab(1-a)(1-b)$, equal to $1/16$ at half rates. Resampling the inventory between observations removes that difference. A finite-product inverse is therefore not automatically a mixture or temporal-process theorem. [CAL-G103] [CAL-G113]

### 2.12 A count bound turns exact inversion into a finite-precision experiment

At a fixed calibration, adjacent unary counts $k,k+1$ have absence probabilities $2^{-k},2^{-(k+1)}$. The total variation of $N$ independent observations is at most $N2^{-(k+1)}$ by coupling. Error at most $1/3$ in both worlds requires variation at least $1/3$, hence $N\geq2^{k+1}/3$. This rules out a uniform budget with unbounded counts at that calibration; full-support Bernoulli laws also rule out a zero-error decision from a fixed finite sample. For a known total bound $K$, the two-root rational panel has grid spacing at least $6^{-K}$, giving a conservative finite-frequency inverse. A more useful design chooses its calibration using $K$. [CAL-G089] [CAL-G090]

The historical-transport review extends this fixed-sample zero-error obstruction to measurable adaptive stopping. For distinct positive counts j,k, a fresh endpoint at command x has absence probability (1−x)^j or (1−x)^k. At x=0,1 the two laws are the same point mass; at every interior command they have the same two-point support. If finite past laws P,Q are equivalent and the same observation-based action kernel is used, integrating the pointwise equivalent endpoint kernels preserves equivalence: a null event has null sections almost everywhere under one joint past/action law, hence under the other. Induction therefore gives equivalence at every finite horizon, including common model-independent randomization, stopping and reporting kernels; stopped histories can be padded by a common absorbing symbol. If a uniformly zero-error procedure reports j in finite time with positive probability under j, some event of reporting j by time N has positive probability. Equivalence makes that event positive under k, a contradiction. Thus no positive-probability finite correct report is possible while preserving zero error for both alternatives. The result also holds for any target separating them and for the review’s interaction and balanced-pair extensions only under their stated fresh conditional endpoint-kernel premises. It neither identifies infinite-history laws nor excludes positive-error inference, the exactly distinguishable zero-versus-positive pair, or finite termination with the stronger population-Cauchy oracle. It is a theorem about the specified observation channel, not an impossibility of finite evidential warrant or justified action; the review’s finite controls were not executed here. [After4384 source 21, lines 62–80](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/historical-mathematical-transport-review/REVIEW.md#L62-L80) [After4384 source 21, lines 113–117](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/historical-mathematical-transport-review/REVIEW.md#L113-L117)

The original two-root grid argument also needs a specified reconstruction norm. With known total count bound K, every exact panel coordinate has denominator dividing 6^K, so distinct model panels have maximum-coordinate separation at least 6^(−K). If every empirical coordinate differs from its true value by less than one third of that separation, the true model is the unique nearest panel in the maximum norm: its distance is below that threshold, while every competitor is more than twice that threshold away by the triangle inequality. The received review uses a variance bound and a union bound for the resulting finite-sample guarantee; no independence between the different effect queries within a trial is needed. This is classification against the bounded population-panel catalogue, not prime factorization of noisy empirical frequencies. Its fixed-rate adjacent-count lower bound counts all informative draws across the issued profiles and does not extend unchanged to freely adaptive calibration. The reported 136-model finite check is implementation corroboration, not the general separation proof or an optimal universal bound. [After4634 first25 source 1, lines 50–56](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP01/t20-next-frontier-20261008/identification-review/REVIEW.md#L50-L56)

Allowing the rate to change does not remove every adjacent-count sampling cost, even with exact calibration. Fix positive integer counts n and n+1. At each trial a common causal policy chooses x∈[0,1], and, conditional on its seed and acquired history, the fresh absence bit under count c has law Bernoulli((1−x)^c). There is no unknown calibration map in this contract. Put t=1−x. For 0<t<1, the forward divergence from count n to count n+1 is bounded by the Bernoulli chi-square expression χ²=t^(n−1)(1−t)/(Σ_{j=0}^n t^j). For n≥2, AM–GM gives Σ_{j=0}^n t^j≥(n+1)t^(n/2), while (1−t)t^((n−2)/2)≤2/n: for n>2 its maximum occurs at t=(n−2)/n and is (2/n)(1−2/n)^((n−2)/2), and for n=2 the bound is immediate. Hence KL≤χ²≤2/[n(n+1)]. For n=1 the chi-square expression is (1−t)/(1+t)≤1. At t=0 or 1 both positive-count laws are the same point mass and KL is zero; the interior quotient must not be evaluated at a zero denominator. These ordinary inequalities establish the uniform envelope independently of the source's finite rational and high-precision grids. [AFTER2134-N9-200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/adaptive-count-review/check_adaptive_count.py#L19-L73)

Include the policy's private seed, drawn from the same count-independent law, in a transcript of H trials. The commands are then functions of that seed and the earlier outcomes, so the KL chain rule sums the conditional one-trial bounds and gives KL(P_n^H∥P_{n+1}^H)≤2H/[n(n+1)]. Omitting the seed cannot increase this divergence. If the terminal decision has error at most δ∈(0,1/2) under each count, data processing to that decision gives KL≥(1−2δ)log((1−δ)/δ), and therefore H≥`[n(n+1)/2\](1−2δ)`log((1−δ)/δ). A stopping rule with a deterministic cap H is covered by padding after stopping with a common uninformative outcome. This is not an expected-stopping-time bound, nor a statement about count zero, which rate one separates from every positive count. It contrasts with the exponential fixed-half-rate example without claiming the constant two is optimal or covering uncertain calibration, reused latent outcomes or enlarged observations. The source's finite adaptive transcript and confidence controls were read, not executed. [AFTER2134-N9-200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/adaptive-count-review/check_adaptive_count.py#L102-L163)

The matching pure-count construction uses the known catalogue 0,…,K with K≥2 and the single exact rate x=1/K. Consecutive absence means differ by (1−1/K)^j/K, whose minimum is strictly greater than 1/(3K), since (1+1/(K−1))^(K−1)<3. Nearest-mean decoding therefore succeeds whenever the empirical absence mean is within 1/(6K) of its true value. Fresh conditional Bernoulli trials and Hoeffding give error at most 2 exp(−N/(18K²)), so N≥⌈18K² log(2/δ)⌉ suffices. No union bound over candidate truths is needed: the guarantee is uniform separately for each true count, including zero. Together with the adjacent-positive-count lower bound above, this gives the matching order K² log(1/δ) for δ bounded away from 1/2, not a uniform constant as δ approaches 1/2. K=1 has a different exact experiment: rate one separates its two counts in one trial. [AFTER3634-EIGHTH25-178](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/adaptive-count-review/REVIEW.md#L28-L59)

Unknown calibration at that tuned command has a separate scale. If its fixed actual rate differs from 1/K by at most η≤1/(12K²), the count-j absence bias is at most jη≤1/(12K); sampling accuracy 1/(12K) then preserves the nominal decoding margin, with sufficient budget ⌈72K² log(2/δ)⌉. Conditional freshness is essential: repeating one Bernoulli variable gives correct marginal probabilities without concentration. Conversely, put t=1−1/K and x′=1−t^((K−1)/K). Count K−1 at rate 1/K and count K at rate x′ have identical repeated-endpoint laws, while d_K=1/K−x′ lies between 1/(2K²) and 2/K². If the unknown-rate allowance includes these worlds, no decoder of that fixed-command record has worst-case error below 1/2. This is a constant-factor fixed-command boundary, not the sharper all-command calibration classification in §2.16 or an obstruction to every adaptive multirate design. [AFTER3634-EIGHTH25-178](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/adaptive-count-review/REVIEW.md#L61-L83)

Let there be $r\geq1$ known roots and $m\geq1$ known effects, with at most $K\geq1$ route occurrences. Put $p=1/(2K)$. For every issued profile $S$ and nonempty mask $V\subseteq S$, give rate $p$ to roots in $V$ and zero to the other issued roots, keeping guard evaluation fixed. For an effect query $U$, write $h_P(S,U)$ for the enabled count with support $P$ whose bundle meets $U$. Then

```math
\log q(S,V,U)=\sum_{\varnothing\ne P\subseteq V}
 h_P(S,U)\log(1-p^{|P|}),\qquad q(S,V,U)\geq1-Kp\geq\tfrac12.
```

The floor follows from the union bound, since each route succeeds with probability at most $p$. Apply the alternating inverse in $V$ to isolate $h_P\log(1-p^{|P|})$, then divide. If every empirical $q$ is within

```math
\epsilon=\frac{p^r}{16\,2^r}
```

of its population value, the empirical values remain above $1/4$. The logarithm error is at most $4\epsilon$ by its derivative. At most $2^r$ terms enter each inverse, and $|\log(1-p^{|P|})|\geq p^r$, so each count error is at most $1/4$. Rounding recovers integer enabled counts exactly; guard and bundle inversions then use exact integers. [CAL-G119]

This can be implemented with certified rational intervals rather than assumed exact transcendental arithmetic. For $t=(z-1)/(z+1)$,

```math
\log z=2\sum_{j=0}^{J-1}\frac{t^{2j+1}}{2j+1}+R_J,
\qquad |R_J|\leq\frac{2|t|^{2J+1}}{(2J+1)(1-t^2)}.
```

On the empirical range $z\in[1/4,1]$, $|t|\leq3/5$. The remainder has a known sign, so the partial sum and its one-sided remainder bound give an interval of width at most $B$. Choose $B\leq p^{2r}/(64\,2^r)$ by increasing $J$. Write $s=p^r$, and let $a,w$ be the exact empirical inverse numerator and denominator. Their intervals have widths at most $2^rB,B$; also $|a|<2^{r+1}$ since $|\log\widehat q|\leq\log4<2$, and $|w|\geq s$. Every denominator point stays negative with magnitude at least $s/2$. Each resulting quotient endpoint is therefore within

```math
\frac{2\,2^rB}{s}+\frac{2\,2^{r+1}B}{s^2}
\leq\frac{5\,2^rB}{s^2}\leq\frac5{64}
```

of $a/w$, using $s\leq1/2$. Thus the complete certified interval lies within $21/64$ of the true integer, strictly inside its half-integer cell. A capped refinement that cannot certify a cell remains inconclusive. [CAL-G119]

For completeness, the concentration step uses the Bernoulli log-moment-generating function: its second derivative is the variance of a tilted Bernoulli and is at most $1/4$. Integrating twice gives $\mathbb E e^{\lambda(Y-\mathbb EY)}\leq e^{\lambda^2/8}$; the exponential Markov inequality, optimized in $\lambda$, gives $2e^{-2N\tau^2}$ for two-sided empirical error $\tau$. There are $G=3^r-2^r$ settings and $L=G(2^m-1)$ retained event coordinates. A union bound therefore suffices with

```math
N_{\rm setting}=\left\lceil128(16K^2)^r\log(2L/\delta)\right\rceil.
```

One full endpoint supplies all effect-query indicators at its setting; total observations are $G N_{\rm setting}$, not $L N_{\rm setting}$. If each incidence rate is in error by at most $\eta$, an independent-gate coupling bounds endpoint bias by $Kr\eta$. Taking $\eta\leq\epsilon/(2Kr)$ and allocating the other half of the error to sampling multiplies the coefficient by four, to 512. Matching marginals without an independently warranted joint law does not justify that coupling. The allowance is sufficient, not proved optimal for multiple roots. The source's earlier fixed-mask lower bound has that restricted action menu; §2.17 gives a separate argument for arbitrary root-specific rates. [CAL-G119]

The restricted-mask precursor supplies an explicit adaptive lower-bound proof, including the one-root case. Fix r≥1 known roots, K≥2 and the single nonzero incidence rate p=1/(2K); each trial chooses a root mask and observes only its endpoint under the declared independent route-success law. Compare K−1 singleton routes at one root with the same routes plus one full-support route, all emitting the same nonempty bundle. Proper masks have identical laws. At the full mask their no-effect probabilities are q₀=(1−p)^(K−1) and q₁=q₀(1−p^r). Since q₁≥1/2, q₀≤4/5 and q₀−q₁≤p^r, the Bernoulli relative-entropy bound gives KL≤10p^(2r). A common randomized adaptive mask policy contributes no conditional KL in choosing its next mask, so a fixed N-trial transcript has KL≤10Np^(2r). Pinsker and equal-prior testing success at least 2/3 require N≥(2K)^(2r)/45. Thus the count exponent matches the restricted upper design at fixed r and confidence, without optimizing constants. If every root must participate, distribute the singleton baseline across all roots and assume K≥r+1. The unbalanced pair is valid for this fixed-rate menu, not for arbitrary root rates: the stronger §2.17 result needs its different balanced construction. Neither argument here establishes a bound for expected stopping times, correlated trials or an unauthenticated calibration. [After4634 tenth25 source 234, lines 7–50](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/noise-aware-review/RESTRICTED_MASK_LOWER_BOUND.md#L7-L50) [After4634 tenth25 source 234, lines 54–62](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/noise-aware-review/RESTRICTED_MASK_LOWER_BOUND.md#L54-L62)

### 2.13 Held latent inventories, moments and observable continuation

Suppose a latent finite inventory $H$ is drawn once per group and held for $R$ endpoint observations. Conditional on $H$, the observations are independent Bernoulli no-effect indicators with propensity $z=q(H)\in(0,1]$. With distinct propensities $z_1,\ldots,z_s$ and positive weights $w_j$ summing to one, the grouped record supplies

```math
m_r=\Pr(Y_1=\cdots=Y_r=1)=\sum_{j=1}^s w_jz_j^r,
\qquad m_0=1.
```

The full ordered binary law at length $R$ is equivalent to moments through $R$: a specified word with $t$ ones has probability $\sum_{j=0}^{R-t}(-1)^j\binom{R-t}{j}m_{t+j}$, by expanding $(1-z)^{R-t}$; marginalizing recovers each $m_r$. Under this exchangeable model, the count $S_R=\sum Y_i$ also suffices because $m_r=\mathbb E[(S_R)_r]/(R)_r$. Keeping only the all-one probability at length $R$ retains just $m_R$. These are three different records. [CAL-G113] [CAL-G115]

**Finite-mixture determination.** Among competitors with at most $k$ atoms, moments $m_0,\ldots,m_{2k-1}$ identify the propensity distribution. Subtract two competitors and list their at most $2k$ distinct nodes $t_1,\ldots,t_N$. If all these moments agree, the signed measure integrates every polynomial of degree at most $N-1$ to zero. Integrating the Lagrange polynomial $\prod_{l\ne j}(z-t_l)/(t_j-t_l)$ gives its coefficient at $t_j$, hence zero. All signed coefficients vanish. If the calibrated map $H\mapsto q(H)$ is injective on the promised finite inventory class, its inverse then recovers inventory labels. [CAL-G115]

The order is sharp even on genuine calibrated inventory nodes. Use $t_j=(3/4)^j$, $j=0,\ldots,2k-1$, and $c_j=1/\prod_{l\ne j}(t_j-t_l)$. Since the nodes decrease, $c_j$ has sign $(-1)^j$. Comparing leading coefficients in Lagrange interpolation gives $\sum c_jt_j^r=0$ for $r\leq2k-2$ and one for $r=2k-1$. The positive and negative parts have equal mass $C$; dividing by $C$ gives two $k$-atom probability measures agreeing through order $2k-2$ and differing at the next order. Shifting every index by one removes the empty inventory without changing the argument. For $k=2$, the weights $27/175,148/175$ at counts $0,2$ and $111/175,64/175$ at counts $1,3$ give common first two moments $63/100,27/64$ and third-moment difference $999/102400$. [CAL-G115]

There is a constructive exact-rational inverse. The Hankel matrix $(m_{i+j})_{0\leq i,j<k}$ has rank $s$, since it factors as a Vandermonde matrix, a positive diagonal weight matrix, and its transpose. Its leading $s\times s$ block is positive definite: a nonzero polynomial of degree below $s$ cannot vanish at all $s$ nodes. Solve

```math
\sum_{l=0}^{s-1}p_lm_{j+l}=-m_{j+s},\qquad 0\leq j<s.
```

The monic polynomial $p(z)=z^s+\sum_{l<s}p_lz^l$ vanishes at every node, because the Vandermonde factor is invertible. Its roots give the nodes and a Vandermonde solve gives their weights. Verify positivity, unit total mass, the recovered node labels and all supplied moments. This is the classical finite moment/Prony mechanism specialized to the declared endpoint code. Exact rational arithmetic permits rank and equality decisions; arbitrary Cauchy access to unknown real moments does not supply them automatically. [CAL-G115] [CAL-G116]

The competitor bound matters. Using $2k+1$ nodes in the signed interpolation construction gives $k$ versus $k+1$ atoms agreeing through $2k-1$. To certify an $s$-atom law against **every positive measure**, one more order suffices: if $p$ is its degree-$s$ annihilator, equality through degree $2s$ gives $\int p^2\,d\nu=0$, forcing the competitor onto the same roots, after which the Vandermonde equations fix weights. For an unknown finite atomic order, the first singular moment matrix $(m_{i+j})_{0\leq i,j\leq r}$ occurs at $r=s$; its kernel yields this certificate. An infinite-support positive measure makes every such matrix positive definite, so the search need not terminate. A finite scalar propensity distribution also does not prove a finite route inventory: §2.11's infinite product can have the same one scalar propensity and all its powers. [CAL-G115]

The general observable-space theorem is already proved in §§2.1–2.5; it is not a new result of this application. On a known finite catalogue of distinct propensities, its operators specialize to multiplication by $z$ and $1-z$. Thus the horizon-$h$ observable space is $\operatorname{span}\{1,z,\ldots,z^h\}$, of dimension $\min(h+1,N)$ by Vandermonde independence, and the full-simplex continuous-coordinate requirement is $\min(h,N-1)$. The domain of at most $k$ unknown mixture atoms is different from that full simplex. The inherited continuation and moment-defect treatment supplies this comparison, not a second origin for the general theorem. [CAL-G118]

Persistence and conditional independence are separate. Redrawing $H$ before every endpoint gives powers of the mean, rather than moments of a held propensity. Holding $H$ but setting every observation equal to one Bernoulli bit also gives only the mean. Even apparent pair persistence needs a model. If two latent propensities $Q,R$ have the same marginal law and conditionally independent emissions, then

```math
m_2-\mathbb E[QR]=\tfrac12\mathbb E[(Q-R)^2].
```

Therefore agreement with an independently known $m_2$ forces $Q=R$ almost surely; on a known catalogue with separation $\Delta$, it gives $\Pr(Q\ne R)\leq2(m_2-\mathbb E[QR])/\Delta^2$. No Markov or reversibility assumption is needed. Equal marginal laws and conditional product emissions are needed. For propensities $3/4,9/16$, a switching process can use conditional two-bit tables $(225,159,63,65)/512$ and their coordinate-swapped counterpart. Their average is $(225,111,111,65)/512$, the held-law table, although the latent propensity changes every time. This counterfeit changes conditional emission dependence. Unknown rare ports make $\Delta$ arbitrarily small, so a fixed tolerance cannot certify persistence. [CAL-G113]

Latent stationarity is a separate premise even when the observed two-time marginals agree and emissions remain conditionally independent. Set Q=3/4 deterministically, and take R=1 with probability 3/7 and R=9/16 with probability 4/7. Conditional on Q,R, draw the two Bernoulli observations independently with those parameters. Since E[R]=3/4, their complete observed pair law, in the order (11,10,01,00), is (9,3,3,1)/16, exactly that of the persistent parameter 3/4; both observed marginals are Bernoulli(3/4). Nevertheless R differs from Q surely, E[Q²]=E[QR]=9/16, E[R²]=39/64 and E[(Q−R)²]=3/64. The missing term in the stationarity identity is therefore real: equal observable marginals do not give equal latent second moments. Unlike the preceding correlated-emission control, this example keeps conditional product emissions and drops equality of the latent marginal laws. It matches one two-time observation law, not an entire process law, and does not contradict the theorem with both premises retained. These are direct rational calculations from the displayed fixture; no finite control was executed. [AFTER2384-EIGHTH25-187](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/grouped-mixture-review/independent_checks.py#L65-L66) [AFTER2384-EIGHTH25-187](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP02/t20-next-frontier-20261008/grouped-mixture-review/independent_checks.py#L137-L150)

### 2.14 Known labels, finite sampling and crossed calibration designs

For a known catalogue $z_1,\ldots,z_N$, $R=N-1$ repeated endpoints per held group suffice to reconstruct arbitrary mixture weights. Write the Lagrange polynomial for node $i$ as $\ell_i(z)=\sum_{r=0}^R a_{ir}z^r$, and define on the observed count

```math
b_i(S)=\sum_{r=0}^R a_{ir}\frac{(S)_r}{(R)_r},
\qquad \mathbb E b_i(S)=w_i.
```

The signed contrasts need not lie in $[0,1]$, although they sum to one for each group. Let $B_i$ be their finite range. With $n$ independent groups, Hoeffding's argument from §2.12 gives simultaneous weight errors at most $B_i\sqrt{\log(2N/\delta)/(2n)}$. If actual propensities differ from catalogue values by at most $\beta$, let $D_i$ bound $|\ell_i'|$ on $[0,1]$; bias is at most $D_i\beta$. Such a bound follows directly from the Bernstein representation $\ell_i(z)=\sum_s b_i(s)\binom Rs z^s(1-z)^{R-s}$: its derivative is $R$ times the Bernstein average of adjacent differences. Add the two errors. If every nonzero weight is at least $w_*$ and the total bound is below $w_*/2$, thresholding at $w_*/2$ recovers support. Failure of that sufficient inequality is not by itself an impossibility theorem. [CAL-G125]

The calibration error can vary across the R trials of a held group. For R≥1 put c_i=max_{0≤s<R} |b_i(s+1)−b_i(s)|, and for R=0 put c_i=0. Set D_i=R c_i. Conditional on catalogue label j, compare the actual group with independent Bernoulli trials of probabilities theta_{j,l}. Changing one parameter at a time changes E[b_i(S)] by at most c_i times its change, because its coefficient is an expectation of b_i(S+1)−b_i(S). Thus the product-law bias from the nominal node z_j is at most c_i sum_l |theta_{j,l}−z_j|. If the actual conditional joint binary law is within total variation rho of that product law, passing to the count cannot increase TV and the extra contrast bias is at most B_i rho. With |theta_{j,l}−z_j|≤beta and independent groups, the simultaneous error bound therefore becomes D_i beta+B_i rho+B_i sqrt(log(2N/delta)/(2n)). Marginal calibration alone does not supply the joint-TV premise or independence across groups. [CP-source 74](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP03/t20-next-frontier-20261008/catalogue-mixture-review/independent_checks.py#L67-L102)

For the three catalogue nodes 1,3/4,9/16, R=2 and the contrast ranges are (6,50/3,32/3), with D=(12,100/3,64/3). Taking beta=1/1000, rho=1/20000, n=40000 independent groups, delta=1/20 and nonzero-weight floor 1/3 makes every total error strictly smaller than 1/6. Indeed log(120)<5, the smallest remaining bias margin is 53/400, and the largest squared sampling bound is 5/288<(53/400)^2. Thresholding at 1/6 then recovers support under these premises, using 80000 endpoint observations. This is a sufficient finite design, not a sharp budget or permission to infer dependence control from calibrated marginals. The accompanying program specifies finite rational controls; it was read, not executed, for this extension. [CP-source 74](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP03/t20-next-frontier-20261008/catalogue-mixture-review/independent_checks.py#L104-L134)

Under independent route incidences, a propensity discrepancy can be bounded by first telescoping support products and then route failure products: $\beta_H\leq\min(1,\sum_{\text{occurrences}}\sum_{i\in P}\eta_i)$. Matching marginal gate rates without the joint premise is insufficient. Nor does independent repetition within a group establish independence across groups. One latent label drawn once for the entire experiment can make every group's marginal correct while empirical contrasts converge to a random component weight zero or one instead of the nominal mixture weight. A calibration bias can also move the limiting contrast strictly across the support threshold; an exact tie alone does not establish eventual wrong classification. [CAL-G123] [CAL-G125] [CAL-G126]

Known labels are substantive information. If arbitrary new ports are allowed, append the same sufficiently rare route to every component of a mixture. Every label changes, while propensities become $(1-\eta)z_i$. Component weights are unchanged and any fixed internal separation can remain above its promised bound. A coupling of $M$ endpoints changes the data law by at most $M\eta$. Letting $\eta$ tend to zero proves that a fixed budget cannot uniformly recover these unknown exact labels, even with a component bound, weight floor and internal node separation. What is missing is isolation from external alternative labels, not merely separation among currently present components. [CAL-G123]

Changing calibration within a held group can shorten its identifying word. Consider four known inventories: unary $A$, unary $B$, independent routes $A+B$, and one joint $AB$ route. Their effect probabilities at rates $(a,b)$ are $a,b,a+b-ab,ab$. With the issued set held fixed, rate vectors $(1,0)$ then $(0,1)$ give deterministic ordered codes $10,01,11,00$. Two endpoints therefore identify the component label. Freshly redrawing the label at each trial destroys this advantage: the mixture identity in §2.11 holds conditionally at every history and chosen action, so a common adaptive policy cannot distinguish its two mixtures. A single unconditional equality would not establish that stronger process statement. [CAL-G129] [CAL-G131]

Repeated observations at one rate have only three count outcomes at length two, so their linear mixture channel cannot recover four arbitrary weights. Even for two different interior rates, forgetting order loses information: under conditionally independent observations at $(a,b),(b,a)$, the unary $A,B$ count laws coincide. Retaining order gives a four-column channel whose determinant, obtained equivalently in the moment coordinates $(1,p,q,pq)$, is

```math
(a-b)(a+b-2ab)\bigl[(a-b)^2+2ab(1-a)(1-b)\bigr].
```

It is nonzero whenever $a\ne b$ in $[0,1]$. The moment-coordinate change is invertible, and subtracting the two unary columns factors $a-b$; substituting the two symmetric response columns gives the displayed remaining factors. This is exact identifiability, not a lower conditioning bound. The interior product channel requires conditional independence; at the deterministic corners no within-pair coupling assumption is needed. [CAL-G131] [CAL-G132]

The factor two in the marginal-error union bound is sharp without a within-pair independence premise. For the intended code 10 and 0<η≤1/2, put masses 1−2η, η and η respectively on 10, 00 and 11, with zero mass on 01. Both bits have error probability η, but their error events are disjoint, so the code-error probability is 2η. It therefore exceeds the product-law value 2η−η². At η=1/48 this is exactly the three-point coupling written in the calibration control. The construction is a valid probability table and the conclusion follows by summing its cells, without running the source’s endpoint sweep. Correct marginal calibration alone consequently cannot justify substituting the product bound for the dependence-free bound below; independence across different held groups remains another premise. [AFTER2634-FIFTH25-110](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/calibration-design-frontier/exact_controls.py#L19-L21) [AFTER2634-FIFTH25-110](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/calibration-design-frontier/exact_controls.py#L65-L81)

Near those corners, suppose each bit's conditional error is at most $\eta$. A union bound makes wrong-code probability at most $\beta=\min(1,2\eta)$, without assuming independent errors within the pair. An absent code then has probability at most $\beta$, while a component of weight at least $w_*$ gives its correct code with probability at least $(1-\beta)w_*$. For independent groups, if $\beta\leq w_*/8$, threshold empirical code frequencies at $w_*/2$. Exponential Markov at parameter $\log2$ bounds an absent code's upper tail by $e^{-nw_*/8}$; the usual lower multiplicative bound for mean at least $7w_*/8$ is at most $e^{-nw_*/16}$. The four-code error is therefore at most $4e^{-nw_*/16}$, so

```math
n\geq\left\lceil\frac{16}{w_*}\log\frac4\delta\right\rceil,
\qquad \eta\leq w_*/16
```

suffices. Weights themselves have the additive bias-plus-frequency bound $\beta+\sqrt{\log(8/\delta)/(2n)}$. At $w_*=1/3,\delta=.05$, the stated sufficient support design uses 211 groups, 422 endpoints and $\eta\leq1/48$. This concerns a different four-inventory catalogue from the three-node fixed-calibration example in the moment source; their numerical budgets are not interchangeable. [CAL-G129]

For $0<w_*\leq1/2$, the dependence on the rare weight cannot disappear: even an oracle that reveals every true group label has overlap $(1-w_*)^n$ between a pure component and a mixture adding weight $w_*$. Two-sided error at most $\delta$ therefore requires $n\geq\log(1/(2\delta))/[-\log(1-w_*)]$. Additional endpoints within an already drawn group cannot outperform that label oracle. Calibration can create an exact collision: pure $A$ under rates $(1,0),(\epsilon,1)$ gives codes $10,11$ with weights $1-\epsilon,\epsilon$, just like the ideal mixture of $A$ and $A+B$. This gives an obstruction when the allowed error reaches the rare weight, leaving a constant-factor gap from the sufficient bound. Finally, all corner commands reveal only the minimal positive-support antichain: $A$, two copies of $A$, and $A+AB$ agree there, whereas half rates give effect probabilities $1/2,3/4,5/8$. Ordered corner codes do not recover arbitrary multiplicities. [CAL-G129]

For the two oracle hypotheses in the rare-label comparison, the simultaneous-error requirement has a sharper exact value. Let H₀ produce only label A and let H₁ produce B independently with probability w∈(0,1/2] in each of n groups. The common all-A observation has H₁ probability m=(1−w)ⁿ. A test declaring H₁ there with probability t has H₀ error t; even if it correctly declares H₁ whenever B occurs, its H₁ error is m(1−t). Minimizing their maximum gives t=m/(1+m) and common error m/(1+m). Thus, for 0<δ<1/2, both errors can be at most δ exactly when (1−w)ⁿ≤δ/(1−δ), or n≥log((1−δ)/δ)/[−log(1−w)]. At w=1/3 and δ=1/20, (2/3)⁷>1/19≥(2/3)⁸, so this two-hypothesis oracle requires eight groups, whereas the weaker 2δ overlap bound above requires six. This is sharp only for the stated pair and randomized oracle test; it is a necessary bound, not a sufficient design for recovering every four-label support from noisy endpoints. The finite enumeration in the control source was not executed; balancing the two displayed errors supplies the argument. [AFTER2634-FOURTH25-095](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/crossed-code-root-review/independent_controls.py#L138-L154)

A minimum-positive mixture weight greater than one half excludes two occupied labels, but does not make the remaining label identifiable under arbitrary calibration error. Compare a pure A world and a pure B world, using rates (1/2,1/2) for each of the two trials and independent Bernoulli outcomes within each world. Both give the uniform ordered law on 00,01,10,11. Their respective ideal corner codes are 10 and 01, and every bit has error one half. Each pure world has its sole weight equal to one and hence meets any stated floor w_*∈(1/2,1]. This extends the support-confounding discussion beyond the rare-mixture construction, but only at error allowance at least one half. It supplies neither a small-error obstruction for that large-floor regime nor a sharp calibration threshold. The finite source checks were read, not executed; the equality follows directly from the two fair-bit laws. [AFTER2634-FIFTH25-101](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/crossed-code-root-review/frontier_incorporation_controls.py#L7-L11) [AFTER2634-FIFTH25-101](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP04/t20-next-frontier-20261008/crossed-code-root-review/frontier_incorporation_controls.py#L27-L31)

### 2.15 Unknown common calibration leaves a primitive count signature

For pure unary counts, write $a=1-r(x)\in(0,1)$ at a fixed interior command. A held count $c_j$ has no-effect propensity $a^{c_j}$. Suppose two finite count mixtures have a common calibration within each world and their bounded-order grouped laws agree. The moment theorem identifies their nodes and attached weights. Sorting the distinct interior nodes matches the positive counts in increasing order; atom one records count zero separately. Equality $a^{c_j}=b^{d_j}$ gives a common positive rational ratio $d_j/c_j=\log a/\log b$. Write the first count vector as $c=dv$, with primitive integer $v$ of gcd one. Bézout coefficients $t_j$ with $\sum t_jv_j=1$ show that any proportional integer vector equals $ev$ for an integer $e>0$. Thus the identifiable positive signature is the primitive vector with its ordered weights; its actual dilation remains unknown. No gcd-one assumption about the actual inventory is learned from the data. The zero-only law is separate. [CAL-G155]

Under an exact-rational node contract, choose a denominator prime and take the signed valuations of all positive-count nodes. Their gcd-normalized absolute vector gives $v$ under the common-power promise. Bézout coefficients then reconstruct the base $u=\prod_j z_j^{t_j}$; verify $0<u<1$, ordered positive integral exponents, and every equation $z_j=u^{v_j}$. These checks establish membership, not just a plausible ratio. Atom one must be excluded from this positive-count decoder. Arbitrary real calibration and rational mixture weights do not make node values rational. [CAL-G155]

Let $w_0$ be the zero-count weight and $F(t)=w_0+\sum_jw_jt^{v_j}$. If any positive component is present, $F$ is continuous and strictly increasing on $[0,1]$, even if its derivative vanishes at zero. At actual scale $d$, the mean curve is $F((1-r(x))^d)$. Its inverse determines $u(x)=(1-r(x))^d$, hence every mixed-command held-group kernel once $v,w$ are fixed. A candidate dilation $e$ has the only possible calibration $r_e(x)=1-u(x)^{1/e}$. With count bound $M$, only $e\leq\lfloor M/\max v_j\rfloor$ remain. A uniform command-error band must be checked on the whole curve, not at a convenient point. At one command a feasible rate can be extended by endpoint-fixed monotone linear interpolation within the band; this does not establish feasibility of an arbitrary entire proposed curve. [CAL-G155]

For two candidate scales $d<e$, put $x(u)=1-(u^d+u^e)/2$ and candidate rates $1-u^e,1-u^d$. Both induce the same common base $u^{de}$, with calibration errors $\pm(u^d-u^e)/2$. Their maximal absolute error is

```math
\theta(d,e)=\frac{e-d}{2e}\left(\frac de\right)^{d/(e-d)},
```

as follows by differentiating $u^d-u^e$. Below this radius, the command corresponding to its maximizer separates the pure-scale absence intervals, and strict monotonicity of $F$ preserves their separation. For scales $1,\ldots,D$, the last adjacent pair determines the threshold described in §2.16. This transfers a population identification threshold; the sampling gap is transformed by $F$ and cannot be copied unchanged from pure counts. If $D=1$, there is no remaining scale choice. At actual gate rate zero all counts have no effect; at rate one only count zero has no effect. Endpoint preservation without continuity and strict monotonicity can give a step map with no interior rate and destroy the argument. Component-specific calibrations can likewise collapse distinct counts to one node. [CAL-G155]

The review source also distinguishes this exact identification from finite halting identification under arbitrary-valid approximation replies at one fixed command. A direct witness makes the issue explicit. Fix $0<t<1$ and equal weights at primitive counts $(1,2)$ with absence base $t$. Compare primitive counts $(N,2N+1)$ with base $t^{1/N}$. The latter nodes are $(t,t^{2+1/N})$, tending to $(t,t^2)$, and $\gcd(N,2N+1)=1$. Every finite collection of grouped probabilities converges; positive-error replies centered on the limiting rational probabilities, for rational $t$, can therefore also be valid for a sufficiently large alternative. Endpoint-preserving homeomorphisms can realize each required base at the single fixed command. A uniformly halting exact procedure would give the same answer on that finite transcript in two different primitive-signature worlds. This is an explicit expository realization of the review's stated fixed-command obstruction, not a claim to have received its unselected author implementation. Additional commands are a different contract. The review's historical precision corrections, feasibility-fixture correction, and bounded controls retain their own evidence scope in §11. [CAL-G155]
Quantitative promises can nevertheless make the primitive signature recoverable from finitely many noisy groups. Let known integers M≥3 and C≥1 bound the counts and the number of distinct mixture components, and let a known rational 0<w≤1 bound every nonzero component weight below, including the zero-count weight if present. At command 1/M assume a common fixed actual success rate a∈[1/(2M),3/(2M)]. Draw one count independently for each group and retain it for R=2C conditionally independent no-hit Bernoulli repetitions with mean (1−a)^J. Put ε=1/(32M²), Δ=(w/2)ε^(2C)/4^C and τ=Δ/8. For 0<δ≤1/2, a finite rational-grid estimator recovers the primitive positive-count vector and zero-presence flag with probability at least 1−δ whenever n≥32Δ^(−2)log(4C/δ) groups are observed. Thus 2Cn endpoints suffice, with n≥2^(24C+7)M^(8C)w^(−2)log(4C/δ). This includes the zero-only mixture with empty positive vector. [Stable grouped invariants, §§1–2](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants/RESULT.md#L5-L34)

The separating geometry is arithmetic rather than a noisy rank test. With t=1−a, all nodes t^j lie in [1/8,1], and distinct nodes in one eligible world are separated by at least 1/(16M). If two eligible supports have Hausdorff distance h<ε, their unique near matching preserves order and the zero atom. For matched positive counts j_i,ℓ_i and u=−log t, v=−log s, the logarithm bound gives |j_i u−ℓ_i v|≤8h. Consequently |j_iℓ_k−j_kℓ_i|u≤16Mh<u, so the integer determinant vanishes; all positive count ratios and their gcd-normalized vectors agree. Conversely, different primitive targets are separated by ε. For weights at least w/2, a squared polynomial vanishing on the other support has degree at most 2C, expectation at least (w/2)ε^(2C) on a separated atom and coefficient absolute sum at most 4^C. Since the constant moments cancel, some moment of order 1,…,2C differs by at least Δ. [Stable grouped invariants, §§2–3](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants/RESULT.md#L36-L95)

The estimator enumerates nonempty count supports of size at most C, rational weights with denominator Q=⌈32C/Δ⌉ and floor w/2, and survival values 1−3/(2M)+h/(MQ), h=0,…,Q. Rounding the true weights and survival value yields a candidate whose moment error is at most 4C/Q≤τ. For a group with S no-hit endpoints, the falling-factorial statistic (S)_r/(2C)_r is bounded in [0,1] and has mean equal to the r-th mixing moment. Hoeffding and a union bound therefore control all 2C coordinates with failure probability at most 4C exp(−2nτ²). On that good event a minimum-discrepancy candidate is within 3τ<Δ of the true panel, forcing the same primitive target. The finite search uses rational arithmetic; for rational δ, choosing an integer B with 2^B≥4C/δ and n=⌈32Δ^(−2)B⌉ avoids exact evaluation of a logarithmic ceiling. [Stable grouped invariants, §§4–5](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants/RESULT.md#L97-L145)

This result does not recover an absolute count scale: the permitted calibration band still admits the adjacent pure-count aliases, whose primitive vector is (1). Nor does its support budget automatically give a weight-accuracy guarantee. The polynomial order is in the numerical M at fixed C,w, not in its binary input length, and the exhaustive grid may be enormous. Independent groups, retained counts, conditionally independent repetitions and one common fixed rate are substantive premises; drift, component-specific rates, within-group resampling or shared random gates can break them. Without a weight floor rare components cannot be uniformly detected, and without a count ceiling saturation can hide different primitive vectors. These restrictions explain why the theorem does not contradict the unbounded fixed-command approximation obstruction above. No practical runtime, optimal rate, physical experiment or new kernel verification follows. [Stable grouped invariants, §§6–7](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants/RESULT.md#L147-L163)

The independent stable-grouped review also gives a separately budgeted matched-weight extension. Retain the preceding known count ceiling M≥3, component bound C≥1, positive weight floor w, shared static interior calibration, held-count conditional independence and independent groups. For requested rational accuracy α>0 and confidence parameter 0<δ≤1/2 set A=(32M)^(C−1), B=C(16M)^(C−1), ε=min(1/(32M²),α/(2B)), D=(w/2)ε^(2C)/4^C and τ=min(D/8,α/(6A)). Use the same rational-grid construction with Q=ceil(4C/τ), and n≥log(4C/δ)/(2τ²) independent groups of 2C repetitions. Rounding the weights and survival value gives moment error at most τ; simultaneous factorial-moment concentration and minimum-discrepancy selection then put the chosen population moments within 3τ of the true ones. Since 3τ<D, the squared-annihilator argument forces Hausdorff distance h<ε, with unique rank matching, the same primitive count vector and the same zero flag. For a true support of size s, its Lagrange indicator polynomial has coefficient absolute sum at most (32M)^(s−1)≤A and derivative at most (s−1)(16M)^(s−1)≤B. Comparing moments costs at most 3Aτ and moving the matched nodes costs at most Bh, so each matched weight, including a present zero-count mass, differs by at most 3Aτ+Bh≤α. For s=1 the derivative is zero. This recovers approximate weights with an additional accuracy-dependent budget, not exact arbitrary real weights or the hidden absolute count dilation. The promises are not learned from the same data, the grid need not be efficient, and the review’s reported finite controls and synthetic histogram are not a physical experiment or a new execution here. [After4134 sixth25 source129, lines21–77](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants-review/REVIEW.md#L21-L77) [After4134 sixth25 source129, lines91–111](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants-review/REVIEW.md#L91-L111)

The separate negative controls make two missing-premise failures exact. A pure count-one law and (1−ε)δ₁+εδ₀ can be coupled so that a whole retained-count group differs only when the rare zero label is drawn. Their n-group total variation is at most nε, independently of the within-group length, while every positive-count weight can remain at least 1/2. A floor only on positive counts therefore cannot recover zero presence uniformly; replacing zero by count two gives the analogous support obstruction. A count ceiling is independently necessary for the stated uniform budget: at one fixed survival t∈(0,1), compare pure count n with the equal mixture on {n,n+1}. One R-repeat group's total variation is at most R(1−t)tⁿ/2, and G independent groups give at most GR(1−t)tⁿ/2. The primitive vectors are (1) and (n,n+1), the component number is at most two and the weight floor can stay 1/2. Thus this control removes the count ceiling without changing the actual calibration, unlike the earlier changing-calibration approximation example. With a fixed ceiling but no quantitative interior window, the equal mixtures on {1,2} and {1,3} instead approach the same all-no-hit or all-hit finite record as the common success rate approaches an endpoint. These are population-law couplings and limiting arguments, not observations or an impossibility of positive-error recovery under the full promises. [After4384 ninth25 source 200, lines 5–13](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants/NEGATIVE_CONTROLS.md#L5-L13)

The window alone also cannot replace shared calibration or the grouped process. For M≥3 put u=1−1/(3M). Equal weights on counts {1,2} with common survival u³ yield scalar nodes {u³,u⁶}; equal weights on {1,3} with component survivals u³,u² give those same nodes. Both success rates lie in [1/(2M),3/(2M)], yet the primitive vectors differ and all held conditionally independent grouped laws coincide. Separately, resampling an equal {1,2} mixture before every endpoint at survival t=1−1/M gives iid no-hit mean s=(t+t²)/2. A pure count-one world with survival s has exactly the same endpoint process and success rate 1−s=3/(2M)−1/(2M²) inside the window. Artificial grouping cannot recover the missing conditional powers. Holding the count but repeating one conditional Bernoulli draw throughout the group is another failure: every normalized factorial statistic has expectation m₁ rather than m_r, and the mean-matched pure world has the same constant-word group law. Thus latent retention and conditional repetition independence are distinct obligations, neither supplied by a sample-size formula. The separately budgeted weight theorem and the distinction between primitive and absolute counts remain unchanged. [After4384 ninth25 source 200, lines 15–39](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/stable-grouped-invariants/NEGATIVE_CONTROLS.md#L15-L39)

### 2.16 Static calibration uncertainty: identification and sampling have different thresholds

Consider a pure unary count $j$ and an unknown static, nondecreasing, endpoint-preserving calibration $r:[0,1]\to[0,1]$ satisfying $|r(x)-x|\leq\eta$. At command $x$, a fresh endpoint has no-effect probability $(1-r(x))^j$. The same map is used throughout one world, while competing worlds may have different maps. Only endpoint outcomes and chosen commands are observed. All adaptive extensions below assume that, conditionally on past observations and the next command, the endpoint has this fresh response law. [CAL-G137]

For adjacent counts $k,k+1$, put

```math
b=\frac{k}{k+1},\qquad t_*=b^{k+1},\qquad s_*=b^k,
\qquad \eta_k^*=\frac{s_*-t_*}{2}
=\frac1{2(k+1)}\left(\frac{k}{k+1}\right)^k.
```

This is the sharp radius for uniform finite-budget identification. To prove the obstruction, parametrize commands by

```math
x(u)=1-\frac{u^{k+1}+u^k}{2},\quad
r_k(x(u))=1-u^{k+1},\quad r_{k+1}(x(u))=1-u^k,
\quad 0\leq u\leq1.
```

The resulting maps are continuous strictly increasing endpoint-preserving maps of $x$. Their errors are $\pm u^k(1-u)/2$, maximized at $u=b$, while both no-effect laws equal $u^{k(k+1)}$. At $\eta\geq\eta_k^*$, therefore, one fixed pair of worlds agrees at every command. A common policy seed and common fresh uniform variables couple every subsequent action and outcome, including stopping. No adaptive, randomized or infinitely continued endpoint protocol can give unconditional error below $1/2$ in both worlds. The construction is static; it does not choose a new calibration after each observation. [CAL-G137]

If $\eta<\eta_k^*$, use $x_*=1-(t_*+s_*)/2$. With $a=(t_*+s_*)/2-\eta$ and $b'=(t_*+s_*)/2+\eta$, the possible count-$j$ absence means lie in $I_j=[a^j,(b')^j]$. Since $a>t_*$, $b'<s_*$ and $t_*^k=s_*^{k+1}$, the adjacent gap $g=a^k-(b')^{k+1}$ is positive. Classifying an empirical mean by the midpoint of that gap has error at most $e^{-Ng^2/2}$. For a catalogue $0,\ldots,M$, $M\geq2$, use the last pair $k=M-1$. All intervals are disjoint: $a^j/(b')^{j+1}$ decreases with $j$, and the positive gaps satisfy

```math
g_{j+1}=a g_j-(b'-a)(b')^{j+1}<g_j.
```

Here $I_0=\{1\}$. A single empirical mean and ordered midpoints recover the count with error at most $2e^{-Ng^2/2}$, with no union factor $M$. Conversely the last pair already gives the all-command ambiguity, proving the catalogue threshold. The catalogue $\{0,1\}$ is special: command one distinguishes the counts deterministically under endpoint preservation. [CAL-G137]

Approaching the threshold can be costly. Interpolate each boundary calibration with the identity in proportion $\eta/\eta_k^*$. The two interpolated maps are within the smaller band, and each is at distance at most $\eta_k^*-\eta$ from its boundary map. The functions $(1-r)^k,(1-r)^{k+1}$ have Lipschitz constants $k,k+1$ in $r$. Their difference is consequently at most $(2k+1)(\eta_k^*-\eta)$ uniformly in commands. Coupling adaptive trials until their first disagreement gives total variation at most $N$ times that bound. Two-sided error $\delta<1/2$ therefore needs $N\geq(1-2\delta)/[(2k+1)(\eta_k^*-\eta)]$. This establishes divergence of fixed budgets, not a sharp rate or an expected-stopping theorem. Also $\eta_k^*\sim1/(2ek)$ while the common absence probability at the extremal command is $b^{k(k+1)}=\exp(-k+O(1))$. The command that maximizes tolerance can generate exponentially rare information. [CAL-G137]

There is a stronger sampling obstruction below this identification threshold. Let $r_k^*,r_{k+1}^*$ be the boundary maps above, with signed deviation $d(x)\geq0$, and clip them to

```math
\widetilde r_k(x)=\min(r_k^*(x),x+\eta),\qquad
\widetilde r_{k+1}(x)=\max(r_{k+1}^*(x),x-\eta).
```

These remain continuous increasing endpoint-preserving static maps. Where $d\leq\eta$, the endpoint laws agree. Elsewhere their nonnegative absence difference is at most $(1-x-\eta)^k$. The parameterization gives $d\leq x/(2k+1)$: it is equivalent to $u^k[(k+1)-ku]\leq1$, whose left side increases to one because its derivative is $k(k+1)u^{k-1}(1-u)$. Thus $d>\eta$ implies $x+\eta>2(k+1)\eta$, and the one-trial difference is at most $e^{-2k(k+1)\eta}$ for every command. The same adaptive coupling proves

```math
N\geq(1-2\delta)e^{2k(k+1)\eta}.
```

Above the sharp threshold, the exact indistinguishability result is stronger. This inequality below it isolates an exponential sampling cost without confusing a static nuisance map with a time-varying adversary. [CAL-G134]

A complementary upper bound determines the polynomial scale. For a catalogue through $M\geq2$ and $\eta\leq1/(16M)$ choose $x=\max(1/M,8M\eta)\leq1/2$, $A=1-x-\eta$, $B=1-x+\eta$. Then $\eta\leq x/(8M)$ and

```math
g=A^{M-1}-B^M
=B^{M-1}\left[(1-2\eta/B)^{M-1}-B\right]
\geq\frac{x}{2}B^{M-1}
\geq\frac{x}{2}e^{-2(M-1)x}.
```

The first bound uses $(1-z)^j\geq1-jz$, $B\geq1/2$, and $x-(4M-3)\eta\geq x/2$; the second uses $B\geq1-x$ and $\log(1-x)\geq-2x$. Earlier count gaps are larger. The empirical-mean classifier therefore needs at most

```math
\left\lceil8x^{-2}e^{4(M-1)x}\log(2/\delta)\right\rceil
\leq\left\lceil8e^4M^2e^{32M(M-1)\eta}\log(2/\delta)\right\rceil.
```

At fixed $0<\delta<1/2$, a sequence of error bands admits uniform polynomial budgets in $M$ exactly when $\eta_M=O(\log M/M^2)$. Necessity follows by taking logarithms in the last-pair lower bound; sufficiency follows from this upper bound, since that error scale is eventually below $1/(16M)$. The usual $M^{-2}$ tolerance allows quadratic-order bounds, logarithmically larger tolerances still allow some polynomial order, and tolerances of order $M^{-1}$ may allow identification while requiring exponential budgets. Constants and optimal polynomial exponents are not settled here. These are pure-count, static-band, fresh-endpoint results, not arbitrary mixture or expected-stopping classifications. [CAL-G134]

### 2.17 Arbitrary adaptive root rates and the total-count exponent

Allow the fixed-histogram experiment of §2.12 to choose arbitrary exact root-specific rates and issued profiles at every trial. A numerical rate is shared across occurrences involving that root; individual occurrences cannot be separately addressed. Let $r\geq2$ be fixed, let the known total count bound be $L\geq r+1$, and set $k=\lfloor(L-1)/r\rfloor$. Construct $H_0$ with $k$ singleton routes at every root and $H_1$ by adding one route supported on all roots. Let every occurrence emit the whole nonempty effect catalogue. Counts are $rk,rk+1\leq L$, and the full observed endpoint remains binary, empty or the whole bundle. At proper issued profiles the laws agree. At the full profile put $u_i=1-a_i$, $z=\prod a_i$; their no-effect probabilities are

```math
q_0=\prod_i u_i^k,\qquad q_1=q_0(1-z).
```

If any $a_i=0$ or one, the laws agree. The latter fact uses the singleton baseline at **every** root. For interior rates, $\log t\leq t-1$ gives

```math
\operatorname{KL}(\operatorname{Ber}(q_0)\Vert\operatorname{Ber}(q_1))
\leq\frac{q_0z^2}{(1-z)(1-q_1)}.
```

Use $1-z\geq u_2$ and $1-q_1\geq1-u_1^k=a_1\sum_{j=0}^{k-1}u_1^j\geq k a_1u_1^{(k-1)/2}$, the last inequality being arithmetic-geometric mean. The bound becomes

```math
\left[\frac{u_1^{(k+1)/2}a_1}{k}\right]
[u_2^{k-1}a_2^2]\prod_{i=3}^r[u_i^ka_i^2]
\leq C(r,k)
=\frac{2}{k(k+3)}\frac4{(k+1)^2}
 \left[\frac4{(k+2)^2}\right]^{r-2}.
```

Indeed the maximum of $u^\alpha(1-u)^b$ is at $u=\alpha/(\alpha+b)$ and is at most $[b/(\alpha+b)]^b$. This also covers $k=1$ and the empty product when $r=2$. No positive rate-uniform variance floor is assumed. [CAL-G142]

For a common randomized adaptive policy using a fixed budget $N$, conditional action selection contributes zero relative entropy; each fresh endpoint contributes at most $C(r,k)$. Factoring transcript likelihoods and taking conditional expectations gives $\operatorname{KL}(P_0^{\rm tr}\Vert P_1^{\rm tr})\leq NC(r,k)$. If both histograms must be reported correctly with probability at least $1-\delta$, the event of reporting $H_0$ and the log-sum inequality give the lower bound $\operatorname{kl}(1-\delta,\delta)$ on transcript KL. Consequently

```math
N\geq\frac{k(k+3)(k+1)^2(k+2)^{2r-4}}{2\,4^{r-1}}
(1-2\delta)\log\frac{1-\delta}{\delta},\qquad 0<\delta<\tfrac12.
```

For $\delta\leq1/4$, this is $\Omega(k^{2r}\log(1/\delta))$. Section 2.12's upper bound uses the **total** bound $K=L$, not the per-root $k$, and its menu is contained in this enlarged menu. With fixed $r$ and fixed effect-catalogue size, the worst-case fixed-budget order is therefore $\Theta(L^{2r}\log(1/\delta))$ in the small-error range. The narrower unguarded one-effect class uses $2^r-1$ masks and has the same lower exponent. This comparison is on the same fixed-histogram class, not an arbitrary trial-resampled mixture class. [CAL-G119] [CAL-G142]

The failed shortcuts explain the hypotheses. An unbalanced pair with singleton baseline only at root one can be probed by turning every other root fully on: it reduces to adjacent unary counts and does not force the exponent $2r$. Bernoulli variance tends to zero at both rate boundaries, invalidating a constant-variance denominator. With one shared random gate per root, duplicates instead collapse: for $r=2,k=2,a_i=1/2$, both no-effect probabilities are $1/4$, whereas independent occurrences give $1/16,3/64$. Separately addressable routes or internal route-success readouts change the instrument. Setting rate zero is not deleting an issued root when guards are present. Finally, binary KL tends to zero as $\delta\uparrow1/2$, so the logarithmic comparison is not uniform there; a fixed-budget chain is not an unproved expected-stopping theorem. [CAL-G141]
### 2.18 Interaction supports identify counts under a common separable calibration

Now allow each root $i$ one unknown static continuous strictly increasing endpoint-preserving map $r_i:[0,1]\to[0,1]$, shared across every occurrence and support containing it. Consider a fixed finite **unguarded**, one-effect inventory, independent across occurrences, with success probability $\prod_{i\in S}r_i(x_i)$ for a support $S$. Its entire no-effect response is

```math
Q(x)=\prod_{\varnothing\ne S\subseteq R}
 \left(1-\prod_{i\in S}r_i(x_i)\right)^{n_S}.
```

Zero-count factors are omitted, including at boundary commands. For interior values on $S$, let $x_T$ keep those values on $T\subseteq S$ and set other coordinates to zero. All these $Q(x_T)$ are positive. Boolean-lattice cancellation gives

```math
L_S(x_S)=\sum_{T\subseteq S}(-1)^{|S|-|T|}\log Q(x_T)
=n_S\log\left(1-\prod_{i\in S}r_i(x_i)\right).
```

The proof is the alternating coefficient calculation of §2.9: a support $U$ contributes precisely on masks containing $U$, and cancels unless $U=S$. The multiplicative version $E_S=e^{L_S}=\prod Q(x_T)^{(-1)^{|S|-|T|}}$ is often preferable for finite rational controls. A positive support has $L_S<0$ at every interior point; an absent one has $L_S=0$. Detecting this distinction from exact population numbers is not a generic equality test on approximate data. [CAL-G198]

Let two admissible worlds have the same entire $Q$. They have the same positive supports. For a positive $S$ put $c=n_S/n'_S$ and $\alpha_i=r'_i\circ r_i^{-1}$. Independent variation of actual coordinates gives

```math
\prod_{i\in S}\alpha_i(a_i)=H_c\left(\prod_{i\in S}a_i\right),
\qquad H_c(z)=1-(1-z)^c.
```

Sending every coordinate except $i$ to one yields $\alpha_i(a)=H_c(a)$. If $|S|\geq2$, keep two coordinates free to obtain $H_c(ab)=H_c(a)H_c(b)$. Since $H_c(a)/a\to c$ as $a\downarrow0$, division by $a$ and passage to the limit give $cb=cH_c(b)$, so $H_c(b)=b$ and then $c=1$. This differentiates only the explicit function $H_c$, not an unknown calibration. Every positive interaction thus identifies its count and every participating root's whole calibration map. No connectivity between different interactions is required. [CAL-G198]

Let $A$ be the union of positive supports of size at least two. The unary count at an anchored root $i\in A$ follows by division of $L_{\{i\}}$ by the known nonzero interior logarithm. Outside $A$, a positive unary count $n_i$ may be replaced by any positive integer $m_i$ with $r'_i=H_{n_i/m_i}\circ r_i$. An unused root's map is unrestricted. These are the complete remaining equivalences: necessity was proved above, and each displayed change preserves every factor, giving sufficiency. A convenient count-one representative for an isolated unary root is only a representative of its fibre, not an inferred actual count. [CAL-G198]

There is a population inverse using limits. First isolate $L_S$ on the open cube. For distinct $i,j\in S$, let the other coordinates tend to one and write $D_{ij}(u,v)=n_S\log(1-r_i(u)r_j(v))$. Then

```math
r_j(v)=\lim_{u\downarrow0}\frac{D_{ij}(u,v)}{D_{ij}(u,1)},
\qquad
n_S=\frac{L_S(x_S)}{\log(1-\prod_{i\in S}r_i(x_i))}.
```

The ratio tends to $r_j(v)$ because $\log(1-ab)/\log(1-a)\to b$ as $a\downarrow0$. Crucially, one must isolate the contrast before approaching the boundary: lower-order routes can make individual raw $Q$ values zero, so direct alternating arithmetic with boundary logarithms would be undefined. This functional inverse is not yet a finite-query Cauchy algorithm. [CAL-G198]

The model's exclusions are mathematically active. Two unary routes with identity calibration equal one with $H_2(x)=2x-x^2$. For a genuine $AB$ interaction, however, $H_2(ab)-H_2(a)H_2(b)=-2ab(1-a)(1-b)$; at half rates the two-route identity absence is $9/16$, while one route with the two transformed coordinate maps gives $7/16$. An $AB$ anchor cannot determine a unary $A$ count if those two supports are allowed different $A$ calibrations. Nor does own-input monotonicity imply coordinatewise calibration: for any $c>0$,

```math
r'_B(a,b)=H_c(b),\qquad
r'_A(a,b)=H_c(ab)/H_c(b)\quad(b>0),\qquad r'_A(a,0)=a
```

is continuous, strictly increasing and endpoint-preserving in each gate's own command, yet its product is $H_c(ab)$ and it changes the count scale. Joint continuity at $b=0$ follows from $H_c(z)/z\to c$ uniformly for $0\leq z\leq b$. At $c=2$, the explicit cross-talk map is $a(2-ab)/(2-b)$. Step calibrations taking only zero and one erase every positive multiplicity. [CAL-G198] [CAL-G199]

Finally, an $A$ route can Boolean-absorb $AB$ under shared bearer gates, while the independent-route absence $(1-a)(1-ab)$ differs from $1-a$. A fresh half-mixture of $A$ and $B$ has $Q=1-(a+b)/2$ and a strictly subunit isolated $AB$ contrast, despite having no $AB$ route in either inventory. The logarithm of a mixture is not the sum of fixed-support contributions. Guards evaluated on a full issued profile cannot be recovered by treating attenuation masks as new issued profiles. These countermodels explain why the theorem concerns a specified response factorization, not empirical certification of architecture or productive ownership. [CAL-G198] [CAL-G199]

### 2.19 Finite interaction panels: integer cuts and incidence rank

A positive support $S$ with $|S|\geq2$ has a finite count witness even when its coordinate maps are unknown. Choose two strictly ordered interior commands on each of distinct roots $i,j\in S$; hold other roots of $S$ at fixed interior commands. Four isolated contrasts have the form

```math
Z_{pq}=(1-Ka_pb_q)^n,
\quad 0<a_1<a_2<1,\quad0<b_1<b_2<1,\quad0<K\leq1.
```

Each contrast itself uses masks; at most $4\,2^{|S|}$ raw probability evaluations suffice before merging repetitions. For real $m>0$ let $P_m(p,q)=1-Z_{pq}^{1/m}$ and $\Delta(m)=P_m(1,1)P_m(2,2)-P_m(1,2)P_m(2,1)$. Then

```math
\operatorname{sign}\Delta(m)=\operatorname{sign}(m-n).
```

Here is the strict proof. For $c=n/m$, set $e_c(z)=zH'_c(z)/H_c(z)$. With $t=-\log(1-z)$,

```math
e_c(z)=c\frac{e^t-1}{e^{ct}-1},\qquad
\frac{d}{dt}\log e_c=\frac{f(t)-f(ct)}t,
\qquad f(s)=\frac{s}{1-e^{-s}}.
```

Since $f'(s)=[1-(1+s)e^{-s}]/(1-e^{-s})^2>0$, $e_c$ decreases for $c>1$ and increases for $c<1$. The mixed derivative of $\log H_c(Ke^{u+v})$ has strict sign $1-c$. Integrating over the nondegenerate rectangle with corners $\log a_p,\log b_q$ proves that the log of the diagonal-product ratio has that sign. Exponentiation proves the determinant claim, and at $c=1$ the matrix is the rank-one product $Ka_pb_q$. [CAL-G196]

Under certified population Cauchy access, this is an effective integer decoder **with a positive-support promise**. Positive raw probabilities permit products and quotients by refining until each denominator has a positive lower bound. Evaluate only half-integers $m=k+1/2$: then $Z^{1/m}$ is the nonnegative $(2k+1)$st root of $Z^2$, computable by rational interval bisection. The determinant is never zero at such a cut, so refinement eventually certifies its sign. A positive sign says $n\leq k$, a negative sign $n\geq k+1$. Doubling $k=1,2,4,\ldots$ finds an upper bound, followed by integer binary search. Finitely many distinct commands suffice, but the needed precision and number of refinements have no uniform bound. If $n=0$, all contrasts are one and every determinant is zero; this procedure does not decide absence. An exact-rational probability input could decide equality directly, but rational nominal commands do not guarantee rational probabilities under arbitrary calibration. [CAL-G196]

<a id="after3134-ninth25-uniform-interaction-absence"></a>

The corrected calibrated family in the grouped-information checkpoint gives a quantitative obstruction to turning positive support decoding into an always-terminating exact absence decision. Let the command coordinates be x,b in [0,1] and write u=1−x. An AB-absent world with one unary A route and response r_A(x)=x has survival law Q∞(x,b)=u. For each integer N≥1, instead take N independent unary A routes and one AB route, with the common A response r_A,N(x)=1−(1−x)^(1/N) and B response r_B(b)=b. These are continuous strictly increasing endpoint-preserving calibrations, and the independent-route product gives Q_N=(1−r_A,N)^N(1−r_A,N b)=u(1−b)+b u^(1+1/N). Thus sup_(x,b)|Q_N−Q∞|=max_(0≤u≤1)(u−u^(1+1/N))=(N/(N+1))^N/(N+1)≤1/(N+1), which tends to zero. The initial factor u is essential; omitting it changes the boundary values and the model. Suppose a deterministic procedure always terminates and decides exact AB presence from arbitrary-valid population Cauchy replies at rational commands, with every requested error strictly positive. Run it on Q∞ using exact rational answers. Its terminating transcript contains only finitely many error requests, so N can be chosen with the displayed uniform error below every requested tolerance. The same finite answers are then valid for Q_N and can be extended to a valid name of that law. Adaptivity produces the identical transcript and decision, although one world has an AB route and the other does not. This is an exact-decision obstruction in the unbounded-count, unknown-calibration class, not equality of the full population response functions. It neither contradicts the promised positive-support decoder nor settles randomised decision, semidecision variants, empirical sampling, physical realizability, or models with additional count, calibration or separation bounds.

Source: research/t20-live-20261009/checkpoints/CP05/READ_FIRST.md, lines 7–41. SHA256 02ceb29912c80be45981481fb3a36ff3860e5c406b29f4264e653443ba58246f; blob 67844d16f3d4abe37ec0730020537beff1d15e56; bytes 6870.

The later calibrated-prose reconciliation reports a stronger absence obstruction for arbitrary valid pointwise Cauchy names and unbounded nuisance counts. Its alternative oracle is fixed independently of the procedure's random seed, and its threshold-event argument is reported to cover almost-sure halting without a uniform stopping bound, even when a common Lipschitz bound for the observable response is known. The report expressly retains exact distinction of the full laws and positive semidecision, and separates a modulus for the observable response from one for the hidden calibration. This is a reported extension beyond the deterministic finite-transcript argument above. The admitted reconciliation does not reproduce the randomized proof, specify a numerical error guarantee, or supply the Lipschitz constant, so this paragraph records its claimed scope rather than independently establishing those details or an empirical guarantee. [AFTER3384-SOURCE152-CORRECTION](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/root_math/calibrated_prose/REPORT.md#L19-L25)

Strict determinant signs need not have a uniform positive numerical margin, even at one fixed half-integer cut. Take count n=3, trial cut m=3/2, and true-rate levels a=b=(ε,2ε), with 0<ε≤1/4. The inferred entries are H₂(a_i b_j)=2a_i b_j−(a_i b_j)². Writing t=ε², the resulting matrix is [[2t−t²,4t−4t²],[4t−4t²,8t−16t²]], whose determinant is −8t³=−8ε⁶. Every panel is nondegenerate and the sign is strictly negative, yet its magnitude tends to zero. This supplies a concrete reason that strict sign certification at each instance does not supply a single positive absolute determinant gap across admissible calibration panels. It does not by itself prove a runtime lower bound or invalidate the terminating certified-interval procedure. The source requests sixteen dyadic instances; the polynomial identity establishes the displayed whole family without running them. [AFTER2634-TENTH25-233](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP05/t20-next-frontier-20261008/historical-mathematical-transport-review/independent_controls.py#L114-L123)

Once the count is known, the panel gives ratios such as $a_2/a_1$ and $b_2/b_1$. Reciprocal rescaling of the two factors preserves its products and can be extended by endpoint-fixed increasing interpolation. Absolute factors and unsampled values therefore require more information. For several known positive supports, this remaining finite freedom has an exact linear description. Assume a **known complete** positive-support set $\mathcal E$, known counts, and finitely many ordered interior levels $x_{i,l}$ on every participating root. Zero masks are permitted; unit commands are excluded for now. Invert each contrast to get

```math
P_S(x_S)=1-E_S(x_S)^{1/n_S}=\prod_{i\in S}r_i(x_i).
```

The base values $u_i=r_i(x_{i,1})$ give base products $p_S$. Varying one coordinate on any incident support gives ratios $\rho_{i,l}=r_i(x_{i,l})/u_i$. The ratios must agree across overlapping supports under the shared-calibration premise. Form the matrix $A$ with unsigned incidence rows $1_S$, adding a unit row for each independently established actual-base anchor. With $y_i=\log u_i$, the retained equations are

```math
Ay=b,\qquad y_i<-\log\rho_{i,m_i},
```

where $b$ contains logarithms of base products and anchors. Raw $\log Q$ is not this linear record; the known-count root transformation is essential. [CAL-G227]

Every equivalent sampled array is exactly $z'_{i,l}=e^{v_i}z_{i,l}$ for $v\in\ker A$ with $e^{v_i}z_{i,m_i}<1$. Necessity follows from equality of within-root ratios and base products. For sufficiency, interpolate linearly through $(0,0)$, every rescaled sample knot, and $(1,1)$. All slopes are positive. Each support product on the **whole finite interior/zero grid** is unchanged, and hence so is every endpoint probability. Completeness of the support list is needed for this converse. Every feasible array has strictly positive slack, so small positive and negative multiples of every kernel direction remain feasible. Thus

```math
\operatorname{span}(F-F)=\ker A,\qquad
\dim F=|V|-\operatorname{rank}A.
```

All sampled values are determined exactly at full column rank. A particular root is determined exactly when its unit vector lies in the row space; the same criterion with $h$ identifies the monomial $e^{h^Ty}$. These are ordinary linear-fibre facts on an open real domain. [CAL-G227]

For one $AB$ support, the kernel is reciprocal scaling. The triangle $AB,AC,BC$ has determinant $-2$ and gives $u_A=\sqrt{p_{AB}p_{AC}/p_{BC}}$ and cyclic formulas. Supports $AB,ABC$ identify $u_C=p_{ABC}/p_{AB}$ while leaving reciprocal freedom in $A,B$. A connected star $AB,AC$ retains $(1,-1,-1)$; connectedness alone is insufficient. For pair supports, equations are $v_i+v_j=0$. Each connected bipartite component contributes one alternating parameter, whereas an odd cycle forces it to zero; an actual anchor removes the bipartite parameter. For larger supports ordinary incidence rank, not pair-graph intuition, governs the answer; all four triples on four roots give the full-rank matrix $J-I$. [CAL-G227]

This is a faithful use of the inherited fibre criterion in §§2.2 and 9.2, with a different parameter domain. Log calibration coordinates are not probability weights, and there is no automatic mass row. For $AB,AC$, $(1,-1,-1)$ has nonzero coordinate sum but is a genuine kernel direction. Scaling bases $(1/5,1/4,1/3)$ by $(6/5,5/6,5/6)$ preserves both products. Imposing an invented normalization would remove a real ambiguity. Adding $(1,1,1)$ as an observation row would instead measure a new total product. Likewise unsigned product incidence is different from signed difference incidence in an offset model. The historical probability-fibre proposition retains its mass premise; it is not literally instantiated with $y$. [CAL-G234] [CAL-G232]

At full rank a square row basis has a rational inverse, giving $u_i=\prod_j p_{B_j}^{(A_B^{-1})_{ij}}$ and the sampled values $\rho_{i,l}u_i$. Known-matrix rank is decidable by rational elimination. Positive rational powers of positive Cauchy inputs can be computed to any requested accuracy by root bisection and division. This proves pointwise computability under the oracle, not arbitrary-real consistency testing or a sampling guarantee. More interior levels only add ratios, leaving the same base kernel; even full rank does not identify the functions between samples. [CAL-G227]

The full finite-calibration report also bounds the acquisition panel needed for that rank description. For each participating root i choose one incident positive support S_i and m_i ordered interior levels. Retain every support’s base mask contrast and, for each of the other m_i−1 levels of root i, only the contrast varying i inside S_i. Before repeated commands are merged and the known value Q(0)=1 is omitted, this uses at most Σ_{S∈E}2^{|S|}+Σ_i(m_i−1)2^{|S_i|} raw population endpoint values. The first family determines all base products; division of each second-family product by its incident base product determines the within-root ratio. Shared coordinate calibration then gives every selected support product from those bases and ratios, so this compact record has the same equivalence fibre as the entire finite interior/zero grid under the known complete inventory. Unused coordinates outside the support union receive no sampled information and do not enter the rank count. This is a sufficient query-count bound, not a minimal panel or a number of noisy trials. Counts, absence of unlisted supports, the independent product law and common calibration remain supplied; additional count-recovery panels or unit-boundary commands change the acquisition contract. [After4634 fourth25 source 80, lines 5–19](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/finite-hypergraph-calibration-review/author_snapshot/RESULT.md#L5-L19) [After4634 fourth25 source 80, lines 23–46](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/finite-hypergraph-calibration-review/author_snapshot/RESULT.md#L23-L46) [After4634 fourth25 source 80, lines 60–77](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/finite-hypergraph-calibration-review/author_snapshot/RESULT.md#L60-L77)

### 2.20 Unary counts, safe boundary probes and uniform function representations

An interaction ratio can anchor a positive unary count without first knowing the absolute calibration. Suppose the interaction count has been recovered and supplies $\rho=a_2/a_1>1$ at two ordered commands. For a promised positive unary count $n$, solo absence values are $Z_l=(1-a_l)^n$. Define

```math
D(m)=1-Z_2^{1/m}-\rho(1-Z_1^{1/m}).
```

Then $\operatorname{sign}D(m)=\operatorname{sign}(m-n)$. With $c=n/m$, this is $H_c(a_2)-(a_2/a_1)H_c(a_1)$. The function $H_c$ is strictly concave when $c>1$, strictly convex when $c<1$, and vanishes at zero, so $H_c(z)/z$ respectively decreases or increases. The same nonzero half-integer cuts and doubling search recover $n$. The common calibration across unary and interaction supports is essential. Once $n$ is known, $a_l=1-Z_l^{1/n}$ gives an actual anchor for §2.19. If the unary count is zero the cuts all vanish; this fact alone does not rule out richer presence tests. [CAL-G236]

Unit commands provide such a stronger record. At $x_i=1$ and all other coordinates zero, $Q$ equals zero if the unary support is positive and one if it is absent. An enclosure of error below $1/4$ separates these cases; it is a gapped decision, not a generic approximate zero test. Suppose a positive interaction $S\ni i$ is promised. Recover its count and the required ratios by the finite-panel procedure. If unary $i$ is present, the preceding cut recovers its count and then $r_i(x)=1-Q_i(x)^{1/n_i}$ evaluates each desired interior point. [CAL-G226]

If unary $i$ is absent, set $x_i=1$. The reduced field on the other roots has positive raw probabilities at zero/interior commands and support multiplicities

```math
\widetilde n_T=n_T+n_{T\cup\{i\}}.
```

Routes containing $i$ lose one factor equal to one; distinct occurrences remain independent. The only possible empty-support contribution was the absent unary route, so no surely successful factor remains. Put $T=S\setminus\{i\}$, whose reduced count is positive. If $|T|\geq2$, recover $\widetilde n_T$ with its positive interaction panel. If $T=\{j\}$, decide unary $j$ at its corner, recover its count from the original interaction ratio if present, and use $\widetilde n_T=n_j+n_S$. Invert the reduced contrast to obtain $P_T=\prod_{j\in T}r_j(x_j)$ at fixed reference levels. Comparing the original contrast gives

```math
r_i(x_i)=P_S(x_i,x_T)/P_T(x_T).
```

Every denominator is positive. Finitely many requested points require finitely many distinct commands and terminating positive-count searches, without discovering the whole inventory or assuming a count ceiling. The stronger boundary record removes a reciprocal finite-interior gauge because endpoint-fixed interpolation does not preserve the added unit probes. It still does not identify unsampled function values. [CAL-G226]

An all-command population oracle supplies a further representation result. Suppose it accepts any rational command and requested precision, consistently for the same $Q$. The boundary construction evaluates $r_i$ at rational inputs after a reusable finite setup. For rational $0<\epsilon<1$, sample dyadic grids and obtain intervals $[l_j,u_j]$ of width at most $\epsilon/8$ for the calibration values, with exact endpoint intervals. Refine the mesh until

```math
\max_j(u_{j+1}-l_j)<\epsilon/2.
```

Monotonicity certifies that the whole cell lies within $[l_j,u_{j+1}]$. Continuity on the compact interval ensures termination: true adjacent increments eventually fall below $\epsilon/4$, and the two enclosure errors add at most $\epsilon/4$. No supplied modulus is used. Let $a_j=\max_{h\leq j}l_h$ and interpolate these rational nondecreasing knots. Both that polygon and $r_i$ lie in each certified cell enclosure, so uniform error is below $\epsilon/2$. The polygon

```math
g(x)=(1-\epsilon/4)a(x)+(\epsilon/4)x
```

is strictly increasing, endpoint-fixed, and within $\epsilon$ uniformly. Repeating for $\epsilon=2^{-k}$ gives a uniform Cauchy representation relative to the response oracle, also supporting inputs given by real Cauchy names. Later accuracies may require new commands; a fixed finite panel has not acquired an arbitrary whole function. There is no world-uniform mesh, precision, runtime or empirical sample bound. [CAL-G235]

A known total-count ceiling supplies another way to turn support absence into a gapped decision. Retain §2.18's finite known root set, fixed unguarded independent-occurrence model and shared continuous strictly increasing endpoint-fixed calibrations, assume sum_S n_S≤M, and allow certified population Cauchy queries at rational commands. Corner responses are zero or one and identify the inclusion-minimal positive supports. Let A be their union and B the remaining roots. Every positive support contains a minimal one, so none lies wholly in B. For a minimal support U, use half commands on U and zero elsewhere: Q_U=(1−p_U)^{n_U}, where p_U=product_{i in U} r_i(1/2). Refine to an upper enclosure u<1. Since 1−Q_U≤n_U p_U≤M p_U and p_U≤r_i(1/2), (1−u)/M is a positive coordinate lower bound on U. Taking maxima over incident minimal supports supplies lambda_i>0 on A. The empty-inventory and M=0 cases are decided separately by the promise and corner record. [CP-source 120](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/bounded-interaction-detection-review/independent_controls.py#L55-L83)

For nonempty T⊆A and H⊆B, alternate over half/zero masks on T and unit/zero masks on H. All raw probabilities are positive because no support lies wholly in B. The multiplicative cancellation already proved above isolates E_{T union H}=(1−product_{i in T} r_i(1/2))^{n_{T union H}}. It equals one for absence and is at most 1−product_{i in T} lambda_i for presence. The strict cut 1−(product lambda_i)/2 therefore decides each candidate by convergent interval arithmetic; H=empty must be included. This gives a terminating complete support procedure, not a generic approximate test of equality with one. Existing interaction and anchored-unary cuts then recover their positive counts. If k isolated positive unary roots remain with residual capacity B0, their complete count fibre is {m in positive integers^k: sum m≤B0}; every such tuple is realized by the coordinatewise unary gauge already described in §2.18. For k>0 this fibre is a singleton exactly when B0=k; for k=0 it is always the empty tuple. This is an ordinary argument reconstructed from the interval procedure and the preceding lemmas, not a claim that its bounded fixtures prove correctness for every Cauchy name. It supplies no world-uniform precision, runtime or empirical sample bound. [CP-source 120](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/bounded-interaction-detection-review/independent_controls.py#L84-L107) [CP-source 120](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/bounded-interaction-detection-review/independent_controls.py#L145-L225)

A different promise removes the count ceiling: suppose the positive supports of size at least two cover the entire known root set. At a fixed interior command, fairly refine the isolated intervals for every candidate interaction and recognize positivity whenever an upper endpoint falls below one. Each recognized positive count is recovered by the nonzero half-integer cuts and doubling search of §2.19. Under the cover promise, finitely many such discoveries cover all roots, and all intervening positive-count searches terminate. For each discovered support U with count n_U, 1−E_U^(1/n_U) is the product of its interior calibrations. A positive rational lower bound on this product is also a lower bound for each participating coordinate. The cover therefore supplies lambda_i>0 for every root. Every possible support S is then absent with E_S=1 or present with E_S≤1−product_{i in S} lambda_i, so the same strict-gap construction decides the entire support set. Every positive unary has an interaction anchor; the existing count cuts consequently recover all multiplicities without a supplied ceiling. [CP-source 106](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/bounded-interaction-detection-review/cover_discovery_controls.py#L46-L124)

This is instance-dependent finite recovery under the declared interaction-cover and observation promises. It does not discover unknown roots or decide that an interaction cover is missing. The empty-root case returns the empty inventory; on a noncovered nonempty root set the discovery search may continue without a certificate. The source's eighteen complete-world/name fixtures and eight bounded noncover checks are finite illustrations, not a new all-name execution result or a nontermination test. The bounded detector above permits isolated unary roots but needs M and retains their residual count fibre; the cover method trades that ceiling for a stronger structural premise. [CP-source 106](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/bounded-interaction-detection-review/cover_discovery_controls.py#L125-L138)

For one requested nonempty support T, the supplied positive-support information need cover only T, not every known root. Retain the fixed unguarded independent-occurrence model and shared endpoint-fixed increasing calibrations of §2.18. Suppose a finite supplied family of genuinely positive supports U has known exact counts n_U>0 and T is contained in their union. At a fixed interior command, multiplicative mask cancellation isolates E_U=(1−∏_{i∈U}r_i)^{n_U}. Certified interval refinement and the known count give a positive rational lower bound ℓ_U<1−E_U^(1/n_U)=∏_{i∈U}r_i. Since every factor lies in (0,1), this also bounds each participating coordinate from below. Set λ_i=max_{U∋i}ℓ_U for i∈T and g=∏_{i∈T}λ_i>0. The target contrast is E_T=1 when n_T=0, whereas n_T≥1 implies E_T≤1−∏_{i∈T}r_i≤1−g. Convergent enclosures therefore decide the target at the strict cut 1−g/2 without a target-count ceiling. The known supports and their counts are substantive inputs, not inferred from a finite silence. Uncovered roots outside T do not obstruct this local decision, while an empty or uncovered target lies outside this procedure’s contract. The selected three-root source requests four enclosure styles, partially covered examples and rejection before any query for uncovered targets; it was read, not executed. This local consequence neither discovers a missing cover nor decides other supports or supplies a uniform precision or sample bound. [AFTER2134-S6-130](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/bounded-interaction-detection-review/conditional_cover_controls.py#L22-L103)

### 2.21 Dependent within-route gates restore an exact count ambiguity

The preceding interaction theorem assumes a separable per-route success law. Its failure under dependent gates can be proved while retaining coordinate-only calibration and independence **between** routes. Start with $n\geq1$ independent product $AB$ routes, with absence $Q_n(a,b)=(1-ab)^n$. For every integer $m\geq n$, set $c=n/m\leq1$ and

```math
F_c(a,b)=H_c(ab)=1-(1-ab)^c.
```

This is a joint threshold CDF with margins $H_c$. It is grounded, continuous, has total mass one, and on the open square has mixed derivative

```math
\partial_a\partial_bF_c=c(1-ab)^{c-2}(1-cab)>0.
```

Integrating on compact rectangles proves nonnegative increments; boundary rectangles follow by continuity. Draw a threshold pair $(X,Y)$ from this fixed distribution and set gates to $1_{X\leq a},1_{Y\leq b}$. Each sample-path gate depends only on its own command. Take $m$ independent copies. Their endpoint absence is $(1-H_c(ab))^m=(1-ab)^n$ at every command. Composing $H_c$ with any baseline coordinate homeomorphism preserves all the stated marginal conditions. This is one common threshold probability space across commands, not separately chosen tables at each command. [CAL-G220]

Uniformizing margins identifies the established Joe copula:

```math
C_\theta(u,v)=1-\left[(1-u)^\theta+(1-v)^\theta
 -(1-u)^\theta(1-v)^\theta\right]^{1/\theta},
\qquad \theta=1/c=m/n\geq1.
```

The parameter direction matters. $F_c$ itself has nonuniform margins and is not the copula. The source's named-family identification rests on targeted primary software formula and generator inspections; the ordinary CDF proof above is self-contained. The original Joe paper was checked bibliographically there, not read in full, and no new external inspection is claimed here. [CAL-G220] [CAL-G222]

These alternatives have exactly the compatible count set $m\geq n$ under route independence and shared coordinate marginal maps, even if the joint law differs between routes. In the homogeneous case, equality of endpoint powers forces joint success $J=H_{n/m}(ab)$, and unit faces force both margins to be $H_{n/m}$. If $m<n$, put $c>1$ and $a=b=1-\epsilon$. The required neither-gate cell is $\epsilon^c[2-(2-\epsilon)^c]$, negative for sufficiently small positive $\epsilon$. For heterogeneous joint laws with the same margins, the face equation still forces those margins. Each route then has failure probability at most $2\epsilon^c$ by the union bound, so total absence is at most $2^m\epsilon^n$. The target is $\epsilon^n(2-\epsilon)^n$, larger when $m<n$ and $\epsilon<2-2^{m/n}$. This contradiction proves necessity; the homogeneous construction proves sufficiency. Occurrence-specific marginal maps or dependence between routes are outside this converse. [CAL-G220]

The probability-surface/CDF distinction is visible numerically without simulation. For $c=1/2,a=b=1/2$, the four gate cells are $1-\sqrt3/2$, two copies of $(\sqrt3-\sqrt2)/2$, and $\sqrt2-\sqrt3/2$, all positive; two such independent routes have absence $3/4$, matching one product route. In contrast, $H_2(ab)=2ab-a^2b^2$ is a legitimate intervention-indexed probability in $[0,1]$, but at $a=b=3/4$ the forced CDF table is $(207,33,33,-17)/256$. Its rectangle $(3/4,7/8]^2$ has mass $-41/4096$. Coordinatewise monotonicity is not the two-increasingness required of a joint CDF, and monotone marginal reparameterization cannot repair a negative rectangle. [CAL-G220]

The four-value determinant still selects $n$ on these endpoint data **under the separable model**. For the actual $m>n$ dependent alternative, the inferred per-route matrix is not rank one; the strict determinant rejects it from that narrower class. Neither a finite panel nor the full fresh endpoint law certifies factorization against the enlarged class. With fresh conditional sampling, equality of $Q$ extends to every adaptive endpoint transcript by coupling; with retained thresholds, a new joint observation becomes available, as the next section shows. This countermodel isolates within-route dependence, rather than duplicating the distinct shared-gate, cross-talk or support-specific-calibration failures. [CAL-G220] [CAL-G222]
### 2.22 Retained thresholds: a different joint record and its sampling cost

Holding an inventory does not mean holding its random gates. A retained-threshold experiment draws one vector of route thresholds, probes two commands on that same vector, and separately reads both endpoints without output carryover or state mutation. Freshly redrawing thresholds would give the product of endpoint marginals; repeating the same command on unchanged thresholds would merely repeat one bit. The additional record here is the cross-command joint law. Neither physical retention, reset, nor selectable true-rate coordinates is established by this mathematical specification. [CAL-G250]

A useful all-command statement explains what the new record can identify. Compare $n$ product $AB$ routes with $m$ independent routes having arbitrary within-route threshold laws, but common coordinate marginal maps. Equality of all fresh endpoint laws forces these maps on unit faces to be $H_c$, $c=n/m$. Let $J_l(a,b)$ be route $l$'s joint-success probability. Suppose the two-face retained law also agrees for every $a,b$. Then

```math
\prod_{l=1}^m(1-J_l(a,b))=(1-ab)^n,
\qquad
\prod_{l=1}^m[1-H_c(a)-H_c(b)+J_l(a,b)]
=(1-a)^n(1-b)^n.
```

Here is an explicit ordinary derivation of the small-command/AM–GM argument described in the source audit. At $a=b=t\downarrow0$, nonnegative $J_l$ and the first product imply $J_l=O(t^2)$ and $\sum_lJ_l=nt^2+O(t^4)$. Expand the known marginal function $H_c(t)=ct+c(1-c)t^2/2+O(t^3)$ in the second product. Its quadratic coefficient is $2n^2-nc$, whereas that of $(1-t)^{2n}$ is $2n^2-n$. Therefore $c=1$ and $m=n$. For arbitrary interior $a,b$, put $f_l=1-J_l$, $g_l=1-a-b+J_l$, $A=1-ab$, $B=(1-a)(1-b)$. The products are $A^n,B^n$, and $f_l+g_l=A+B$. Both arithmetic means are at least their geometric means $A,B$, and their sum is exactly $A+B$; equality in AM–GM forces every $f_l=A$ and $J_l=ab$. No differentiability of the unknown joint laws was used. This written derivation supplies the argument from the audit's stated hypotheses; it is not a claim to have received or re-executed its unselected predecessor author file. [CAL-G250]

A fixed finite grid cannot certify factorization everywhere. Choose smooth nonzero bumps $\phi,\psi$ supported strictly between successive queried coordinate levels. The joint CDF $ab+\epsilon\phi(a)\psi(b)$ has uniform margins and positive density $1+\epsilon\phi'(a)\psi'(b)$ for sufficiently small $|\epsilon|$. It agrees with the product CDF at every grid corner, hence on all grid-cell probabilities and the entire finite threshold transcript, while differing between sampled levels. This is a finite-grid ambiguity at a fixed count, not an unrestricted adaptive lower bound. The audit also reports a high-command finite-panel count alias; its full numerical construction is not supplied by that selected audit, so it is retained as reported negative context rather than used as an unverified premise here. [CAL-G250]

The selected exact control supplies the previously only reported high-command alias. One independent product route at command t=3/4 has joint endpoint bits X,Y and joint-route bit Z=XY with probabilities (1,3,3,9)/16 on 000,100,010,111. Compare two independent routes whose marginal success rates at that command are u=1/2 and whose within-route joint-success probabilities are C₁=1/2 and C₂=1/8. Their cell laws, in order 00,10,01,11, are (1/2,0,0,1/2) and (1/8,3/8,3/8,1/8). Taking coordinatewise maxima of X,Y,Z gives exactly the same four probabilities: the 000 mass is 1/16, each singleton-endpoint mass is 3/16, and the remaining 9/16 is 111. This establishes the finite-command count alias, not equality at every command. A separate fixed-count grid control uses C(a,b)=ab+f(a)f(b)/128, f(x)=x(1−x)(x−3/4). Its derivative bound |f′|≤29/4 gives density at least 1−841/2048>1/2 and its margins are uniform. It agrees with ab on {0,3/4,1}² but differs by 1/32768 at (1/2,1/2). Thus the explicit valid copula realizes the grid ambiguity without making the two-route alias an all-command law. The finite program and its 121 asymptotic coefficient checks were not run. [AFTER1884-X25-132](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/same-threshold-replay-review/verify_controls.py#L14-L60) [AFTER1884-X25-132](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP06/t20-next-frontier-20261008/same-threshold-replay-review/verify_controls.py#L62-L77)

For a sampling lower bound, use the explicit worlds already constructed in §2.21: $n$ product-uniform routes versus $m=n+1$ independent Joe threshold pairs with $c=n/m$. Their fresh endpoint function agrees everywhere. At the fixed pair of face commands $(t,1),(1,t)$ with $t=1/(3m)$, let $p=1-t$, $A=p^n$, and

```math
S=2p^c-(1-t^2)^c,\qquad \Delta=S^m-A^2.
```

In order no/no, no/yes, yes/no, yes/yes, the pair laws are

```math
P_0=(A^2,A(1-A),A(1-A),(1-A)^2),\qquad
P_1=P_0+(\Delta,-\Delta,-\Delta,\Delta).
```

The difference is positive. Indeed $D=2-(1+t)^c-(1-t)^c>0$ by strict concavity, and Taylor's integral remainder gives $D\leq c(1-c)t^2p^{c-2}$. Since $S-p^{2c}=p^cD$ and both bases lie in $[0,1]$, the difference-of-powers inequality yields

```math
0<\Delta\leq m p^cD\leq t^2p^{-2}\leq\frac4{25m^2}.
```

Bernoulli's inequality and its reciprocal version give $2/3\leq A\leq6/7$, hence each reference cell is at least $1/49$. The Joe cells are also positive, with off-diagonal positivity following from $S<p^c$. Using $\log z\leq z-1$,

```math
0<d=\operatorname{KL}(P_1\Vert P_0)
\leq\chi^2(P_1\Vert P_0)
\leq196\Delta^2\leq\frac{3136}{625m^4}.
```

These are finite inequalities, not asymptotic approximations. Their orientation places the denominator under the product reference and the later expected cost under the Joe alternative. [CAL-G264]

Treat the whole pair as one atomic observation action; its second command is not selected after seeing the first outcome. A common policy may adaptively allocate such independent pairs and arbitrary fresh single-endpoint probes. At every common history, the policy kernel is the same; fresh endpoints have the same conditional law and contribute zero KL. A pair contributes $d$. Pad after stopping with a common symbol, and let $N_T$ count pairs through slot $T$. The finite-prefix likelihood calculation gives

```math
\operatorname{KL}(P_1^{\leq T}\Vert P_0^{\leq T})=d\,\mathbb E_1N_T.
```

Require unconditional terminal correctness: the reference stops and accepts with probability at least $1-\alpha$, and the alternative stops and rejects with probability at least $1-\alpha$, where $0<\alpha<1/2$. Apply binary data processing to the event of stopping and rejecting by $T$, then let $T\to\infty$. Monotone convergence for costs and lower semicontinuity of binary KL give

```math
\mathbb E_1N_\infty\geq\frac{625}{3136}(n+1)^4
 \operatorname{kl}(1-\alpha,\alpha).
```

Infinite expectation satisfies the bound trivially. Nontermination consumes failure probability; accuracy only conditional on termination is insufficient. At $\alpha\geq1/2$, a no-data fair guess invalidates any positive lower bound. This proof uses finite prefixes rather than an unproved stopping-time interchange. The source records targeted ancestry in standard sequential change-of-measure arguments, and its independently reviewed upper comparison uses the same pair design plus fresh diagonal observations. That imported sufficient bound, $200000000(n+1)^4\log(8/\alpha)$ of each type, is reported source-relative here; its full upper theorem is not among these selected bodies. The lower proof stands independently. [CAL-G264] [CAL-G265] [CAL-G263]

The now-received full upper result supplies a uniform error margin for that reference test. Fix n≥1, t=1/[3(n+1)], A₀=B₀=(1−t)^n, Q₀=(1−t²)^n and J₀=(1−t)^(2n), and put εₙ=1/[10000(n+1)²]. The reference consists of n independent elementary AB routes with independent uniform gates. An alternative has a fixed positive integer count m of mutually independent elementary AB routes, with the endpoint hit given by the OR of route-wise A-and-B successes, shared coordinate-only endpoint-preserving marginal calibrations, and potentially heterogeneous A/B dependence within each route. A and B are its face-absence probabilities, Q its fresh diagonal absence and J its joint absence from probing the two faces on the same unchanged gate realization. The fresh and replay observations must use the same pair law. If all four coordinates differ from the reference by at most εₙ, then m=n, uniformly over unbounded m. The command t is a known true-rate coordinate; unknown nominal recalibration does not supply a procedure to select it. Route-specific marginals, cross-route dependence, state redraw within a pair and drift between batches remain outside the theorem. [After4134 source 52, lines 7–45](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP07/t20-next-frontier-20261008/finite-panel-replay-robustness/RESULT.md#L7-L45)

The quantitative separation uses different necessary inequalities on either side of n. For m>n set p=A^(1/m), q=B^(1/m), s=p+q−1 and Fₘ=s^m+(1−Q)s^(m−1). Valid route tables and independence require J≥Fₘ. Throughout the εₙ-box, A,B>1/2 and s>0, while |∂ₐFₘ|,|∂ᵦFₘ|≤4 and |∂_QFₘ|≤1. The inherited exact-certificate gap is Fₘ(A₀,B₀,Q₀)−J₀≥1/[405(n+1)²]; all four errors change that residual by at most 10εₙ, leaving 119/[81000(n+1)²]>0 and excluding every larger m. For 1≤m<n, Hölder requires Rₘ=m(A^(1/m)+B^(1/m)−Q^(1/m)−J^(1/m))≥0. Strong convexity at the reference instead gives Rₘ≤−4/[81(n+1)²], and the four coordinate derivatives have magnitude at most three on the box. Its perturbation is at most 12εₙ, leaving Rₘ≤−9757/[202500(n+1)²]<0. This second case is empty for n=1. These are conditional ordinary inequalities: the larger-count baseline gap is inherited from the exact-certificate predecessor, and the report credits the perturbation route and constants to its parent contribution rather than claiming independent invention. [After4134 source 52, lines 47–200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP07/t20-next-frontier-20261008/finite-panel-replay-robustness/RESULT.md#L47-L200) [After4134 source 52, lines 234–240](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP07/t20-next-frontier-20261008/finite-panel-replay-robustness/RESULT.md#L234-L240)

For 0<α<1, take N≥ceil(2εₙ^(−2)log(8/α))=ceil(200000000(n+1)^4 log(8/α)) independent replay pairs and N independent fresh diagonal trials from the same fixed model. Within pair i, absence indicators Xᵢ,Yᵢ and their product estimate A,B,J; the diagonal batch estimates Q. Dependence among the three indicators in one pair is allowed. Coordinatewise Hoeffding bounds and a union bound make the probability of any estimation error exceeding εₙ/2 at most α. Accept only when every empirical coordinate lies within εₙ/2 of its specified reference. Simultaneous accuracy then guarantees acceptance at the exact reference; accuracy together with acceptance at a wrong count would put its true vector in the forbidden εₙ-box. Thus reference acceptance is at least 1−α and wrong-count acceptance at most α. The design uses 2N latent-vector replicates and 3N probe evaluations. This conservative sufficient budget is not an optimality claim or a total count estimator: a same-count model with another response vector may be rejected, and acceptance validates neither the structural contracts nor global gate independence. No physical experiment or fresh execution is supplied by this written result. [After4134 source 52, lines 202–240](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP07/t20-next-frontier-20261008/finite-panel-replay-robustness/RESULT.md#L202-L240)

#### A uniform bound over rates chosen before each pair

Allow arbitrary face rates $a,b\in[0,1]$, chosen using completed previous pairs but before either current bit. Write $x=1-a$, $y=1-b$, $X=x^c$, $Y=y^c$, $A=x^n$, $B=y^n$, $z=x+y-xy$, and $S=X+Y-z^c$. The pair laws still have common margins $A,B$ and a checkerboard difference $\Delta=S^m-(XY)^m$. For interior commands,

```math
\chi^2(P_1\Vert P_0)=\frac{\Delta^2}{A(1-A)B(1-B)}=\rho_n(a,b)^2.
```

Literal boundary commands give identical laws and divergence zero; the quotient is not evaluated at its zero denominator. In fact, as interior $a=b\to1$ at fixed $n$, chi-square tends to $(2-2^c)^{2m}>0$, so continuity of this divergence at the boundary must not be assumed. [CAL-G258]

For $a,b\leq1/2$, the concavity gap $g=S-XY$ has the exact positive integral

```math
g=c(1-c)\int_0^{xb}\!\int_0^{ya}(xy+s+t)^{c-2}\,dt\,ds
\leq c(1-c)ab(xy)^{c-1}.
```

Thus $h=g/(xy)^c\leq1/m$, and the difference of powers gives $\Delta\leq e c[ab/(xy)](xy)^n\leq4eabAB$. Put $u=-n\log x$, $v=-n\log y$. Since $a\leq u/n$, $b\leq v/n$,

```math
n^4\rho_n^2\leq16e^2 f(u)f(v),\qquad
f(u)=\frac{u^2}{e^u-1}\leq2.
```

This retains the endpoint decay that a constant variance denominator would lose. [CAL-G258]

For the other rate region, use the positive binomial expansion $H_c(z)=\sum_{k\geq1}p_kz^k$, with $p_k=(-1)^{k+1}\binom ck>0$ and $\sum p_k=1$ by monotone convergence at one. This is the classical Sibuya distribution. If $K$ has these masses, the **bounded** variables $F=1-a^K$, $G=1-b^K$ satisfy $\mathbb EF=X$, $\mathbb EG=Y$, $\mathbb EFG=S$. Concave chord bounds give

```math
\operatorname{Var}F=X[2-(1+a)^c-(1-a)^c]\leq2(1-c)Xa,
\qquad g\leq2(1-c)\sqrt{XYab}.
```

This applies Cauchy–Schwarz to bounded variables, requiring no moment of $K$. Since $m(1-c)=1$ and $1-A\geq a$, $1-B\geq b$, it follows that $\rho_n\leq2[S/\sqrt{XY}]^n$. A concavity comparison with exponent $1/(2c)\in[1/2,1]$ gives

```math
S\leq X+Y-\sqrt{X^2+Y^2-X^2Y^2},\qquad
\frac S{\sqrt{XY}}\leq\frac{2+XY}{2+\sqrt{2-XY}}.
```

For the first inequality, use $U^q+V^q\geq(UV)^q+(U+V-UV)^q$ for $0<q\leq1$, $U=X^2,V=Y^2$, then take the corresponding positive root. The second follows by rationalizing and using $X+Y\geq2\sqrt{XY}$ and $X^2+Y^2\geq2XY$. If either rate exceeds $1/2$, then $XY<3/4$, and the ratio is at most $11/12$. Hence $\chi^2\leq4(11/12)^{2n}\leq4e^{-n/6}$. Maximizing $n^4e^{-n/6}$ at 24 bounds its scaled value by $4(24/e)^4<32768$. Together with the central region and literal boundaries this proves

```math
\operatorname{KL}(P_1^{a,b}\Vert P_0^{a,b})
\leq\chi^2(P_1^{a,b}\Vert P_0^{a,b})\leq32768/n^4.
```

The same finite-prefix and terminal-event argument now gives $\mathbb E_1N\geq(n^4/32768)\operatorname{kl}(1-\alpha,\alpha)$ even with adaptive selection of rates between completed pairs. Its all-rate bound does not by itself cover selecting the second command from the first bit, longer retained words, or shared latent vectors across replicas. [CAL-G258]

The independent within-pair control retains the first bit, the selected action label and the second bit, with a separate abort outcome. For each action a, let its reference table be the independent product of Bernoulli marginals A and B_a, with 0<A,B_a<1, and let its alternative table add δ_a on the two diagonal cells and subtract δ_a on the two off-diagonal cells, with all resulting probabilities nonnegative. The x=1 and x=0 rows then contribute (1−A) and A times that action’s full-table chi-square divergence, respectively: their contributions are δ_a²/[A B_a(1−B_a)] and δ_a²/[(1−A)B_a(1−B_a)]. For the same randomized action kernel K_x under both worlds, retaining the action label therefore gives the sum of K_1(a)(1−A)χ²_a and K_0(a)Aχ²_a over nonabort actions. Abort branches have equal masses and contribute zero. The supplied rational example rejects interchanging the two weights, and its action-forgetting example has strictly smaller divergence. The screening control separately counts failed first probes: for independent repeated attempts with the same positive first-branch acceptance probability A, a successful selection takes expected 1/A attempts, so charging only the eventual completed pair discards acquisition cost. Its finite Joe grids and two-attempt stopped tree are corroborating controls, not newly observed runs or a proof of the universal continuous-kernel and stopping claims referred to in the source.

The displayed branch identity also closes the within-pair chi-square comparison. For a fixed first rate, the nonabort weights across both first-bit branches sum to at most one, so their weighted divergence is no larger than the best full-table divergence at that first rate. Every fixed second-rate policy remains available, so the adaptive and original suprema coincide under this displayed branch interface. The inherited 32768/n⁴ upper bound therefore still bounds forward KL without a factor two under this interface. Every attempt is charged at its first probe, the chosen rate remains in the transcript, thresholds are retained through its second probe, and distinct attempts use fresh vectors. This does not optimize adaptive KL or extend to longer retained words. [AFTER3384-FIRST25-010](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP08/t20-next-frontier-20261008/adaptive-two-face-corollary/READ_FIRST.md#L3-L7)

The independent adaptive review supplies the continuous-kernel and stopping argument left separate by the finite control. At a fixed recorded history and first rate, use the same branch-dependent probability kernel μ_x(db) in both worlds and retain its chosen action in the transcript. The common kernel factor cancels in the likelihood ratio, so integration of the two conditional contributions gives (1−A)∫χ²(a,b)μ_1(db)+A∫χ²(a,b)μ_0(db), with abort assigned zero. This works for discrete, continuous or mixed kernels without a Lebesgue density. A randomized first command likewise averages its conditional divergence exactly only when that command is recorded; hiding either action label gives a data-processing inequality instead. Literal deterministic first-bit boundaries have zero divergence on the realized branch, with no conditional law assigned to an impossible branch. With independent fresh vectors across attempts, the KL chain rule on each actual-action prefix now bounds information by (32768/n^4) times the world-1 expected number of started attempts. A prefix ending after the first bit only discards information after the attempt has already been charged. Applying binary data processing to rejection by that prefix, then monotone convergence and lower semicontinuity, gives E₁N≥(n^4/32768)kl(1−α,α) under unconditional terminal correctness. This does not establish an adaptive KL optimum, free screening, or a factor-two endpoint cost when aborts are allowed. [After3884 source 169, lines 13–51](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP08/t20-next-frontier-20261008/adaptive-two-face-corollary-review/REVIEW.md#L13-L51)

The source also states sharp asymptotic information constants. They follow from the displayed exact laws and split envelope, as can be seen without importing an unseen appendix. On compact positive ranges of $u,v$, choose $a=1-e^{-u/n}$, $b=1-e^{-v/n}$. The integral expression gives $g=uv/n^3+o(n^{-3})$ uniformly, and the power difference gives $\Delta=uv e^{-(u+v)}/n^2+o(n^{-2})$. Therefore $n^4\chi^2\to f(u)f(v)$. All reference cells are bounded away from zero on such a compact set, so expanding $(1+t)\log(1+t)$ gives $n^4\operatorname{KL}\to f(u)f(v)/2$. Outside compacts, the central envelope tends to zero if either $u$ or $v$ tends to zero or infinity, while the other region has exponentially vanishing scaled bound. Thus both global suprema have these same limits. The unique positive maximizer of $f$ solves $u=2(1-e^{-u})$: the difference of the two sides is strictly concave, initially increasing and eventually negative, so it has exactly one positive zero. The resulting constants are approximately $0.4193990202$ for chi-square and half that for forward KL, as recorded in the source. This is asymptotic optimization for this two-world, two-face interface, not finite-$n$ optimality or a sharp minimax sample constant. [CAL-G258] [CAL-G259]

### 2.23 Finer retained-face observations separate chi-square from forward KL

An ideal stronger observation returns the two minimum thresholds of one retained vector. Let $X=1-T_A$, $Y=1-T_B$. Every coordinate-face comparison on that vector determines these minima in the limit, but a finite number of binary probes does not ordinarily reveal an exact real. In the same two worlds,

```math
F_0(x,y)=x^ny^n,\qquad F_1(x,y)=S(x,y)^m,
\qquad S=x^c+y^c-(x+y-xy)^c.
```

Both margins are Beta$(n,1)$. The expression follows by taking the probability that every route's thresholds exceed $1-x,1-y$; route independence raises the one-route tail to the appropriate power. On the open square, putting $z=x+y-xy$ gives positive derivatives

```math
S_x=c[x^{c-1}-(1-y)z^{c-1}],\quad
S_y=c[y^{c-1}-(1-x)z^{c-1}],\quad
S_{xy}=cz^{c-2}[1-c(1-x)(1-y)].
```

The densities are $f_0=n^2x^{n-1}y^{n-1}$ and $f_1=m(m-1)S^{m-2}S_xS_y+mS^{m-1}S_{xy}>0$. Integrating over increasing compact interior rectangles gives total mass one by the continuous CDF and its boundary values. The continuous margins put no mass on boundary lines, so no singular part is missing. The two laws are mutually absolutely continuous. [CAL-G277]

Nevertheless their chi-square divergence is infinite. For $E_r=\{X\leq r,Y\leq r\}$, set $L_n(r)=[2-(2-r)^c]^m$ and $\lambda_n=(2-2^c)^m>0$. Then

```math
P_0(E_r)=r^{2n},\qquad P_1(E_r)=r^nL_n(r),\qquad
\frac{P_1(E_r)}{\sqrt{P_0(E_r)}}\longrightarrow\lambda_n>0.
```

If the likelihood ratio $\Lambda=f_1/f_0$ were square-integrable under $P_0$, localized Cauchy–Schwarz would bound that ratio by $[\int_{E_r}\Lambda^2\,dP_0]^{1/2}\to0$, since the sets shrink to a null point. This contradiction proves infinite chi-square. It is a specialization of positive Joe tail dependence against independence, not a new general copula theorem. [CAL-G277]

There is a finite-resolution witness. Put $r_k=2^{-k}$, $h=2^{-n}$, and partition into shells $E_{r_k}\setminus E_{r_{k+1}}$ for $0\leq k<K$, followed by $E_{r_K}$. Their probabilities are

```math
p_k=r_k^{2n}(1-h^2),\qquad
q_k=r_k^n[L_n(r_k)-hL_n(r_{k+1})],
\qquad p_K=r_K^{2n},\quad q_K=r_K^nL_n(r_K).
```

Since $L_n$ is increasing and at least $\lambda_n$, every shell contributes $q_k^2/p_k\geq d_n=\lambda_n^2(1-h)/(1+h)>0$, and the final cell contributes at least $\lambda_n^2$. Therefore the partition chi-square is at least $Kd_n+\lambda_n^2-1$. Its shell contributions converge to $d_n$, so division by $K$ converges to $d_n$ by Cesàro averaging. Refinement makes chi-square nondecreasing by weighted Cauchy–Schwarz. At most $2K$ face probes at commands $1-2^{-k}$ on the **same** vector determine this partition. Each finite transcript has finite chi-square because it has finitely many cells and absolute continuity; unboundedness is the limit $K\to\infty$ at fixed $n$, not a uniform joint bound in $n,K$. [CAL-G277]

Forward KL remains finite. The derivative formulas and $xy\leq z^2$, $S\leq1$ imply $S_x\leq c/x$, $S_y\leq c/y$, $S_{xy}\leq c/(xy)$. Thus

```math
f_1\leq\frac{C_n}{xy},\qquad C_n=n^2+\frac{n}{n+1},\qquad
\log\Lambda\leq\log\left(1+\frac1{n(n+1)}\right)-n\log x-n\log y.
```

The shared Beta margins give $\mathbb E_1[-\log X]=\mathbb E_1[-\log Y]=1/n$, so the positive part is integrable with expectation at most $2+\log(1+1/[n(n+1)])$. On $\Lambda<1$, the negative part integrates to at most $\int f_0[-\Lambda\log\Lambda]\leq1/e$. Consequently

```math
0<\operatorname{KL}(P_1\Vert P_0)
\leq2+\log\left(1+\frac1{n(n+1)}\right)
\leq2+\log(3/2).
```

This includes $n=1$. At the separate equality case $m=n,c=1$, both divergences are zero. Data processing keeps every finite retained-face transcript's forward KL below the same envelope even while its chi-square can grow without bound. Failure of the old two-probe chi-square bound for longer words neither refutes its own sample lower bound nor proves a better count-testing exponent for this stronger instrument. This envelope alone supplies no sharp KL asymptotic, reverse-KL claim, physical precision budget, or access to individual route thresholds; the additional rate proof is separate below. [CAL-G277]

### 2.24 Exact face minima retain a fourth-power KL rate

The finite envelope in §2.23 does not determine how information changes with the route count. For the same stipulated hard pair, its sharper successor proves, with natural logarithms,

```math
D_n=\operatorname{KL}(P_1\Vert P_0),\qquad n^4D_n\longrightarrow\frac12.
```

Here $P_0$ has $n$ independent product-uniform route pairs, while $P_1$ has $m=n+1$ independent route pairs with $c=n/(n+1)$ and the stipulated threshold law $H_c(ab)$, where $H_c(t)=1-(1-t)^c$. The observation is only the two coordinate minima of one unchanged vector, not its individual routes or labels. Infinite chi-square at each fixed $n$ is compatible with this vanishing forward KL. The following argument controls derivatives and entropy tails, rather than inferring a rate from pointwise CDF expansions or numerical quadrature. [CP09-KL-RATE]

**A common coordinate change and a growing-box expansion.** Set $U=-n\log X$, $V=-n\log Y$ in **both** worlds. Both margins become Exp$(1)$, and the reference density is $f_0(u,v)=e^{-u-v}$. With $x=e^{-u/n}$ and $y=e^{-v/n}$, the alternative survival function and density ratio are

```math
G_1(u,v)=e^{-u-v+H(u,v)},\qquad
H=m\log\frac{S(x,y)}{(xy)^c},
\qquad R=\frac{f_1}{f_0}=e^H(1-H_u-H_v+H_uH_v+H_{uv}).
```

The density is the positive mixed derivative of the survival function; §2.23 already accounts for all its mass. The common bijection preserves KL. Transforming the alternative with $m$ instead would not establish this ratio.

Write $t=1/n$, $A=e^{tu}-1$, $B=e^{tv}-1$. The positive integral identity underlying the two-face law gives

```math
h=\frac{S}{(xy)^c}-1=c(1-c)AB I,
\qquad I=\int_0^1\!\int_0^1(1+Bs+Ar)^{c-2}\,dr\,ds.
```

On $[0,L]^2$ with $tL\leq1$, put $p=1+L$ and let $\|\cdot\|_2$ be the largest supremum of derivatives of total order at most two. Constants $K$ below are independent of $n,L$ and may increase. For $E=(e^{tu}-1)/t$ and $F=(e^{tv}-1)/t$, Taylor's theorem gives $\|E\|_2,\|F\|_2\leq ep$ and $\|E-u\|_2,\|F-v\|_2\leq etp^2$. Direct differentiation under the unit-square integral gives

```math
\|I\|_2\leq K,\qquad \|I-1\|_2\leq Ktp.
```

Indeed $q=c-2\in[-3/2,-1)$ and $W=1+Bs+Ar\geq1$: the first derivative has the form $qA'\int rW^{q-1}$, and second derivatives add $q(q-1)(A')^2\int r^2W^{q-2}$ and $qA''\int rW^{q-1}$, or the mixed counterpart. Bounds $A',B'\leq et$, $A'',B''\leq et^2$ and $|I-1|\leq2(A+B)$ give the estimates, including the axes.

Since $m(1-c)=1$, $J=mh=ct^2EFI$. Expand $cEFI-uv$ as $(c-1)EFI+(E-u)FI+u(F-v)I+uv(I-1)$ and use $\|fg\|_2\leq4\|f\|_2\|g\|_2$. Then

```math
\|J-t^2uv\|_2\leq Kt^3p^3,\qquad
\|J\|_2\leq Kt^2p^2,\qquad \|h\|_2\leq Kt^3p^2.
```

For $z\geq0$, $\phi(z)=\log(1+z)-z$ satisfies $|\phi(z)|\leq z^2/2$, $|\phi'(z)|\leq z$ and $|\phi''(z)|\leq1$. Both terms in the second-derivative chain rule are therefore bounded, yielding $\|H-J\|_2\leq Kt^5p^4$ and hence

```math
\|H-t^2uv\|_2\leq Kt^3p^4.
```

Choose $L=C\log n$ for any fixed $C>4$. Eventually $tL\leq1$ and $\|H\|_2=O(t^2p^2)\to0$. Expanding the **density ratio**, its linear term is $H-H_u-H_v+H_{uv}$ and all products are $O(t^4p^4)$. Uniformly on this growing box,

```math
R=1+t^2k+r_n,\qquad k=(1-u)(1-v),\qquad
\sup|r_n|\leq Kt^3p^4,\qquad \sup|R-1|=O(t^2p^2).
```

This is a local growing-box estimate, not a global $L^2(P_0)$ bound. [CP09-KL-RATE]

**The tail and the coefficient.** The inherited envelope $f_{1,XY}\leq C_n/(xy)$ and Jacobian $xy/n^2$ give $f_1(u,v)\leq1+1/[n(n+1)]\leq3/2$, so $\log R\leq a+u+v$, where $a=\log(3/2)$. For $T_L=[0,\infty)^2\setminus[0,L]^2$, both laws satisfy $P_i(T_L)\leq2e^{-L}$. Dependence under $P_1$ is harmless for the cross-tail moment because

```math
\mathbb E_1[U\mathbf1_{V>L}]
\leq\int_0^\infty\min(e^{-s},e^{-L})\,ds=(L+1)e^{-L}.
```

Together with the exchanged term and the two same-coordinate tail moments, this gives $\mathbb E_1[(U+V)\mathbf1_{T_L}]\leq4(L+1)e^{-L}$. Since forward entropy is finite, use the centered nonnegative function $\psi(r)=r\log r-r+1$ and mass equality to write $D_n=\int f_0\psi(R)$. Pointwise $f_0\psi(R)\leq f_1(\log R)_++f_0$, hence

```math
0\leq\int_{T_L}f_0\psi(R)\leq[2a+4(L+1)+2]e^{-L}.
```

Multiplying by $n^4$ makes this bound vanish for $L=C\log n$, $C>4$. Centering is essential: expanding $R\log R$ on the box without cancelling the first-order mass term would not suffice.

On the box put $\delta=R-1$. Taylor's theorem gives $\psi(1+\delta)=\delta^2/2+O(|\delta|^3)$ uniformly. The preceding remainder implies

```math
\sup|t^{-4}\delta^2-k^2|\leq K(tp^6+t^2p^8)\longrightarrow0,
\qquad t^{-4}\int_{[0,L]^2}f_0|\delta|^3\leq Kt^2p^6\longrightarrow0.
```

The reference mass is at most one; the growing boxes exhaust the quadrant and $\int_0^\infty e^{-u}(1-u)^2\,du=1$. The scaled bulk entropy therefore tends to $\frac12\int e^{-u-v}k^2\,du\,dv=1/2$. Adding the tail proves the limit. The far tail that destroys chi-square integrability has negligible scaled entropy; no contradiction or numerical limit interchange is being hidden. [CP09-KL-RATE]

**What an adaptive protocol can conclude.** Every face probe $(a,1)$ or $(1,b)$ is a comparison with one of the minima. With common policy randomization, any finite adaptive face-only transcript is thus a common kernel of the pair and has KL at most $D_n$, with no fixed word-length or precision cap.

For repeated sampling, require fresh independent vectors, unchanged during each retained face-only word, and a common policy. Augment its history by revealing the minima at the **first probe** of a new retained vector and charge that vector immediately; continue making decisions using only the policy's original observations. A fresh reveal contributes $D_n$ conditional KL. Later face probes of that vector contribute zero additional oracle KL. Through the first $T$ **actual actions**, with common padding after termination,

```math
\operatorname{KL}(\mathcal L_1(\mathcal H_T)\Vert\mathcal L_0(\mathcal H_T))
\leq D_n\,\mathbb E_1[N_T],
```

where $N_T$ counts independent retained vectors started, not completed words. This history remains defined if one word never finishes. Separate fresh endpoint-only observations may contribute zero KL for this hard pair only when they use independent vectors discarded without replay. An initial interior $AB$ observation followed by reuse is excluded: charging it does not make that bit a function of the two minima. Every reused vector must be entirely face-only and charged from its first observation.

Assume unconditional terminal correctness, $P_0(\text{finite stop and accept }0)\geq1-\alpha$ and $P_1(\text{finite stop and reject }0)\geq1-\alpha$, with $0<\alpha<1/2$. Apply binary data processing to rejection by action $T$, then monotone convergence of $\mathbb E_1N_T$ and lower semicontinuity of binary KL. The limiting rejection probabilities are at least $1-\alpha$ under $P_1$ and at most $\alpha$ under $P_0$, giving

```math
\mathbb E_1N\geq\frac{\operatorname{kl}(1-\alpha,\alpha)}{D_n}
=(2+o(1))n^4\operatorname{kl}(1-\alpha,\alpha).
```

Infinite expected cost satisfies the inequality trivially. Correctness merely conditional on termination would not give these event bounds. This is a lower bound on independent retained vectors for the specified hard pair, not an achievable or minimax sample/probe-cost constant, general wrong-count identification, reverse-KL theorem or physical readout claim. Interior retained probes, route labels and changing latent states are different channels. [CP09-KL-RATE] [CP09-KL-REVIEW]

The exact historical review binds the final source SHA256 `1c2fd5cf4e8006205cbd61562d88eb5da72d4952f335b17952540ec9f1a1d544`, after corrections to actual-action indexing and the interior-reuse exclusion. Its symbolic and quadrature diagnostics corroborate only bounded calculations: resolution agreement is not certified quadrature error, and the analytic argument carries the asymptotic claim. This exposition adds no source-program, empirical or kernel execution and does not transfer the historical verdict to a new edition automatically. [CP09-KL-REVIEW]

### 2.25 Interior panels have an exact planar probe threshold

Allowing interior commands on the **same unchanged threshold vector** creates a different channel from face-minimum observation. A route with threshold $(x,y)$ returns one at $(a,b)$ exactly when $x\leq a$ and $y\leq b$; the endpoint is the OR of finitely many routes. Bits are separately readable, noiseless and nonlatched. Under this explicit two-dimensional interface, a finite labelled panel has a computable minimum route count, and the first possible one-sided support separation between $n$ and $n+1$ full-support route laws occurs at depth $2n+1$. Neither statement is a sample-rate or physical-retention claim. [CP09-PANEL]

**The deterministic minimum.** Remove duplicate positive commands and any positive lying above another positive. List the remaining minimal positive antichain as $q_i=(a_i,b_i)$, with $a_1<\cdots<a_p$ and $b_1>\cdots>b_p$. For a negative $z=(u,v)$ define

```math
j(z)=\max(\{i:a_i\leq u\}\cup\{0\}),\qquad
k(z)=\min(\{i:b_i\leq v\}\cup\{p+1\}).
```

The panel is consistent precisely when $j(z)<k(z)$ for every negative: no positive may lie below a negative. Retain the negatives with $1\leq j<k\leq p$ and associate their cut intervals $\{j,\ldots,k-1\}$. Let $\tau$ be the smallest number of cuts hitting all these intervals, zero for an empty family. The least number of routes realizing the panel is

```math
d=0\quad(p=0),\qquad d=1+\tau\quad(p>0).
```

This formula allows threshold coordinates in $[0,1]$, including equality. It is not applied to inconsistent panels.

To prove it, one route covers a consecutive interval of minimal-positive indices: its first-coordinate condition selects a suffix and its second-coordinate condition a prefix. From any $r$ realizing routes, start at the leftmost uncovered index and choose a covering interval with largest right endpoint. Assign the block through that endpoint to this route, then repeat. Each chosen route is used once, so this partitions all positives into at most $r$ blocks. For a block $[l,h]$, the corner threshold $(a_l,b_h)$ covers precisely that block of minimal positives. Any original route covering it has threshold below this corner. Thus the corner cannot hit a negative if the original route avoids every negative.

The block-corner route would hit a negative $z$ exactly when $l\leq j(z)$ and $h\geq k(z)$. Such a block exists precisely when no cut lies between $j(z)$ and $k(z)$. Negatives with $j=0$ or $k=p+1$ cannot hit a block corner. Hence every realization yields a hitting set with at most $r-1$ cuts, and a minimum hitting set yields $\tau+1$ corner routes realizing all original labels. With no positives the empty inventory suffices. This also proves the consistency criterion.

The usual interval greedy algorithm supplies an exact certificate: choose the smallest right endpoint, discard intervals it hits, and repeat. Its chosen witness intervals are pairwise disjoint, so every hitting set needs at least that many cuts; the greedy set attains the bound. The corner routes certify realizability and the disjoint intervals certify its minimum. [CP09-PANEL]

If $P,N$ count the original positive and negative probes, including repetitions, then for nonempty positives

```math
d\leq\min(P,N+1).
```

Indeed $d\leq p\leq P$, while selecting one cut per retained negative gives $\tau\leq N$. Forcing at least $m\geq1$ routes therefore needs $P\geq m$ and $N\geq m-1$, or at least $2m-1$ probes. The converse is not a claim about every panel of that size. A sharp witness is a strict interior staircase of $m$ positive points $q_i$ together with the $m-1$ negative connectors $(a_i,b_{i+1})$: each connector forces cut $i$, so $d=m$. For instance take $a_i=i/(m+1)$ and $b_i=(m+1-i)/(m+1)$.

**Open realizations, not zero-probability duplicates.** Call a consistent panel boundary-admissible when all its positives have both coordinates strictly positive and none of its negatives is $(1,1)$. Every panel from a nonempty inventory with thresholds in $(0,1]^2$ has this property. For any $r\geq\max(1,d)$, such a panel has a nonempty open set of realizing $r$-route vectors in $((0,1)^2)^r$.

When positives exist, move every realizing block corner downward in both coordinates by a sufficiently small positive amount. Every corner coordinate is positive, and for each corner–negative pair at least one nonhit coordinate has a strict positive gap. Finitely many such constraints allow one small displacement preserving every gap while making all intended hits strict and all thresholds interior. A small open neighborhood retains all labels. To reach exactly $r>d$ routes, add thresholds strictly above one witness in both coordinates and below one. Anything they hit is already hit by that witness, and all negatives remain strictly missed. Positive gaps again give a joint open neighborhood; no exact duplicate thresholds or positive probability of equality is assumed. With no positives, each negative has a coordinate below one, so all routes sufficiently close to $(1,1)$ miss every negative. The empty panel is included.

The conditions cannot be discarded. A source threshold $(0,0)$ hits command $(0,0)$, whereas an open-square-supported target never does. An empty source inventory misses $(1,1)$, whereas every nonempty target hits it. Thus zero-route combinatorial realizability does not imply open realizability by a positive inventory. Upper-boundary source coordinates and threshold–command equality, in contrast, cause no difficulty. [CP09-PANEL]

**Certificate probability is not sampling efficiency.** For the strict $m$-positive staircase just described, let $E$ be the event that every $q_i$ is hit and every connector is missed. A route covering $q_i$ without hitting a connector lies exactly in

```math
S_i=\{(x,y):x\leq a_i,\ y\leq b_i,
\ x>a_{i-1}\text{ if }i>1,
\ y>b_{i+1}\text{ if }i<m\}.
```

The neighboring connector misses force the two strict lower bounds; monotonicity then excludes all other connectors. These regions are disjoint and each covers only its own positive. With exactly $m$ routes, the witness-count argument leaves no spare route: $E$ is precisely the disjoint union of assignments placing one labeled route in every $S_i$. For independent route laws $\mu_1,\ldots,\mu_m$,

```math
\Pr(E)=\sum_{\pi\in\mathfrak S_m}
             \prod_{j=1}^{m}\mu_j(S_{\pi(j)}).
```

For iid routes this becomes $p=m!\prod_i p_i$, where $p_i=\mu(S_i)$. Independence alone does not supply the factorial simplification. For the stipulated continuous threshold law $F_c(a,b)=1-(1-ab)^c$, set $a_0=b_{m+1}=0$ and $B_i=(a_{i-1},a_i]\times(b_{i+1},b_i]$. Zero axis mass gives $\mu(S_i)=\mu(B_i)$, so

```math
p_i=F_c(a_i,b_i)-F_c(a_{i-1},b_i)
       -F_c(a_i,b_{i+1})+F_c(a_{i-1},b_{i+1})>0.
```

Strict widths/heights and the positive interior density justify positivity. With boundary atoms, retain $S_i$ rather than discarding axis mass. Independent full-support route laws suffice for positive certificate probability; full support of each marginal alone does not. If all occurrences copy one common threshold pair, the certificate is impossible for $m\geq2$. Dependent routes generally obey neither the product nor permanent formula, although the pathwise count bound remains valid. The displayed formulas also concern exactly $m$ routes, not an arbitrary larger inventory. [CP09-INTERIOR-PROBABILITY]

The retained-route certificate also has an exact formula when the number k of IID routes differs from the number m of staircase positives. Let pᵢ be the probability that one route lies in Sᵢ, hitting positive i and no connector, and let r be the probability that it hits none of the panel’s positives or connectors. A route that avoids every connector can hit at most one positive, so these are all the allowed single-route categories. The certificate event requires every route to have an allowed category and every positive category to occur. Inclusion-exclusion over the empty positive categories therefore gives Pr(Eₖ)=Σ_{J⊆{1,…,m}}(−1)^|J|(r+Σ_{i∉J}pᵢ)^k. It is zero for k<m and reduces to m!∏ᵢpᵢ at k=m; for k>m it includes repeated hits and inactive routes. This calculation fixes one retained threshold per route throughout the panel and assumes independent identical route laws. It does not apply unchanged to fresh redraws, dependent routes or nonidentical route laws. The source specifies exact finite OR-convolution comparisons for m=1,…,6 and k=0,…,m+2, but those comparisons were not executed here. The general formula follows from the category argument, not extrapolation from the requested finite checks. [AFTER2384-SEVENTH25-164](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP09/t20-next-frontier-20261008/retained-interior-certificate-review/REVIEW_CONTROLS.py#L174-L189)

In the $n$-product-uniform versus $(n+1)$-iid stipulated-law pair, take $m=n+1$. Then $E$ has baseline probability zero and alternative probability $p>0$, so the finite panel's forward KL is infinite. This does not contradict the finite forward KL of exact face minima: the interior channel is a different observation. For $n=1$, the three queries $(1/3,2/3),(2/3,1/3),(1/3,1/3)$ give

```math
p=\frac{30-8\sqrt{14}}9\simeq0.0074156562.
```

Nor does infinite KL imply an efficient certificate strategy. The disjoint iid regions give $\sum_i p_i\leq1$, hence

```math
p=m!\prod_i p_i\leq\frac{m!}{m^m}
\leq2^{-\lfloor m/2\rfloor}.
```

For independent fresh retained vectors with this fixed panel, waiting for the first certificate has mean $1/p\geq m^m/m!$ under the alternative and never terminates under the baseline. It is not a two-sided terminally correct decision rule. A fixed budget $N$ that declares the alternative iff a certificate appears has zero baseline error and alternative error $(1-p)^N$; this is a statement about that particular strategy, not every full-transcript test or an optimal interior design. Within each vector all panel probes must still share its unchanged thresholds: redrawing between positives and connectors destroys the witness argument. These probability and waiting claims are ordinary proofs, not additional kernel theorems or a physical-access claim. [CP09-INTERIOR-PROBABILITY]

**A bounded adaptive support theorem.** Fix $n\geq1$. The target has exactly $n$ independent routes, each giving positive probability to every nonempty open rectangle in $(0,1)^2$. The source has any fixed $k\geq1$ routes with an arbitrary joint law supported on $((0,1]^2)^k$; source independence, continuous margins and full support are unnecessary. Use one common measurable policy of depth at most $2n$, with a common standard-Borel random seed independent of the vector. Then

```math
\mathcal L_{\rm source}(\text{transcript})
\ll\mathcal L_{\rm target}(\text{transcript}).
```

The transcript may include the seed, selected commands, stopping and outputs. Fix a seed $s$ and pad stopped paths with common dummy symbols, giving finitely many possible bit/stop leaves. Along each leaf the commands form a fixed panel of at most $2n$ probes. If an allowed source vector realizes it, the panel is consistent and boundary-admissible. Its minimum $d$ is at most $n$, since $d\geq n+1$ would require $2n+1$ probes. The open-realization lemma supplies a nonempty open set of $n$-route target vectors with the same labels. They follow the same adaptive path because every earlier bit agrees. This open set contains a product of open rectangles, which has positive target probability by independence and full support.

Let $K_i(s,b)$ be the conditional probability of leaf $b$. The argument gives $K_{\rm source}(s,b)>0\Rightarrow K_{\rm target}(s,b)>0$. For any measurable event $E$ of the full transcript, with common seed law $\rho$ and transcript map $T(s,b)$,

```math
P_i(E)=\int\sum_b\mathbf1_E(T(s,b))K_i(s,b)\,\rho(ds).
```

Measurable commands and comparisons make these finite-leaf kernels measurable. If the target integral is zero, each nonnegative summand vanishes almost everywhere; leafwise support inclusion makes the source integral zero too. This proves the asserted absolute continuity without conditioning on a positive-probability exact seed, selecting realizing thresholds measurably, or assuming a uniform probability lower bound. Projection preserves it if the seed or commands are hidden. World-dependent policies, vector-correlated seeds and additional informative observations are different contracts.

At $2n+1$ fixed probes, the staircase with $m=n+1$ requires $n+1$ routes and is impossible under $n$. Its open realizations give positive probability under independent full-support $(n+1)$-route laws. Thus the depth threshold is sharp. If both laws are independent full-support laws supported in the open square, their transcript laws through depth $2n$ are mutually absolutely continuous: in the reverse direction every realized $n$-route panel can be openly realized and padded to $n+1$ at any finite depth. Absolute continuity alone implies neither finite KL nor a quantitative error or sample bound; it must not be substituted for the face-only information theorem. [CP09-PANEL]

**Why the dimension matters.** In three dimensions, mark $(2/3,1/3,1/3)$, $(1/3,2/3,1/3)$ and $(1/3,1/3,2/3)$ positive and $(1/3,1/3,1/3)$ negative. The meet of every pair of positives is the negative, so a route covering two positives would also hit the negative. Three routes are necessary. The strict thresholds $(1/2,1/6,1/6)$ and its two coordinate permutations suffice. Four probes therefore force three routes, below the planar value $2m-1=5$. The ordered-antichain/interval proof is genuinely two-dimensional, not a theorem about every monotone instrument.

These are ordinary mathematical arguments under the stated observation laws. The source's finite-grid controls and its predecessor's kernel-checked staircase witness do not supply a new kernel proof of minimum-panel complexity or arbitrary measurable adaptive policies. No original controls, new experiment or physical realization is asserted here. [CP09-PANEL]

### 2.26 Exact minima and an interior panel are stochastically incomparable

The exact face-minimum instrument and a finite interior panel need not be ordered by randomized reconstruction. Fix the same known pair as in §2.23: $n\geq1$ independent product-uniform routes in world 0, and $m=n+1$ independent routes with the stipulated threshold CDF $H_c(ab)$ in world 1, where $c=n/m$. Each experiment observes one unchanged threshold vector. Write $M_i$ for the exact two-minima law, equivalently its common complement coordinates $(X,Y)$, and $Q_i$ for the ordered bits of the strict interior staircase in §2.25 with $m$ positives and $m-1$ missed connectors. A common Markov kernel may depend on this known pair and chosen panel, but not on the unknown world; its auxiliary randomness conveys no further information about that world. [CP09-READOUT]

**Claim.** No such kernel reconstructs $Q_i$ from $M_i$ in both worlds, and none reconstructs $M_i$ from $Q_i$ in both worlds. This is exact-law incomparability of these two specified binary experiments, not a ranking of every face/interior instrument.

**Minima to panel.** Section 2.23 proves $M_1\ll M_0$. The staircase event $E$—all positives hit and all connectors missed—requires at least $m$ routes, so $Q_0(E)=0$. Its open realizations and the independent full-support world 1 law give $p=Q_1(E)>0$.

Absolute continuity survives any common Markov kernel $K$. Indeed, $(M_0K)(D)=0$ makes the nonnegative function $K(s,D)$ zero $M_0$-almost everywhere; it is then zero $M_1$-almost everywhere too. Consequently exact baseline reproduction $M_0K=Q_0$ forces $(M_1K)(E)=0$, contrary to $Q_1(E)=p$. With $\operatorname{TV}(A,B)=\sup_D|A(D)-B(D)|$, this also gives

```math
M_0K=Q_0\quad\Longrightarrow\quad
\operatorname{TV}(M_1K,Q_1)\geq p.
```

The baseline-exact premise matters: no identical $p$ bound is asserted when both output laws may be approximate. The argument does not require a deterministic decoder or a density for its output. [CP09-READOUT]

**Panel to minima.** The opposite direction needs a different invariant. A baseline-positive finite-panel transcript has a realizing route vector in the open square and off all finitely many queried coordinate lines. All its route/query comparisons persist in small open neighborhoods. Duplicate one route: endpoint OR values are unchanged. Independent small perturbations of the resulting $m$ routes still give the transcript, and that open product set has positive world 1 probability. This does not assign positive probability to the exact duplicated vector. Hence $Q_0\ll Q_1$. Since the panel alphabet is finite, some finite $C$ satisfies $Q_0\leq C Q_1$ as measures. Every common kernel $J$ preserves this inequality by nonnegative integration. Thus reconstruction of both minima laws would require $M_0\leq C M_1$.

But no finite $C$ works. Use §2.23's notation $z=x+y-xy$, $S=x^c+y^c-z^c$ and its complete positive densities. On the strip $1/3\leq y\leq2/3$, $0<x<1/2$,

```math
S\leq x^c,\qquad 0<S_x\leq c x^{c-1},\qquad
0<S_{xy}=c z^{c-2}[1-c(1-x)(1-y)]\leq A,
\qquad A=c\,3^{2-c}.
```

The explicit $S_y$ is smooth in $x$ up to zero on this strip and $S_y(0,y)=0$, so integrating $S_{xy}$ gives $0\leq S_y\leq Ax$. Substitution into the density formula yields

```math
f_1\leq A[m(m-1)c+m]x^{c(m-1)}
      =A[m(m-1)c+m]x^{n-c},
\qquad
f_0\geq n^2 3^{-(n-1)}x^{n-1}.
```

Therefore $f_1/f_0\leq B(n)x^{1-c}$ uniformly on that strip, for a finite positive $B(n)$. Since $1-c>0$, for any proposed $C>0$ choose $\epsilon<1/2$ so $CB(n)\epsilon^{1-c}<1$. On the positive-area rectangle $(0,\epsilon)\times(1/3,2/3)$, $f_0>Cf_1$; integration contradicts $M_0\leq C M_1$. The case $C=0$ is immediate. This proves essential unboundedness of the reverse likelihood, not a limit along a null line. It includes $n=1$ and needs no constant uniform in $n$. The finite panel therefore cannot reconstruct the minima laws either. [CP09-READOUT] [CP09-READOUT-REVIEW]

The reverse-support argument works for any fixed finite endpoint panel under these laws; the other direction specifically needs a panel with the positive/zero certificate. A finite alphabet alone would not bar randomized continuous output—a kernel can generate a continuous variable from one input symbol. Nor does a pair of deterministic configurations with equal minima and different interior bits prove stochastic incomparability: individual configurations can be null under both laws. Here the obstructions are respectively absolute continuity and bounded reverse domination.

These ordinary proofs compare exact experiments for one retained vector. They establish no order for arbitrary larger-count laws, adaptive or repeated experiments, simultaneous approximation, efficient count estimators, statistical optimality or physically available exact-real readout. The source's finite support and high-precision diagnostics are not replayed here, and the inherited deterministic Lean certificate is not a kernel proof of these measure-theoretic statements. [CP09-READOUT-REVIEW]

### 2.27 Exact skyline information and invisible routes

A full retained endpoint map determines the answers to each fixed finite panel, but need not reveal every underlying route. Let $N\ge1$ iid threshold pairs have an absolutely continuous law $\mu$ with density $f$ on $(0,1)^2$. A noiseless query $(a,b)$ reports whether at least one pair lies coordinatewise below it; all queries concern the same unchanged retained vector. Let $S$ be the sample's coordinatewise-minimal skyline. Every nonminimal point dominates a minimal one, by descending a finite chain. Consequently the hit set is exactly

```math
D(S)=\bigcup_{(x,y)\in S}[x,1]\times[y,1].
```

Conversely the minimal points of this set recover $S$. Countably many rational queries determine the closed union and its minimal points, since rational hit points are dense in each upper rectangle. This is an equivalence of ideal mathematical readouts, not a finite procedure for recovering arbitrary real coordinates. Dominated additions leave the entire map unchanged; identifying a sample size from its distribution therefore needs the stated iid family model. [SKYLINE-LIKELIHOOD]

**The ordered density and hidden-route law.** Coordinate ties have probability zero. Write the $k$ skyline points in the unique order $x_1<\cdots<x_k$ and $y_1>\cdots>y_k$, and let $\Omega_k$ denote this open ordered region. With Lebesgue measure on each $\Omega_k$ and counting measure over $k$, the density is

```math
g_{N,\mu,k}(s)=(N)_k\prod_{i=1}^k f(x_i,y_i)\,
                  \mu(D(s))^{N-k},\qquad 1\le k\le N,
\quad (N)_k=\frac{N!}{(N-k)!}.
```

There are $(N)_k$ assignments of distinct sample labels to the ordered visible positions. All remaining labels must lie in $D(s)$, and that condition is sufficient to introduce no new minimum. Independence gives the last factor. These assignments partition all tie-free labeled configurations, proving normalization. There is **no additional division by $k!$** on this ordered space.

Given the visible labels and skyline, the hidden labeled routes are independent with conditional law $\mu(A\cap D(s))/\mu(D(s))$. This is a regular conditional-density statement, not conditioning on an event of positive mass at one exact continuous skyline. If $k=N$, the hidden vector is empty and the zeroth power is one. If $k<N$ and $\mu(D(s))=0$, the stratum density is zero there and no truncated law is required at that exceptional point. Invisible routes are thus neither newly observed points nor unconstrained draws from the original law. [SKYLINE-LIKELIHOOD]

**Common support and the complete singular stratum.** Specialize to the pair used above: $n$ product-uniform routes versus $m=n+1$ routes with $c=n/m$ and

```math
F_c(x,y)=1-(1-xy)^c,\qquad
f_c(x,y)=c(1-xy)^{c-2}(1-cxy)>0.
```

Let $D_0$ and $D_c$ be the dominated-region masses under the two route laws. For $k\le n$, cancellation of the falling factorials gives the exact likelihood ratio of skyline laws

```math
L_k(s)=\frac{m}{m-k}\prod_{i=1}^k f_c(x_i,y_i)
             \frac{D_c(s)^{m-k}}{D_0(s)^{n-k}}.
```

Both densities are positive on every common ordered stratum. Hence the entire singular part of the alternative is $B=\{K=m\}$, with mass $p_n>0$; there is no additional singular set inside $A=\{K\le n\}$. In particular the full forward divergence is infinite. A fixed interior certificate from §2.25 is only one event inside $B$ in this $m$-route model. It need not capture every possible skyline with $m$ minima. [SKYLINE-LIKELIHOOD]

**The full support certificate is factorially rare.** The following argument uses the actual joint density, not independence of its coordinate ranks. For $t=xy$,

```math
\partial_x\partial_y\log f_c(x,y)
 =\frac{2-c}{(1-t)^2}-\frac{c}{(1-ct)^2}>0.
```

Integrating this inequality over a nondegenerate rectangle gives strict total positivity of order two. Conditional on the increasing, distinct $x$ and $y$ order statistics, a rank assignment has weight proportional to the product of its paired densities. Reversing any concordant pair strictly decreases that product. Repeated swaps reach the fully reversed assignment, whose weight is strictly below the average of the $m!$ assignment weights. All $m$ routes are minimal precisely in that reversed assignment. Integrating its conditional probability, and using positive density on an open antichain region for the lower bound, proves

```math
0<p_n<\frac1{m!}.
```

Waiting only for $B$ on independent fresh vectors therefore has alternative mean $1/p_n>m!$ and never stops under the baseline. Its alternative miss probability after $T$ vectors is $(1-p_n)^T$. These are statements about this support-only method, not lower bounds for every test: the common strata also contain likelihood information. [SKYLINE-LIKELIHOOD]

**Ordinary information remains after the certificate is removed.** Normalize the alternative on $A$, writing $Q_1^A=Q_1(\cdot\mid A)$. Relative to the baseline skyline law $Q_0$, its density is $L/(1-p_n)$. For every fixed $n\ge1$,

```math
0<\mathrm{KL}(Q_1^A\Vert Q_0)<\infty,
\qquad
0<\mathrm{KL}(Q_0\Vert Q_1^A)<\infty.
```

For finiteness, $f_c\ge c$ and $D_c\ge cD_0$ give $L\ge c^mD_0$. Also $\log^+f_c(x,y)\le(2-c)[-\log(1-x)]$. The region $D(s)$ contains a visible point's upper rectangle, so $-\log D_0$ is bounded by the sum of $-\log(1-X_j)-\log(1-Y_j)$ over the underlying routes. These sums have finite expectation in both worlds: each marginal term has mean one under the uniform law and $1/c$ under the stated alternative. Taking logarithms of the exact likelihood now bounds both needed positive parts by these integrable quantities and finite $n$-dependent constants. Conditioning on $A$ multiplies the expectation bound by at most $1/(1-p_n)$. The negative part of a probability-density KL integrand is controlled by $-r\log r\le1/e$ for $0<r<1$.

For strictness, use the $k=1$ stratum. Its likelihood tends to one as $x,y$ tend to zero. Instead hold $y$ in an interior compact interval and put $x=1-\varepsilon$. Here $D_0=\varepsilon(1-y)$ and

```math
D_c=\varepsilon^c+(1-y)^c-(1-y+\varepsilon y)^c
    =\varepsilon^c+O(\varepsilon),
\qquad
L_1=C(y)\varepsilon^{cn-(n-1)}(1+o(1))
    =C(y)\varepsilon^{1/m}(1+o(1))\longrightarrow0,
```

where $C(y)>0$. Continuity makes this nonconstancy a distinction on positive-measure neighborhoods, not just on null boundary points. Normalizing cannot make the two laws equal, so both finite divergences are positive. At $n=1$ the count on common support is always one, yet the visible coordinates still carry this information. [SKYLINE-LIKELIHOOD]

The density and conditional divergences do not supply a sharp large-$n$ rate, a finite-query implementation, or an optimal testing rule. Those conclusions require their own moment, tail, extraction and resource arguments. In particular, removing the singular support certificate is different from discarding all discriminating information, while an infinite forward divergence is different from an efficient finite-sample test.

### 2.28 Sharp information and vector cost in the ideal skyline channel

For the known pair in §2.27, common-support information has a sharp scale despite the infinite forward divergence. Keep $m=n+1$, fresh independent vectors, and retention without mutation. Write $Q_0,Q_1$ for the full skyline laws of $n$ product-uniform routes and $m$ routes with density $f_{n/m}$, respectively. As $m\to\infty$,

```math
\mathrm{KL}(Q_0\Vert Q_1)\sim\frac{(\log m)^2}{4m^4},
\qquad
H^2(Q_0,Q_1)\sim\frac{(\log m)^2}{8m^4},
\qquad
H^2(P,Q)=\int(\sqrt{dP}-\sqrt{dQ})^2.
```

The Hellinger convention has **no factor $1/2$**, and both expressions include the alternative-only stratum $K=m$. For each fixed $0<\alpha<1/2$, this yields $\Theta_\alpha(m^4/\log^2m)$ vector cost in the ideal experiment revealing each complete exact skyline: a lower bound on baseline expected started-vector cost for common adaptive protocols, and a matching-order fixed-sample upper bound. It does not make forward KL finite or turn exact coordinates into a finite-query observation. The proof below separates moment transfer, entropy integration and the resource statement. [SHARP-SKYLINE]

**A local score with a controlled remainder.** Let $E$ be the lower undominated region, $U=|E|$, $Z=mU$, $M=K-Z$, and

```math
A=\sum_{(x,y)\in S}xy-m\int_E xy\,dx\,dy,
\qquad V=\frac{M^2-K}{2m^2}+\frac{2A}{m}.
```

Expanding the exact common-support likelihood from §2.27 gives

```math
\log L=V+R,\qquad |R|\le40(K/m+U)^3
\quad\text{on }\{K/m\le1/2,\ U\le1/2\}.
```

The downset property of $E$ bounds each visible product by $U$ and each integral $\int_E(xy)^j$ by $U^{j+1}$, controlling the expansion terms. The bound is local, not a global Taylor estimate. Under the fixed-count uniform law, the record and area identities give, with $h=H_n$ and $H_n^{(2)}=\sum_{j\le n}j^{-2}$,

```math
\mathbb E_0M^2=h+O(\log^2m/m),\qquad
\mathbb E_0K=h,\qquad
\operatorname{Var}_0K=h-H_n^{(2)},\qquad
\mathbb E_0K^2=h^2+h-H_n^{(2)}.
```

These facts do not assert exact centering of $V$: even $\mathbb E_0M=-1/m$, rather than zero. The needed sharp quantity is the second raw moment of the score. [SKYLINE-SCORE] [SKYLINE-BASELINE]

The fixed-count baseline moments can be derived exactly before introducing the auxiliary Poisson process. For n≥1 product-uniform sample points, let U be the uncovered area and K the skyline count, with H_r=Σ_(j≤r)1/j and H_r^(2)=Σ_(j≤r)1/j². Then E₀U²=[H_(n+2)²−H_(n+2)^(2)+2(H_(n+2)−1)]/[(n+1)(n+2)] and E₀(KU)=[H_(n+1)²−H_(n+1)^(2)+H_(n+1)−1]/(n+1). For two independent query points, each comparable orientation contributes J_n=∫xy(1−xy)^n dxdy; the probability that two distinguished added labels are both minima already includes both incomparable orientations, so it must not be doubled again. For KU only the orientation in which the sample point covers the query is excluded. These identities give E₀U²=11/18 and E₀(KU)=3/4 at n=1. Writing m=n+1, a=H_m and Δ_m=E₀(K−mU)²−H_n, the polynomial V above has exact mean Δ_m/(2m²)+2[(a−1)/(m²(m+1))−1/(m(m+1)²)], which is asymptotic to −a²/(2m³), and equals −7/72 at n=1. This is the mean of the baseline polynomial, not E₀log L, KL or a testing-information formula; the localized remainder alone does not justify integrating it. The event decomposition supplies the ordinary proof, without a new run of the recorded controls. [S38:L11–73](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP11/t20-next-frontier-20261008/baseline-skyline-moments-review/REVIEW.md#L11-L73)

**Poisson compensation and the fourth moment.** Introduce an auxiliary uniform Poisson process $\Pi_m$ of intensity $m$ on the unit square, including its empty skyline. Its skyline density is $m^K e^{-Z}$. Changing the intensity to $me^{-t}$ and using normalization gives the exact identity

```math
\mathbb E_\Pi\exp[-tK+(1-e^{-t})Z]=1.
```

In particular $\mathbb E_\Pi M=0$ and $\mathbb E_\Pi M^2=\mathbb E_\Pi Z=:a_m$. Integrating the empty-lower-rectangle probability gives

```math
a_m=\int_0^m(\log m-\log u)e^{-u}\,du=\log m+O(1).
```

Conditional on the Poisson count $N$, $K$ has the ordinary uniform-record law, including $K=0$ when $N=0$. Thus
$\operatorname{Var}_\Pi K=\mathbb E(H_N-H_N^{(2)})+\operatorname{Var}(H_N)=O(\log m)$: on $m/2\le N\le2m$, $H_N-\log m$ is bounded, and the two Poisson tails control its squared remainder. Since $Z=K-M$, this also gives $\operatorname{Var}_\Pi Z=O(\log m)$ and $\mathbb E_\Pi Z^2=a_m^2+O(\log m)$.

The dyadic empty-rectangle argument supplies, for every fixed positive integer $r$,

```math
\|Z\|_{r,\Pi}\le1+\lceil\log_2m\rceil(r!)^{1/r}.
```

Indeed each nonnegative band variable has strict tail at most $e^{-t}$, hence $r$th moment at most $r!$ by layer cake; Minkowski needs no independence between bands. Constants may depend on fixed $r$. Four derivatives of the normalized tilt give

```math
\mathbb E_\Pi M^4
=6\mathbb E_\Pi(M^2Z)+4\mathbb E_\Pi(MZ)
 -3\mathbb E_\Pi Z^2+\mathbb E_\Pi Z.
```

First Cauchy–Schwarz and the raw $Z^2$ bound give $\mathbb E_\Pi M^4=O(\log^2m)$. Centering $Z$ at $a_m$ then sharpens the two mixed terms to
$\mathbb E_\Pi(M^2Z)=a_m^2+O(\log^{3/2}m)$ and
$\mathbb E_\Pi(MZ)=O(\log m)$. Therefore

```math
\mathbb E_\Pi M^4\sim3\log^2m.
```

The mixed term has a plus sign and has not been discarded. This derives the coefficient without assuming a Gaussian limit. [SKYLINE-POISSON] [SHARP-SKYLINE]

**Uniform integrability makes conditioning legitimate.** Differentiation through order six is justified at each finite $m$ by Poisson exponential moments: $K\le N$ and $0\le Z\le m$. The sixth derivative has expectation zero and is

```math
M^6-15M^4Z-20M^3Z+45M^2Z^2-15M^2Z
 +60MZ^2-6MZ-15Z^3+25Z^2-Z.
```

Put $F_6=\mathbb E_\Pi|M|^6$ and $\ell=1+\log m$. Each mixed term $M^iZ^j$ has $i\le4$ and $i+2j\le6$. Hölder and the fixed-order area moments bound its absolute expectation by $C_{i,j}F_6^{i/6}\ell^j$; larger integer moments cover any noninteger exponent. Dividing by $\ell^3$ yields, for $x=F_6/\ell^3$,

```math
x\le C(1+x^{1/6}+x^{1/3}+x^{1/2}+x^{2/3}).
```

Hence $x$ is bounded, and $M^4/\log^2m$ is uniformly integrable under the varying Poisson laws.

The conditional hidden-point law gives the exact density of the fixed-count skyline relative to $\Pi_m$:

```math
r_n(s)=\frac{\Pr\{\operatorname{Poi}(m(1-U))=n-K\}}
                   {\Pr\{\operatorname{Poi}(m)=n\}}.
```

The numerator is zero for a negative index and, when $n\ge1$, for the empty skyline. On $U\le1/2$, the Poisson mode bound and Stirling inequalities give $r_n\le2e^{1/24}<3$. Also $K+Z=O_{\mathsf P}(\log m)$ and $M=O_{\mathsf P}(\sqrt{\log m})$ under $\Pi_m$. Setting $v=m-Z$ and $q=m-1-K$ gives $q-v=-M-1=o_{\mathsf P}(\sqrt m)$ and $q/m,v/m\to1$. The local Stirling expansion of the Poisson mass therefore proves $r_n\to1$ in probability. The truncated density $r_n1_{\{U\le1/2\}}$ is bounded, so uniform integrability transfers the fourth moment on this region. On its complement, the fixed-count empty-rectangle tail is superpolynomially small and $|M|\le m$. Consequently

```math
\mathbb E_0M^4\sim3\log^2m.
```

Neither convergence in probability alone nor conditioning on a count has been used as a general moment-transfer principle. In particular, the Poisson zero-mean identity is not transferred. [SKYLINE-POISSON] [SHARP-SKYLINE]

The weighted compensation identity also has a direct posterior-variance proof. In the auxiliary intensity-m Poisson model, conditional on skyline S with K visible points and dominated region D of area1−U, the total count is K+Poi(m(1−U)); conditional on the hidden count, those points are iid uniform in the dominated region. Equivalently the hidden configuration is a Poisson process restricted to that region, as a conditional-density statement rather than conditioning on a positive-probability exact continuous skyline. For w(x,y)=xy, let T be the sum of w over all points and A=Σ_S w−m∫_E w as above. Then E(T|S)=m∫_[0,1]²w+A and Var(T|S)=m∫_D w². Total expectation and variance, with Var(T)=m∫_[0,1]²w², give EA=0 and EA²=mE∫_Ew². The lower-rectangle void probability e^(−mxy) yields the displayed weighted integral without assuming independence between the random region and the process. The empty skyline contributes A=−m/4 and must remain in these identities. They hold in the auxiliary Poisson model; the fixed-count use still requires the restricted-density and exceptional-tail arguments, and does not inherit zero centering. This supplies a derivation of the identity used by the sharper result, not a competing rate claim or a fresh execution of the review’s controls. [After4384 source 90, lines 19–31](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP11/t20-next-frontier-20261008/full-skyline-log-squared-review/REVIEW.md#L19-L31) [After4384 source 90, lines 87–111](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-live-20261009/checkpoints/CP11/t20-next-frontier-20261008/full-skyline-log-squared-review/REVIEW.md#L87-L111)

A normalized bounded-density counterexample makes the uniform-integrability requirement concrete. For k≥3, give an event A_k probability 1/k, put X_k=k·1_(A_k), and define r_k=2 on A_k and r_k=(k−2)/(k−1) off it. Then 0<r_k≤2, E r_k=1, and r_k→1 in probability, yet E X_k=1 while E(r_kX_k)=2 for every k. For each fixed cutoff B, E[X_k·1_(X_k>B)]=1 whenever k>B, so the family is not uniformly integrable. The densities define genuine probability changes; neither normalization nor boundedness prevents them from doubling the whole expectation carried by rare large values. This is an explicit ordinary realization of the sharp-skyline review's two-atom warning, not a skyline-law counterexample or a substitute for the proved sixth-moment estimate. [After3884 source 172, lines 76–108](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP12/t20-next-frontier-20261008/sharp-skyline-information-review/REVIEW.md#L76-L108)

**From the score to an integrated likelihood square.** The fixed-count identities and Cauchy–Schwarz now imply
$\mathbb E_0(M^2K)=h^2+O(\log^{3/2}m)+o(\log m)$, and hence
$\mathbb E_0(M^2-K)^2\sim2\log^2m$. The weighted compensation identity

```math
\mathbb E_\Pi A^2
=m\int_{(0,1)^2}(xy)^2e^{-mxy}\,dx\,dy
\le\frac{2\log m+1/9}{m^2}
```

and the same restricted-density and complement-tail argument give
$\mathbb E_0(A/m)^2=O(\log m/m^4)$. The random undominated region is not assumed independent of the process. The second term in $V$ is therefore negligible in $L^2$, proving

```math
\mathbb E_0V^2\sim\frac{\log^2m}{2m^4}.
```

For the Taylor step, take $J=\lceil\log_2n\rceil$, $t=20\log m$ and

```math
B_m=eH_m+t+(m/n)(1+Jt),\quad
\beta_m=(J+1)m^{-20},\quad G_m=\{K+mU\le B_m\}.
```

Both full skyline laws satisfy $Q_i(G_m^c)\le\beta_m$. For the alternative count, a shared-uniform coupling orders the conditional coordinate quantiles and dominates its lower-record count by an ordinary uniform-record count. It does not assume independent alternative record indicators. The area bound uses the common one-rectangle void probability and the dyadic union bound. Thus $B_m=O(\log^2m)$, and eventually $G_m$ is in common support and in the local expansion region. On it,

```math
\sup_{G_m}|\log L|\le23(B_m/m)^2\longrightarrow0,
\qquad
\mathbb E_0[R^2 1_{G_m}]=O(\log^6m/m^6).
```

Globally under $Q_0$, $|V|\le5$, so the omitted score square is at most $25\beta_m$. The $L^2$ triangle inequality then yields

```math
\mathbb E_0[(\log L)^2 1_{G_m}]\sim\frac{\log^2m}{2m^4}.
```

The global logarithm envelope $\|\log L\|_{2,Q_0}\le4m^2$ is retained for exceptional entropy; it is not itself a sharp second-moment estimate. [SKYLINE-COUNT] [SKYLINE-POISSON] [SHARP-SKYLINE]

**The full divergences, including singular mass.** Let $p_n=Q_1(K=m)$ and $\phi(v)=-\log v+v-1$. Because $\mathbb E_0L=1-p_n$, the exact identities are

```math
\mathrm{KL}(Q_0\Vert Q_1)=\mathbb E_0\phi(L)+p_n,
\qquad H^2(Q_0,Q_1)=\mathbb E_0(\sqrt L-1)^2+p_n.
```

On $G_m$, uniform Taylor expansion gives $\phi(e^a)\sim a^2/2$ and $(e^{a/2}-1)^2\sim a^2/4$, with the ratios extended continuously at zero. On the complement, $\phi(L)\le|\log L|+L+1$, so its expectation is at most
$4m^2\sqrt{\beta_m}+2\beta_m=o(\log^2m/m^4)$. The $L$ term needs the **alternative** tail bound, not just the baseline one. The Hellinger remainder is at most $2\beta_m$ since $(\sqrt L-1)^2\le1+L$. Finally §2.27 gives $0<p_n<1/m!$, negligible at this scale. This proves the two stated constants for the unconditioned laws, without deleting or renormalizing the singular stratum. [SHARP-SKYLINE]

**Testing and actual started-vector cost.** Write $\mathcal D_m=\mathrm{KL}(Q_0\Vert Q_1)$ and $\rho_m=\int\sqrt{dQ_0\,dQ_1}=1-H^2/2$. A likelihood-ratio test at threshold one on $R$ independent exact skylines has sum of errors at most $\rho_m^R$. An observation with $K=m$ is assigned to world 1. Thus

```math
R=\left\lceil\frac{\log(1/\alpha)}{-\log\rho_m}\right\rceil
\sim16\log(1/\alpha)\frac{m^4}{\log^2m}
```

makes each error at most $\alpha$. This is the asymptotic of an affinity-based sufficient budget, not the exact optimal testing constant. The likelihood is a Borel function of the exact coordinates for the known pair.

Conversely, enlarge any common adaptive history by revealing a vector's entire skyline at its first observation. Each new reveal contributes conditional reverse information $\mathcal D_m$; retained endpoint answers are functions of that reveal, and common world-independent policy randomization contributes none. For every finite actual-action horizon $T$,

```math
\mathrm{KL}(\mathcal H_{0,T}\Vert\mathcal H_{1,T})
\le\mathcal D_m\mathbb E_0N_T.
```

Suppose $\Pr_0\{\text{finite stop, decision 0}\}\ge1-\alpha$ and
$\Pr_1\{\text{finite stop, decision 1}\}\ge1-\alpha$. Binary data processing for the terminal-0 events, monotone convergence and lower semicontinuity give

```math
\mathbb E_0N\ge\frac{\operatorname{kl}(1-\alpha,\alpha)}{\mathcal D_m},
\qquad
\frac{\operatorname{kl}(1-\alpha,\alpha)}{\mathcal D_m}
\sim4\operatorname{kl}(1-\alpha,\alpha)\frac{m^4}{\log^2m}.
```

Every fresh vector is charged from its first observation, including one queried forever; infinite expectation is allowed. Correctness conditional only on termination is insufficient. The lower bound applies to endpoint protocols too, while the upper bound uses the stronger ideal exact-skyline observation. Together they establish the fixed-confidence order for ideal baseline or worst-world expected vector cost. [SKYLINE-POISSON] [SHARP-SKYLINE]

**What the rate does not implement.** The asymptotic has no effective numerical cutoff, all-$n$ budget, all-confidence guarantee or larger-class minimax assertion. Exact skyline extraction, finite-precision likelihood evaluation and endpoint-query costs remain separate.

The selected pre-freeze author diagnostic has a narrower evidential scope than this argument. It specifies exact symbolic tilt derivatives, but checks the integrated sixth identity only through intensity degree five, including the empty stratum, and direct fixed-count moments only for n=1,…,4. Its selected posterior configurations are not a convergence or uniform-integrability proof. The arithmetic constants 1/4, 1/8 and 1/16 additionally insert the score-moment coefficient 3−2+1=2; they do not independently establish that limit. A finite three-atom control retains alternative-only mass and the unhalved Hellinger convention. These are bounded diagnostic instructions, not a newly observed run, numerical interval certificate or substitute for the moment and tail arguments above. [CP07-21-S200](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP12/t20-next-frontier-20261008/sharp-skyline-information-review/author_replay_pre_freeze/controls.py#L53-L220)

**The finite-score comparator must include strict exceedance.** The separate finite-geometric source states its intended decision in terms of $R$ observed rational scores $J_{L,1},\ldots,J_{L,R}$ and a rational threshold $t$: choose world 1 exactly when

```math
\sum_{r=1}^R J_{L,r}\ge Rt,
```

including equality, and choose world 0 otherwise. Its result statement and §6 use this predicate, but the historical procedural step 4 says to choose 1 on equality and 0 otherwise. That sentence must be read with the correction **“at least the threshold,”** not as an equality-only test. For example, one score 3 at threshold 2 is accepted by the intended rule and rejected by equality alone; a tie is accepted by both. The two inspected `decide` and `run_plan` function excerpts already use `>=`. This is a text-versus-code distinction, not an observed failure of those functions. [FINITE-GEOMETRIC-SCORE] [FINITE-GEOMETRIC-COMPARATOR]

The direction matters to the source's conditional error argument. For $e>0$, if $|\bar J_L-\bar J|\le e$, $t=b+2e$ and the alternative ideal mean is at least $b+4e$, a world-1 error under the corrected rule has $\bar J_L<t$, hence the ideal mean exceeds $\bar J$ by more than $e$. The equality-only rule additionally rejects observations above $t$ and lacks that containment. The historical edition and its literal sentence are preserved as provenance; this corrected exposition does not certify the approximation, mean-gap or variance premises. Nor does it adopt the extractor, finite-geometric algorithm, eventual error budget, query-cost result or physical instrument. Those require their own complete proof and implementation assessment, not just the comparator correction.

### 2.29 Finite grids recover the rounded skyline

An exact skyline and a finite rounded skyline are different readouts. The latter nevertheless has a deterministic extraction theorem. Let $S$ be a finite multiset of $N$ points in $[0,1]^2$, held unchanged throughout all queries, and suppose the available noiseless oracle is

```math
B(a,b)=1\quad\Longleftrightarrow\quad
\exists(x,y)\in S:\ x\le a,\ y\le b.
```

For an integer $L\ge1$, put $Q_L(x)=\lceil Lx\rceil$, including $Q_L(0)=0$. Queries at $(a/L,b/L)$ are exactly queries on the integer multiset $S_L=\{(Q_L(x),Q_L(y)):(x,y)\in S\}$, because $x\le j/L$ iff $Q_L(x)\le j$. Count distinct minimal locations, not duplicate labels, and denote the original and rounded counts by $K,K_L$. [FINITE-SKYLINE-READOUT]

**What rounding preserves.** Always $K_L\le K$. A rounded minimum has an original point mapping to it. Descending a finite dominance chain gives an original minimal ancestor; monotonicity of $Q_L$ places that ancestor's image below the rounded minimum, so the two images must coincide. Thus every rounded minimum is the image of an original one. If no two labeled points share a coordinate bin in either coordinate, all strict coordinate orders are preserved and $K_L=K$. This is a sufficient condition, not a condition the extractor observes or certifies. Without it, strict loss is possible: $(1/4,1/2)$ and $(1/2,1/4)$ are two minima, but at $L=1$ both round to $(1,1)$.

**The finite procedure and its query bound.** Work in integer indices, initially setting $b=L$ and the output list empty. While $b\ge0$:

1. Query $B(1,b/L)$; on a miss, terminate.
2. Binary-search $0,\ldots,L$ for the least $a$ with $B(a/L,b/L)=1$.
3. Binary-search $0,\ldots,b$ for the least $y$ with $B(a/L,y/L)=1$.
4. Output $(a,y)$ and set $b=y-1$.

Both searches have an already-known true upper endpoint. A quantized point supplies the second search's hit. Its first coordinate cannot be below $a$, by the first search, and its second cannot be below $y$, by the second; hence $(a,y)$ is occupied. A point strictly dominating it would violate one of those same least-hit properties, so it is globally minimal. Any other minimum in the current search region must have second coordinate below $y$: points with both coordinates at least $(a,y)$ are dominated, and a point with a smaller first coordinate in the old ceiling has already been excluded. Points excluded in earlier rounds have higher second coordinate and cannot dominate a later output. Induction therefore gives all and only the rounded minima, in strictly increasing first and decreasing second coordinate order.

This proof includes ties and duplicate locations. An empty input ends at the first miss; a minimum with $y=0$ ends the loop without a negative-coordinate query. Points at 0 or 1 need no exceptional search rule. If $d_L=\lceil\log_2(L+1)\rceil$, each search uses at most $d_L$ new queries, and the actual oracle-call count satisfies

```math
T\le K_L+1+2K_Ld_L\le1+N(1+2d_L).
```

Every existence probe and a possible terminal miss are included. A singleton search needs no new query; cached answers could reduce the count but are not assumed. When only an upper bound $N\le m$ is known, replacing $N$ by $m$ gives a usable deterministic bound without observing the hidden route count. This is a bound for the stipulated exact oracle, not a bound on physical duration, precision, retention, reset or arithmetic cost. [FINITE-SKYLINE-READOUT]

**A distributional bridge for counts, not exact coordinates.** For the known pair in §2.27, either coordinate of an alternative route has CDF $1-(1-t)^c$, $c=n/(n+1)$. Its largest nonzero-bin probability is at most $L^{-c}$, since $(r+1)^c-r^c\le1$ for integers $r\ge0$ and $0<c\le1$. The uniform world's bin masses $1/L$ satisfy the same bound; the singleton zero bin has probability zero. For two independent routes, a same-bin probability is $\sum_jp_j^2\le\max_jp_j$. A union bound over the two coordinates and route pairs therefore gives, in either world,

```math
\Pr(K_L\ne K)\le m(m-1)L^{-c},\qquad m=n+1.
```

No independence between the two coordinates of one route is used. For a fixed positive integer $R$ of retained vectors, coupling rounded and original counts on the same routes gives failure probability at most $Rm(m-1)L^{-c}$ that any count differs. That union bound itself needs no independence between vectors; any separate statistical test still needs its own reset/independence assumptions.

For $0<\eta<1$, choose $A=m(m-1)R/\eta$ and $L=\max(1,\lceil A^{m/n}\rceil)$. If $A=p/q$ is positive rational, compute the least positive integer satisfying

```math
L^nq^m\ge p^m.
```

Integer doubling finds a true upper endpoint and integer binary search finds the least one. This realizes the ceiling without floating-point powers. The resulting coupling failure is at most $\eta$. If a specified ideal count test on these $R$ vectors already has per-world error at most $\alpha$, applying its identical threshold and tie convention to the extracted counts has error at most $\alpha+\eta$: on the event that all counts match, the decisions are identical. This implication does not itself establish the ideal test's moments, choice of $R$, small-$n$ fallback or asymptotic rate. [FINITE-SKYLINE-READOUT]

The deterministic output is the quantized minimal antichain. It neither certifies the collision-free event nor recovers arbitrary original real coordinates or dominated routes. Accordingly, the ideal sharp rate in §2.28, this extraction theorem and a finite score-test guarantee are separate results. Expected or total query asymptotics, a comparison with face-only tests, noise tolerance and a physical realization require additional arguments; none follows merely from the finite-query bound above.

The finite-skyline review supplies a separate small-case count-test bridge, conditional on its imported ideal-law inputs. At n=1 those inputs are K=1 surely in world0, E_1 K−1>1/4 and Var_1(K)<=1/4. On R independent ideal vectors, the threshold 1+1/8 therefore has zero world0 error and world1 error at most16/R by Chebyshev. Taking R>=ceiling(16/alpha) and paying the unchanged grid coupling error eta gives a finite rational test with per-world error at most alpha+eta. This is not the large-n count-plus-area score theorem below, and the present review does not reprove its ideal moment premises or the face-only KL comparison. Its separate count-only asymptotic resource bounds do not establish improved total-probe cost. The oracle, retention, independent-reset and calibration assumptions remain essential; its reported finite replays are not newly executed here. [After3134 source198](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP10/t20-next-frontier-20261008/finite-skyline-readout-review/REVIEW.md#L11-L24)

The count-readout report supplies an explicit resource bridge conditional on its sibling's ideal-count moments. For n>1 put δ=(H_n−1)/(n²−1), V_j=H_j−H_j^(2), W_n=V_(n+1)+H_(n+1)²−(H_n+δ)², and R=max(1,ceil(4max(V_n,W_n)/(αδ²))). The imported statements E₀K=H_n, E₁K=H_n+δ, Var₀K=V_n and Var₁K≤W_n make the midpoint test's per-world ideal error at most α by Chebyshev. The preceding exact grid with collision budget η transfers that decision to observable K_L with error at most α+η; rational α makes this budget and threshold exact for n≥2, while the separately stated n=1 fallback avoids a transcendental comparison. At fixed tolerances the report obtains R=O(n⁴/log n), log L=O(log n), and E_iT≤1+(1+2ceil(log₂(L+1)))E_iK per vector because K_L≤K. Thus endpoint calls are O(n⁵) in the worst case and O(n⁴log n) in expectation. Its comparison uses the existing full-face-only Ω_ε(n⁴) expected started-vector lower bound for this same known pair, common policies and unconditional correctness, so interior queries improve the vector scale without establishing improved total-query cost. The ideal moments and face-only theorem are explicitly imported, not independently reproved by this readout report; independent resets, a retained noiseless rational-endpoint oracle and known calibration remain premises. [After4634 fifth25 source 104, lines 73–108](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP10/t20-next-frontier-20261008/finite-skyline-readout/RESULT.md#L73-L108)

### 2.30 A finite geometric score attains the vector order

The extra step from §§2.28–2.29 to a finite test is to recover **area as well as count**, and to prove a score's mean separation under both full laws. Keep the known pair: $n\ge2$, $m=n+1$, $c=n/m$, $n$ iid product-uniform routes in world 0 and $m$ iid routes with CDF $1-(1-xy)^c$ in world 1. Queries use the stipulated noiseless rational-endpoint oracle on an unchanged retained vector; resets supply independent fresh vectors. Put $h=H_n$, $M=K-mU$ and

```math
J=M^2-K,\qquad b_n=\mathbb E_0J.
```

For fixed positive rational $\alpha,\eta$ with $\alpha+\eta<1$, a finite rational procedure below has per-world error at most $\alpha+\eta$ **for all sufficiently large $n$**. It uses $\Theta_{\alpha,\eta}(m^4/\log^2m)$ independent vectors. This is an additional score argument, not a consequence of the extraction theorem alone. [FINITE-GEOMETRIC-SCORE]

**The signal and its nonzero center.** With $V=J/(2m^2)+2A/m$ as in §2.28 and $\Lambda$ denoting its common-support likelihood, the already established inputs are

```math
\mathbb E_0J^2\sim2h^2,\qquad
\mathbb E_0(A/m)^2=O(h/m^4),\qquad
\|(\log\Lambda-V)1_{G_m}\|_2=o(h/m^2).
```

On the shrinking window $G_m$, $\sup|\log\Lambda|\to0$ and $\|\log\Lambda\,1_{G_m}\|_2=O(h/m^2)$. The exponential remainder therefore gives
$\|(\Lambda-1-V)1_{G_m}\|_2=o(h/m^2)$. Multiplying by $J$ and using Cauchy–Schwarz yields

```math
\mathbb E_0[J(\Lambda-1)1_{G_m}]
=\frac{\mathbb E_0J^2}{2m^2}+2\mathbb E_0(JA/m)
 +o(h^2/m^2)\sim\frac{h^2}{m^2}.
```

Here $2\mathbb E_0(JA/m)=O(h^{3/2}/m^2)$ is lower order. The global bounds $|J|\le m^2$, $|V|\le5$ on baseline support and the **two full-law** tails $Q_i(G_m^c)\le\beta_m$ justify replacing window moments and changing measure. In particular, the alternative-only stratum is included in the discarded term bounded by $2m^2\beta_m$, not removed by conditioning. Uniform $\Lambda\to1$ on the window likewise transfers the raw second moment; each omitted second-moment tail is at most $m^4\beta_m$. Thus

```math
\mathbb E_1J-b_n\sim h^2/m^2,\qquad
\operatorname{Var}_0J\sim2h^2,\qquad
\operatorname{Var}_1J\sim2h^2.
```

For the variance subtraction, the exact baseline formula, writing $a=H_m$ and $g=H_m^{(2)}$, is

```math
b_n=-\frac{2a}{m}+\frac{2}{m^2}
    -\frac{a^2-g-4}{m+1}-\frac{2(a+1)}{(m+1)^2}.
```

It is rational and $O(h^2/m)=o(h)$, so both squared means are negligible compared with $h^2$. It is generally **not zero**: replacing it by its limiting value would lose the relevant finite-$n$ centering. No alternative fourth-moment formula is assumed. [SHARP-SKYLINE] [SKYLINE-BASELINE] [FINITE-GEOMETRIC-SCORE]

**The finite prescription.** Compute exact rational harmonics and set

```math
R=\left\lceil\frac{192m^4}{\alpha h^2}\right\rceil,\qquad
L=\max\left\{\left\lceil\frac{32m^5}{h^2}\right\rceil,
              \left\lceil\left(\frac{m(m-1)R}{\eta}\right)^{m/n}\right\rceil\right\},
\qquad t=b_n+\frac{h^2}{4m^2}.
```

The power ceiling uses the integer inequality from §2.29: if $m(m-1)R/\eta=p/q$, choose the least positive integer $L_{\rm collision}$ with $L_{\rm collision}^{n}q^m\ge p^m$. Doubling followed by integer binary search terminates, without a floating-point or exact-real exponent oracle.

On each of $R$ fresh retained vectors, extract the rounded minimal corners $(a_i,b_i)$, ordered by increasing first coordinate, and set $a_{K_L+1}=L$. Their rational uncovered area and score are

```math
U_L=\frac{a_1L+\sum_{i=1}^{K_L}(a_{i+1}-a_i)b_i}{L^2},
\qquad J_L=(K_L-mU_L)^2-K_L.
```

For an empty output set take $U_L=1$, $K_L=0$; this is an algorithmic boundary, not an empty vector in either statistical world. Computing area from these same corners uses no additional oracle queries and no observation of the hidden actual route count. Choose world 1 iff $\sum_{r=1}^R J_{L,r}\ge Rt$, **including strict exceedance and equality**, and world 0 otherwise. This is the corrected predicate in §2.28, not the historical equality-only sentence. All arithmetic and extraction terminate under the supplied oracle/reset contract. [FINITE-SKYLINE-READOUT] [FINITE-GEOMETRIC-SCORE]

**Why the finite errors are controlled.** Upward rounding loses at most $2/L$ area from each upper dominated rectangle, so deterministically $0\le U_L-U\le2m/L$. Let $C$ mean that all $R$ vectors have no two labeled routes sharing a bin in either coordinate. On $C$, $K_L=K$, hence

```math
|J_L-J|\le m|U_L-U|\,|2K-m(U+U_L)|
          \le4m^3/L\le e,\qquad e=\frac{h^2}{8m^2}.
```

The score difference has no fixed sign. The marginal-bin bound in §2.29 gives $Q_i(C^c)\le Rm(m-1)L^{-c}\le\eta$; no independence of $C$ from the scores or between a route's coordinates is used. For sufficiently large $n$, the moment equivalents give $\mathbb E_1J-b_n\ge4e$ and both variances at most $3h^2$. On $C$, a wrong world-0 decision forces $\bar J-b_n\ge e$; a wrong world-1 decision forces $\mathbb E_1J-\bar J>e$, since $t=b_n+2e$. Apply Chebyshev to the **unconditioned ideal** averages on the independent vectors, then pay the coupling failure separately:

```math
Q_i(\text{wrong decision})
\le\eta+\frac{3h^2}{Re^2}
=\eta+\frac{192m^4}{Rh^2}\le\eta+\alpha.
```

Neither conditional moments on $C$ nor an unconditional score-bias bound has been assumed. This proves existence of an eventual cutoff, not a computed numerical $n_0$. [FINITE-GEOMETRIC-SCORE]

**What resources are bounded.** Put $d_L=\lceil\log_2(L+1)\rceil$. The actual extraction bound and $K_L\le K$ give

```math
T\le1+m(1+2d_L),\qquad
\mathbb E_iT\le1+(1+2d_L)H_m.
```

The second inequality uses $\mathbb E_0K=H_n$ and the additional shared-uniform count coupling $\mathbb E_1K\le H_m$, not independent Joe record indicators or an unreceived exact alternative mean. At fixed $\alpha,\eta$, $R=\Theta(m^4/h^2)$ and the prescribed $L$ is polynomially bounded, so $d_L=O(\log m)$. Consequently total oracle calls are $O(m^4)$ in expectation in either world and $O(m^5/\log m)$ deterministically in the worst case. These are mathematical **upper bounds**, not query-optimal rates or physical durations. [SKYLINE-COUNT] [FINITE-SKYLINE-READOUT] [FINITE-GEOMETRIC-SCORE]

The count-control program supplies an exact candidate integral without supplying its full statistical derivation. Write Hₙ=Σⱼ₌₁ⁿ1/j and, for n≥2, Iₙ=n∫₀¹(−log z)(1−z)ⁿ⁻²[1−nz/(n+1)]dz. Differentiating the elementary beta integral in its first parameter at 1 and 2 gives ∫₀¹(−log z)(1−z)ⁿ⁻²dz=Hₙ₋₁/(n−1) and ∫₀¹(−log z)z(1−z)ⁿ⁻²dz=(Hₙ−1)/[n(n−1)]. Substitution therefore yields Iₙ=Hₙ+(Hₙ−1)/(n²−1), whose positive gap is less than 1/(n+1), since 0<Hₙ−1<n−1. At n=1 the corresponding integral instead equals [ζ(2)+1]/2, obtained by expanding (1−z)⁻¹ and integrating its nonnegative terms. The program requests rational polynomial checks for n=2,…,64, finite high-precision quadrature and a finite inverse-quantile coupling grid. None was run here, and the quadrature is not a certified interval calculation. Identifying Iₙ with the alternative skyline's expected count still requires the density-to-product-integral argument, which this control body does not give. The preceding oracle-cost bound continues to use the independently justified coupling inequality rather than assuming that statistical identification. [AFTER1884-F25-024](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP10/t20-next-frontier-20261008/skyline-count-information/controls.py#L8-L35) [AFTER1884-F25-024](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP10/t20-next-frontier-20261008/skyline-count-information/controls.py#L36-L68)

For fixed $0<\varepsilon<1/2$, choose positive rational $\alpha,\eta$ with $\alpha+\eta\le\varepsilon$. The procedure uses exactly $R$ started vectors and meets §2.28's known-pair lower-bound contract: common policies, independent fresh vectors, unconditional terminal correctness and charging every vector from its first observation. Thus the independent-vector order is $\Theta_\varepsilon(m^4/\log^2m)$, including optimal baseline expected and worst-world expected started-vector cost. This does not prove an exact optimal constant, endpoint-query optimality, a growing-confidence bound or unknown-pair minimax performance. [SHARP-SKYLINE]

The construction is finite for each supplied $n\ge2$, but its accuracy guarantee is only eventual; no effective cutoff, all-$n$ budget or $n=1$ fallback is established here. Rational arithmetic cost, physical precision, noisy observation, retention and reset availability remain separate. This mathematical transfer does not certify the complete historical program or its execution. Its exact scientific inputs and the additional count argument suffice for the theorem; three historical source-binding/review declarations remain unreceived, so the historical package's review and currentness claims remain unknown.

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored Reference Definitions -->
[1]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/theory/lineages/h-continuation/continuation_complete_orthing.md

<!-- Restored PR #40 owner-work reference definitions -->
[10]: https://gdz.sub.uni-goettingen.de/id/PPN235181684_0071
[2]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3add44ffbe7e0bf188f870259bce338387385e1e5c04a5d98a3716cb2c2a84cc/RESULT.md
[23]: https://arxiv.org/pdf/2104.00934
[30]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-live-20261009/checkpoints/CP19/graph-constrained-continuation-20261009/GraphContinuation.lean
[CAL-G075]: https://api.github.com/repos/theislampill/orthemology/git/blobs/2382221a307c00755ebf677b391192533e115cc4
[CAL-G083]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b7b25c98126d1fe8ee34fa1d60199614a01a7582
[CAL-G086]: https://api.github.com/repos/theislampill/orthemology/git/blobs/88685df4e519bdc5c6fc45f91ee57f35acd5bf0a
[CAL-G089]: https://api.github.com/repos/theislampill/orthemology/git/blobs/f66410ddbd48ea61d0ae50f2a13956887e3b64ee
[CAL-G090]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b8e6bb7ed5f6a1f26c4b62fea2b223767b001935
[CAL-G095]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5fa0a9c38677e23776e8ebf3e8be155874055a14
[CAL-G100]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5b362016c4fe1e78ef5fdc69d60feb6e54cfc26d
[CAL-G101]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5dffd429d871c8a3a4793f9a5d4261cc6f316870
[CAL-G103]: https://api.github.com/repos/theislampill/orthemology/git/blobs/a09d4630e6091e9ff692de8a17672cafd5d2f8d7
[CAL-G104]: https://api.github.com/repos/theislampill/orthemology/git/blobs/67e09f4b53aeb36e933afb7bf2ecae36df8385cc
[CAL-G105]: https://api.github.com/repos/theislampill/orthemology/git/blobs/ea0fb12b4eafd2ac9c3b1edfb9e31b4762d79d26
[CAL-G113]: https://api.github.com/repos/theislampill/orthemology/git/blobs/2003b34dc885babe9f655de9b34fdad2b3ad45eb
[CAL-G115]: https://api.github.com/repos/theislampill/orthemology/git/blobs/804afc7e0636df2ad2ec200b446402974d9aff56
[CAL-G116]: https://api.github.com/repos/theislampill/orthemology/git/blobs/28d5f068f52d438d542dfce8476e128efd879bc2
[CAL-G118]: https://api.github.com/repos/theislampill/orthemology/git/blobs/723e3d5292a2c51eb83c1317bc24ad6d827f8e1a
[CAL-G119]: https://api.github.com/repos/theislampill/orthemology/git/blobs/6a0ee4e1275efeaaf32ba03520accd2b300ab4f8
[CAL-G123]: https://api.github.com/repos/theislampill/orthemology/git/blobs/c0675e2cd36258fbb6de5b28ffae7a8ff0d1d52c
[CAL-G125]: https://api.github.com/repos/theislampill/orthemology/git/blobs/f95a2741cdac014e65fcda028873e3a0d1673253
[CAL-G126]: https://api.github.com/repos/theislampill/orthemology/git/blobs/28592a6faa5f0988043b603e8318a48ea7a85794
[CAL-G129]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b1800b3be65b38ef4116817afd7b9ff4a6ef759d
[CAL-G131]: https://api.github.com/repos/theislampill/orthemology/git/blobs/8cbfc831a732c9738089f86acfd60e5baa31aaf2
[CAL-G132]: https://api.github.com/repos/theislampill/orthemology/git/blobs/d175ce0204cdbd4556f2aa2914021193ac10448c
[CAL-G134]: https://api.github.com/repos/theislampill/orthemology/git/blobs/323b35e3a4827ab25416d551c84372cf88b11ed7
[CAL-G137]: https://api.github.com/repos/theislampill/orthemology/git/blobs/fd1c39b4bed42c37d997c95be9fb64b4b7d1a33b
[CAL-G141]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b6f90e933cdba73072c489049414b1697be29b39
[CAL-G142]: https://api.github.com/repos/theislampill/orthemology/git/blobs/0e36c9ded80d8dd66672cf9fede89f2b9d551ad5
[CAL-G155]: https://api.github.com/repos/theislampill/orthemology/git/blobs/e0e2c715a00d6f30ebcbaeb6481c169f4c1c5538
[CAL-G196]: https://api.github.com/repos/theislampill/orthemology/git/blobs/63a1c424dec9dd07651388b7bef35c55d050e436
[CAL-G198]: https://api.github.com/repos/theislampill/orthemology/git/blobs/e631f2dab46506d48cfc2768f5309ae0ef95655e
[CAL-G199]: https://api.github.com/repos/theislampill/orthemology/git/blobs/659eebbe5efe9d41589672e9f1cb028522d4db8c
[CAL-G220]: https://api.github.com/repos/theislampill/orthemology/git/blobs/d9b737b26933106a0b9d1514885258615f1be0ff
[CAL-G222]: https://api.github.com/repos/theislampill/orthemology/git/blobs/15ae2b54e8f03d1ad77ec847ac13b6c90d3d5542
[CAL-G226]: https://api.github.com/repos/theislampill/orthemology/git/blobs/f0db1129d302068796b259a1336a1705cbca2b5a
[CAL-G227]: https://api.github.com/repos/theislampill/orthemology/git/blobs/25e35d5edaf99b6d5ac27ddf1127b2f6c37da9ec
[CAL-G232]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b8f59704178741de31e2892dc7b7c3a22acad857
[CAL-G234]: https://api.github.com/repos/theislampill/orthemology/git/blobs/f9472f2eedcda5ab8730c9b39b4cc8ba56a05409
[CAL-G235]: https://api.github.com/repos/theislampill/orthemology/git/blobs/c2a93f4852ebc75537c5c1f0d9d8fe63f1aef1b3
[CAL-G236]: https://api.github.com/repos/theislampill/orthemology/git/blobs/fbf8d798308fa7908e9087e669a3f4d062b5d723
[CAL-G250]: https://api.github.com/repos/theislampill/orthemology/git/blobs/33a695f9e7757917e97c5a45955778833f29fc8a
[CAL-G258]: https://api.github.com/repos/theislampill/orthemology/git/blobs/1ff7aecfe72f0b58be22568a1b930fd5726b6b67
[CAL-G259]: https://api.github.com/repos/theislampill/orthemology/git/blobs/f90c8890bf1aac14d97b9d1aa6d916d00f36927a
[CAL-G263]: https://api.github.com/repos/theislampill/orthemology/git/blobs/ffa0f99c8497c8db4fb320794d9dfb522702a434
[CAL-G264]: https://api.github.com/repos/theislampill/orthemology/git/blobs/f2e0acfba79f13f46d75f7dc3fe357f8b2786552
[CAL-G265]: https://api.github.com/repos/theislampill/orthemology/git/blobs/675a0768967d78edec1c3e468a6fe825f7e38efb
[CAL-G277]: https://api.github.com/repos/theislampill/orthemology/git/blobs/4b0fe3410c068ef3d1df425d0f55222627665a92
[CP09-INTERIOR-PROBABILITY]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5dfdd66444601c47ba4c32272eb29fb1371bdc87
[CP09-KL-RATE]: https://api.github.com/repos/theislampill/orthemology/git/blobs/f78244c657922e59291a613448a2205787e7be2d
[CP09-KL-REVIEW]: https://api.github.com/repos/theislampill/orthemology/git/blobs/8753df7f4b6bef586619c189ff6a74ac784e757b
[CP09-PANEL]: https://api.github.com/repos/theislampill/orthemology/git/blobs/fb05690672522a0ba5e8ce8497cba1ec8ccabd5c
[CP09-READOUT]: https://api.github.com/repos/theislampill/orthemology/git/blobs/6b94bb3513a3c6feda47a85c60c7f1dd60fd6bfe
[CP09-READOUT-REVIEW]: https://api.github.com/repos/theislampill/orthemology/git/blobs/94c8c7cd740e946536cb42b2f67d69d985ddbf94
[FINITE-GEOMETRIC-COMPARATOR]: https://api.github.com/repos/theislampill/orthemology/git/blobs/1d0c78e5619eb924404551e0cdb4f87b315bf583
[FINITE-GEOMETRIC-SCORE]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b4a993ae5430dd04d6ccf316011e9dac4f0f4164
[FINITE-SKYLINE-READOUT]: https://api.github.com/repos/theislampill/orthemology/git/blobs/0f3dfe5549fa141ddf1e7622fd4c90ebfcf83b31
[R44-BA01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/d3fe73b8da69da58562bed55f69dcdb2fc783f53
[R44-BA02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/c4e5f623c4e2c2a158063834877ec28e1ed1edf5
[R44-BA03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/604f6ec1d45109c9074a36f299ee5cb6e8b5779e
[R44-BA04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/4cb7702ad1ab47873d8059ca22c4b76d61db8100
[R44-BB01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/c742dcb30bd7153981b34d5294d0d4c94de3b21d
[R44-BB02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5b26d5a04fc8ec9afe87346b7cc738217670482c
[R44-BB03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/7102855d7a1af2be14ac3d9d25ca0d7edf925450
[R44-BB04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/7989f01bb0e810562d4ae40db3ce012d0dc29032
[R44-BB05]: https://api.github.com/repos/theislampill/orthemology/git/blobs/8a767b4709b8d5ce89f459fd16dcf5304ac9154c
[SHARP-SKYLINE]: https://api.github.com/repos/theislampill/orthemology/git/blobs/95a544a08a4d29d3db1cb0584ae57538a3a223ac
[SKYLINE-BASELINE]: https://api.github.com/repos/theislampill/orthemology/git/blobs/12e47a63dd7f047be456d62a61b684e59cee7b32
[SKYLINE-COUNT]: https://api.github.com/repos/theislampill/orthemology/git/blobs/cc529b668b68fc42cfecdfeb2ed62bd402f200c6
[SKYLINE-LIKELIHOOD]: https://api.github.com/repos/theislampill/orthemology/git/blobs/651035bd014b84ac3b994fae2d9eae29e2f2429a
[SKYLINE-POISSON]: https://api.github.com/repos/theislampill/orthemology/git/blobs/1caa7aea0cb34844ecdf3710b535992bd170c3b2
[SKYLINE-SCORE]: https://api.github.com/repos/theislampill/orthemology/git/blobs/8ec02672bb555c06cc212514e561fe7b40e9efda
[specialist-a-predictive]: https://github.com/theislampill/orthemology/blob/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce/docs/project-closure/ar8r-v11/post-merge-proposals/six-lane-v14-intake/specialist-a/source-files/rounds/SPA-R12_PREDICTIVE_QUOTIENT.md
