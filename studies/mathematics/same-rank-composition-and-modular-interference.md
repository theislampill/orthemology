# Same-Rank Composition, Modular Interference, and Typed-Tensor Bridges

[Mathematics Studies Index](README.md) · [Studies Index](../README.md) · [Meniscus Architecture](../../docs/registries/meniscus-milestone-architecture.md)

> **Scope & Standing:** Incorporates the post-17 October 2026 operational composition, modular interference, causal owner-local transport, typed-tensor/hybrid-receiving (`daee-bridges-1710`), and October 22 & 24 mathematical receiver/countermodel waves (`MEN-1`, `MEN-4`, `MEN-6`, `MEN-8`). Individual theorems retain their exact hypotheses, classical proof-engine ancestry (step-indexed logical relations, rely/guarantee, Birkhoff decomposition, Cauchy–Binet, ordinal potentials, Beckers–Halpern abstraction), and working/qualified status; no external novelty, physical implementation, human-warrant derivation, or Meniscus closure is claimed.

---

## 1. Guarded Contextual Preservation for Same-Rank Acquired Methods

*Source lineage: `GUARDED_SAME_RANK_CONTEXTUAL_PRESERVATION.md` (`meniscus-wave-20261021`). Standing: Working mathematical/operational receiving (classical step-indexed/guarded logical-relations mechanism applied to the method-valued interface excluded by finite type-rank induction).*

### 1.1 Model, Logical Boundaries, and Immediate Obligations
Fix one complete old/new comparison model, a declared caller class $\mathcal{C}$, a source/challenge regime $\Gamma$, **one** fixed counterpart construction and causal execution adapter, and one fixed complete causal response correspondence (either an actual paired law with genuine marginals or a universally checked nondeterministic response relation) **before** choosing any logical index $n$. States record full actual histories, live frames, ownership and source/occurrence/epoch bindings, control locations, method stores, and pending call/return stacks. Every recursive elimination or callback is an exposed logical boundary (administrative renaming or unfolding is not a guard; logical step count is distinct from physical time/cost).

Let $X$ be the set of typed paired interface situations. Define an **immediate relation** $B \subseteq X$ independently of recursion, asserting at the present history:
1. correct target/role/source/occurrence/epoch interpretation at the claimed scope;
2. actual ownership, acquired finite organization, and current retention when an owned method is claimed;
3. independently appraised ground relation and current eligibility of every presently licensed use at its stated epistemic grade;
4. actual accessible observations, lawful control/randomization, compatible shared frame/resources, and truthful treatment of pending/failed/completed status.

### 1.2 Step-Indexed Approximants and Guarded Local Closure
For any $Q \subseteq X$, define the one-boundary test $\mathrm{Step}(Q)(x)$ requiring: (i) **input variance** over all admitted requests and same-rank method-valued input pairs in $Q$ at $x$; (ii) **immediate local work** verified from primitive local laws without invoking $Q$; (iii) **post-boundary obligations** requiring the **entire** successor paired live configuration (every retained method, alias, returned method, and pending callback) to satisfy $Q$ at the new actual history; and (iv) **outcome meaning** distinguishing completed grounded results from holds/failures.

Define the well-founded finite-index approximants by ordinary induction (requiring **no** monotonicity of $\mathrm{Step}$ despite contravariant method inputs):
$$
R_0 = B, \qquad R_{n+1} = B \cap \bigcap_{k=0}^{n} \mathrm{Step}(R_k), \qquad R_{n+1} \subseteq R_n \subseteq B.
$$

**Theorem 1.1 (Guarded Local Closure for Same-Rank Methods).** Let $P \subseteq X$ be an independently described candidate family of actual old/new configurations satisfying $P \subseteq B$ without recursive behavior claims. If for every finite $k$, every $x \in P$, and every admitted request with $R_k$-related same-rank method inputs, the one-boundary primitive work discharges immediate obligations and places the entire successor live configuration in $P$ or in an independently established $R_k$ comparison (including finite nonrecursive continuation-stack templates filled with $R_k$-related method holes), then $P \subseteq R_n$ for every $n \ge 0$. Under **prefix receiving**, all declared finite prefixes and boundary observations are preserved; under **responsive receiving** (finite completion within the claimed slot), completed finite callers transport as well.

*Scope limit:* Does not prove termination, unbounded resource safety, or epistemic authority from recursion.

---

## 2. Modular Interference Preservation and Conservative Owned Editors

*Source lineage: `MODULAR_INTERFERENCE_PRESERVATION.md` and `CONSERVATIVE_EDITOR_INTERFERENCE_RECEIVER.md`. Standing: Working operational receivers (classical rely/guarantee + finite-field invariant reasoning).*

### 2.1 Rely/Guarantee Global Preservation Across All Admitted Interleavings
Fix finitely many components $i \in \{1,\dots,m\}$ with bearer map $\beta$ (components sharing a bearer share that bearer's real attention, memory, and permissions), admitted scheduler/service class $\Sigma$, and complete history space $H$. Exposed transitions $h \to h'$ carry label $0$ (external/environment/clock/source/challenge events covered by relation $E$) or label $i$ (component-$i$ operation boundary).

For each component $i$, specify: local entry $A_i$, current operation assertion $I_i(h)$, rely $R_i(h,h')$, and guarantee $G_i(h,h')$, plus an independently specified shared feasibility/allocation invariant $J(h)$ (not a renaming of $\bigwedge_i I_i$). Require:
1. **Open-environment local contract:** Along any finite mixed prefix starting at $A_i$ whose non-$i$ steps lie in $R_i$, whenever $I_i(h)$ and $J(h)$ hold, every admitted next $i$-outcome satisfies $G_i(h,h')$ and establishes $I_i(h')$.
2. **Local stability under rely:**
$$
h, h' \in J,\quad I_i(h),\quad (h,h') \in R_i \implies I_i(h').
$$
3. **Shared compatibility (discharging relies):**
$$
h \in J,\ (h,h') \in E \implies h' \in J \text{ and } (h,h') \in R_i \quad (\forall i),
$$
$$
h \in J,\ (h,h') \in G_j \implies h' \in J \text{ and } (h,h') \in R_i \quad (\forall i \ne j).
$$

**Theorem 2.1 (Finite Global Preservation with Discharged Relies).** If one actual common initial history $h_0$ satisfies $J$, every $A_i$, and every $I_i$, and the local/stability/compatibility obligations hold, then for every scheduler $\sigma \in \Sigma$ and every admitted execution prefix: (i) every covered prefix satisfies $J$ and all $I_i$; (ii) every $i$-step satisfies $G_i$ and every non-$i$ step actually satisfies $R_i$; and (iii) every completed output has the achievement asserted by its local contract (pending/held/failed states are never upgraded). *Proof:* Joint induction on global prefix length; no circularity because each $j$-step's rely uses only strictly earlier transitions. Completion of a pending request additionally requires an independently proved responsive contract under $R_i$.

### 2.2 Conservative Owned Editors Under Interference
To join Theorem 1.1 and Theorem 2.1 without assuming graded-store stability, restrict callables to genuinely owned private-version instances of the finite same-kind schema
$$
E[a]:\quad \mathrm{Repair},\ \mathrm{InspectRoles},\ \mathrm{Revise}, \qquad \mathrm{Revise}_{E[a]}(E[b], d, \gamma) \longrightarrow E[d],
$$
parameterized by an independently qualified ordinary provider $a$, where $\gamma$ carries actual interpreted substitution grounds (not a proof-index certificate) and existing aliases stay bound to their old versions. A two-level proof first establishes finite-field preservation of a descriptive family $P$ from primitive version-creation and framing effects across an independently specified workload/time window $W$, then applies guarded certification to derive $R_n$ at all successor histories inside $W$.

---

## 3. Causal Owner-Local Approximate Transport Across Different Policy Spaces

*Source lineage: `CAUSAL_OWNER_LOCAL_APPROXIMATE_TRANSPORT.md`. Standing: Working mathematical receiving (coupling/simulation/comparison-of-experiments deduction extending Flagship V4 Prop. 4B across distinct local observation/policy spaces).*

Fix a finite roster $I$ of owners and two finite-horizon-$N$ games $G$ and $H$ with potentially different local observation spaces and complete policy classes $\Pi_i^G, \Pi_i^H$, with full-history utilities $u_i^G, u_i^H \in [l_i, b_i]$ of common finite width $R_i = b_i - l_i < \infty$ (charging all translation, service, delay, and failure costs). Define ex-ante expected utility $U_i^G(\pi) = \mathbb{E}_\pi^G u_i^G$ and regret $\operatorname{Reg}_i^G(\pi) = \sup_{\rho_i \in \Pi_i^G}[U_i^G(\rho_i,\pi_{-i}) - U_i^G(\pi)]$ (and analogously in $H$).

Supply:
- causal owner-local **forward adapters** $T_i: \Pi_i^G \to \Pi_i^H$ (using only $i$'s actual target observations, memory, and permitted randomization, with all overhead charged in $H$);
- **lifting maps** $S_i: \Pi_i^H \to \Pi_i^G$ mapping every target unilateral deviation $\tau_i$ to an admitted causal owner-local source policy $S_i \tau_i$ compared against the **same** source opponents $\pi_{-i}$ (while target opponents remain $T_{-i}\pi_{-i}$).

For each comparison $\lambda \in \{0\text{ (baseline }(G,\pi)\text{ vs. }(H,T\pi)\text{)},\ (i,\tau_i)\text{ (deviation }(G,S_i\tau_i,\pi_{-i})\text{ vs. }(H,\tau_i,T_{-i}\pi_{-i})\text{)}\}$, supply measurable partial-record relations $\mathcal{R}_t^\lambda$ ($0 \le t \le N$) and measurable joint coupling kernels satisfying:
1. **Initial coupling:** $\Pr\{\mathcal{R}_0^\lambda\} \ge 1 - \delta_{\lambda,0}$.
2. **Controlled step coupling:** At each related history through $t-1$ and paired legal controls, $\Pr\{\mathcal{R}_t^\lambda \mid \text{coupled past}\} \ge 1 - \delta_{\lambda,t}$ ($1 \le t \le N$).
3. **Matched terminal utility agreement:** On fully surviving pairs, $|u_i^G - u_i^H| \le \eta_{i,\lambda}$.

Define the controlled continuation error:
$$
\Delta_\lambda = 1 - \prod_{t=0}^{N}(1 - \delta_{\lambda,t}) \le \sum_{t=0}^{N}\delta_{\lambda,t}, \qquad E_{i,\lambda} = \eta_{i,\lambda} + R_i \Delta_\lambda.
$$

**Theorem 3.1 (Directed Approximate-Nash Transfer).** Under the controlled-kernel certificate above, $|U_i^G - U_i^H| \le E_{i,\lambda}$ for each comparison $\lambda$, and
$$
\operatorname{Reg}_i^H(T\pi) \le \operatorname{Reg}_i^G(\pi) + E_{i,0} + \sup_{\tau_i \in \Pi_i^H} E_{i,i,\tau_i}.
$$
In particular, if one uniform $\eta_i$ and stage-error sequence $(\delta_t)_{t=0}^N$ serve both the baseline and all target unilateral deviations,
$$
\operatorname{Reg}_i^H(T\pi) \le \operatorname{Reg}_i^G(\pi) + 2\eta_i + 2R_i\left[1 - \prod_{t=0}^{N}(1 - \delta_t)\right] \le \operatorname{Reg}_i^G(\pi) + 2\eta_i + 2R_i\sum_{t=0}^{N}\delta_t.
$$
*Scope limit:* Requires no bijection between $\Pi_i^G$ and $\Pi_i^H$, but gives only **one-way** approximate-Nash transfer; a converse equilibrium claim requires a separate reverse lifting and deviation certificate.

---

## 4. Typed-Tensor Stochastic Transport & Hybrid Receiving (`daee-bridges-1710`)

*Source lineage: `research-waves/2026-10-21/daee-bridges-1710/` (`COHERENT_TYPED_TRANSPORT.md`, `AFFINE_MULTIPLICITY_AND_FUTURE_OPTIMALITY.md`, `FINITE_FAMILY_COMMON_OPTIMUM_COROLLARY.md`, `ROOT_EXACT_BASIN_INDEPENDENT_CHALLENGE.md`, `ROUND3_HYBRID_RECEIVING.md`). Standing: Internally challenged mathematical worknotes & independent basin qualification.*

### 4.1 Powered-Permanent TV Correction and Relational Obstruction (`COHERENT_TYPED_TRANSPORT`)
Suppose every identity $i \in \{1,\dots,m\}$ occurs $n_i \ge 1$ times in an episode, and $K$ is a doubly stochastic one-occurrence matching matrix. Independently applying $K$ to all occurrences preserves the complete equality/distinctness pattern with powered-permanent probability
$$
Z(K,\mathbf{n}) = \sum_{\pi \in S_m} \prod_{i=1}^{m} K_{\pi(i), i}^{n_i}.
$$
Among all episode-wide random bijections with one-occurrence marginals $K$, the minimum total-variation distance to replace the independent-occurrence law by a coherent bijection law is **exactly** $1 - Z(K,\mathbf{n})$ (constructive proof: retain every coherent atom and complete the residual marginal matrix via Birkhoff decomposition). When additional typed relations restrict alignments to a subset $\Omega \subseteq S_m$, the lower bound $1 - Z_\Omega$ is attained iff the residual matrix lies in $\operatorname{conv}(\Omega)$; an explicit 4-identity ternary-relation counterexample has $K \in \operatorname{conv}(\Omega)$ yet optimal correction cost $242/256 > 241/256 = 1 - Z_\Omega$.

### 4.2 Unequal Multiplicity Exact TV Optimum & Finite-Family Common-Optimum Criterion
On $F = \mathbb{F}_q$ ($q = 2^k \ge 4$), with permitted affine maps $G = \{g_{a,b}(z) = az+b : a \in F\setminus\{0\}, b \in F\}$, marked maps $f_a = g_{a,a^2}$, retained set $T = G \setminus \{f_a\}$, $D = (q-1)^2$, $G_0 = q(q-1)$, $K_0 = D^{-1}\sum_{g\in T} P_g$, $K_\theta = (1-\theta)K_0 + \theta J/q$, $h_\theta = (1-\theta)/D$, and $B_\theta = \theta/q$:
- **Complete fiber parameterization:** Every coherent alignment law $\gamma$ on $G$ with marginals $K_\theta$ has the exact form $\gamma_{a,a^2} = x_a$, $\gamma_{a,b} = x_a + h_\theta$ ($b \ne a^2$), with $x_a \ge 0$ and $\sum_{a \ne 0} x_a = B_\theta$.
- **Exact TV minimum (`AFFINE_MULTIPLICITY_AND_FUTURE_OPTIMALITY`):** For any positive occurrence counts $n_x \ge 1$ ($N = \sum_x n_x$, $p_g = \prod_x (K_\theta)_{g(x),x}^{n_x}$, $p_a = p_{f_a}$, $P = \sum_a p_a$, $Z = \sum_g p_g$),
$$
\operatorname{TV}_{\min}(K_\theta, \mathbf{n}) = 1 - Z + \left[\sum_{a \ne 0} p_a - B_\theta\right]_+.
$$
Two possible future occurrence inventories can require **incompatible** TV-optimal laws even with identical relation, marginals $K_\theta$, and permitted maps $G$.
- **Simultaneous finite-family optimum (`FINITE_FAMILY_COMMON_OPTIMUM_COROLLARY`):** For a finite family of positive inventories $\{n^i\}_{i \in I}$ sharing $K_\theta$, define $c_a^i = \max\{0, p_a^i, \max_{b \ne a^2}(p_{g_{a,b}}^i - h_\theta)_+\}$. A single allocation $(x_a)$ simultaneously minimizes $\operatorname{TV}(\mu_i, \nu_i^\gamma)$ for every $i \in I$ iff:
$$
x_a \le p_a^i \quad (\forall i \text{ with } P_i \ge B_\theta), \qquad x_a \ge c_a^i \quad (\forall i \text{ with } P_i \le B_\theta), \qquad \sum_a x_a = B_\theta.
$$

### 4.3 Exact Restoration Basin & Source-Grounded Target Recalibration (`ROOT_EXACT_BASIN` & `ROUND3_HYBRID_RECEIVING`)
- **Independently Qualified Exact Restoration Basin:** For $n \ge 2$ and $0 < \ell < u$, set $\chi = (u-\ell)/(u+\ell)$, $\alpha = \arcsin\chi$, $r_n = \arcsin(1/\sqrt{n})$, and $\dot{e} = -A(t)q(e)$ over all measurable $\ell I \preceq A(t) \preceq uI$ with autonomous locally Lipschitz state feedback $q$ ($q(0)=0$) preserving each $r_i = e_i^2/2$ and converging to $0$. For $0 < 2\alpha < r_n$ and $\eta = \sin(2\alpha)$, the exact winning set in the nonnegative orthant is
$$
\{0\} \cup \left\{e > 0 : e_i \ge \eta\|e\|\ \forall i,\ \#\{i : e_i = \eta\|e\|\} \le 1\right\}
$$
(nonclosed because two active boundary faces force incompatible commands via the symmetric adverse turning block with eigenvalues $\ell, u$ and entries $(1,1)\colon h = 2\ell u/(\ell+u) = \rho\cos\alpha$, off-diagonal $d_0 = (u-\ell)\rho/(\ell+u) = \rho\sin\alpha$, and $(2,2)\colon (\ell^2 + u^2)/(\ell + u)$, where $\rho=\sqrt{\ell u}$). At $2\alpha \ge r_n$, only $\{0\}$ wins; at $u = \ell$, every point wins via $q=e$. *Scope limit:* Independently qualified **only** for autonomous locally Lipschitz state feedback (not memory/clock-augmented or discontinuous policies).
- **Hybrid Target Recalibration (`ROUND3_HYBRID_RECEIVING`):** At a source-witnessed target recalibration $b^- \mapsto b^+$ with unchanged physical state $x$, the error jumps by $e^+ = x - b^+ = e^- + (b^- - b^+)$. Even a **componentwise decrease** in $|e_i|$ can push $e^+$ outside the nonclosed winning cone above, destroying the restoration guarantee unless the post-jump $e^+$ is re-certified in the successor basin; furthermore, real context change at a new epoch and correction of a mistaken estimate of a fixed world remain epistemically distinct.

---

## 5. October 22 & October 24 Mathematical Waves

*Source lineage: `research-waves/2026-10-22/` and `research-waves/2026-10-24/three-publication-objectives/`. Standing: Qualified and unqualified working derivations as marked below.*

### 5.1 General Least-Change Transport, First-Jet Guard, Analytic Torus Continuation, Smooth Rank-Loss Collapse, Finite-Order Removal, & Finite-State Holonomy Service (Oct 21–22)
- **General Baseline-Independent Least-Change Transport & First-Jet Guard (`JOIN-ADJ11-LC`, `typed-least-change-transport/{RESULT.md,FIRST_JET_RECEPTION.md}`, `742d21e...`; classical mechanical-connection / orthogonal-orbit algebra credited to Shammas 2006 Defs. 28–30 and Cohen Ch. 3 §3.5):** Let $(E, b_E) \to Q$ be a smooth Euclidean bundle with smooth principal $H$-reduction $P$ ($H \subset \mathrm{O}(k)$ closed), $V$ a finite direct sum of labelled tensor bundles with fixed smooth $H$-invariant fibre metric $b_V$, and $T$ a smooth section of $V$ with infinitesimal action $J_T : \operatorname{ad}(P) \to V$, $J_T(B) = \rho_*(B) T$. On any open domain $\Omega$ where $J_T$ is injective (equivalently every pointwise $H$-stabilizer of $T$ is discrete/finite, allowing finite-isotropy jumps and variable tensor invariants), picking any compatible baseline $\nabla^0$ and setting $R_T = (J_T^* J_T)^{-1} J_T^*$, $K(v) = -R_T(\nabla^0_v T)$, $\nabla^T = \nabla^0 + K$ defines a smooth $H$-compatible connection **independent of $\nabla^0$** (replacing $\nabla^0$ by $\nabla^0 + B$ shifts $K$ by $-B$ since $R_T J_T = \mathrm{id}$), uniquely characterized by $J_T^*(\nabla^T_v T) = 0$ and pointwise $b_V$-minimality of $\|\nabla^T_v T\|$ (recovering the flat parallel connection $\nabla^p$ on fixed orbits, while preserving amplitude variation $\nabla^T(e^x \tau) = e^x \tau\,dx$ as nonzero orthogonal change).
  - *Curved regular example & weight dependence:* On $Q = \mathbb{R}^2$, $T = ((1,0), (a,b))$, $H = \mathrm{O}(2)$ (stabilizer order $2$ on $b=0$, trivial for $b \ne 0$) with weights $w_1, w_2$, $\omega = w_2(b\,da - a\,db)/(w_1 + w_2(a^2+b^2))$ has everywhere-nonzero curvature $F = -2/(1+a^2+b^2)^2 da\wedge db\,J$ (at $w_1=w_2=1$), proving least-change transport is baseline-independent but **not** weight-independent or parallel on $v_1$ (hard role parallelism requires restricting $H$).
  - *Noninjective kernel & scalar-norm comparator:* When $J_T$ has constant noninjective rank, Moore–Penrose replacement yields $\nabla^T_{\mathrm{new}} - \nabla^T_{\mathrm{old}} = (I - J_T^+ J_T) B \ne 0$, losing baseline independence (e.g., retaining only the scalar norm $1 + a^2 + b^2$ makes $J_n = 0$ and leaves $d$ and $d + J\,da$ indistinguishable).
  - *First-jet observation limit (`FIRST_JET_RECEPTION.md`):* Because $\nabla^T$ depends on the local first jet $\nabla^0 T$, equal point values do not determine the connection: on $Q = \mathbb{R}$, $T_1(x) = (1,0)$ and $T_2(x) = (\cos x, \sin x)$ agree at $x = 0$ yet select distinct connections $d$ vs. $d - J\,dx$ (for both $\mathrm{SO}(2)$ and $\mathrm{O}(2)$), so operational deployment requires an explicitly declared derivative/model/control interface (and feature-transport curvature on $E$ does not automatically induce a Levi-Civita connection on $TQ$).
- **Analytic Torus Removable Transport (`analytic-torus-continuation-20261022`):** For a real-analytic orthogonal torus representation with weight rows $w_j \in \mathbb{R}^r$, nonzero germs $z_j(t) = t^{m_j} u_j(t)$ ($u_j(0) \ne 0$) spanning $\mathbb{R}^r$, $D_j = |z_j|^2$, and $\alpha_j = \operatorname{Im}(\bar{z}_j z_j')/|z_j|^2 = \operatorname{Im}(\bar{u}_j u_j')/|u_j|^2$, Cauchy–Binet yields the exact row-basis identity for the least-change connection $\beta(t) = -(W^\top D W)^{-1} W^\top D \alpha(t)$:
$$
\beta(t) = -\sum_{B:\det W_B \ne 0} \lambda_B(t) W_B^{-1}\alpha_B(t), \qquad \lambda_B = \frac{(\det W_B)^2 \prod_{j\in B} D_j}{\sum_C (\det W_C)^2 \prod_{j\in C} D_j}.
$$
Cancelling $t^{2M}$ where $M = \min_B \sum_{j\in B} m_j$ yields a unique analytic extension through $t=0$ weighted only over minimum-order bases ($M_B = M$); a pointwise Moore–Penrose pseudoinverse at $t=0$ fails to recover $\beta(0)$ (e.g., $z_1=1, z_2=t e^{it}$ gives $\beta(0)=(0,-1)$ vs. pseudoinverse $(0,0)$).
- **Smooth Tensor Collapse Obstruction (`rank-loss-continuation-20261022`):** On $[0,1)$, the flat smooth planar field $T(s) = e^{-1/(1-s)^2} R(\theta(s)) e_1$ with $\theta(s) = (1-s)^{-1} - 1$ (and $T(s)=0$ for $s \ge 1$) is $C^\infty$ through $s=1$ with all zero jets, yet its selected $\mathrm{SO}(2)$ connection $\omega = -\theta'(s)\,ds$ produces parallel carriers $u(s) = R(\theta(s))u_0$ with subsequential limits $\pm u_0$ (and covariant contraction $v(s) = e^{-s} R(\theta(s)) v_0$ has smooth norm decay to $e^{-1}|v_0|$ without vector convergence). Replacing $\theta$ by $(1-s)\sin((1-s)^{-2})$ gives convergent transport despite non-integrable $|\theta'|$, proving endpoint tensor jets do not decide continuation.
- **Finite-Order Positive Receiver (`FINITE_ORDER_POSITIVE_RECEIVER`):** If smooth $T(s)$ vanishes at $s=1$ to finite order $m \ge 1$ ($T(s) = (s-1)^m U(s)$, $U(1) = T^{(m)}(1)/m! \ne 0$), then $\omega_T = \omega_U$ extends smoothly with $\omega(1) = -\langle J T^{(m)}(1), T^{(m+1)}(1)\rangle / ((m+1)|T^{(m)}(1)|^2)$; more generally, scalar factorization $T = a U$ with infinitesimally identifying $U$ yields a smooth baseline-independent extension.
- **Weighted Holonomy with Finite Loop Budget (`ADJ-14`, `weighted-holonomy-continuation`, historical review `QUALIFIED`, 638 exact checks):** On $\mathbb{R}^2 \times \mathbb{R}^2$ with $T = (e_1, (a,b))$, positive slot weights $w_1, w_2$ ($\lambda = w_1/w_2 > 0$), $H = \mathrm{O}(2)$, and inherited weighted least-change connection $\omega = (b\,da - a\,db)/(\lambda + a^2 + b^2)$, $\nabla = d + \omega J$, consider the costed loop grammar of single counterclockwise circles of radius $r \in [0, R]$ ($R > 0$) with radial legs from $0$. Each operation produces exact rotation $\theta(r) = 2\pi r^2/(\lambda + r^2) \in [0, \Theta]$ where $\Theta = 2\pi R^2/(\lambda + R^2) < 2\pi$; histories of at most $N$ operations realize the exact lifted interval $[0, N\Theta]$. Consequently: (i) any nonidentity $\theta \in (0, 2\pi)$ has exact minimum count $N = \lceil \theta/\Theta \rceil$, attained by $N$ equal loops of radius $r^2 = \lambda\theta/(2\pi N - \theta) \le R^2$; (ii) every finite $\lambda > 0$ still generates the **full** $\mathrm{SO}(2)$ finite-history transport group on the fixed disk (e.g., half-turn $\pi$ requires $N = \lceil (\lambda + R^2)/(2R^2)\rceil$), showing nonuniformity in continuation length relative to the limiting zero connection; (iii) for principal-angle tolerance $\delta \in (0, \pi)$ and integer budget $N \ge 1$, all histories of $\le N$ loops stay within $\delta$ of identity iff $N\Theta \le \delta$, equivalently $\lambda \ge R^2(2\pi N/\delta - 1)$ (no finite $\lambda$ achieves $\delta = 0$, and largest-radius wrapping cannot rescue universal tolerance: at $\lambda = 3, R = 1, \Theta = \pi/2$, four max-radius loops return to $2\pi \equiv 0$ while two hit $\pi$). Raising a soft finite weight cannot substitute for the hard stabilizer reduction when exact parallelism of $e_1$ is required.
- **Prime-Order Finite-State Holonomy Service Boundary (`JOIN-ADJ11-FH`, `finite-holonomy-service/ROOT_DERIVATION.md`, `2546f1af...` at `742d21e...`):** Under the same weighted holonomy grammar ($\theta(r) = 2\pi r^2/(\lambda + r^2)$, $r \in [0, R]$), test any deterministic, time-homogeneous finite-state updater $(S, s_0, U(s, r), D(s) \in S^1)$ receiving only the completed radius $r$ (no external clock, orientation sensor, or unbounded accumulator):
  - *Prime-order threshold & modulo-$q$ attainment:* For any prime $q$ with $1/q \le R^2/(\lambda + R^2)$ and constant admitted radius $r_q^2 = \lambda/(q - 1)$ (turning $2\pi/q$ per step) and angular tolerance $0 \le \delta < \pi(1 - 1/q)$, if $|S| = m < q$ then $U(\cdot, r_q)$ enters a cycle of length $1 \le L \le m < q$; since $q$ is prime, the recurrent state's constant output faces all $q$ equally spaced orientations, whose smallest containing angular ball has radius $\pi(1 - 1/q) > \delta$, forcing failure by step $m(q+1)$. Conversely, $q$ states counting modulo $q$ attain exact accuracy (equality $\delta = \pi(1 - 1/q)$ is excluded because a covering-arc midpoint meets it; composite orders admit proper subgroups of smaller cycle length).
  - *Unbounded-horizon impossibility & finite-horizon grid:* Choosing a prime $q > \max(m, (\lambda + R^2)/R^2, \pi/(\pi - \delta))$ refutes every finite-state uniform $\delta$-accurate service on the full radius continuum for every $0 \le \delta < \pi$ using a single repeated algebraic radius (whereas for $\delta > 0$, a static approximate decoder needs only $O(1/\delta)$ angular bins independently of $q$—instantiating P10's present-approximation vs. recursive-continuation gap). Conversely, for a fixed finite horizon $N$ with exact angle-to-grid rounding, $M \ge \max(1, \lceil N\pi/\delta \rceil)$ grid states ($\delta > 0$; zero-horizon $N = 0$ still requires at least $1$ state) guarantee error $\le n\pi/M \le \delta$ for all $n \le N$. *Scope:* Bounded to deterministic same-input finite-state continuation under the nominated grammar—not a universal limit on cognition, randomized updaters, or physical autonomy.

### 5.2 Vertex-Orientation Certification & Optional Lawful Availability Game (Oct 22)
- **General Finite-$t$ Identity-Vertex Orientation (Independently Qualified PASS, `GENERAL_FINITE_T_ORIENTATION_PROOF`):** Parameterizing strictly positive balanced 6-rate sources by $a\pm k, b\pm k, c\pm k$ ($a=\sqrt{k^2+A}$, etc.) and solving the 4 scalar $\operatorname{asinh}$ endpoint equations yields $\det L(A,B,C,k;t) = 2\Delta \cdot [(P\times Q)\cdot v_0] > 0$ for **every** $A,B,C>0$, $k\in\mathbb{R}$, and finite $t>0$; hence $\det J_\varepsilon > 0$ for $0 < \varepsilon < \varepsilon_0(r,t)$ (and uniformly on compact rate boxes $K \times [0,T]$ via $N_\varepsilon = J_\varepsilon/(\varepsilon t)$, with a terminating rational-arithmetic certifier `EFFECTIVE_LOCAL_CERTIFICATION` returning $c, \varepsilon_0 > 0$ such that $\det J_\varepsilon \ge (\varepsilon t)^4 c/2$).
- **Optional Lawful Availability Game (`optional-availability-game`):** Extending the Parseval field game with open-loop availability masks $a_i(t) \in \{0,1\}$ ($D_i = |\{a_i=1\}|$, $E_i = H - D_i$) and availability cost $0 \le w_i(t) \le \kappa_i$ under the unchanged active-service retainer $P_i = K_i V D_i - K_i D_i|\rho_i(U_i)|$ gives expected unilateral gain from full canonical service $\ge (K_i - c_i)\mathbb{E}[A_i] + [(K_i - c_i)V - \kappa_i]\mathbb{E}[E_i]$ (where $c_i = L_i(1+H) + b_i$). Whenever $K_i > c_i + \kappa_i/V$, every pure/mixed Nash equilibrium has $a_i = 1$ and $u_i = -y_i$ a.e. (and $\varepsilon$-Nash bounds $\mathbb{E}[R_i] \le \varepsilon_i \max(1/\alpha_i, V/\beta_i)$), conditional on full participation already being a lawful feasible alternative.

### 5.3 Person-Locus Transport, Priority Games, & Causal Agency Receiving (Oct 24)
- **Positive Local-Game Transport & Finite-Time Separation (`person-locus-composition`):**
  - *Positive transport (`SOURCE_BOUND_LOCAL_GAME_TRANSPORT`):* A diffeomorphism $f: Q \to Q'$ covered by a smooth fibrewise isometry $\Phi$ satisfying $\nabla'_t(\Phi v) = \Phi(\nabla_t v)$, $T'_j(f(q)) = \varepsilon_j \Phi_q T_{\pi(j)}(q)$ ($\varepsilon_j \in \{\pm 1\}$), and semantic commutation $\mathrm{Sem}' \circ R = \mathrm{Sem}$ transports all complete monotone sector-$[0,2]$ policies bijectively via $h'_j(t,z) = \varepsilon_j h_{\pi(j)}(t, \varepsilon_j z)$, preserving every all-profile trajectory, residual $R'_j = R_{\pi(j)}$, and utility.
  - *Exact finite-time separation (`CARRIER_LOCAL_FINITE_TIME_BOUND`):* After a $\pi/4$ source rotation $B = \frac{1}{\sqrt{2}}\begin{psmallmatrix}1&-1\\1&1\end{psmallmatrix}$, no admitted scalar-local zero-at-zero profile $h$ can approximate the old singleton damping $M(t) = B^\top \operatorname{diag}(e^{-t},1)B$ better than the exact minimax error
$$
\inf_h \sup_{\|z_0\|\le V} \|z_{\mathrm{new}}^h(t;z_0) - M(t)z_0\| = \frac{V(1 - e^{-t})}{2},
$$
witnessed by $z_0 = (0,V)$ and attained simultaneously at all $t \ge 0$ by $h_j(t,z) = \frac{e^{-t}}{1+e^{-t}}z$.
- **Common-Priority Strong Equilibrium (`priority-game-comparison`):** For finite product policies $S = \prod_i S_i$, common lexicographic priority vector $Q: S \to \mathbb{R}^d$, and own-policy burdens $c_i(s_i)$ with preferences $(\mathbb{E}Q, -\mathbb{E}c_i)$, any $s^* \in T = \arg\max_{\mathrm{lex}} Q$ minimizing $C(s) = \sum_i c_i(s_i)$ is a **strong equilibrium** (even against correlated coalition lotteries), and if grand-coalition moves to $T$ are admitted, every strong equilibrium puts probability $1$ on $T$ (finite ordinal potential $(Q,-C)$ on pure profiles, crediting Harks–Klimm–Möhring 2009). Yet ordinary Nash can fail to correct: in the 2-owner coordination game $S_i = \{0,1\}$, $Q(1,1)=1$ (else $0$), $c_i(s_i)=s_i$, $(0,0)$ is a strict Nash equilibrium while $(1,1)$ is the strong witness.
- **Causal Agency & Tensor Intervention Signatures (`causal-agency-receiving`):**
  - Comparing against Kenton et al. (*Artificial Intelligence* 322, 2023), actual entitled owners $P$, decision loci $L$ ($\omega: L \to P$), and a causal-model agency partition $C$ are three distinct objects; graph discovery neither recovers $\omega$ nor collapses policy training into current competent exercise.
  - Comparing the calibrated V4 tensor constructor $F(a) = \bigotimes_{i=1}^N (1, a_i) \in M = F(\mathbb{R}^N)$ against Beckers–Halpern (AAAI 2019, Defs. 3.12–3.14), the image $S_{I,c} = \{F(a): a_I = c_I\}$ of a partial factor hard intervention ($\emptyset \subsetneq I \subsetneq \{1,\dots,N\}$) is a proper non-singleton subset of $M$, so the induced one-variable high-level hard-intervention map is **undefined**; the constructor instead supplies the structured smooth update $J_{I,c} = F \circ i_{I,c} \circ F^{-1}$ and tangent plant $\dot{X} = dF_a u$, and a live computed product $(a,b,ab)$ differs operationally from a stored register $(a,b,p)$ where $(1,1,1)$ and $(1,1,0)$ share factor projections but disagree on $p=ab$.
