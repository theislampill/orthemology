# N-Person Noetic Field Games, Role-Protection Floors, and Source-Fibre Topology

> **Status:** Post-R-0002 public scientific distillation (Option P2 / P2-B; not peer reviewed; not empirically validated). Synthesizes the mathematical theorems, constructions, countermodels, prior-art boundaries, and negative findings from the N-person field-game and noetic-topology research waves (October 2026) while keeping canonical developing private manuscripts in separate custody. Conditional geometric and game-theoretic constructions do **not** stipulate that raw human cognition is intrinsically smooth or equate game equilibria with epistemic warrant.

[Studies Index](../README.md) · [Section Index](README.md) · [Current Frontiers](../../docs/reader/CURRENT-FRONTIERS.md) · [Meniscus Architecture](../../docs/registries/meniscus-milestone-architecture.md)

---

## 1. Non-Scalarizable N-Person Architecture and Deployment-Law Sensitivity

A noetic structure can retain heterogeneous grounds, acquire a new competence, correct a source attribution, and coordinate several participants without collapsing those achievements into a single scalar score or equilibrium condition (`MEN-1`, `MEN-4`, `MEN-8`).

### Proposition 1.1 (Deployment-Law Sensitivity and Interaction Collapse in Finite Vector Games)
Consider a finite multi-actor vector game retaining heterogeneous objectives $u : \prod_{i=1}^N A_i \to \mathbb{R}^m$ without choosing a single compensating weight vector:
1. **Marginal Non-Sufficiency:** Two product-mixture / correlated deployment laws with **identical per-actor marginals** $(\mu_1, \dots, \mu_N)$ can induce opposite restoration outcomes when payoff alignment depends on joint action profiles $(a_1, \dots, a_N)$. Strategic equilibria therefore require an explicit actual deployment law, not merely marginal distributions.
2. **Joint-Concavity Interaction Collapse:** If an independently mixed finite team payoff $\Phi(\mu_1, \dots, \mu_N) = \sum_a \bigl(\prod_i \mu_i(a_i)\bigr) U(a)$ is jointly concave on $\prod_i \Delta(A_i)$, then because $\Phi$ is multilinear (hence affine in each $\mu_i$ separately), every cross-partial Hessian block $\partial_{\mu_i}\partial_{\mu_j}\Phi$ ($i \neq j$) must vanish identically—eliminating all genuine multi-actor payoff interactions and reducing $U$ to an additively separable function of individual actions.

---

## 2. Locally Observed Parseval Field Games and Role-Protection Leakage Floors

**Standing:** Independently reviewed conditional mathematical results (qualified on their declared smooth operational and measurable finite-payoff contracts; P1/P10 product-Fisher ancestry explicitly preserved in §3).

### Theorem 2.1 (Sharp Planar Role-Protection Leakage Floor)
In a declared smooth regime with bundle-valued residuals governed by a locally observed Parseval field game (under explicit sensing, monotonicity, settlement, and funding hypotheses), independent role protection constrains the architecture **before** strategic incentives enter:
- Suppose two surviving source interpretations assign incompatible planar protected-role axes separated by angle $\theta \in (0, \pi/2)$ with gain scale $g > 0$. Any independently executable rank-one correction architecture that does not condition on an acquired distinguishing signal incurs the **sharp initial leakage floor**
  $$\text{Leakage} \ge \frac{g\,|\sin 2\theta|}{4},$$
  **regardless of finite channel redundancy**. Replicating finite channels leaves the angle $\theta$ between incompatible rank-one projections unchanged and therefore cannot bypass the leakage floor.

### Theorem 2.2 (Curved Nine-Actor Receiver Short of Full Identification, `CURVED_NINE_ACTOR_RECEIVER_V2`)
An acquired common source distinction can remove the planar leakage obstruction of Theorem 2.1 **without full source-model identification**:
- **Explicit Curved Bundle & Noncommuting Roles:** Let $Q = S^2$ with its round metric, $E = TS^2 \otimes \mathbb{R}^3$ (rank $6$), and fixed actual connection $\nabla = \nabla_{\mathrm{round}} \otimes I$ (curvature $R_{\mathrm{round}} \otimes I$). Three candidate source models specify parallel protected splittings $P_\theta = I_{TS^2} \otimes p_\theta$ and $I - P_\theta$ where $p_A = e_1 e_1^*$, $p_B = e_2 e_2^*$, $p_C = u u^*$ with $u = (e_1 + e_3)/\sqrt{2}$. Because $P_A$ and $P_C$ do not commute, no global spanning rank-one scalar-channel architecture protects all three simultaneously.
- **Coarse Distinction & Nine-Channel Parseval Realization:** A single lawful binary distinction separating $A$ from $\{B, C\}$ (leaving $B$ vs. $C$ unresolved) selects the common eigenbasis $b = (e_1, e_2, e_3)$ for record $A$ and $b = (u, e_2, w)$ ($w = (e_1 - e_3)/\sqrt{2}$) for record $\{B, C\}$. Using the standard projected ambient Parseval sections $s_a(x) = (I - x x^*) e_a$ ($a = 1, 2, 3$) of $TS^2$, the nine globally labelled sections
  $$T_{a,b}(x) = s_a(x) \otimes b_b \qquad (a, b \in \{1, 2, 3\})$$
  satisfy $\sum_{a,b} T_{a,b} T_{a,b}^* = I_E$, induce the exact same connection $\nabla_{\mathrm{round}} \otimes I$, and are pure for every surviving candidate role. Assigning each $T_j$ to one actor in $\nabla_t v = \sum_j T_j u_j$ ($y_j = \langle T_j, v \rangle$, monotone Lipschitz sector-$[0,2]$ responses $u_j = -h_j(t,y_j)$, silent uniform-time residual settlement $P_j = K_j V T - K_j T |r_j(U_j)|$) guarantees every surviving role norm is nonincreasing at every admitted profile and implements the canonical path at Nash equilibrium.

### Theorem 2.3 (Finite Private-Record Parseval Cones, Capacity Shortfall, Whole-Owner Block Game, and Held-Operation Reading Gap)
1. **Characterization of Private-Record Architectures (V4 Thm. 12A):** Let $F$ be a finite-dimensional real inner-product space and owner $i$ receive deterministic record $y = o_i(\theta)$ with fibre $\Theta_{i,y} = o_i^{-1}(y)$ and common eigenspaces $E_{i,y,\varepsilon} = \bigcap_{\theta \in \Theta_{i,y}, r} \ker(P_{\theta,r} - \varepsilon_{\theta,r} I)$. Let $\mathcal{C}_{i,y}$ be the cone of positive operators block-diagonal on $E_{i,y,\varepsilon}$ (zero on its complement). A locally selected, Parseval, independently role-safe architecture with $m_i$ slots per owner exists iff there exist $A_{i,y} \in \mathcal{C}_{i,y}$ with $\operatorname{rank} A_{i,y} \le m_i$ and $\sum_i A_{i, o_i(\theta)} = I_F$ ($\forall \theta \in \Theta$).
2. **Closedness & Exact Separating Alternative (V4 Thm. 12B):** The uncapped cone $\mathcal{K} = L(\prod_{i,y}\mathcal{C}_{i,y})$ is closed (by trace coercivity $\sum_\theta \operatorname{tr} X_\theta = \sum_{i,y} |\Theta_{i,y}| \operatorname{tr} A_{i,y}$). Uncapped synthesis fails iff there exist self-adjoint $Y_\theta$ with $\sum_\theta \operatorname{tr} Y_\theta < 0$ and $(\sum_{\theta \in \Theta_{i,y}} Y_\theta)|_{E_{i,y,\varepsilon}} \succeq 0$ for every nonzero $E_{i,y,\varepsilon}$.
3. **Obstruction (Pooled Identification vs. Private Capacity):**
   - *Capacity shortfall:* For $F = \mathbb{R}^2$, $\Theta = \{A,B,C\}$ at angles $0, \pi/6, \pi/3$, and $o_i(\theta) = \mathbf{1}_{\{\theta=i\}}$, pooled records identify $\theta$, yet $\mathcal{C}_{i,0} = \{0\}$ forces $A_{i,1} = I_2$: $m_i = 1$ fails while $m_i = 2$ succeeds ($3$ owners, $6$ slots).
   - *Unlimited-capacity impossibility:* For $\Theta = \{00,01,10,11\}$ with owner 1 seeing bit 1, owner 2 seeing bit 2, and angles $0, \pi/8, \pi/4, 3\pi/8$, every local cone is $\{0\}$ ($\mathcal{K} = \{0\}$, dual certificate $Y_\theta = -I_2$, total trace $-8$): no finite private slot count can span despite pooled identification.
4. **Three-Owner / Six-Slot Whole-Owner Block Game (V4 Thm. 12C):** Along a $C^1$ base path with continuous synthesis maps $G_i(t): \mathbb{R}^{m_i} \to E_{q(t)}$ ($\sum_i G_i G_i^* = I_E$, $\nabla_t v = \sum_i G_i u_i$, $y_i = G_i^* v$, $\|v(0)\| \le V$), each owner selects a coupled nonlinear vector feedback $u_i = -h_i(t,y_i)$ satisfying vector monotonicity $\langle h_i(t,y) - h_i(t,z), y - z \rangle \ge 0$ and coordinate sector $h_{i,k}(t,y) = a_{i,k}(t,y) y_k$, $0 \le a_{i,k} \le 2$ (e.g., $h_i(y) = (1 + \frac{\varepsilon\|y\|^2}{1+\|y\|^2})y$, genuinely coupling an owner's slots without six-person relabeling). With silent uniform-time norm settlement $P_i = K_i V T - K_i T \|r_i(U_i)\|$ ($r_i = u_i + y_i$, $R_i = \int_0^T \|r_i\|\,dt$), $L_i$-Lipschitz command cost $C_i$, and $H_i$-Lipschitz terminal payoff $\Phi_i(\|v(T)\|)$, whenever
   $$K_i > L_i(1 + T) + H_i \quad (\forall i),$$
   the canonical response is weakly dominant (strictly if $\mathbb{E}R_i > 0$), every admitted profile protects all parallel pure roles, and every admitted Nash equilibrium realizes $v(t) = e^{-t}\Pi_t v(0)$ a.s.
5. **Held-Operation Costly-Reading Gap (V4 Thm. 13):** For $N \ge 2$ persons, hidden scalar $X$ ($\mathbb{E}X = 0$, $V = \mathbb{E}X^2 \in (0,\infty)$), private read cost $c_i \ge 0$, effort weight $r > 0$, held plant $v(t) = X - \sum_i h_i(t) q_i$ ($h_i(0)=0, h_i(T)=1$ abs. cont. nondecreasing), and loss $\mathbb{E}\{v(T)^2 + r q_i^2 + c_i A_i\}$, every equilibrium uses $q_i = \kappa_i X$ when read and $0$ when unread, with $\kappa_i = [(r+1-p_i)(1+B)]^{-1}$, $B = \sum_j p_j/(r+1-p_j)$, and gross read value $\Delta_i = (r+1)\kappa_i^2 V$. For common cost $c \ge 0$, define
   $$c_{\mathrm{full}} = \frac{V r^2}{(r+1)(r+N-1)^2} < c_{\mathrm{exist}} = \frac{V(r+1)}{(r+N)^2}.$$
   All-equilibrium full acquisition holds iff $c < c_{\mathrm{full}}$, whereas a fully acquiring equilibrium exists iff $c \le c_{\mathrm{exist}}$; on $[c_{\mathrm{full}}, c_{\mathrm{exist}}]$, $(N-1)$ readers and $1$ non-reader form a Nash equilibrium. *(Safety is equilibrium-only on a probability-one event, distinct from the all-profile role protection of Thms. 2.1–2.3.4.)*

---

## 3. Whole-Manifold Receivers, Retraction Obstructions, and P1/P10 Tensor Ancestry

### Theorem 3.1 (Whole-Manifold Target-Set Receiver and Smooth-Retraction Obstruction)
1. **Global Target-Set Receiver:** Under declared smooth local-game compatibility, there exists a whole-manifold vector field whose trajectories preserve their source base $s(x)$ and converge to an entire target set $Z$, reproducing the complete local game on each finite envelope.
2. **Smooth-Retraction Obstruction:** A separately prescribed source-target map $\pi : X \to Z$ must commute with the global construction ($s \circ \pi = s$); an explicit smooth retraction failing this commutation blocks **every** continuous source-preserving correction from a selected state despite perfect unlabelled target geometry.
3. **Nonlinear Tensor Admissibility & N-Factor Tangent Plant:** On a calibrated product-tensor record, fixed ambient damping can leave the decomposable tensor manifold and canonical affine interpolation can violate the product relation even when endpoints are correct. State-dependent N-factor tangent actuators preserve decomposability under every admitted profile and receive the actual $N$-owner game, paired with compact-envelope bounds admitting genuinely higher-order terminal payoffs. An exact induced-gradient countercontrol shows that native-metric descent can still violate an already-correct factor and its owner-local interface.

### Mandatory Ancestry Boundary (Product-Fisher Pullback and Higher-Order Counterflows)
The Frobenius/SVD and N-factor tangent constructions above are **not** the programme's first tensor/product-operation, higher-order, or intrinsic-gradient results:
- **Exact product-Fisher pullback** (additive-cost iff for tangency of the ambient field, orthogonal projection residual, quantified dependence creation, positive all-order parity counterflows, and source-disclosure game) is already established in the Fisher-dynamics lineage (cf. [posterior-equivalence-and-fisher-dynamics.md](posterior-equivalence-and-fisher-dynamics.md)).
- **Copied-report continuations** whose payoff and Fisher paths diverge despite identical first posterior and marginal calibrations are already established in the foundational/continuation lineage (cf. [stateful-continuation-and-viability.md](stateful-continuation-and-viability.md)).

---

## 4. Information-Lawful Gluing, Endogenous Activity, and Source-Fibre Obstructions

**Standing:** Independently reviewed local-to-global patching results and explicit topological countermodels (`MEN-6`).

Let $s : X \to S$ be a smooth source fibration between finite-dimensional Hausdorff second-countable smooth manifolds, with nominated correct-state set $Z \subset X$ and source fibres $Z_b = Z \cap s^{-1}(b)$.

### Theorem 4.1 (Parametric Strict Alternative and Information-Lawful Gluing)
Consider a smooth family of complete local instruction tables over $X$:
1. **Insufficiency of Non-Strict Feasibility:** Non-strict pointwise feasibility is **insufficient** to glue local instruction tables into a smooth global correcting field (partition-of-unity convex combinations can collapse strict descent on overlapping charts if pointwise feasibility is only weak/boundary).
2. **Information-Lawful Global Correction:** Under the **strict** parametric feasibility alternative (equivalently, absence of a nonnegative separating dual measure on the local instruction cones), a smooth partition of unity glues the local instruction tables into a globally defined smooth closed-loop correcting field on the original plant **without** requiring a pre-supplied normal-bundle diffeomorphism.
3. **Connected-Fibre Selector Obstruction:** There exists a connected source fibre in which **every point is reachable** along admissible trajectories, yet **no global continuous correction choice exists**. Pointwise fibre reachability does not imply continuous global selection.

### Proposition 4.2 (Forced-Source Regularity, Endogenous Activity, Lawful Refusal, & Stochastic/Mixing Extensions)
1. **Forced Regularity:** Compatible owner-local commands ($i = 1, \dots, n$, where owners are command owners—not automatically cognitive faculties or utility maximizers) generate a globally defined correcting field on the original plant. A positive correction rate, nondegenerate normal diagnostic $W$, and source-relative properness then **force regularity of the correct-state source family** and yield a global normal-bundle description. A separately specified complete-policy game implements the field on a funded finite horizon without inventing new actuators, observations, or payment services.
2. **Endogenous Activity & Lawful Refusal:** Preserving $s$ does not require selecting a single permanent state in $Z_b$, nor must a correct operation halt upon reaching $Z$. In the endogenous correct-state activity game, **lawful refusal** is equilibrium-consistent rather than a failure of correction when further intervention lacks warrant or funding.
3. **Fixed-Diagnostic Characterisation, Potential Mixing, Stochastic Continuation, & Equilibrium Conditioning (Oct 25 Working/Derived Extensions):**
   - *Fixed-diagnostic source-geometry equivalence (`FIXED_DIAGNOSTIC_SOURCE_GEOMETRY_CHARACTERISATION`):* For smooth surjective submersion $s: X \to S$ and smooth $W: X \to [0,\infty)$ with closed embedded $Z = W^{-1}(0)$, positive-definite normal Hessian, and $(s,W)$ proper, the following four clauses are equivalent: (1) existence of smooth $F$ preserving $s$ with $dW(F) \le -\kappa W$ ($\kappa > 0$); (2) existence of smooth two-sided complete $G$ preserving $s$, fixing $Z$ pointwise, with $dW(G) = -2W$; (3) $\sigma = s|_Z$ is a submersion and $dW|_{\ker ds} \neq 0$ outside $Z$; (4) existence of a normal-bundle diffeomorphism $H: N_Z X \to X$ fixing $Z$ with $s \circ H = \sigma \circ \pi$ and $W(H(z,v)) = \|v\|^2$. *(Geometric existence only; $F$ and $G$ need not coincide, and clause 4 does not license $G$ in the original actuator image.)*
   - *Monotone potential mixing (`MONOTONE_POTENTIAL_MIXING_INTERFACE`):* Arbitrary convex patching breaks whole-owner monotonicity; however, for $C^2$ convex potentials $\phi_a$ on a convex neighbourhood of $\|y\| \le V$ with $h_{a,k}(y) = g_{a,k}(y) y_k$ ($0 \le g_{a,k} \le 2$, $\|D^2\phi_a\| \le L$) and fixed $\tau > 0$, log-sum-exp mixing $\Phi(y) = \tau\log\sum_a e^{\phi_a(y)/\tau}$, $h(y) = \nabla\Phi(y) = \sum_a p_a(y) h_a(y)$ preserves monotonicity ($Dh = \sum_a p_a D^2\phi_a + \tau^{-1}\operatorname{Cov}_p(h_a) \succeq 0$), coordinate sector $[0,2]$, and uniform Lipschitz constant $\|Dh\| \le L + 4V^2/\tau$ on $\|y\| \le V$ (crediting Boyd & Vandenberghe §3.1.5; fails to be globally Lipschitz on $\mathbb{R}^2$ without the finite envelope $V$).
   - *Scoped stochastic continuation (`SCOPED_STOCHASTIC_CONTINUATION_RECEIVER`):* Coupling an affine prefix game to a finite downstream boundary state $z \in Z_{\mathrm{fin}}$ with conditional law $K_\xi(x,\cdot)$ satisfying $\operatorname{TV}(K_\xi(x,\cdot), K_\xi(\bar{x},\cdot)) \le \beta\|x - \bar{x}\|$ and continuation payoff oscillation $\max_z V_i^a(z,\xi) - \min_z V_i^a(z,\xi) \le B_i$ yields $|\Phi_i^a(x,\xi) - \Phi_i^a(\bar{x},\xi)| \le B_i \beta \|x - \bar{x}\|$ uniformly over all admitted contingent plans $a$. Substituting effective endpoint constant $H_i = H_i^0 + B_i\beta$ gives canonical-prefix Nash dominance whenever $p_i > L_i^u(1 + D_i a_i G_L) + L_i^x a_i G_L + (H_i^0 + B_i\beta)a_i E_L$ (under prefix-splice closure).
   - *Source conditioning at stationary correct equilibria (`SOURCE_CONDITIONING_AT_CORRECT_EQUILIBRIA`):* At an equilibrium $z \in Z$ ($F(z)=0$) with $ds_z = [B, C]$, $DF_z = \begin{psmallmatrix}A&P\\0&Q\end{psmallmatrix}$, smallest singular values $\gamma = \sigma_{\min}(ds_z) > 0$, $\mu = \sigma_{\min}(B)$, cross-gain $p = \|P\|$, and normal rate $k = \kappa(z) > 0$, dissipativity $Q + Q^* \preceq -kI$ and $BP + CQ = 0$ force $B$ surjective and
     $$\mu \ge \frac{\gamma}{\sqrt{1 + \|PQ^{-1}\|^2}} \ge \frac{\gamma}{\sqrt{1 + (2p/k)^2}}, \qquad \text{and when }\mu < \gamma,\quad k \le \frac{2p\mu}{\sqrt{\gamma^2 - \mu^2}},$$
     saturated exactly on $\mathbb{R}^2$ by $s(a,v) = ba + cv$, $W = v^2$, $F(a,v) = (\frac{kcv}{2b}, -\frac{kv}{2})$.

---

## 5. Compact-Attractor Countermodel and Euler-Like Normal-Form Prior-Art Boundary

### Countermodel 5.1 (Explicit Smooth Flattened-Circle Compact-Attractor Obstruction)
Against the classical compact-attractor normal-bundle setting of Lin, Yao, & Cao (*Systems & Control Letters* 167, 2022, 105322), compact asymptotic stability and a proper Morse–Bott diagnostic do **not** automatically yield source-compatible normal geometry:
- **Explicit Construction:** Fix $0 < \delta < \pi$. Define the smooth $2\pi$-periodic bump
  $$w_0(\theta) := \begin{cases} \exp\!\bigl[-1/(\cos\delta - \cos\theta)\bigr], & \cos\theta < \cos\delta, \\ 0, & \text{otherwise}, \end{cases}$$
  normalize $w = C w_0$ so $\int_0^{2\pi} w(t)\,dt = 2\pi$, and set $\Sigma(\theta) := \int_0^\theta w(t)\,dt$ and $h(\theta) := \theta - \Sigma(\theta)$ (smooth and $2\pi$-periodic, with $\Sigma \equiv 0$ on $[-\delta, \delta]$ and strictly increasing elsewhere). On $X = S^1 \times \mathbb{R}$ with compact target $Z = S^1 \times \{0\}$, diagnostic $W(\theta, v) = v^2$, and $\eta(v) = v^2/(1 + v^2)$, define the circle-valued raw source
  $$s(\theta, v) := \bigl[\Sigma(\theta) + \eta(v) h(\theta) + v\bigr] \bmod 2\pi.$$
- **Result:** $X$ admits a complete smooth source-preserving flow for which the compact circle $Z$ is globally asymptotically stable, yet because the zero fibre $s^{-1}(0) \cap Z$ is the closed arc $[-\delta, \delta] \times \{0\}$ while off-$Z$ fibres twist monotonically across $S^1$, **no continuous source-compatible correct-state selector** $\pi : X \to Z$ ($s \circ \pi = s$) exists.
- *Consistency:* Does not contradict Proposition 4.2, because the positive-rate theorem requires nondegenerate normal contraction compatible with $s$ rather than mere compact asymptotic stability.

### Prior-Art Boundary 5.2 (Euler-Like Fields — Bursztyn, Lima, & Meinrenken)
Complete Euler-like vector fields and tubular normal-form splitting theorems are owned by **Bursztyn, Lima, & Meinrenken** (*J. Reine Angew. Math.* 754, 2019, 281–312, `arXiv:1605.05386v3`) and **Meinrenken** (`arXiv:2001.10518v2`).
- What remains particular to Orthemology's construction is strictly bounded to: (i) synthesizing the field from compatible owner-local commands on the original plant, (ii) distinguishing complete domain from full image, (iii) tracking the ordinary ODE vs. cited sign convention, and (iv) separating the auxiliary Euler-like field $R$ from the actual correcting field.

---

## 6. Retained Negative Finding: Intra-Agential Join-Tree Decomposition

**Standing:** Retained negative result (author-side bounded analysis, preserved explicitly to prevent rediscovery under `MEN-8`).

- **Tested Route:** Modeling intra-agential cognitive composition in the N-person flagship via relational / join-tree factorization (decomposing an agent's internal faculties into tree-structured relational marginals with standard junction-tree message passing).
- **Outcome:** **Failed to earn a new foundational or mathematical advance.** Every mathematical guard and factorization bound was inherited unchanged from standard junction-tree/relational machinery and prior Orthemology fibre bounds, while philosophically a labelled join-tree diagram cannot establish genuine faculty/person unity or real intra-agential warrant.
- **Open Burden:** Future meniscus work must distinguish faculty, team, and person decompositions through actual bearer- and operation-sensitive interfaces (see [finite-kernel-calibration-and-institutional-handoffs.md](finite-kernel-calibration-and-institutional-handoffs.md) and [same-rank-composition-and-modular-interference.md](same-rank-composition-and-modular-interference.md)) rather than relational relabeling.
