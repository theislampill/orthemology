# Product-Mixture Rank, Order Couplings, Work Clocks, and Factored Belief Filters

> **Status:** Post-P2-B distributed-estate scientific incorporation (not peer reviewed; not empirically validated). Synthesizes the recovered Paper 11 unsealed mathematical families (`REC-01`–`REC-10`, `CF01`–`CF05`, plus `REC-07` preserved explicitly as `PENDING_MATHEMATICAL_CHALLENGE` and `APP-01` noted only as an adjacent negative application). Every result preserves its exact controlling source version, review/addendum binding, prior-art attribution, and preserved failure/repair record.

[Studies Index](../README.md) · [Section Index](README.md) · [Current Frontiers](../../docs/reader/CURRENT-FRONTIERS.md) · [Meniscus Architecture](../../docs/registries/meniscus-milestone-architecture.md)

---

## 1. Weak Three-Way Parity Product-Mixture Rank and Sharp Fixed-Bit Parity Samplers (`REC-01`, `REC-02`)

### Theorem 1.1 (Weak Three-Way Parity Nonnegative Product-Mixture Rank 4 & Quantitative Separation, `REC-01`)
*Source lineage: `WEAK_THREE_WAY_PARITY_ALREADY_REQUIRES_FOUR_PRODUCT_COMPONENTS.md` (exact blob `08c267b92ba19ce47b7681d2dca90bc99382fc6e`), paired with `WEAK_PARITY_PREDECESSOR_CORRECTION_1210.md` and `ADDENDUM_1211.md`.*

On binary signs $x_i \in \{-1, +1\}$ ($i = 1, 2, 3$), let
$$P_a(x) = \frac{1}{8}(1 + a x_1 x_2 x_3), \qquad 0 < |a| \le 1.$$
Its singleton and pair moments vanish and its triple moment is $a$. (Unlike the signed tensor rank-1 difference in [tensor-moments-and-realizability.md](tensor-moments-and-realizability.md) §1.3 or the bivariate matrix-width equivalence in [posterior-equivalence-and-fisher-dynamics.md](posterior-equivalence-and-fisher-dynamics.md) §3.5, this concerns the **nonnegative product-mixture rank** of the probability law itself.)

1. **Exact Rank 4 for All Nonzero Amplitudes:** For every $0 < |a| \le 1$ (including arbitrarily weak full-support interactions $0 < |a| < 1$), the exact nonnegative product-mixture rank of $P_a$ is **4**.
   - *Conditional-mean orthogonality proof:* Suppose $P_a = \sum_{j=1}^k w_j \prod_{i=1}^3 p_{ij}$ ($w_j > 0$, $\sum_j w_j = 1$) with component conditional means $m_{ij} \in [-1, 1]$. Set $v_0 = (\sqrt{w_j})_j$ and $v_i = (\sqrt{w_j} m_{ij})_j$. Then $v_0 \cdot v_i = \mathbb{E}[X_i] = 0$ and $v_i \cdot v_\ell = \mathbb{E}[X_i X_\ell] = 0$ ($i \neq \ell$). Each $v_i \neq 0$, else $m_{ij} \equiv 0$ forces $\mathbb{E}[X_1 X_2 X_3] = \sum_j w_j m_{1j} m_{2j} m_{3j} = 0$, contradicting $a \neq 0$. Thus three nonzero mutually orthogonal vectors lie in the $(k-1)$-dimensional subspace $v_0^\perp$, forcing $k \ge 4$.
   - *4-component attainment:* Conditioning on $(X_1, X_2)$ attains $k = 4$. Explicitly for $0 < |a| < 1$, set $r = |a|^{1/3}$ and mix equally the four full-support product laws with mean vectors $r s$ ($s_1 s_2 s_3 = \operatorname{sign}(a)$); at $|a| = 1$, the four deterministic parity atoms attain $k = 4$.
2. **General $n$-Coordinate Witness & Exact 3-Binary Rank Gap:** For $n \ge 3$ bounded real coordinates that are conditionally independent given a finite latent component, pairwise uncorrelated unconditionally, and have nonzero full centred moment $\mathbb{E}[\prod_{i=1}^n (X_i - \mathbb{E}X_i)] \neq 0$, the same orthogonality proof forces at least $n + 1$ components (sharp for $n = 3$; does **not** extend the all-amplitude lower bound to $2^{n-1}$ for $n > 3$, where the strong-mode exponential bound remains separate). Any pairwise independent law on three binary coordinates has exact nonnegative product-mixture rank **1 or 4, never 2 or 3**; however, no fixed finite i.i.d. sample size $N$ can uniformly decide rank 1 vs. 4 across arbitrarily small $|a| > 0$, because $\operatorname{TV}(P_a^{\otimes N}, P_0^{\otimes N}) \le N|a|/2$.
3. **Quantitative Separation from Rank $\le 3$ Laws:** For any law $Q$ of nonnegative product-mixture rank $\le 3$ with $\operatorname{TV}(Q, P_a) \le \varepsilon$ ($c = |a|$), the centred latent-mean Gram matrix $G$ has rank $\le 2$, off-diagonal entries $|G_{ij}| \le 2\varepsilon + 4\varepsilon^2$, and diagonal $G_{ii} \ge c^2 - 4c\varepsilon$ ($\varepsilon < c/2$). Strict diagonal dominance yields a contradiction whenever $c^2 > 4(c+1)\varepsilon + 8\varepsilon^2$, giving the conservative Gram bound
   $$\operatorname{TV}(Q, P_a) \ge \delta(c) = \frac{\sqrt{(1+c)^2 + 2c^2} - (1+c)}{4} > 0,$$
   strengthened in the subsequent predecessor-correction note to the conservative lower bound $|a|/8$ (still not asserted sharp; rank-1 uniform approximation has $\operatorname{TV} = |a|/2$). Positive separable local likelihoods preserve product-mixture rank exactly, whereas nonseparable likelihoods proportional to $1 + a x_1 x_2 x_3$ raise rank from $1$ to $4$.
4. **Controlling Predecessor Attribution & Version-Binding Record:**
   - *Prior-art credit:* **Montúfar & Morton** (Proposition 3.10 and Remark 3.12, restricted Boltzmann / product-mixture rank literature) already imply the rank-4 obstruction for $P_a$, including arbitrarily weak nonzero interactions. Orthemology's bounded increment is the elementary conditional-mean proof, quantitative separation bounds, and observation/restoration receiving consequences—not a new external rank theorem.
   - *Preserved SHA discrepancy:* While the original rank note and sampler note match their historical review bindings identically, the stored `WEAK_PARITY_PREDECESSOR_CORRECTION_1210.md` body's computed SHA-256 differs from the SHA asserted in `ADDENDUM_1211.md`. Both records are retained; exact-version review binding for that specific correction copy remains open pending version reconciliation (without inferring mathematical invalidity or tampering).

### Theorem 1.2 (Sharp $n+k$ Fixed-Bit Sampler for Pure Parity, `REC-02`)
*Source lineage: `PURE_PARITY_LAWS_HAVE_SHARP_FIXED_BIT_SAMPLERS.md` (exact blob `fc848eb8895cd5aa250bd037584ab3516c873e7b`; historical combined weak-interaction review).*

For $P_a(x) = 2^{-n}(1 + a \prod_{i=1}^n x_i)$ on $n$ binary signs with reduced dyadic amplitude $a = m/2^k$ ($m$ odd, $0 < |m| < 2^k$), assuming no other random input or retained source seed:
1. **Exact Worst-Case Fair-Bit Cost $n + k$:** Every atom has probability $(2^k \pm m)/2^{n+k}$ with odd numerator, so any bounded fair-bit algorithm (padded on early termination) requires $B \ge n + k$ bits.
2. **Constructive Attainment:** Draw $X_1, \dots, X_{n-1}$ independently using $n - 1$ fair bits, set $s = \prod_{i=1}^{n-1} X_i$, draw an independent uniform integer $U \in \{0, \dots, 2^{k+1}-1\}$ using $k + 1$ fair bits, and set $X_n = +1$ iff $U < 2^k + m s$. Then $\mathbb{P}(X_n = +1 \mid X_1,\dots,X_{n-1}) = (1 + a s)/2$, attaining $P_a$ in exactly $n + k$ bits without exponential tables.
3. **Boundary Cases & Resource Separation:** $a = 0$ requires exactly $n$ bits; $a = \pm 1$ requires exactly $n - 1$ bits (last sign deterministic); nondyadic rational $a$ forbids any finite worst-case fair-bit budget. High nonnegative product-mixture rank (rank 4 at $n=3$, exponential in the strong-mode regime for large $n$) therefore coexists with linear-in-$n$ sequential fair-bit generation: latent-product width and sequential random-bit cost measure distinct operational resources.

---

## 2. Graded Monotone Objectives, Joint Order-Defect / Minimum-Change Couplings, Dyadic Corrections, and All-Coupling Marginal Bounds (`REC-03`–`REC-06`)

### Theorem 2.1 (Boolean Route Guarantees vs. All Graded Monotone Objectives, `REC-03`)
*Source lineage: `BOOLEAN_ROUTE_GUARANTEES_DO_NOT_ORDER_ALL_GRADED_OBJECTIVES.md` (exact blob `babb771c0d4dad655648af8c766dded3419514da`; historical `graded-order-independent-review`).*

Let $S$ be a finite poset, $A \subset \Delta(S)$ a nonempty compact convex set of probability laws, and $B \subset \Delta(S)$ any nonempty set (convexity and compactness of $B$ are unnecessary when using $\inf_{b \in B}$). Set $\ell_A(f) = \min_{a \in A} \mathbb{E}_a[f]$ and $\ell_B(f) = \inf_{b \in B} \mathbb{E}_b[f]$.
1. **Exact Characterization:** $\ell_A(f) \le \ell_B(f)$ holds for **every** order-preserving real function $f : S \to \mathbb{R}$ **if and only if** every $b \in B$ stochastically dominates at least one $a \in A$ (with $a$ allowed to depend on $b$).
   - *Proof mechanism:* Let $C$ be the finitely generated closed upward-flow cone generated by $\{e_y - e_x : x \le y\}$ in the zero-mass subspace; $b - a \in C$ iff $b$ stochastically dominates $a$ (by topological-order flow decomposition and transitivity). Compactness of $A$ makes $A + C$ closed and convex. If $b \notin A + C$, strict hyperplane separation yields $f$ with $\mathbb{E}_b[f] < \inf_{u \in A + C} \mathbb{E}_u[f]$; finiteness forces $f \in C^*$ (order-preserving), contradicting $\ell_A(f) \le \ell_B(f)$.
2. **Three-State Countermodel (Boolean Sufficiency Fails for Graded Objectives):** On the chain $s_0 < s_1 < s_2$, let $A = \operatorname{conv}\{(1/2, 0, 1/2), (0, 1, 0)\}$ and $B = \{(2/5, 3/10, 3/10)\}$. Every increasing Boolean event has a no-worse lower guarantee in $B$ ($\{s_2\}$: $0 \le 3/10$; $\{s_1, s_2\}$: $1/2 \le 3/5$), yet for the graded objective $f = (0, 1, 2)$ (or rescaled $(0, 1/2, 1)$), $\ell_A(f) = 1 > 9/10 = \ell_B(f)$ (the upper-tail dominance inequalities require $\lambda \ge 4/5$ and $\lambda \le 3/5$ simultaneously). Different minimizing laws witness different Boolean tails.
3. **Convexification Caveat:** Dropping convexity of $A$ breaks the actual-member witness: for $A = \{(1/2,0,1/2), (0,1,0)\}$ (endpoints only) and $b = (1/4, 1/2, 1/4)$, $\min_A \mathbb{E}[f] \le \mathbb{E}_b[f]$ holds for every $f$, yet $b$ dominates neither endpoint. Convexifying $A$ can invent lotteries unavailable under the physical or operational contract.

### Theorem 2.2 (Simultaneous Minimum Order Defect and Minimum Changed Mass, `REC-04`)
*Source lineage: `SHARP_ORDER_DEFECT_AND_MINIMUM_CHANGE_CAN_BE_ATTAINED_TOGETHER.md` (exact blob `023b4125d1a1a797c21287b717f820243d532f5a`; historical `order-defect-independent-review`).*

For probability laws $P, Q$ on a finite poset $S$, define the upper-set deficiency and total variation
$$D(P, Q) := \max_{U \subset S\text{ upward closed}} [P(U) - Q(U)] \ge 0, \qquad T := \operatorname{TV}(P, Q).$$
1. **Joint Attainment:** Among all couplings $(X, Y)$ of $(P, Q)$, $\min \mathbb{P}(X \not\le Y) = D(P, Q)$, $\min \mathbb{P}(X \neq Y) = T$, and **a single coupling attains both minima simultaneously**.
   - *Proof mechanism:* Reserve the maximal diagonal $C(x) = \min(P(x), Q(x))$ (total mass $1 - T$). The subtracted residuals $P' = P - C$ and $Q' = Q - C$ have common total mass $T$, disjoint supports, and identical upper-set differences $P'(U) - Q'(U) = P(U) - Q(U)$. In the bipartite flow network with capacities $P'(x)$ from source, $Q'(y)$ to sink, and $\infty$ on $x \to y$ ($x \le y$), max-flow/min-cut gives maximum order-supported residual mass $T - D$; any completion of the remaining $D$ mass violates the order and every residual pair changes state, yielding changed mass $T$ and order defect $D$ simultaneously.
2. **Concrete 3-Bit Route Certificate & Nontransitive-Menu Boundary:** For $P$ placing $1/5$ each on $\{000, 111, 110, 101, 011\}$ and $Q$ placing $1/10$ on $111$ and $3/10$ on each pair state, $T = 3/10$ and $D = 1/10$ (attained by $U = \{111\}$): the explicit kernel changing $3/10$ and violating order on $1/10$ is already jointly optimal, certifying that no repair can achieve $Q$ without protected-task loss. *Controlling review boundary:* Outside a transitive poset—when allowed transitions form a **nontransitive** actuator menu—the separate minima need not be jointly attainable; moreover, minimal positive defect $D > 0$ does not authorize forbidden downward moves.

### Theorem 2.3 (Dyadic Endpoints with Nondyadic Conditional Correction & Optimal $3/2$-Bit Sampler, `REC-05`)
*Source lineage: `DYADIC_ENDPOINT_LAWS_NEED_NOT_HAVE_BOUNDED_BIT_CORRECTIONS.md` (blob `106150a58f45f5ec54547cdfc5b0ab69c1c85c0d`) and later private seed-reconstruction/rational-dyadic successors (e.g., checkpoint `1713`).*

On ordered states $0 < 1$, let $P = (3/4, 1/4)$ and $Q = (1/2, 1/2)$ (both dyadic), with initial state $X$ observed and only keep or $0 \to 1$ promotion permitted ($1$ cannot be demoted).
1. **Bounded Fair-Bit Impossibility & Sharp Approximation:** Any exact lawful controller must promote $0 \to 1$ with conditional probability $k = 1/3$ ($1/4 + \frac{3}{4}k = 1/2$), impossible with any fixed finite budget $B$ of fresh fair bits ($N = 2^B$). Among all $B$-bit controllers (promotion $j/N$), the sharp unconstrained TV error is $1/(4 \cdot 2^B)$ (choosing nearest integer to $N/3$; overshoots $1/2$ for odd $B$), while the sharp one-sided ($P(Y=1) \le 1/2$) error is $(2^B \bmod 3)/(4 \cdot 2^B)$ (attained by $j = \lfloor N/3 \rfloor$).
2. **Early Rejection vs. Expected-Cost-Optimal Sampler (Preserved Repair):**
   - *Early two-bit rejection:* Drawing 2 bits, rejecting $3$, and promoting on $0$ is valid and costs $8/3$ expected bits conditional on $X=0$ ($2$ unconditionally); truncating at $M$ trials gives error $4^{-(M+1)}$, which **does** attain the sharp even-budget ($B=2M$) bound (correcting an early draft that wrongly withheld even-budget optimality).
   - *Expected-bit-optimal sampler:* Flip fair bits until the first $0$ at position $T$ ($\mathbb{P}(T=n)=2^{-n}$) and promote iff $T$ is even. Promotion probability is $\sum_{m\ge 1} 2^{-2m} = 1/3$, conditional expected cost is $\mathbb{E}[T] = 2$, and unconditional expected cost under $P$ is $(3/4) \cdot 2 = 3/2$. Optimality among all exact fair-bit decision trees for $\mathrm{Bernoulli}(1/3)$ follows because at every depth $n$ at least one $n$-bit prefix must stay unresolved (else output probability is dyadic with denominator $2^n$), forcing $\mathbb{P}(T > n) \ge 2^{-n}$ and $\mathbb{E}[T] = \sum_{n\ge 0} \mathbb{P}(T > n) \ge 2$. (Distinct from uniform sampling on three labels.)
3. **Retained-Seed Contrast:** If $X = \mathbf{1}_{\{U=3\}}$ for a genuinely accessible retained uniform seed $U \in \{0,1,2,3\}$, setting $Y = \mathbf{1}_{\{U \in \{2,3\}\}}$ attains $Q$ order-preservingly with **zero** fresh bits—illustrating P10's distinction between actual retained source access and fresh entropy.

### Proposition 2.4 (All-Coupling Marginal Monotonicity & Link to Public Pair-Moment Reversal, `REC-06`)
*Source lineage: `MARGINAL_GROUND_GUARANTEES_COMPOSE_WITHOUT_INDEPENDENCE.md` (historical `marginal-ground-guarantee-review`), crediting Boros & Lee (`arXiv:2110.10672v4`, §2).*

Let $\phi : \{0,1\}^J \to \{0,1\}$ be coordinatewise monotone and $\mathcal{C}(p)$ the set of all probability laws on $\{0,1\}^J$ with marginals $p = (p_1, \dots, p_J)$. Define $L_\phi(p) = \min_{\mu \in \mathcal{C}(p)} \mathbb{E}_\mu[\phi]$ and $U_\phi(p) = \max_{\mu \in \mathcal{C}(p)} \mathbb{E}_\mu[\phi]$.
1. **Coordinatewise Monotonicity via Thinning/Promotion:** Both $L_\phi$ and $U_\phi$ are coordinatewise nondecreasing: for $p' \ge p$, independently thinning each $1$-coordinate of a law in $\mathcal{C}(p')$ with probability $p_i/p'_i$ yields a pointwise smaller coupled vector in $\mathcal{C}(p)$, proving $L_\phi(p) \le L_\phi(p')$; independently promoting each $0$-coordinate of a law in $\mathcal{C}(p)$ with probability $(p'_i - p_i)/(1 - p_i)$ proves $U_\phi(p) \le U_\phi(p')$. Consequently, if local controllers jointly guarantee $\mathbb{P}(G_i = 1) \ge p_i$, then $\mathbb{P}(\phi(G)=1) \ge L_\phi(p)$ without assuming independence (and by Theorem 2.1, the coupling proof extends to all graded monotone objectives).
2. **Exact Shared-Ground Bounds:** For $\phi = G_1 \land (G_2 \lor G_3)$, $L_\phi(p) = \max(0, p_1 + \max(p_2, p_3) - 1)$ and $U_\phi(p) = \min(p_1, p_2 + p_3)$ (at $p = (1/2,1/2,1/2)$, $[0, 1/2]$ vs. product value $3/8$, attained by $G_2 = G_3 = 1 - G_1$ and $G_1 = G_2 = G_3$).
3. **Scoped Link to Already-Public Pair-Moment Reversal:** Improving local marginals from $1/2$ to $3/5$ can still **lower** actual AND success from $1/2$ (law $\frac{1}{2}\delta_{00} + \frac{1}{2}\delta_{11}$) to $1/5$ (law $\frac{1}{5}\delta_{11} + \frac{2}{5}\delta_{10} + \frac{2}{5}\delta_{01}$), even as the conservative all-coupling floor $L_{\mathrm{AND}}$ rises from $0$ to $1/5$. The companion pair-moment parameterization and reversal interval are already incorporated in [information-and-predictive-states.md](information-and-predictive-states.md) §2.5 and are not duplicated here.

---

## 3. Finite-Epoch Risk-Safe Repair, Homogeneous Block Capture, and Exact Work-Clock Capacity (`CF01`, `CF02`)

### Theorem 3.1 (Finite-Epoch Risk-Safe Repair & Polynomial Homogeneous Block Capture, `CF01`)
*Source lineage: `FINITE_SOURCE_EPOCHS_HAVE_AN_EXACT_RISK_SAFE_CAPTURE_PROBABILITY.md` (`71491c73`) and `HOMOGENEOUS_BLOCK_CAPTURE_HAS_A_POLYNOMIAL_EXACT_FORMULA.md` (`a203aa0b`).*

1. **Exact Killed-Generator Capture Probability:** For the concrete count-repair task with target $K = (2m, m, 2m)$ ($m \ge 2$), donor rate cap $H$, positive-state Pearson risk budget, and independent exponential epoch expiry rate $\lambda$, set $A = 2m + 1$, $B = m$, and $z = \lambda/H$. The exact Bellman-optimal capture probability over all history-dependent policies is
   $$u = \frac{B+1}{B+1+z}, \qquad v = \frac{A}{A+z}, \qquad p = \frac{Au + Bv}{A + B + z}.$$
   The boundary case $m = 1$ has a distinct two-stage positivity formula. Under an explicit predictable expiry hazard bound $\kappa_t \le \Lambda$, compensator drift and a finite stopping-time bound yield the exact maximin value at constant rate $\lambda = \Lambda$ (no uncertified hazard bound or hidden expiry interlock is implied).
2. **Homogeneous Block Capture in $O(J^3)/O(J^2)$ Arithmetic:** For $J$ independent homogeneous blocks with separate caps, single-block capture CDF $F(t) = 1 - D e^{-bHt} - e^{-AHt} + D e^{-RHt}$ gives all-block CDF $F(t)^J$. Expanding by two grouped polynomial exponents yields at most $(J+1)^2$ terms, giving exact common-expiry capture probability and mean time in $O(J^3)$ construction and $O(J^2)$ re-evaluation per expiry rate—avoiding $7^J$ joint-state enumeration while explicitly preserving signed-cancellation, bit-complexity, and common-vs.-separate-expiry boundaries.

### Theorem 3.2 (Exact Work-Clock Backward Capacity Certificate & Persistent-Model Attainment, `CF02`)
*Source lineage: `EXACT_WORK_CLOCK_ATTAINABILITY_HAS_A_BACKWARD_CAPACITY_CERTIFICATE.md` (`16ac4a97`, canonical final binding with empty-target qualification) and `PERSISTENT_MODEL_LEARNING_CAN_PRESERVE_AN_EXACT_WORK_CLOCK.md` (`5e5243ce`).*

1. **Backward Capacity Equivalence:** On a finite state space with rank $L(x) \in \mathbb{N}$ (empty-target case handled explicitly as infeasible rather than vacuously attained), jumps lowering rank by at most $1$, total rate cap $\Gamma > 0$, and compact intrinsic feasible rate sets closed under radial downward scaling:
   - Every admissible policy's completion time is stochastically dominated by $\mathrm{Erlang}(L, \Gamma)$ with mean $\ge L/\Gamma$.
   - Defining the backward viable set $S_\Gamma$ recursively (retaining precisely states with supported capacity $C_x(S_\Gamma) \ge \Gamma$ into lower-rank viable successors), the following three statements are **equivalent**: (i) $x \in S_\Gamma$, (ii) exact attainment of the full $\mathrm{Erlang}(L(x), \Gamma)$ completion CDF, and (iii) equality of the mean completion time $L(x)/\Gamma$ (necessity proved via the nonnegative rank-drift deficit).
   - The exact critical attainable rate satisfies the recursion $\kappa_x = \max_r \min(r, C_x(S_r))$. *Actuator-geometry countermodels:* Two jobs of rates $1$ and $3$ have initial threshold $1$ despite aggregate $4$; a box allowing two unit first-stage branches reaches threshold $2$, whereas replacing the box by a union of rays reduces $\kappa_x$ to $1$.
2. **Persistent-Model Learning Work Clock & Unknown-Gain Fallback:** When the true model is fixed but unknown within a finite set (with observed physical state, action, and timing, and no extra model-revealing signal), lifting the certificate to support states $(x, B)$ requires total rate $\Gamma$ and exact unit rank progress under every still-possible model in $B$, updating $B$ upon observed transitions (converse proved using an auxiliary full-support prior as a proof device). A 3-model example learns only the task-relevant equivalence class yet attains exact $\mathrm{Erlang}(2, \Gamma)$. For unknown positive gain $g \ge g_{\min}$, the sharp fallback chooses the largest robustly lawful command $u^*$, achieving $1 - e^{-g_{\min} u^* t}$ (waiting without a jump cannot eliminate any finite positive-rate model).

---

## 4. Current-Validity Sparse Schedules, Action-Dependent Expiry, and Scalar Affine-Envelope Control (`CF03`)

*Source lineage: `CURRENT_VALIDITY_HAS_SPARSE_SCHEDULES_AND_SEPARATING_CERTIFICATES.md` (`c11b5d75`), `ACTION_DEPENDENT_EXPIRY_BREAKS_OCCUPATION_SUFFICIENCY.md` (`29823a5f`), and `ACTION_DEPENDENT_VALIDITY_HAS_A_SCALAR_ENVELOPE_CONTROLLER.md` (`6a33b5be`).*

1. **Action-Independent Expiry & $m$-Interval Sparse Schedules:** When model-dependent expiry continues after completion with known retention weight $w_\theta$, achieving target $z$ for $\max_\mu \min_{\theta=1,\dots,m} w_\theta[1 - \exp(-T r_\theta \cdot \mu)]$ reduces to the linear rate inequalities $r_\theta \cdot \mu \ge -\frac{1}{T}\log(1 - z/w_\theta)$, yielding a strict separating dual certificate and an optimal deterministic timed schedule using **at most $m$ action intervals** (realized by timed actual actions, not averaged actuators).
2. **Action-Dependent Expiry Breaks Occupation Sufficiency:** When expiry rate $\lambda_a$ depends on the active action $a$ (with completion rate $r_a$ and post-completion retention decay $\rho$), swapping two adjacent action blocks $(a, b)$ changes current-valid success by a positive common factor times
   $$g_a g_b\bigl[r_a(\lambda_b - \rho) - r_b(\lambda_a - \rho)\bigr].$$
   Hence sorting by $(\lambda_a - \rho)/r_a$ optimizes a fixed duration list, and **two schedules with identical occupation vectors** achieve $19/64$ vs. $5/32$ (gap $9/64$), disproving occupation-measure sufficiency.
3. **Scalar Affine-Envelope Controller & Preserved Validator Bug:** For the 3-state U/C/F terminal-occupancy problem, $V'(s) = \max_a\{r_a e^{-\rho s} - (r_a + \lambda_a)V(s)\}$; setting $W(s) = e^{\rho s} V(s)$ yields the scalar affine-envelope ODE
   $$W'(s) = \max_a(r_a - k_a W(s)), \qquad k_a = r_a + \lambda_a - \rho,$$
   giving an optimal deterministic schedule with at most $n - 1$ switches and exact logarithmic switch times (e.g., $(r,\lambda) \in \{(2,4), (1,0)\}$, $\rho = 1$ switches at remaining time $\frac{\log 2}{5}$).
   - *Prior-art credit:* General backward CTMDP terminal-occupancy control is credited to **Rabe & Schewe**; the bounded increment is the scalar affine-envelope reduction.
   - *Preserved implementation defect & scope split:* Theorem `PASS` and repaired implementation `PASS` have distinct scopes. The original purportedly exact validator silently admitted a raw floating-point threshold (`0.2`); the repaired implementation enforces strict `Fraction`/`int` exact-type rejection of floats and booleans.

---

## 5. Factored Hidden-State Control, Protected-Report Covariance Gate, Unknown-Mass Pearson Risk, Witness Weighting, and Static Common-Source Filters (`CF04`, `CF05`, `REC-08`–`REC-10`)

### Proposition 5.1 (Factored Hidden-State Monotone Control & P10 Compilation, `CF04`)
*Source lineage: `LOCAL_BELIEF_CONTROLLERS_COMPOSE_WITHOUT_OBSERVING_HIDDEN_GROUNDS.md` (`dea75ad9`) and `P10_CLOSURE_COMPILES_LOCAL_HIDDEN_STATE_CONTROLLERS.md` (`99c30ca6`).*

Under product initial hidden states, factored local transition/observation kernels, complete observation histories, independent private coins, Cartesian lawful menus, and a monotone Boolean terminal objective $\phi$, the central finite-horizon optimum is exactly $H_\phi(p_1, \dots, p_J)$, attained by independent local optimal belief controllers (general P10 observable closure already in [information-and-predictive-states.md](information-and-predictive-states.md) §§2.1–2.3). Three retained countermodels delimit scope: (i) correlated initial sources make cross-block evidence valuable; (ii) equal optimal scalar values can require opposite optimal actions; (iii) coarsening full history to a retained XOR action label destroys posterior product structure.

### Proposition 5.2 (Protected-Report Physical vs. Posterior Invariance, Exact Binary Covariance Gate, & Branch-vs.-Action Fisher Pullback, `CF05`)
*Source lineage: `HIDDEN_STATE_COMPRESSION_DOES_NOT_AUTOMATICALLY_PRESERVE_PROTECTED_REPORTS.md`, `BINARY_PROTECTED_BELIEF_SENSING_HAS_AN_EXACT_COVARIANCE_GATE.md` (bound by `FINAL_PRECISION_ADDENDUM.md`, SHA `a5a96779...`), and `QUALIFIED_PRODUCT_GROUNDS_SUPPORT_EXACT_FISHER_CONTROLLER_GEOMETRY.md`.*

1. **Physical vs. Posterior Invariance:** Correlated $(00,11)$ and independent fair bits share identical $A, B$ marginals, yet an $A$-only likelihood yields posterior $\mathbb{E}[B \mid o] = 4/5$ vs. $1/2$: physical $B$-conservation does **not** imply posterior $B$-report invariance (adding $B$ pulls back $B/5 + \frac{3}{5}AB$, repairing prediction without making the correlated report invariant).
2. **Exact Binary Covariance Gate:** For an informative $A$-only outcome with likelihoods $(l_0, l_1)$ and normalizing mass $Z > 0$,
   $$\Delta \mathbb{E}[B] = \frac{(l_1 - l_0)\operatorname{Cov}(A, B)}{Z},$$
   so posterior $B$ is preserved iff $\operatorname{Cov}(A, B) = 0$ (and under $|\operatorname{Cov}(A,B)| \le \eta$, $|\Delta \mathbb{E}[B]| \le |l_1 - l_0|\eta/Z$, sensitive to rare $Z$). *Controlling `FINAL_PRECISION_ADDENDUM.md` binding:* Positive product closure by induction explicitly requires action selection to depend only on admitted $A$-only history and exogenous coins independent of hidden states/noise.
3. **Branch-vs.-Action Fisher Pullback:** On the qualified product family (Fisher metric $dq^2/[q(1-q)]$), an $A$-only stochastic action contracts Fisher information by $(v-u)^2 q(1-q)/[q'(1-q')] \le 1$, whereas conditioning on a single outcome has pullback ratio $l_0 l_1 / Z^2$—which can **expand** Fisher information (reaching $400/169$ in the worked example), while the outcome-weighted average plus evidence information sums back to the original Fisher information.

### Proposition 5.3 (Unknown Block Masses in Pearson Risk Budgets, `REC-08`)
*Source lineage: `UNKNOWN_BLOCK_MASSES_CHANGE_THE_MEANING_OF_A_PEARSON_RISK_BUDGET.md` (historical exact-bound `PASS` supersedes the draft's pending header; general $f$-divergence decomposition inherited from `PROTECTED_CONDITIONAL_GEODESICS`).*

For blocks $B = 1, \dots, J$ with fixed report masses $m_B > 0$, unknown compatible source masses $w_B > 0$ ($\sum_B w_B = 1$), known conditional laws $k_B$, reported conditionals $r_B$, and $V_B = \chi^2(r_B \| k_B)$,
$$\chi^2(p \| q_w) = \chi^2(m \| w) + E_w, \qquad E_w := \sum_{B=1}^J \frac{m_B^2}{w_B} V_B.$$
1. **Uniform Relative Bound vs. Unbounded Absolute Excess:** Since $1 + \chi^2(m \| w) = \sum_B m_B^2/w_B$, the relative excess $E_w / [1 + \chi^2(m \| w)]$ is a weighted average of $\{V_B\}$, bounded uniformly by $\max_B V_B$ for all $w > 0$. However, for $J \ge 2$ and any $V_B > 0$, $\sup_{w > 0} E_w = +\infty$ (let $w_B \to 0$ at fixed $m_B > 0$), contrasting sharply with source-first KL $D(q_w \| p) = D(w \| m) + \sum_B w_B D(k_B \| r_B)$, whose conditional excess is bounded by $\max_B D(k_B \| r_B)$.
2. **Exact Lower-Mass Vertex Test:** Under warranted lower bounds $w_B \ge \omega_B > 0$ ($\sum_B \omega_B < 1$), convexity of $\sum_B a_B/w_B$ ($a_B = m_B^2 V_B$) yields the exact statewise worst-case conditional excess at the vertices of the truncated simplex:
   $$\max_{j \in \{1,\dots,J\}} \left[\sum_{i \neq j} \frac{a_i}{\omega_i} + \frac{a_j}{1 - \sum_{i \neq j} \omega_i}\right]$$
   (for total Pearson cap, replace $a_i$ by $m_i^2(1 + V_i)$ and subtract $1$; substituting controller envelopes $\varepsilon_i$ for $V_i$ gives a sufficient bound, exact only when envelopes are jointly attainable).

### Proposition 5.4 (Observation Weighting in the POMDP Witness Proof, `REC-09`)
*Source lineage: `OBSERVATION_WEIGHTING_IS_REQUIRED_IN_THE_WITNESS_PROOF.md`.*

In **Kaelbling, Littman, & Cassandra (1998)**, Appendix A (p. 131), the printed branch-selection inequality omits the observation likelihood $O(s', a, o^*)$ on both sides (verified directly on the primary PDF).
- **3-State / 2-Observation Counterexample:** States $\{1, 2, 3\}$, terminal guess $j$ gives reward $1$ in state $j$ (else $0$), root action $a$ leaves state unchanged with reward $0$ and observation $L$ with probabilities $(1, 0, 1/2)$ and $R$ with $(0, 1, 1/2)$, $\gamma = 1$. Policy $p$ always guesses $3$; $p^*$ guesses $1$ after $L$ and $2$ after $R$. At belief $b = (3/10, 3/10, 2/5)$, $V_{p^*}(b) = 3/5 > 2/5 = V_p(b)$, yet the printed **unweighted** branch comparison gives $3/10 < 2/5$ on **both** $L$ and $R$.
- **Exact Repair:** Restoring $O(s', a, o)$ gives $D_o = \sum_{s,s'} b(s) T(s,a,s') O(s',a,o)[V_{o(p^*)}(s') - V_{o(p)}(s')]$, yielding $D_L = D_R = 1/10 > 0$ and raising value from $2/5$ to $1/2$ upon replacing a single subtree. The witness theorem itself survives intact.

### Proposition 5.5 (Static Common-Source Product-Mixture Filter & Permission-History Repair, `REC-10` / `CF06`)
*Source lineage: `STATIC_COMMON_SOURCES_ADMIT_EXACT_PRODUCT_MIXTURE_FILTERS.md` (`47f2c9b5`; historical mathematical `PASS` and separate exact-`Fraction` `IMPLEMENTATION_REVIEW.md` `PASS`, 484 + 135 checks; pre-permission draft superseded).*

For a static latent variable $Z \in \{1, \dots, r\}$ and conditional product kernels $K_{iz}(x'_i, o_i \mid x_i, a_i)$, the product-mixture belief $b(z, x_1, \dots, x_J) = w_z \prod_i b_{iz}(x_i)$ is closed under exact Bayesian filtering: on any positive-evidence branch ($D = \sum_z w_z \prod_i \ell_{iz} > 0$, $\ell_{iz} = \sum_{x'_i} m_{iz}(x'_i)$), $w'_z = w_z L_z/D$ and $b'_{iz} = m_{iz}/\ell_{iz}$ in $O(r \sum_i |X_i|^2)$ arithmetic operations per realized branch (while full selected-action kernel validation scans $O(r \sum_i |X_i|^2 |O_i|)$ entries).
- **Task Evaluation & Cross-Source Value:** Monotone Boolean success is $\sum_z w_z H_\phi(q_{1z}, \dots, q_{Jz})$ (not $H_\phi$ of averaged marginals); sensing a fair latent bit at accuracy $4/5$ raises a second block's optimal guess from $1/2$ to $4/5$ (clairvoyance $1$, acquisition worthwhile iff cost $c < 3/10$).
- **Preserved Repairs & Scope Boundaries:** (i) *Permission-history repair:* The mixture belief is sufficient only **together with** the retained history/permission-controller state (equal posteriors can differ in remaining one-shot permissions). (ii) *Static-only limit:* Erasing $Z \mapsto Z' = 0$ while retaining $X_1 = X_2 = Z$ breaks single-component conditional independence. (iii) *Observation-law vs. posterior normalization:* In the paired beam-tracking / copied-observation-law note, exact normalization of copied dummy observations carries the factor $2^{-(n-1)}$ and must not be conflated with posterior invariance.

---

## 6. Pending Mathematical Challenge (`REC-07`) and Adjacent Negative Application (`APP-01`)

### Pending Result 6.1 (Convex Monotone Mixers Ground-Composition Error Floors — `REC-07`, `PENDING_MATHEMATICAL_CHALLENGE`)
*Standing: **Unqualified / pending independent mathematical challenge.** Static PyMARL/PyTorch v0.4.1 readback confirms standard $\alpha = 1$ ELU and nonnegative mixing weights at fixed states, which does **not** substitute for independent mathematical challenge or imply an empirical QMIX failure.*

For a fixed-side-state feed-forward mixer $F(x, y)$ with nonnegative edge weights, arbitrary fixed biases, and coordinatewise nondecreasing convex activations (e.g., ReLU, softplus, $\alpha=1$ ELU), layer induction proves $F$ is coordinatewise nondecreasing, jointly convex, and supermodular:
1. **AND ($H_{\mathrm{AND}} = xy$ on $[0,1]^2$, calibrated probability inputs):** Convexity between $(1,0)$ and $(0,1)$ gives uniform error floor $\varepsilon \ge 1/8$, attained by $F = \frac{1}{8} + \frac{7}{8}\max(0, x + y - 1)$. *Reparameterization caveat:* Allowing separate nonlinear utilities $u = \log x, v = \log y$ on $(0,1]^2$ lets $1 + \mathrm{ELU}(u+v) = xy$ represent AND exactly (clipping below $\delta$ gives error $\le \delta$); hence the $1/8$ floor is specific to calibrated probability coordinates.
2. **OR ($H_{\mathrm{OR}} = x + y - xy$ on $[0,1]^2$, four-corner obstruction):** Supermodularity at corners $(0,1,1,1)$ forces $\varepsilon \ge 1/4$ for real-valued outputs (sharp: $\frac{x+y}{2} + \frac{1}{4}$) and $\varepsilon \ge 1/3$ for $[0,1]$-valued outputs (sharp: $\frac{1+x+y}{3}$), **surviving arbitrary separate per-action scalar utilities** at fixed side state. Exact representation requires leaving the convex-activation class (e.g., multilinear $1 - (1-x)(1-y)$ or concave $1 - e^{-(u+v)}$ with $u = -\log(1-x)$). Because monotonicity alone suffices for $\arg\max$ decentralization, value-error floors do not imply argmax failure.

### Adjacent Negative Application 6.2 (Eye-Cipher MDL & Decipherment Negative Controls — `APP-01`)
*Standing: Retained separately as an adjacent negative scientific application (not absorbed into core Orthemology theory).*

Two archived cipher-analysis packages (`eye_cipher_orthemology_mdl_20261022`, `eye_cipher_decipherment_continuation_20261022`, 51 verified payloads) apply Orthemology's MDL, representation, and identification guards as finite negative controls: exact code-length accounting separates compact structured baselines ($483$/$515$-bit descriptions) from overfit mappings ($14{,}738$-bit cost), yields negative held-out predictions, and excludes homophonic consistency and modular periods $1$–$93$, without establishing any authenticated plaintext or key. Compression never substitutes for source-grounded identification.
