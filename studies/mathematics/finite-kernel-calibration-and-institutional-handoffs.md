# Finite-Kernel Calibration, Owner-Local Reduction, and Institutional Handoffs

> **Status:** Post-R-0002 public scientific distillation (Option P2 / P2-B; **working mathematical and institutional research pending independent external mathematical review**; not peer reviewed; not empirically validated). Synthesizes the November 1–2, 2026 finite-kernel calibration, sensitivity, owner-local reduction, singular-lift, institutional handoff, and epistemic-operation-core derivations.

[Studies Index](../README.md) · [Section Index](README.md) · [Current Frontiers](../../docs/reader/CURRENT-FRONTIERS.md) · [Meniscus Architecture](../../docs/registries/meniscus-milestone-architecture.md)

---

## 1. Motivation: Closing the Calibration-to-Correction and Owner-Reduction Gaps

Prior kernel-correction theorems assumed a supplied execution-model error bound without proving how to acquire it from finite observations, and prior record-sufficiency theorems did not ensure that a sufficient outcome record preserved unilateral strategic deviations across owners. The derivations below propose a bounded operational bridge across five linked problems (`MEN-1`, `MEN-3`, `MEN-5`, `MEN-8`).

---

## 2. Finite-Row Calibration Envelopes and Stopping-Safe Certificates

### 2.1 Actual Sequential Sampling Contract
Let $S$ be a nonempty finite set of complete-plan profiles ($J = |S|$) and $Y$ a nonempty finite interpreted record alphabet ($q = |Y|$). A fixed unknown row-stochastic kernel $K(y \mid s)$ describes the nominated experiment (including failure outcomes and source, cost, and continuation distinctions). Let $\mathcal{F}_{t-1} \subseteq \mathcal{H}_t \subseteq \mathcal{F}_t$ be a two-stage filtration where $\mathcal{H}_t$ contains history and pre-draw randomization, the activity flag $I_t$ and selected row $S_t$ are $\mathcal{H}_t$-measurable (chosen **before** observing $Y_t$), and on $I_t = 1$:
$$\Pr(Y_t = y \mid \mathcal{H}_t) = K(y \mid S_t), \qquad y \in Y.$$
*Operational premise:* Joint-profile access requires an authorized shared service; reset/replication must genuinely support the model rather than silently erasing state changes by relabeling a trial "fresh."

### Theorem 2.1 (Simultaneous Empirical Row Coverage Under Adaptive Stopping, `B-F2` / `MED-07`)
*Source lineage: `FINITE_ROW_CALIBRATION_AND_CORRECTION.md` (blob `4bbd54d2...`, lines 13–83, 216–239). Classical anytime confidence-sequence / empirical-TV ancestry: Robbins (1970), Weissman et al. (2003), and Howard–Ramdas–McAuliffe–Sekhon (2021).*

Let $N_s(t) = \sum_{u=1}^t \mathbf{1}[I_u = 1, S_u = s]$ be the attained visit count of row $s$. For any row with $N_s(t) \ge 1$, let $\hat{K}_t(y \mid s)$ be the empirical row distribution; for any **unsampled** row ($N_s(t) = 0$), assign a fixed pre-declared probability placeholder $\hat{K}_t(\cdot \mid s) := \pi_s^{(0)} \in \Delta(Y)$ and conservative radius **$r(0, \alpha) := 1$** (automatically valid since $\operatorname{TV} \le 1$). For $n \ge 1$ and summable weight allocation $w(n) > 0$ ($\sum_{n \ge 1} w(n) \le 1$, e.g., $w(n) = \frac{1}{n(n+1)}$):
- **Singleton alphabet ($q = 1$):** Set $r(n, \alpha) := 0$ for $n \ge 1$ (and $r(0, \alpha) := 1$ or $0$ since $\Delta(Y)$ is a singleton and $\operatorname{TV} \equiv 0$).
- **Non-trivial alphabet ($q \ge 2$):** Using a conditional Hoeffding martingale bound and a union bound over all $J$ rows, all $n \ge 1$, and either all $2^q - 2$ nontrivial TV test subsets or all $q$ coordinates (two-sided, requiring factor **$2Jq$** inside the logarithm), define
  $$r(n, \alpha) := \min\!\left\{1,\; \sqrt{\frac{1}{2n}\ln\!\left(\frac{J\,(2^q - 2)}{\alpha\, w(n)}\right)}\right\} \quad \Bigl(\text{or coordinate-wise } \min\!\left\{1,\; \frac{q}{2}\sqrt{\frac{1}{2n}\ln\!\left(\frac{2Jq}{\alpha\, w(n)}\right)}\right\}\Bigr).$$
Then with probability at least $1 - \alpha$, **simultaneously across every row $s \in S$ (including unvisited rows via $r_0 = 1$) and every $t \ge 0$**, even under arbitrary adaptive allocation and data-dependent stopping:
$$\operatorname{TV}\bigl(\hat{K}_t(\cdot \mid s),\, K(\cdot \mid s)\bigr) \le r\bigl(N_s(t), \alpha\bigr).$$

### Deployment Contract (Freeze-Before-Correction)
1. **Freeze the learned empirical kernel** $L := \hat{K}_\tau$ at a finite stopping time $\tau < \infty$ (with $\hat{K}_\tau(\cdot \mid s) = \pi_s^{(0)}$ and $r(0, \alpha) = 1$ on any unvisited row; enforcing $\min_s N_s(\tau) \ge 1$ if non-trivial coverage on every row is required) **before** deploying any downstream correction step against the **same** fixed kernel $K$.
2. On the unconditional simultaneous coverage event of Theorem 2.1 (probability $\ge 1 - \alpha$; **not** conditional confidence given a data-dependent decision to deploy), the uniform row error $\varepsilon_\tau := \max_{s \in S} r(N_s(\tau), \alpha)$ transfers directly into a **stopping-safe correction deployment certificate**.

---

## 3. Finite-Kernel Approximation and Correction Sensitivity

A small discrepancy between two execution laws does not in general bound their parameter derivatives or inverse-metric correction fields. Here, a fixed finite complete-plan model supplies the missing link: both the true kernel $K$ and the frozen approximating kernel $L$ act on the **same retunable plan law** $\mu_\sigma(s)$ over a compact plan chart $D$, so they share the exact same plan score $z_v(s) = \partial_v \log \mu_\sigma(s)$.

### Lemma 3.1 & Proposition 3.2 (Uniform Plan-Score Bound and Row-Error Estimates)
Suppose $\|z_v\|_\infty \le M \|v\|_g$ uniformly on $D$ for every nominated tangent vector $v$ (with plan-chart metric $g$), and suppose $\sup_{s \in S} \operatorname{TV}(K(\cdot \mid s), L(\cdot \mid s)) \le \varepsilon$. Then the joint laws $\mu_\sigma(s) K(y \mid s)$ and $\mu_\sigma(s) L(y \mid s)$ have $\operatorname{TV} \le \varepsilon$, yielding quantitative bounds on induced record-law discrepancies, parameter-derivative discrepancies, and actual-vs.-model cost differentials—**without requiring a global record-probability floor**.

### Theorem 3.3 (Fisher Pullback Perturbation Without a Record-Probability Floor)
Define the pullback Fisher metrics $h_K(v, v) := \sup_f \mathbb{E}_{\mu_\sigma K}[2 z_v f - f^2]$ and $h_L(v, v) := \sup_f \mathbb{E}_{\mu_\sigma L}[2 z_v f - f^2]$ over bounded measurable test functions $f(y)$ with $|f| \le A := M \|v\|_g$. Put
$$\eta := 4 M^2 \varepsilon.$$
Then for all nominated tangents $v, w$ at every $\sigma \in D$:
$$\bigl|h_K(v, v) - h_L(v, v)\bigr| \le \eta \|v\|_g^2, \qquad \bigl|(h_K - h_L)(v, w)\bigr| \le \eta \|v\|_g \|w\|_g, \qquad \|H_K - H_L\|_{g \to g} \le \eta,$$
where $H_K, H_L$ are the $g$-self-adjoint endomorphisms representing $h_K, h_L$.
- *Proof mechanism:* On $|z_v|, |f| \le A$, the integrand $2 z_v f - f^2$ lies in $[-3A^2, A^2]$, an interval of width $4A^2$. The TV expectation inequality bounds the difference of expectations by $4A^2 \varepsilon = 4 M^2 \varepsilon \|v\|_g^2 = \eta \|v\|_g^2$; taking suprema gives the quadratic bound, and the finite-dimensional spectral theorem on Rayleigh quotients yields $\|H_K - H_L\|_{g \to g} \le \eta$ without uncontrolled polarization constants. Record probabilities may be arbitrarily small or zero (though $M$ is not boundary-uniform as $\sigma$ approaches $\partial D$).

### Theorem 3.4 (Regular Correction Sensitivity and Certified True-Cost Descent)
Let the negative natural corrections satisfy $h_K(v_K, \cdot) = -dF_K$ and $h_L(v_L, \cdot) = -dF_L$. If $h_K \ge \lambda g$ on $D$ for a justified lower bound $\lambda > 0$ and the certified perturbation satisfies $\eta = 4M^2\varepsilon < \lambda$, then $h_L \ge (\lambda - \eta) g > 0$ is uniformly invertible, $\|v_L - v_K\|_g$ is explicitly bounded in terms of $(\lambda - \eta)^{-1}$, $\eta$, and $\|dF_L - dF_K\|_{g^*}$, and when the descent margin exceeds the approximation residual, **$v_L$ certifies a strict descent direction for the true nominated cost $F_K$**.

---

## 4. Owner-Local Complete-Deviation Reduction (`B-F1` / `MED-04`, `B-F3`, `B-F4`)
*Source lineage: `OWNER_LOCAL_KERNEL_REDUCTION.md` (blob `65dcb5c8...`, lines 3–11, 76–213). Classical reduced-normal-form ancestry: **Kohlberg & Mertens (1986, §§2.4–2.5, pp. 1009–1010)** (deleting pure strategies equivalent to mixtures against all opponents); no new general reduced-normal-form theorem is claimed—the programme increment is the richer execution-record and owner-local complete-deviation comparison interface.*

A sufficient record for a nominated outcome need not be a sufficient independent strategy space: two complete multi-owner profiles can induce the same record law while offering **different unilateral deviations** to their respective owners, and a profile-specific null direction need not remain invisible against different opponent profiles.

### Proposition 4.1 (Product Descent and Bounded Affine Minimality, `B-F1` / `MED-04`)
Fix an actual carrier and selection-service scope over $N$ owners with mixed strategy simplices $\Delta_i$, and let $A_i : \Delta_i \to Q_i$ be the uniform owner quotient collapsing two strategies $\sigma_i, \sigma'_i$ iff they induce the identical conditional outcome law against **every** original opponent profile $\sigma_{-i}$. Let $d_i := \dim\operatorname{aff}(Q_i)$. Then:
1. There exists a **unique** map $\bar{P} : \prod_{i=1}^N Q_i \to \Delta(Y)$ satisfying
   $$P(\sigma) = \bar{P}(A_1 \sigma_1, \dots, A_N \sigma_N),$$
   which is affine in each owner's coordinate separately (proved by changing one coordinate at a time via the uniform opponent-equivalence lemma).
2. **Affine Minimality (Corrected Direction):** Any affine owner-local encoding $L_i : \Delta_i \to \mathbb{R}^{k_i}$ preserving conditional outcome laws against every original opponent profile satisfies $\ker(L_i \vert_{T_i}) \subseteq \ker(A_i \vert_{T_i})$ on the tangent space $T_i$, so **$A_i$ factors through $L_i$** ($A_i = F_i \circ L_i$ for a unique affine map $F_i$ on $L_i(\Delta_i)$), and consequently $\dim\operatorname{aff} L_i(\Delta_i) \ge d_i$. (*Discriminator:* With two plans sharing one deterministic outcome, $A_i$ is constant while $L_i$ retaining plan-1 probability preserves all outcome laws and cannot factor through constant $A_i$; $A_i$ factors through $L_i$. This is an affine-encoding minimum, not a neural-dimension or arbitrary-encoding bound.)

### Theorem 4.2 & Corollary 4.3 (Finite Representative Compiler, Three Carriers, and Exact Mixed-Nash Correspondence, `B-F4`)
1. **Explicit Finite Representative Compiler:** Let $V_i \subseteq S_i$ be a minimal set of pure-strategy representatives whose images $A_i(V_i)$ are the extreme points (vertices) of the polytope $Q_i = A_i(\Delta_i)$. Expressing each $A_i(s_i)$ ($s_i \in S_i$) as a convex combination $\sum_{v \in V_i} B_i(v \mid s_i) A_i(v)$ ($\sum_{v \in V_i} B_i(v \mid s_i) = 1$, $B_i(v \mid s_i) \ge 0$) defines a **column-stochastic** compilation matrix $B_i : \Delta(S_i) \to \Delta(V_i)$ (acting on column probability vectors by left multiplication) paired with the canonical inclusion $J_i : \Delta(V_i) \hookrightarrow \Delta(S_i)$, satisfying
   $$A_i J_i B_i = A_i, \qquad B_i J_i = I_{\Delta(V_i)}.$$
   (When $Q_i$ is non-simplicial, barycentric weights are non-unique and $B_i$ need not factor through $A_i$; triangulating $Q_i$ yields a continuous piecewise-affine quotient section $Q_i \to \Delta(V_i)$.) Crucially, $B_i$ is owner-local and uses **no** hidden opponent or source information, while the minimum original-plan menu size is the vertex count $|V_i|$ (strictly larger than $d_i + 1$ when $Q_i$ is non-simplicial).
2. **Three Distinct Carriers & Complete-Law / Unilateral-Deviation Identities:** The construction separates three distinct carriers: (i) the reduced representative simplex $\Delta(V_i)$, (ii) the affine quotient polytope $Q_i$, and (iii) the joint record image $P(\prod_i \Delta_i) \subseteq \Delta(Y)$. Because $A_i J_i B_i = A_i$, for every complete profile $\sigma$ and every unilateral deviation $\sigma'_i$,
   $$P(J B \sigma) = P(\sigma), \qquad P(J_i B_i \sigma'_i,\; J_{-i} B_{-i} \sigma_{-i}) = P(\sigma'_i,\; \sigma_{-i}),$$
   yielding exact unilateral-regret and mixed-Nash equilibrium correspondences across $\prod_i \Delta(S_i)$, $\prod_i \Delta(V_i)$, and $\prod_i Q_i$ (conditional on an actual pre-experiment selection service and declared resource/access contract).

---

## 5. Singular Record Correction and Feasible Plan-Law Lifts

When the plan-to-record map $\Phi : \sigma \mapsto p = \Phi(\sigma) \in B \subseteq \Delta(Y)$ is singular (rank-deficient):
- **Lemma 5.1 (Image Velocity & Smooth Record-Image Lifts):** Whenever $d\Phi_\sigma$ is surjective onto a smooth record image manifold $B$ ($E_\sigma := \operatorname{im}(d\Phi_\sigma) = T_p B$), the singular image-velocity equation uniquely determines the orthogonal projection of the ambient gradient onto $T_p B$, and every target velocity $b \in T_p B$ admits a feasible lift in $T_\sigma D$ modulo $\ker(d\Phi_\sigma)$.
- **Plan-Trace Retention vs. Record-Only Correction:** The same conditional-response family supplies a feasible local-control receiver realizing the lifted objective, while explicitly separating **plan-trace retention** from **record-only correction** (two plans with identical record image $\Phi(\sigma_1) = \Phi(\sigma_2)$ can differ in retained trace obligations along $\ker(d\Phi_\sigma)$).

---

## 6. Institutional Live-Correction Handoffs and Acquired Ordering Regulation

### 6.1 Institutional Live-Correction Handoff & Initial Accession (`INSTITUTIONAL_LIVE_CORRECTION_HANDOFF` & `INITIAL_INSTITUTIONAL_ACCESSION`)
Fix a continuing institution $G$, outgoing role $O$, incoming role $N$, continuing support $Z$, and existing consumer practice $C$ with finite material state $X$ tracking: (i) finite item identities, source-occurrence/version bindings, and currently resolved content/force/qualification/dependency fields; (ii) recorded dispositions (pending, restricted, withdrawn, retired); (iii) finite live obligations partitioned into **queued** (externally uninitiated), **issued** (initiated, completion unestablished), and **settled**; and (iv) registered access routes/permissions. Write $X \simeq Y$ for correspondence of material fields, interpreted addresses, statuses, and access bindings relative to $Z$ (which does not assert truth or transfer effective issue authority).
- **Snapshot-and-Replay Handoff Contract:** At boundary $s$, $O$ supplies addressed snapshot $X_s$ (including pending and issued obligations) while retaining authority over suffix events $e_{s+1},\dots,e_j$ with material updates $X_{t+1} = d_{e_{t+1}}(X_t)$. $N$ installs $Y_s \simeq X_s$ via acquired role interpretation (origin vs. custody, address/occasion, disposition/stage, permission/route) and executes predecessor-checked replay satisfying the finite field effect
  $$Y_t \simeq X_t \implies \mathrm{replay}(e_{t+1}, Y_t) \simeq d_{e_{t+1}}(X_t).$$
  Authority transfer drains **issued** external effects before fencing $O$, while transferring **queued** unissued work without requiring an empty backlog, across a fixed workload/resource envelope $W$ (overload or retention expiry breaks preservation unless an explicit recovery law applies).
- **Initial Institutional Accession:** Starting without an established institutional consumer $C$ (and without empty-registry vacuity), every variable input consumed by a local method is read through an activated role-read handle that generates a consumed-occurrence record. This yields **generated coverage** (forward source binding + retained reverse route to affected appraisal/use roles) from transition effects, strictly separated from **grounded institutional operation** (which still requires local semantic/epistemic adequacy) and compiler certification.

### 6.2 Proposition 6.1 (Acquired Resource-Sensitive Cognitive Ordering, `ACQUIRED_ORDERING_REGULATION`, `B-F3` / `MED-14`)
*Source lineage: `ACQUIRED_ORDERING_REGULATION.md` (blob `19e89409...`, lines 127–133). Classical register-allocation / Horton–Strahler ancestry: **Ershov (1958)**, **Horton–Strahler (1952)**, **Sethi & Ullman (1970)**, and **Appel & Supowit (1987)**; no new classical tree-ordering algorithm is claimed—the programme increment is the acquired-regulator and single-bearer shared-capacity accounting.*
Fix one bearer $B$ and a finite binary method tree $T$ under the direct task-working grammar (each completed leaf/subtree returns $1$ working unit; parent joins both children with no extra scratch; disjoint subtrees, no recomputation/spill; once begun, a subtree retains $\ge 1$ live unit until consumed). For integer child ranks $a, b \ge 1$, the two sequential child-evaluation orders have task peaks
$$M_{LR}(a,b) = \max\{a, 1+b\}, \qquad M_{RL}(a,b) = \max\{b, 1+a\},$$
giving the exact recursive task-width label (minimum peak over **all** complete sequential orders, including arbitrary interleavings, proved by structural induction and projection onto the later-starting child):
$$r(\mathrm{leaf}) = 1, \qquad r(T) = \begin{cases} \max\{r(L), r(R)\}, & r(L) \neq r(R), \\ r(L) + 1, & r(L) = r(R). \end{cases}$$
When $B$ genuinely acquires the held-result reason, performs a separated preparation phase with total working peak $p(T)$ computing $r(T)$ and the larger-child-first agenda, and executes with additional non-task overhead $\le b(T)$ under one shared bearer capacity (no fictional second memory pool for a "planning faculty"), $B$ realizes the grounded root task with combined peak
$$P_{\mathrm{run}}(T) \le \max\{p(T),\; r(T) + b(T)\}.$$
*Scope limit:* Requires both child orders to be semantically/temporally eligible under the actual frame; earns resource-respecting execution of already-adequate local operations without supplying missing semantic warrant or implying commutativity of parent arguments.

---

## 7. Cognitive-Bearer Framing, Compatibility Bridge, and Open Verification Burdens

Underlying the four-part general flagship core (`FLAGSHIP_EPISTEMIC_OPERATION_CORE`) and its placement bridge to V4 (`FLAGSHIP_COMPATIBILITY_BRIDGE`, preserving V4's P1/P10 product-policy completion as controlling) is the ontological discipline that **the bearer is not an index in a diagram**. Its four-part architecture and compatibility conditions integrate:
1. **Limited Normative Response Principle & Practical Authority:** When a rational response realizes an independently warranted cognitive excellence through an appropriate relation to its object, the facts making that relation appropriate can favour the response in that cognitive respect (without deducing an *ought* from purely descriptive ingredients or conflating finite indication with factive excellence). Practical authority distinguishes personally needed learning from collective surplus and defers genuinely unattainable content until possibility without erasing attainable duties.
2. **Native Personal Unity & Acquired Reason Organization:** Defends ordinary human self-acquaintance across differentiated states/powers (refusing to reify functional loci as separate persons or transfer human self-acquaintance to software loci, while retaining Bird-relative institutional bearers under actual integration conditions), and makes explicit how weaker familiar powers compose into retained row-compensation, request-forming, and structural-repair methods.
3. **Scope-Sensitive Substitution & Modular Composition:** Grounds recipient-specific composition, guarded same-rank preservation, and rely/guarantee interference preservation under real meaning, eligibility, and resource envelopes (developed formally in [same-rank-composition-and-modular-interference.md](same-rank-composition-and-modular-interference.md)).
4. **Non-Collapse Between Field Equilibrium and Epistemic Warrant:** Connects acquired cognition to full strategic/physical field models while explicitly prohibiting any inference from equilibrium, correct output, or decreasing residual to epistemic warrant, source authentication, or empirical human validation.

### Open Burdens Before Upgrading Standing
1. **Independent External Mathematical Review:** All November 1–2 derivations in §§2–6 remain working research requiring fresh, non-authoring mathematical audit of every constant and quantifier.
2. **Unification with Topological Gluing (`MEN-1` / `MEN-3` / `MEN-6`):** Composing Theorem 2.1 (stopping-safe calibration) and Theorem 4.2 (owner-local reduction) with [n-person-noetic-field-games-and-topology.md](n-person-noetic-field-games-and-topology.md) §4 (information-lawful gluing and lawful refusal) remains an open meniscus-level synthesis problem.
3. **Physical & Empirical Realization:** None of these finite-kernel theorems supplies an empirical sensor, human uptake proof, or physical deployment certification.
