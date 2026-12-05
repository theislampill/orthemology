# Protected Acquisition, Finite-Value Identification, and Bregman Control

> **Status:** Post-R-0002 public scientific distillation (Option P2 / P2-B; not peer reviewed; not empirically validated). Synthesizes the substantive mathematical theorems, proof mechanisms, constructions, countermodels, and open frontiers developed in the post-17 October 2026 protected-acquisition research estate while preserving canonical private manuscripts in separate custody. Individual results retain their exact operational contracts, qualification levels, and non-claims.

[Studies Index](../README.md) · [Section Index](README.md) · [Current Frontiers](../../docs/reader/CURRENT-FRONTIERS.md) · [Meniscus Architecture](../../docs/registries/meniscus-milestone-architecture.md)

---

## 1. Problem Setting and Strict Non-Enlargement of the Observation Contract

Standard geometric-control and Bayesian-updating models frequently assume access to exact gradients, continuous state trajectories, or unconstrained prior densities. In protected inquiry and constructive correction under unknown noetic structure (`MEN-3`, `MEN-4`, `MEN-5`), the controller instead faces a **strictly restricted observation and action contract**:

- **State & Source Space:** Either a two-row / one-resource strictly convex allocation family, or a compact rational equality slice $P = \{q \in \Delta_{n-1} : A q = b\}$ of the probability simplex with strictly positive feasibility ($P^\circ \neq \varnothing$), dimension $d = \dim(\ker A) \ge 1$, and fixed unknown actual source $p \in P^\circ$.
- **Variational Value & Endpoint:** For any finite cost vector $c \in \mathbb{R}^n$, define
  $$V_c(p) := \min_{q \in P}\bigl\{\operatorname{KL}(q \| p) + c \cdot q\bigr\}, \qquad T_c(p) := \arg\min_{q \in P}\bigl\{\operatorname{KL}(q \| p) + c \cdot q\bigr\},$$
  with natural logarithms, $\operatorname{TV}(q, r) = \frac{1}{2}\|q - r\|_1$, and $\operatorname{osc}(E) = \max_e E_e - \min_e E_e$.
- **Permitted Data (Raw Adversarial Error):** The controller nominates an admitted support cost $C$ and finite rational amplitude $L > 0$, executes the experiment from $p$, receives a finite rational scalar report $z$ satisfying
  $$|z - V_{LC}(p)| \le e$$
  for a known positive rational $e$ independent of $L$, and restores the same source $p$ before the next experiment.
- **Excluded Oracles:** Optimizers, endpoint tables, exact gradients, expected-score sensors, continuous trajectories, and source-correlated timing signals are **not** supplied. Reports may be chosen adversarially, correlated, and dependent on the entire preceding history; **repetition is not assumed to reduce $e$**. Same-source restoration is load-bearing: an uncompensated residual dual shift alters subsequent value reports and invalidates naive inversion.

---

## 2. Global Fixed-Menu Finite-Value Identification on Two-Row Families

**Standing:** Independently reviewed mathematical theorem (manuscript-specific source-level qualification; does not independently certify floating-point/ODE runtime code or claim external priority).

### Theorem 2.1 (Two-Row Global Fixed-Menu Injectivity — Dual-Coordinate Contract, `MA-A1` / `MED-06`)
*Source lineage: Inquiry Companion A (`MANUSCRIPT.tex`, private cut `742d21e2...`, blob `c582691e...`, §§94–118, 145–193, 215–263, 350–410).*

Consider a steep separable one-resource allocation slice ($n \ge 2$, $x_j \in (l_j, u_j)$, $\sum_{j=1}^n x_j = a$) in reduced primal coordinates $y = (x_1, \dots, x_{n-1})$ ($x_n = a - \sum_{j<n} y_j$) with separable Legendre potential $\phi(y) = \sum_{j=1}^n f_j(x_j)$ ($f_j \in C^2$, $f_j'' > 0$, $f_j' \to \pm\infty$ at endpoints), diagonal curvatures $d_j := f_j''(x_j) > 0$, reduced primal Hessian $H(y) = \nabla^2\phi(y) = \operatorname{diag}(d_1, \dots, d_{n-1}) + d_n \mathbf{1}\mathbf{1}^\top$, conjugate $\psi(\eta) = \phi^*(\eta)$, and **dual coordinates $\eta = \nabla\phi(y) \in \mathbb{R}^{n-1}$** (so $\nabla^2\psi(\eta) = H(y)^{-1}$). Write $s_i := d_i^{-1} = 1/f_i''(x_i) > 0$ ($i = 1, \dots, n$) and $S := \sum_{k=1}^n s_k$. For known starting shifts $q_j$ and finite probe amplitudes $t_j > 0$, the **normalized Bregman finite-value probes** (corresponding to $V_c(y) = \min_x\{D_\phi(x, y) + c\cdot x\}$, which need not be KL for non-entropy potentials) are
$$G_j(\eta) := \frac{\psi(\eta - q_j) - \psi(\eta - q_j - t_j e_j)}{t_j} = \frac{V_j(\eta)}{t_j}.$$
Then:
1. **Inverse-Hessian $M$-Matrix Sign Structure:** By the Sherman–Morrison formula,
   $$(H^{-1})_{ij} = s_i \delta_{ij} - \frac{s_i s_j}{S}, \qquad \sum_{j=1}^{n-1} (H^{-1})_{ij} = \frac{s_i s_n}{S} > 0.$$
   Every off-diagonal entry of $H^{-1} = \nabla^2\psi$ is strictly negative and every row sum is strictly positive. (This $M$-matrix property holds in **dual** coordinates $\eta$; in primal coordinates $y$, the chain rule introduces an extra factor $H(y)$ and primal off-diagonals need not remain negative.)
2. **Segment-Averaged Dual Difference Identity:** For any two candidate dual parameters $\eta, \zeta \in \mathbb{R}^{n-1}$,
   $$G(\eta) - G(\zeta) = A(\eta, \zeta)\,(\eta - \zeta),$$
   where row $j$ of $A(\eta, \zeta)$ averages the $j$-th row of $H^{-1} = \nabla^2\psi$ along channel $j$'s actual shifted segment (integrating over both the probe shift $[0, t_j]$ and the chord $[\zeta, \eta]$).
3. **Global Injectivity & Inverse-Order Preservation Without Univalence Shortcuts:** Strict negativity of off-diagonals and strict positivity of row sums are preserved under positive integral averaging even when different rows are averaged over **different** shifted segments. Thus $A(\eta, \zeta)$ retains strictly positive row margins and an entrywise nonnegative inverse: if $\eta \neq \zeta$, choosing $i^*$ maximizing $|\eta_i - \zeta_i| > 0$ forces $|(A(\eta,\zeta)(\eta-\zeta))_{i^*}| \ge \bigl(\sum_j A_{i^* j}\bigr)|\eta_{i^*} - \zeta_{i^*}| > 0$, proving global injectivity and inverse-order preservation ($G(\eta) \le G(\zeta) \implies \eta \le \zeta$) across arbitrary finite amplitudes.

*Proof discipline:* The proof avoids invalid Gale–Nikaido / global-univalence shortcuts (which fail when Jacobian rows are evaluated at different points) and relies strictly on sign-invariant dual row margins.

### Proposition 2.2 (Separated Generic-Resource vs. Shannon Constants, Clipped Box Estimator, No-Query Comparator, and Unexecutable First-Order Improvement)
1. **Separated Quantitative Contracts (Generic Resource vs. Two-Row Shannon Specialization, `MA-A1`):**
   - *Generic steep separable resource contract (`MANUSCRIPT.tex:353–410`):* On a compact shifted dual box $D$, quantitative stability requires a **separately certified potential-specific lower row-sum margin $\delta > 0$** satisfying $\delta \le s_i s_n / S$ on all required shifted segments, together with a **certified upper inverse-curvature bound $K \ge \sup s_i$**, under the potential's own Bregman divergence $D_\phi$ (not KL). Shannon constants **cannot** be transferred to arbitrary or rescaled potentials $\phi_M = M\phi$ (rescaling $\phi$ by $M > 0$ scales $s_i$ and the row margin by $1/M$; e.g., the non-entropy log-barrier $f_j(x) = -\log x - \log(b_j - x)$ has $s_j \le b_j^2/8$ and $\delta \ge 2\varepsilon^4/\sum_j b_j^2$, strictly distinct from $\varepsilon^2$).
   - *Two-row Shannon-entropy specialization (`MANUSCRIPT.tex:145–193`):* Restricting specifically to the unit-scale two-row Shannon entropy $\phi(y) = \sum_{j=1}^n [x_j\log x_j + (b_j - x_j)\log(b_j - x_j)]$ ($\sum_j b_j = 1$, $0 < x_j < b_j$, $\sum_j x_j = a$) gives $d_j = 1/x_j + 1/(b_j - x_j)$ and $s_j = x_j(b_j - x_j)/b_j$. Whenever every cell on $D$ and all required shifted segments obeys the uniform floor $\varepsilon > 0$, $s_j \ge \varepsilon/2$ and $S \le \sum_j b_j/4 = 1/4$ certify the Shannon-specific bounds $\delta \ge \varepsilon^2$ and $K \le 1/4$ (raw-value inverse margin $(\min_j t_j)\varepsilon^2$).
   - *Raw-Error Scaling, Compatible Enclosure, & Explicit Clipped Box Estimator (`MANUSCRIPT.tex:215–263, 370`):* Raw value reports $|z_j - V_j(\eta_0)| \le e$ induce scaled probe errors $|\hat{y}_j - G_j(\eta_0)| \le e_{\mathrm{scaled}} := e/\min_j t_j$ ($\hat{y}_j := z_j/t_j$). Any compatible point $\tilde{\eta} \in D$ with $\|G(\tilde{\eta}) - \hat{y}\|_\infty \le e_{\mathrm{scaled}}$ satisfies the compatible-point enclosure $\|\tilde{\eta} - \eta_0\|_\infty \le 2e/(\delta \min_j t_j)$ (tightening to $e/(\delta\min_j t_j)$ when $\hat{y} = G(\tilde{\eta})$ lies in the noiseless image). To handle reports $\hat{y}$ falling **outside** $G(D)$ as well, Companion A supplies the explicit clipped contraction update
     $$\eta_{k+1} = \operatorname{clip}_D\bigl\{\eta_k - \alpha[G(\eta_k) - \hat{y}]\bigr\}, \qquad 0 < \alpha \le 1/K \quad (\text{Shannon: } 0 < \alpha \le 4),$$
     which has entrywise nonnegative $I - \alpha DG$, $\ell_\infty$-contraction factor $q = 1 - \alpha\delta < 1$, and a unique fixed point $\hat{\eta} \in D$ satisfying $\|\hat{\eta} - \eta_0\|_\infty \le e/(\delta\min_j t_j)$ even when $\hat{y} \notin G(D)$ (with finite outward-interval enclosure width $w_k \le q^k w_0 + \frac{d_y + 2e_{\mathrm{eval}}}{\delta}(1 - q^k)$). Converting dual error $\|\eta - \eta_0\|_\infty$ to primal/TV error requires the separate Lipschitz bound of $\nabla\psi$ on $D$. The protocol retains an explicit **no-query comparator**: a noisy probe is authorized only when its certified worst-case post-query risk strictly beats the no-query baseline.
2. **Counterexample — Unexecutable First-Order Improvement & Complete Finite Rational Curvature Certificate (`sec:order`, `sec:exact-certificate`):** Under hard feasibility constraints $A q = b$, $q \ge 0$, first-order descent directions can fail to be executable as finite feasible nonworsening steps due to second-order curvature. For the curvature counterexample's strict determinant signs and ratio separation $k_b > k_a > 0$, a complete finite rational interval certificate eliminates any reliance on floating-point programs: define alternating-series rational bounds $0 < L < e^{-1/10} < U < 1$ via
   $$L = \sum_{j=0}^{13}\frac{(-1/10)^j}{j!} = \frac{2086830156566005707427}{2306304000000000000000}, \qquad U = \sum_{j=0}^{12}\frac{(-1/10)^j}{j!} = \frac{433418570979093493081}{479001600000000000000},$$
   set $X_m = [L^m, U^m]$ and $f_m = 1000 X_m / (1000 + X_m)$, with $A_1 = f_0 - f_{100}$, $B_1 = f_0 - f_2$, and $(A_2, B_2) = (f_0 - f_{200}, f_0 - f_3)$ (returned) or $(f_{100} - f_{300}, f_2 - f_5)$ (sequential), enclosing the Jacobian
   $$J = \begin{pmatrix} \frac{1}{1000} + 10 A_1 + \frac{1}{5} B_1 & 20 A_1 + \frac{3}{10} B_1 \\ 10 A_2 + \frac{1}{5} B_2 & \frac{1}{1000} + 20 A_2 + \frac{3}{10} B_2 \end{pmatrix}.$$
   Exact rational interval evaluation of $\det J$ (outwardly rounded to $10^{-14}$) certifies strictly negative determinants $[-0.04761732333544, -0.04761732333543]$ (returned) and $[-0.20157723563359, -0.20157723563358]$ (sequential), while $k_a = (1 - X_{200})/(1 - X_{100})$ and $k_b = (1 - X_3)/(1 - X_2)$ (multiplied by $X_{100}$ and $X_2$ for sequential) satisfy $k_a \in [1.00004539992976, 1.00004539992977] < k_b \in [1.42981660551489, 1.42981660551490]$ (returned) and $k_a \in [0.00004540199091, 0.00004540199092] < k_b \in [1.17063482619661, 1.17063482619662]$ (sequential), certifying $k_b > k_a > 0$ purely by finite rational arithmetic. (Complemented by the general $C^4$ inverse-level curvature-ratio lemma `INVERSE_LEVEL_CURVATURE_RATIO_GENERALISATION` and the sharp bounded-curvature common-kernel contraction threshold $\kappa \sigma^2 \le 1$, with protected block-reset safe set $\{0\} \cup [\frac{\log\kappa}{2\gamma}, \infty)$.)
3. **Operational Boundaries:** Clock uncertainty perturbs both acquired data and underlying plant state; feedback error alters common-path vector instruments; strategic settings require separate obedience conditions (see [four-probe-circuits-larger-tables-and-spectral-bounds.md](four-probe-circuits-larger-tables-and-spectral-bounds.md) §2).

---

## 3. Support-Exposing Vertices and Fixed-Precision Log-Source Quotient

**Standing:** Independently reviewed mathematical theorem within its declared rational equality-slice contract (fixed positive actual source $p \in P^\circ$; not boundary-uniform as $p \to \partial P$).

### Lemma 3.1 (Effective Support-Exposing Vertex Basis)
On a compact rational equality slice $P = \{q \ge 0 : A q = b\}$ with $P^\circ \neq \varnothing$ and $\dim(\ker A) = d \ge 1$:
1. **Finite Rational Vertex Enumeration:** Enumerate coordinate supports $I \subseteq \{1,\dots,n\}$ whose columns in $A$ are linearly independent; solve $A_I q_I = b$ with $q_{I^c} = 0$, retain feasible solutions, and deduplicate. Every vertex has linearly independent supported columns (otherwise a nonzero null vector inside its support yields a two-sided feasible perturbation), and every feasible point with independent supported columns is extreme (nonnegative coordinates outside its support must vanish in any convex decomposition).
2. **Support-Exposing Cost Vectors & Positive Gap:** Select an affine basis of rational vertices $v_0, \dots, v_d$ of $P$ by rational rank tests (their supports cover every coordinate since $P^\circ \neq \varnothing$). For each $i \in \{0, \dots, d\}$, define the $0/1$ support-monitor cost vector
   $$C_{i, e} := \begin{cases} 0, & e \in \operatorname{supp}(v_i), \\ 1, & e \notin \operatorname{supp}(v_i). \end{cases}$$
   Then $v_i$ is the **unique** zero-cost minimizer of $C_i \cdot q$ on $P$ (any $w \neq v_i$ supported in $\operatorname{supp}(v_i)$ would contradict extremality of $v_i$), and the vertex gap
   $$g_i := \min\{C_i \cdot v : v \text{ is a vertex of } P,\; v \neq v_i\} > 0$$
   is strictly positive, rational, and finitely computable.
3. **Load-Bearing Equality-Slice Hypothesis:** An arbitrary polytope cut out by additional inequalities can have two distinct feasible points with the same full support, so $C_i$ need not expose a vertex; the result does not extend automatically beyond equality slices.

### Proposition 3.2 (Decidable Dyadic Gates and Common Log-Floor Certificate, `MA-A3`)
*Source lineage: Acquisition Companion B (`MANUSCRIPT.tex`, blob `68ee5fc8...`, lines 166–301, 393–425).*

Write $V_i(L; p) := V_{L C_i}(p)$ and $K_i(p) := \operatorname{KL}(v_i \| p)$. For each $i \in \{0, \dots, d\}$, double the rational amplitude $L \in \{1, 2, 4, \dots\}$ until the raw report $z_i$ satisfies the **decidable gate inequality**
$$U_i := z_i + e \le \frac{L g_i}{2}.$$
Because $V_i(L; p) \le K_i(p) < \infty$ while $L g_i/2 \to \infty$, the gate terminates in finitely many queries for every fixed $p \in P^\circ$ and every adversarial history. At the stopping amplitude $L_i^{\mathrm{gate}}$, every compatible source $p' \in \mathcal{C}(h)$ satisfies $V_i(L_i^{\mathrm{gate}}; p') \le U_i \le L_i^{\mathrm{gate}} g_i / 2$: hence the optimizer $q = T_{L_i^{\mathrm{gate}} C_i}(p')$ cannot put weight $> 1/2$ off vertex $v_i$ (else $L_i^{\mathrm{gate}} C_i \cdot q > L_i^{\mathrm{gate}} g_i / 2$), forcing $q_e \ge \beta_{i,e} := v_{i,e}/2$ for every $e \in \operatorname{supp}(v_i)$. Binary coarse-graining of $\operatorname{KL}(q \| p') \le U_i$ yields the explicit rational **common log-floor**
$$B_0 := \max_{e \in \{1,\dots,n\}} \min_{i:\, e \in \operatorname{supp}(v_i)} \frac{U_i + 1}{\beta_{i,e}},$$
certifying $|\log p'_e| \le B_0$ simultaneously for every $p' \in \mathcal{C}(h)$—**without** enumerating $\mathcal{C}(h)$ and **without** assuming $\mathcal{C}(h)$ is convex.

### Theorem 3.3 (Fixed-Precision Tail, Quotient Reconstruction, & Single Actual Correction, `MA-A3`)
Given a positive rational target $r_* \in P^\circ$, requested tolerance $0 < \epsilon < 1$, and admitted additive implementation cost perturbation $D$:
1. **Tail Amplitude & Quotient Geometry:** Choose a rational upper enclosure $\ell \ge \log(n/\tau)$ and final probe amplitudes $L_i$ satisfying $L_i g_i \ge B_0 + \ell$ so the classical entropy-mixture tail satisfies $0 \le K_i(p') - V_i(L_i; p') \le \tau$ for all $p' \in \mathcal{C}(h)$. Let $B \in \mathbb{R}^{d \times n}$ have rows $(v_i - v_0)^\top$ ($i = 1, \dots, d$), set the right-inverse $R := B^\top (B B^\top)^{-1}$, and define the rational geometry constant $K_R := \|R\|_\infty$.
2. **Row-Space Quotient Cancellation:** With exact shifted differences $x_i(p') := F(v_i) - F(v_0) - (K_i(p') - K_0(p'))$ (where $F(v) = \sum_e v_e \log v_e$), $B \log p' = x(p')$, so $\theta(p') := R x(p')$ agrees with $\log p'$ up to an element of $\operatorname{row}(A)$—which adds a constant on the equality slice $P$ and disappears from $T_c(p')$. Substituting the finite rational reports (with arithmetic enclosure tolerance $\eta$) gives $\widehat{\theta} := R \widehat{x}$ with $\|\widehat{\theta} - \theta(p')\|_\infty \le K_R[2(e + \tau) + \eta]$.
3. **Single Correcting Cost & Guarantee:** Implementing $c_h := \widehat{\theta} - \log r_* + D$ guarantees, for **every** compatible source $p' \in \mathcal{C}(h)$ and every admitted cost error $D$,
   $$\operatorname{TV}\bigl(T_{c_h}(p'), r_*\bigr) \le \tanh\!\left(K_R\bigl[e + \tau + \eta/2\bigr] + \frac{\operatorname{osc}(D)}{4}\right).$$
   Choosing in advance $0 < e \le \min\{1,\, \epsilon/(4 K_R)\}$, $\tau = e$, $0 < \eta \le \epsilon/(2 K_R)$, and $\operatorname{osc}(D) \le \epsilon$ guarantees $\operatorname{TV}(T_{c_h}(p'), r_*) \le \epsilon$ with **no supplied numerical source floor** entering the raw-precision allocation (larger amplitudes reduce $\tau$ but do not average away adversarial $e$). In the exact-value limit ($e \to 0$), the log-source quotient identifies $p$ uniquely on $P$.

### Proposition 3.4 (Uniform-over-Histories Sourcewise Resource Ceilings, `MA-A3`)
At any fixed positive source $p \in P^\circ$, write $H(p) := \max_e \log(1/p_e)$ and $M_i(p) := \max\{1,\; 2(H(p) + 2e)/g_i\}$. Because $z_i + e \le K_i(p) + 2e \le H(p) + 2e$, the deterministic adaptive protocol terminates within at most
$$1 + \lceil \log_2 M_i(p) \rceil$$
dyadic gate queries on vertex $i$, followed by one final query per vertex at the prescribed finite ceiling $L_i = \lceil (B_0 + \ell)/g_i \rceil$—independent of the adversary's history-dependent error choices within $[-e, e]$.
- *Explicit scope limit:* These ceilings are **sourcewise** (depending on $H(p)$) and are **not** uniform as $p \to \partial P$; vertex-enumeration runtime and non-stationary source drift are outside this guarantee.

---

## 4. Protected Projection Paths, Segmented Orbit Expense, and Source-Drift Deadlines

**Standing:** Independently challenged written proofs (not proof-assistant formalized; classical Hessian-flow ancestry explicit).

### 4.1 Protected Projection and Stopped Approximate Correction
Given a safe target endpoint $q_1$ satisfying certified Bregman gain $\gamma > 0$ against baseline $q_0$, the protected projection path $q_s$ ($s \in [0, 1]$) lifts endpoint safety to every intermediate prefix $[0, z]$: monotone projection ensures $D_F(p \| q_z) \le D_F(p \| q_0) - \gamma_z$ along the entire path. If approximate correction stops early at $z \in (0, 1]$ with certified residual $\delta_z < \gamma_z$, the stopped state retains net certified gain $\ge \gamma_z - \delta_z > 0$ without requiring completion to $q_1$.

### 4.2 Orbit Storage Expense vs. Atomic Endpoint Comparator
- For a fixed path prefix $[0, z]$ and clock, maintaining nonnegative stiffness requires constant total stiffness offset $k \ge E(z)$, giving restricted-optimal radial storage expenditure
  $$2 \int_0^z \bigl(E(z) - E(s)\bigr)\,ds = 2 D_F(q_z, q_0).$$
- On affine entropy paths, $\Psi'' \le \operatorname{Var}_q(\ell) \le \operatorname{osc}(\ell)^2 / 4 =: M$ by Popoviciu's inequality and weighted orthogonal projection of the score velocity. Segmenting into $n$ recalibrated equal legs yields $\sum 2\operatorname{KL}(q_b \| q_a) \le M / n$. With per-leg reserve $\rho / n^2$, total positive injections satisfy $\le (M + \rho)/n$ in flow time $n^2 / \rho$ (ordinary Fisher) or $\le 2n^2 / \rho$ (warped metric).
- *Non-claim & comparator:* Zero storage is an idealized infimum as $n \to \infty$, never an achieved finite execution (reset fees, calibration, finite precision, and deadlines must be charged separately). **Authorized atomic endpoint assignment** remains a genuine unbeaten comparator on speed and total cost.

### 4.3 TV-Duality Source-Drift Deadlines and Off-Affine Entry Repair
Let $\ell$ be the target log-ratio with oscillation bound $B \ge \operatorname{osc}(\ell)$ and nominal gain $\gamma > 0$. By total-variation duality ($|\langle Q - P, \ell\rangle| \le \varepsilon \operatorname{osc}(\ell)$ for $\varepsilon = \operatorname{TV}(Q, P)$), the robust threshold becomes $\mu = \gamma - B\varepsilon_{\max} > 0$. With rational full-path demand upper bound $\bar{D} = 2\chi^2(\bar{q}, q_0)$, flow-time scaling constant $c > 0$, required net margin $\eta > 0$, storage cap $E_{\text{cap}}$, and total drift budget $\varepsilon_{\max} = \varepsilon_0 + v(A_{\text{age}} + T + H + W)$ (accounting for existing age $A_{\text{age}}$, non-flow overhead $H$, and outcome-evaluation delay $W$), a sufficient feasible flow-time window is:
$$\frac{c}{E_{\text{cap}} - \bar{D}} < T < \frac{\gamma - \eta - B\varepsilon_0}{v B} - A_{\text{age}} - H - W.$$

- **Off-Affine Entry Guard:** If the actual source $Q$ lies outside the affine subspace $\mathcal{A}$, monotone gain $G'_Q = \langle Q, r_s\rangle \ge \gamma - E(s) - \varepsilon K$ requires a **full-path cell floor** $m > 0$ bounding $K := \sup_s \operatorname{osc}(\partial_s \log q_s) \le B/\sqrt{m} \le B/m$. Initial-cell floors alone are insufficient, and an endpoint receipt for $q_0 \notin \mathcal{A}$ does **not** authorize an affine-preserving path starting at $q_0$.

---

## 5. Computational Hardness, Non-Invertibility, and Open Meniscus Frontiers

1. **Compact-Gram Leverage Hardness (MAX-CUT) & Two-Sided Repair:** Given a lower feature Gram matrix $G_0 \preceq G$, one obtains a full-domain leverage envelope only after an essential **two-sided repair** (bounding both the lower quadratic form $x^\top G_0 x$ and the upper perturbation norm, since a one-sided lower Gram alone permits arbitrarily large leverage distortions in orthogonal directions). Computing the **exact** worst-case leverage $\max_{x \in \{-1,1\}^d} x^\top Q x$ from a compactly supplied $G_0$ encodes **MAX-CUT** (NP-hard via standard quadratic $\{-1,1\}$-form reduction). Cheap safe upper bounds (spectral/SDP relaxations), bipartite exact cases, and separately warranted stronger source Grams remain tractable.
2. **Mean-to-Source Non-Invertibility Counterexample:** Under same-episode candidate premises, bracketing $a p \le \text{mean} \le b p$ tightens endpoint-only losses and Gram admission, but yields **no generic two-source total-variation inverse**: two distinct sources $p^{(1)}, p^{(2)}$ with arbitrarily large $\operatorname{TV}(p^{(1)}, p^{(2)})$ on disjoint sub-supports can share identical scalar mean brackets $[a p_i, b p_i]$ on aggregated observations, requiring a separate residual bound to control TV discrepancy.
3. **Open Frontier — Full Four-Coordinate Returned-Probe Global Injectivity (`MEN-3`):**
   - *Certified local reversal:* An exact 4th-endpoint certificate establishes $\det_4 > 0$, inherited 3-minor $< 0$, $\operatorname{inv}_{44} \in (-2030, -2029)$ while $\operatorname{forward}_{44} > 0$, together with an exact $10^{-20}$ root box around source $B$ ($\det_4 > 2.27\times 10^{-8}$, 3-cofactor $> 7\times 10^{-6}$, 4th Schur $> 0.00316$).
   - *High-precision continuation:* 65-digit (215 saved points, distance $< 7.85\times 10^{-51}$) and independent 90-digit (304 points, distance $< 7.79\times 10^{-64}$) continuations from $B$ holding three outputs fixed return to $A$ with all sampled full determinants positive.
   - *Unresolved burden:* Consistent with a single inverse branch, but **does NOT certify path connectivity, regularity, or global injectivity** for arbitrary-large-amplitude four-probe returned maps. For floor-free small-pulse conformal-circuit inverses and paired symmetry certification on the 4-probe family, see [four-probe-circuits-larger-tables-and-spectral-bounds.md](four-probe-circuits-larger-tables-and-spectral-bounds.md) §1.
4. **Boundary-Uniform Acquisition:** Extending Proposition 3.4 from fixed-source bounds to boundary-uniform resource control (or proving a sharp boundary impossibility) remains open.

---

## Cross-References
- Floor-free 4-probe circuits, larger-table collisions, strategic obedience, and spectral/conductance bounds: [four-probe-circuits-larger-tables-and-spectral-bounds.md](four-probe-circuits-larger-tables-and-spectral-bounds.md).
- Bregman regularity ($C^2$ radial extension of Alvarez–Bolte–Brahic 2004) and open-class efficient reports: [information-geometry-and-bregman-dynamics.md](information-geometry-and-bregman-dynamics.md).
- N-person Parseval games, leakage floors, and topological gluing: [n-person-noetic-field-games-and-topology.md](n-person-noetic-field-games-and-topology.md).
- Stopping-safe empirical row calibration and finite-kernel sensitivity: [finite-kernel-calibration-and-institutional-handoffs.md](finite-kernel-calibration-and-institutional-handoffs.md).
