# Protected Acquisition, Finite-Value Identification, and Bregman Control

> **Status:** Post-R-0002 public scientific distillation (Option P2; not peer reviewed; not empirically validated). Synthesizes the substantive mathematical theorems, constructions, countermodels, and open frontiers developed in the post-17 October 2026 protected-acquisition research estate while preserving canonical private manuscripts in separate custody. Individual results retain their exact operational contracts, qualification levels, and non-claims.

[Studies Index](../README.md) · [Section Index](README.md) · [Current Frontiers](../../docs/reader/CURRENT-FRONTIERS.md) · [Meniscus Architecture](../../docs/registries/meniscus-milestone-architecture.md)

---

## 1. Problem Setting and Strict Non-Enlargement of the Observation Contract

Standard geometric-control and Bayesian-updating models frequently assume access to exact gradients, continuous state trajectories, or unconstrained prior densities. In protected inquiry and constructive correction under unknown noetic structure (`MEN-3`, `MEN-4`, `MEN-5`), the controller instead faces a **strictly restricted observation and action contract**:

- **State & Source Space:** Either a two-row / one-resource allocation family with positive strictly convex potentials, or a compact rational equality slice $\mathcal{S} = \{p \in \Delta_{m-1} : A p = b\}$ of the probability simplex with positive feasibility ($\mathcal{S} \cap \Delta^\circ_{m-1} \neq \varnothing$), $\dim(\mathcal{S}) \ge 1$, and tangent direction space $\ker A$.
- **Permitted Data:** Only **finite rational raw-value reports** with declared absolute error bounds $\varepsilon > 0$ from implemented support monitors and finite rational probe amplitudes.
- **Excluded Oracles:** Optimizers, exact gradients, continuous trajectories, and source-correlated timing signals are **not** admitted as free observations. When a timing signal is observed, it constitutes a separate additional observation changing the information contract.
- **Adversarial / History-Dependent Reports:** In the fixed-precision acquisition regime (§3), reports may be arbitrarily correlated and history-dependent; **no stochastic concentration or error reduction by repeated sampling** is assumed. Same-source restoration between probes is load-bearing: an uncompensated residual dual shift alters subsequent value reports and invalidates naive inversion.

---

## 2. Global Fixed-Menu Finite-Value Identification on Two-Row Families

**Standing:** Independently reviewed mathematical theorem (manuscript-specific source-level qualification; does not independently certify floating-point/ODE runtime code or claim external priority).

### Theorem 2.1 (Two-Row Global Fixed-Menu Injectivity)
Consider a two-row / one-resource strictly convex allocation family with positive second derivatives $d_1, \dots, d_n > 0$ after eliminating the final allocation constraint. Let $H = \operatorname{diag}(d_1, \dots, d_{n-1}) + d_n \mathbf{1}\mathbf{1}^\top$ denote the reduced primal Hessian, and write $s_i := d_i^{-1} > 0$ ($i = 1, \dots, n$) and $S := \sum_{k=1}^n s_k$. Then:

1. **Inverse-Hessian $M$-Matrix Sign Structure:** By the Sherman–Morrison formula,
   $$(H^{-1})_{ij} = s_i \delta_{ij} - \frac{s_i s_j}{S}, \qquad \sum_{j=1}^{n-1} (H^{-1})_{ij} = \frac{s_i s_n}{S} > 0.$$
   Thus every off-diagonal entry of $H^{-1}$ is strictly negative and every row sum is strictly positive.
2. **Segment-Averaged Observation Jacobian:** For any fixed menu of coordinate-value probes with arbitrary finite amplitudes, each row $i$ of the integrated difference Jacobian between two candidate sources $p, q$ averages precisely the $i$-th row of $H^{-1}$ along channel $i$'s actual shifted segment.
3. **Global Injectivity Without Univalence Shortcuts:** Because strict negativity of off-diagonals and strict positivity of row sums are preserved under positive convex/integral averaging—even when different rows are averaged over **different** shifted segments—the resulting row-averaged difference matrix retains strictly positive row margins. Evaluating at a coordinate achieving $\max_i |p_i - q_i| > 0$ yields a strict contradiction against equal returned values. Hence the fixed-menu finite-value map is **globally injective** across arbitrary finite amplitudes.

*Proof discipline:* The proof does **not** invoke Gale–Nikaido or global univalence theorems that fail when Jacobian rows are evaluated at different points; it relies directly on the sign-invariant row-margin structure of $H^{-1}$.

### Proposition 2.2 (Noisy Enclosure, Pathwise Guards, and Nonzero-Order Correction)
1. **Noisy Enclosure & Report Revision:** Combining Theorem 2.1 with bounded rational value errors yields a certified finite enclosure and a uniformly supported report-revision protocol that preserves a genuine **no-query comparator** (preventing spurious claims of improvement where abstaining outperforms noisy probing).
2. **Counterexample — Unexecutable First-Order Improvement:** Under hard feasibility constraints, there exist states admitting a strictly positive first-order improvement direction that **cannot be executed** along any feasible finite step, paired with an exact finite arithmetic certificate for the associated curvature obstruction.
3. **Operational Boundaries:** Clock uncertainty perturbs both acquired data and underlying plant state; feedback error alters common-path vector instruments; strategic settings require separate obedience conditions rather than inheriting single-controller soundness.

---

## 3. Support-Exposing Vertices and Fixed-Precision Log-Source Quotient

**Standing:** Independently reviewed mathematical theorem within its declared rational-slice contract (fixed positive actual source; not boundary-uniform as sources approach the simplex boundary).

### Lemma 3.1 & Proposition 3.2 (Support-Exposing Basis and Common Log-Floor Certificate)
On a compact rational equality slice $\mathcal{S} = \{p \in \Delta_{m-1} : A p = b\}$ with positive feasibility:
1. There exists an effective **support-exposing vertex basis** spanning $\ker A$ whose finite rational probe responses bound every coordinate's log-probability away from $-\infty$.
2. Finite gate checks on the realized raw-value record produce a **record-certified common log-floor** valid for every source $p \in \mathcal{S}$ compatible with the observed rational intervals—**without** enumerating the compatible set and **without** assuming that the compatible set is convex.

### Theorem 3.3 (Fixed-Precision Acquisition to a Single Actual Correction)
Combining Proposition 3.2 with classical sharp endpoint perturbation bounds and value-tail estimates:
1. From finite-precision rational value reports (even under arbitrary history-dependent, non-i.i.d. correlation), one constructs a **log-source quotient** that separates incompatible action classes and selects **one actual correction action** valid simultaneously for every source compatible with the realized adaptive record.
2. In the exact-value limit ($\varepsilon \to 0$), the log-source quotient identifies the actual source uniquely on $\mathcal{S}$.

### Proposition 3.4 (Uniform-over-Histories Sourcewise Resource Bounds)
At any fixed positive source $p \in \mathcal{S} \cap \Delta^\circ_{m-1}$, the deterministic adaptive acquisition-to-correction procedure satisfies **uniform-over-histories** stopping and query-resource bounds.
- *Explicit ceilings:* Bounds are sourcewise, **not** uniform as $p$ approaches $\partial \Delta_{m-1}$; vertex-enumeration computational complexity and non-stationary source drift are outside this theorem's guarantee.

---

## 4. Protected Projection Paths, Segmented Orbit Expense, and Source-Drift Deadlines

**Standing:** Independently challenged written proofs (not proof-assistant formalized; classical Hessian-flow ancestry explicit).

### 4.1 Protected Projection and Stopped Approximate Correction
A safe endpoint certificate (cf. [information-geometry-and-bregman-dynamics.md](information-geometry-and-bregman-dynamics.md)) lifts to a **monotone protected projection path** preserving safety along every intermediate prefix $[0, z]$. Terminating an approximate correction step early still retains the certified net gain under the stopped-path contract.

### 4.2 Orbit Storage Expense vs. Atomic Endpoint Comparator
- For a fixed path prefix $[0, z]$ and clock, maintaining nonnegative stiffness requires constant total stiffness offset $k \ge E(z)$, giving restricted-optimal radial storage expenditure
  $$2 \int_0^z \bigl(E(z) - E(s)\bigr)\,ds = 2 D_F(q_z, q_0).$$
- On affine entropy paths, $\Psi'' \le \operatorname{Var}_q(\ell) \le \operatorname{osc}(\ell)^2 / 4 =: M$ by weighted orthogonal projection of the score velocity. Segmenting into $n$ recalibrated equal legs yields $\sum 2\operatorname{KL}(q_b \| q_a) \le M / n$. With per-leg reserve $\rho / n^2$, total positive injections satisfy $\le (M + \rho)/n$ in flow time $n^2 / \rho$ (ordinary Fisher) or $\le 2n^2 / \rho$ (warped metric).
- *Non-claim & comparator:* Zero storage is an idealized infimum as $n \to \infty$, never an achieved finite execution (reset fees, calibration, finite precision, and deadlines must be charged separately). Moreover, **authorized atomic endpoint assignment** remains a genuine unbeaten comparator on speed and total cost.

### 4.3 TV-Duality Source-Drift Deadlines and Off-Affine Entry Repair
Let $\ell$ be the target log-ratio with oscillation bound $B \ge \operatorname{osc}(\ell)$ and nominal gain $\gamma > 0$. By total-variation duality, $|\langle Q - P, \ell\rangle| \le \varepsilon \operatorname{osc}(\ell)$, replacing $\gamma$ by the robust threshold $\mu = \gamma - B\varepsilon_{\max} > 0$. With rational full-path demand upper bound $\bar{D} = 2\chi^2(\bar{q}, q_0)$, flow-time scaling constant $c > 0$, required net margin $\eta > 0$, storage cap $E_{\text{cap}}$, and total drift budget $\varepsilon_{\max} = \varepsilon_0 + v(A_{\text{age}} + T + H + W)$ (accounting for existing age $A_{\text{age}}$, non-flow overhead $H$, and outcome-evaluation delay $W$), a sufficient feasible flow-time window is:
$$\frac{c}{E_{\text{cap}} - \bar{D}} < T < \frac{\gamma - \eta - B\varepsilon_0}{v B} - A_{\text{age}} - H - W.$$

- **Off-Affine Entry Guard:** If the actual source $Q$ lies outside the affine subspace $\mathcal{A}$, monotone gain $G'_Q = \langle Q, r_s\rangle \ge \gamma - E(s) - \varepsilon K$ requires a **full-path cell floor** $m > 0$ bounding $K := \sup_s \operatorname{osc}(\partial_s \log q_s) \le B/\sqrt{m} \le B/m$. Initial-cell floors alone are insufficient, and an endpoint receipt for $q_0 \notin \mathcal{A}$ does **not** authorize an affine-preserving path starting at $q_0$.

---

## 5. Computational Hardness, Non-Invertibility, and Open Meniscus Frontiers

1. **Compact-Gram Leverage Hardness (MAX-CUT):** A supplied lower feature Gram matrix $G_0$ yields a full-domain leverage envelope (subject to an essential two-sided repair), but computing exact leverage from compact $G_0$ encodes **MAX-CUT**. Tractable regimes remain available via cheap safe upper bounds, bipartite exact cases, or a separately warranted stronger source Gram.
2. **Mean-to-Source Non-Invertibility:** Under same-episode candidate premises, bracketing $a p \le \text{mean} \le b p$ tightens endpoint-only losses and Gram admission, but yields **no generic two-source total-variation inverse** and requires a separate residual bound.
3. **Open Frontier — Full Four-Coordinate Returned-Probe Global Injectivity (`MEN-3`):**
   - *Certified local reversal:* An exact 4th-endpoint certificate establishes $\det_4 > 0$, inherited 3-minor $< 0$, $\operatorname{inv}_{44} \in (-2030, -2029)$ while $\operatorname{forward}_{44} > 0$, together with an exact $10^{-20}$ root box around source $B$ ($\det_4 > 2.27\times 10^{-8}$, 3-cofactor $> 7\times 10^{-6}$, 4th Schur $> 0.00316$).
   - *High-precision continuation:* 65-digit (215 saved points, distance $< 7.85\times 10^{-51}$) and independent 90-digit (304 points, distance $< 7.79\times 10^{-64}$) continuations from $B$ holding three outputs fixed return to $A$ with all sampled full determinants positive.
   - *Unresolved burden:* This is consistent with a single inverse branch, but **does NOT certify path connectivity, regularity, or global injectivity** for arbitrary-large-amplitude four-probe returned maps.
4. **Boundary-Uniform Acquisition:** Extending Proposition 3.4 from fixed-source bounds to boundary-uniform resource control (or proving a sharp boundary impossibility) remains open.

---

## Cross-References
- Bregman regularity ($C^2$ radial extension of Alvarez–Bolte–Brahic 2004) and open-class efficient reports: [information-geometry-and-bregman-dynamics.md](information-geometry-and-bregman-dynamics.md).
- N-person Parseval games, leakage floors, and topological gluing: [n-person-noetic-field-games-and-topology.md](n-person-noetic-field-games-and-topology.md).
- Stopping-safe empirical row calibration and finite-kernel sensitivity: [finite-kernel-calibration-and-institutional-handoffs.md](finite-kernel-calibration-and-institutional-handoffs.md).
