# Four-Probe Circuits, Larger-Table Collisions, Strategic Obedience, and Spectral Envelopes

> **Status:** Post-R-0002 public scientific distillation (Option P2-B; not peer reviewed; not empirically validated). Synthesizes the floor-free standard four-probe circuit/symmetry theorems (`S4`, `S9`, `S19`, `S20`) and the independently challenged mathematical discovery families from `paper11-candidate002` (§§6–277) while keeping canonical private manuscripts in separate custody. Individual results retain their exact operational contracts, classical prior-art attributions, and standing tags.

[Studies Index](../README.md) · [Section Index](README.md) · [Protected Acquisition](protected-acquisition-and-finite-value-control.md) · [Current Frontiers](../../docs/reader/CURRENT-FRONTIERS.md)

---

## 1. Floor-Free Standard Four-Probe Circuit and Symmetry Theorems (`S4`, `S9`, `S19`, `S20`)

These results directly bound the open arbitrary-large-amplitude 4-probe global injectivity frontier (`MEN-3`; cf. [protected-acquisition-and-finite-value-control.md](protected-acquisition-and-finite-value-control.md) §5.3) by establishing global small-pulse invertibility without a positive coordinate floor and exact paired-check symmetry certification.

### Theorem 1.1 (`S4` — Conformal-Circuit Floor-Free Global Small-Pulse Inverse)
**Standing:** Root derivation built on classical oriented-matroid conformal-circuit decomposition (pending independent review; does not resolve arbitrary prescribed large amplitudes).

Let $P = \{p \ge 0 : A p = b\}$ be a probability polytope with strictly positive interior $P^\circ \neq \varnothing$ (normalization included in $A p = b$, redundant constraints removed). Let $B$ have full column rank $d \ge 1$ with $\operatorname{im}(B) = \ker A$, parameterizing $p(x) = p_{\mathrm{ref}} + B x$ on the bounded convex open domain $\Omega = \{x : p(x) > 0\}$ with **no positive lower bound assumed on coordinates of $p$**. For finite cost $C$ and amplitude $t \ge 0$, let $q = T_{tC}(p) = \arg\min_{q \in P}\{\operatorname{KL}(q \| p) + t C \cdot q\}$, whose stationarity condition is $\ell := \log(q/p)$ with $\ell + t C \in \operatorname{row}(A)$. Choose costs $C_1, \dots, C_d$ satisfying $B^\top C_j = e_j$, with returned values $V_j(p, t_j) = V_{t_j C_j}(p)$.
- **Circuit Constant:** A *circuit* of $\ker A$ is a nonzero vector $c \in \ker A$ with inclusion-minimal support. Define the finite scale-invariant constant
  $$\Lambda_A(C) := \max\left\{\frac{|c \cdot C|}{|c_i|} : c \text{ a circuit of } \ker A,\; i \in \operatorname{supp}(c)\right\}.$$
- **Conformal-Circuit Ratio Bound & Chart-Dependent Small-Pulse Injectivity (`HIGH-01` / `MA-A2`):** Decomposing $q - p \in \ker A$ into conformal circuits yields a uniform multiplicative coordinate ratio bound $\exp(-t \Lambda_A(C)) \le q_i / p_i \le \exp(t \Lambda_A(C))$ independent of $\min_i p_i$. Let $w_k := \frac{1}{2}\|B_{:k}\|_1$, $W_B := \sum_{k=1}^d w_k$, $f(s) := e^s - 1 - s$, and normalized probes $G_j(x) := V_j(p(x), t_j)/t_j$. Whenever the **chart-and-circuit** contraction parameter satisfies
  $$\delta := W_B \max_{1 \le j \le d} \frac{f(t_j \Lambda_A(C_j))}{t_j} < 1 \qquad \Bigl(\text{sufficient for common } t:\; t < \frac{1}{W_B \Lambda^2/2 + \Lambda/3}\Bigr),$$
  the integrated difference Jacobian stays near-identity on all of $\Omega$ (with **zero source-floor assumption**), yielding the global primal stability bound $\|G(x) - G(y)\|_\infty \ge (1 - \delta)\|x - y\|_\infty$.
  - *Chart-conditioning necessity (`HIGH-01` countermodel):* Pulse thresholds depend on **both** $\Lambda_A(C_j)$ and the dual-basis conditioning $W_B$ (never on $\Lambda_A(C_j)$ alone: on $\Delta_3$, linearly independent costs $C_1 = (1, 1/4, 0, 0)$, $C_2 = (0, 1/4, 1, 0)$, $C_3 = (1, 1/2 + \varepsilon_*(t), 1, 0)$ with $\varepsilon_*(t) = -\frac{1}{t}\log(2e^{-t/4} - 1) - \frac{1}{2}$ all have $\Lambda_A(C_j) = 1$, yet $1 - e^{-tC_3} \equiv (1 - e^{-tC_1}) + (1 - e^{-tC_2})$ forces $\det J \equiv 0$ on $\Delta_3^\circ$). Moreover, stability holds strictly in **primal/TV** coordinates (not dual $\log p$ coordinates) and raw sensor noise $e$ scales as $e/t_j$.
- **Sequential Extension (`S9`, blob `991263ff...`, pending independent review):** Under inherited `S8` separable-curvature hypotheses and positive intermediate endpoints without source returns, the sequential no-return transcript $H_j(p) := V(a_j, p) - V(a_{j-1}, p)$ (cumulative cost $a_j$) satisfies the global small-step inverse condition $\delta_{\mathrm{seq}} := W_B \max_j [R_K(U_j) + R_K(U_{j-1})]/t_j < 1$. In the standard Shannon four-cell chart, $t < 3/304$ suffices, and $t = 1/200$ certifies inverse margin $\ge 74/149$. Does **not** claim universal superiority of sequencing (the sequential collapse examples of §3 remain valid at large amplitudes).

### Theorem 1.2 (`S19` & `S20` — Paired Finite Cell Values Globally Certify Symmetry and Primal Proximity)
**Standing:** `S19` independently reviewed (clarified v2); `S20` local receiving corollary (pending independent review).

Let $p$ be any positive $3 \times 3$ probability law with uniform row and column margins $m = 1/3$ and **no initial symmetry promise**. Query four returned Shannon values over the full fixed-margin transportation polytope at finite paired amplitudes $t_{11} = t_{22} = t_D > 0$ and $t_{12} = t_{21} = t_O > 0$, recording $(V_{11}, V_{22}, V_{12}, V_{21})$.
1. **Exact Symmetry Equivalence (`S19`):**
   $$V_{11} = V_{22} \quad \text{and} \quad V_{12} = V_{21}$$
   **if and only if** $p$ belongs to the two-parameter symmetric family
   $$p = \begin{pmatrix} a & b & c \\ b & a & c \\ c & c & d \end{pmatrix}, \qquad c = m - a - b,\quad d = 2(a + b) - m,\quad a, b > 0,\quad \frac{m}{2} < a + b < m.$$
   Moreover, the four-value record of any source in this family has **no other positive uniform-margin source alias**, including nonsymmetric ones. (*Proof mechanism:* Retain primal coordinates $x = (p_{11}, p_{22}, p_{12}, p_{21})$ and smooth strictly convex Legendre conjugate $\psi(\eta) = \max_x[\eta \cdot x - \phi(x)]$ on $\mathbb{R}^4$, exploiting the two exact coordinate-swap involutions and mixed-shift Hessian positivity.)
2. **Global Source-Floor-Free Primal Proximity & Gain-Calibration Obstruction (`S20`, blob `13cbafa7...`, pending independent review, `MA-A2`):** Pairing the circuit ratio bound with entropy-Hessian integration yields exact cell-difference enclosures
   $$t_D e^{-t_D} |p_{11} - p_{22}| \le |V_{11} - V_{22}| \le t_D e^{t_D} |p_{11} - p_{22}|$$
   (and analogously for $(12, 21)$ with $t_O$). For the explicit group-symmetrization $\bar{p}$, $\operatorname{TV}(p, \bar{p}) = \frac{1}{2}(|\delta| + |\epsilon|) + \max(|\delta|, |\epsilon|)$; under raw value error $e$ per probe, setting $A_D := e^{t_D}(|z_{11} - z_{22}| + 2e)/t_D$ and $A_O := e^{t_O}(|z_{12} - z_{21}| + 2e)/t_O$ yields the global source-floor-free bound $\operatorname{TV}(p, \bar{p}) \le \frac{1}{2}(A_D + A_O) + \max(A_D, A_O)$. *Calibration boundary:* A matched but **unknown** common gain preserves the exact symmetry test while destroying source identification, whereas unknown within-pair gain mismatch destroys the symmetry test itself. Neither result claims unrestricted global injectivity when paired differences do not vanish or dual/correction bounds without extra premises.

---

## 2. Convex Inequality Obstruction and Strategic Obedience Discriminator

### Countermodel 2.1 (Convex Inequality Path-Monotonicity Obstruction — `paper11` §6)
Replacing an affine protection constraint $\mathcal{A}$ by a general convex inequality set $K$ in the KL-regularized path $q_s = \arg\min_{q \in K}[\operatorname{KL}(q \| q_0) - s \langle q, \ell \rangle]$ **fails as a monotonicity theorem**:
- **Explicit 3-State Counterexample:** Set $q_0 = (0.8, 0.19, 0.01)$, $q^* = (0.01, 0.19, 0.8)$, true source $P = (0.09, 0.01, 0.9)$, and convex constraint $K = \{q \in \Delta_2 : q_2 \le 0.3\}$. Although the first-argument projection condition holds at the endpoints, at $80^s = 16\sqrt{5}$ the active-face risk derivative is strictly positive:
  $$\frac{d}{ds} \operatorname{KL}(P \| q_s) = \frac{27}{425} \log 80 > 0,$$
  so the regularized path actively **worsens** true risk along the boundary face. A four-state rational construction defeats stronger first-order fixes as well.

### Countermodel 2.2 (Strategic Obedience Three-Route Exact Discriminator — `paper11` §7)
**Standing:** Independently challenged all-time mathematical result.

In a privately recommending $2 \times 3$ strategic game with obedience linear forms $-q(a, 1) + q(a, 2) + q(a, 3)$ and $q(a', 1) - q(a', 2) - q(a', 3)$ (with player 2 indifferent), an exact rational fixture $(q_0, q^*, P)$ with strictly positive player-1 endpoint margins and discrepancy $\delta = P - q^* = (0, 0, 0, 1, -2, 1)/100$ satisfies $\delta \cdot \log(q^*/q_0) = 0$ (exact projection orthogonality), yet discriminates three distinct path routes—showing that endpoint obedience margins and KL projection orthogonality do not automatically guarantee pathwise strategic obedience.

---

## 3. Larger-Table Collisions, Non-Star Forests, Configuration Laws, and Token Preservation

### Theorem 3.1 (Larger-Table Sequential Collision & Non-Star Forest Noninjectivity — `paper11` §§8–9, 24–26)
**Standing:** Independently challenged collision, finite-returned, explicit-margin, and star-graph proofs.
1. **Explicit $3 \times 3$ Sequential Collision (§8):** For fixed nonuniform $3 \times 3$ margins and sequential amplitudes $\log 2 \cdot (1, 37, 29, 1)$, an exact contraction certificate (via rational logarithm enclosures and invertible preconditioner $C$ verifying $\|I - C J\|_\infty < 1$) isolates a **second distinct source** in a $10^{-20}$ rational-log box producing **the exact same four measured values** at source distance $> 16$.
2. **Smallest Non-Star Forest Noninjectivity & Matched Extra-Probe Repair (§§24–26):** Genuine common-source noninjectivity occurs already on the smallest non-star bipartite forest; equal-amplitude collisions are separated by matched extra-probe / common-path positive repairs.
3. **Quantitative Local Inverses & Electrical Geometry (§9):** Positive Jacobian determinant at a point or sampled grid minima never establish global injectivity; genuine finite response requires an actual lower inverse margin on a common-source region using **logarithmic-mean conductances** rather than point-evaluated linearized resistances.

### Proposition 3.2 (Configuration Laws, Unknown-Truth Exclusion, & Token Preservation — `paper11` §§10–11, 13)
1. **Binary Monitors & $S_3$ Parity Degree of Freedom (§10):** A binary monitor $T$ yields raw return $-\log\bigl[1 - (1 - e^{-t})\mathbb{E}_p T\bigr]$, making $\mathbb{E}_p T$ directly invertible. In a minimal Gibbs family, strict convexity of the log-partition identifies the parameter from assignment means, whereas arbitrary positive $S_3$ permutation laws retain an unidentifiable **parity degree of freedom** under pairwise/marginal queries.
2. **Farthest-Vertex Exclusion Under Unknown Truth (§11):** For $N = 3$ coindexed sensor laws $\mu_j$, binary truths $w_j = r \oplus e_j$, and symmetric returned prototypes $B\mathbf{1} + g e_j$, whenever normalized error satisfies $g^2/2 < \delta^2 < 2g^2/3$ (replayed at $t = 0.1$, raw error $0.00045$), farthest-vertex exclusion is always sound even when two sources share a report.
3. **Exact Source-Sensitive Token-Preservation Threshold (§13):** Suppose exactly one of $N$ entries is faulty, a write set $S$ replaces current-use tokens of every written entry (even at unchanged numerical values), $C$ is the compatible fault set, and at most $k$ originally sound tokens may be lost. Then a common surely successful patch exists **if and only if**
   $$|C| \le k + 1,$$
   since guaranteed repair requires $C \subseteq S$ and sound losses equal $|S| - 1$ (attained by $S = C$).

---

## 4. Spectral, Support-Distance, Conductance, Relational-Cut, and Pairwise Envelopes (`paper11` §§265–277)

**Standing:** Independently reviewed mathematical theorems (`paper11-candidate002` late receiving cuts `265`–`277`; classical Dirichlet/electrical-flow/Cheeger ancestry explicit).

1. **Spectral-Reference Projection Control (§265):** Given exact positive margins, a nonnegative same-margin reference $W$, and spectral gap $\lambda > 0$ of the positive semidefinite conditional-composition operator $K_W = R_W Q_W$ on centered $L^2(\nu)$ (PSD structure excludes negative-eigenvalue oscillation), any positive source $p \ge \kappa W$ ($0 < \kappa \le 1$) satisfies Dirichlet comparison gap $g = \kappa^2 \lambda$ and centered weighted-$L^1$ decay $\min\bigl(1, \nu_{\min}^{-1/2}(1 - g)^j\bigr)$.
2. **Support-Distance Matching Projection Obstruction (§266):** For a connected bipartite support graph of $W$ (even with zero cells), a missing cell $e = (r, c)$ induces unit terminal flow $v = P_W e_e$ on the support satisfying $\|v\|_1 \ge d_G(r, c)$ and $\|(I - P_W) e_e\|_1 \ge 1 + d_G(r, c)$ (pairing divergence with a graph-distance potential), which carries by continuity to positive same-margin mixtures approaching $W$.
3. **Conductance Full-Demand Envelope Without Minimum Edge Weight (§267):** For any distinct terminal pair in a connected weighted graph with total vertex volume $V$, conductance $\Phi$, and nontrivial cut floor $\beta > 0$, summing over open voltage-cut intervals yields the electrical-current $L^1$ bound
   $$\|\text{flow}\|_1 \le \frac{4}{\Phi}\log\!\left(1 + \frac{V}{2\beta}\right),$$
   eliminating any minimum-edge-weight dependency.
4. **Connected-Reference Admission Certificate (§273):** For fixed positive margins and nonnegative capacities, a connected feasible reference exists **if and only if** the union of feasible supports is connected; averaging one feasible positive-edge witness per edge of a spanning tree ($L = r + c - 1$) yields feasible $\bar{W}$ with tree-edge floor $\eta = L^{-1}\min_e W^e_e > 0$, while failure is certified by a closed residual vertex set and signed margin/capacity balance.
5. **Relational Cuts Surviving Failure of Every Common Entrywise Reference (§275):** A simultaneous cut floor $b_S$ over a fixed-margin class gives $\beta = \min b_S$, $\varphi = \min b_S / \min(v(S), 2 - v(S))$, transported along trajectories as $\beta_T = e^{-\tau T}\beta$, $\varphi_T = e^{-\tau T}\varphi$, yielding $H_T = 1 + (4/\varphi_T)\log(1 + 1/\beta_T)$. Explicitly witnessed by three $3 \times 3$ cyclic-complement six-cycle tables (edge weight $1/6$) where no common positive entrywise reference exists yet relational cuts survive.
6. **Pairwise Information vs. Higher-Order Parity Interactions (§277):** For $k$-role laws with protected one-way margins, centered additive potentials satisfy $f_a + \sum_{b \neq a} C_{ab} f_b = g_a$. If each cross-conditional contracts weighted-centered $L^1$ by $0 \le \theta < 1/(k - 1)$, block Neumann inversion yields the full bound
   $$H_k = 2 + \frac{2k}{1 - (k - 1)\theta},$$
   guaranteed by pairwise ceilings $p_{ab} \le M \mu_a \mu_b$ with $M < k/(k - 1)$ (or $M e^{\tau T} < k/(k - 1)$ on horizon $T$). Conversely, the explicit 3-way parity family $p_t(x) = (1 + t x_1 x_2 x_3)/8$ has **all pairs independent** while retaining nontrivial higher-order parity—proving pairwise bounds control one protected joint task while leaving higher interactions open.
