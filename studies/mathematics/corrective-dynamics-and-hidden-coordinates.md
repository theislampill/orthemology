# Corrective Dynamics and Hidden Coordinates

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · ← Previous: [Tensor Moments & Realizability](tensor-moments-and-realizability.md)

*Part 2 of Tensor Moments and Corrective Dynamics: time-dependent damping, cumulative control, sharp failure with hidden coordinates, and effective recovery.*

---

## 7. Time-dependent damping and cumulative control

Instantaneous coercivity is stronger than the dynamics needs. A succession of rank-one dampings may control every direction cumulatively, even though no single instantaneous energy does.

### 7.1 Cumulative SOS coercivity

Let $`h_t`$ be polynomials whose coefficients are continuous in time and whose degrees are bounded on each finite time interval. Assume that on every such interval a continuous scalar $`\beta(t)`$ can be chosen so that
$`g_t=h_t+\beta(t)`$ is SOS. Write
```math
K_{s,t}(x)=\int_s^t g_u(x)\,du,\qquad R(x)=|x|^2.
```
Assume that for each $`t>0`$ there is $`c(t)>0`$ with
```math
K_{0,t}-c(t)R\ \text{SOS}.
\quad\text{(25)}\quad
```
No regularity of the chosen $`c`$, no lower bound proportional to $`t`$, and no coercivity on every subinterval is assumed.

**Theorem 15 (cumulative damping).** Every normalized square-positive coordinatewise $`C^1`$ solution of
```math
L_t'(p)=-L_t(h_tp)+L_t(h_t)L_t(p)
\quad\text{(26)}\quad
```
under these assumptions has the form
```math
L_t(p)=\frac{\int p(x)e^{-H_t(x)}\,d\mu(x)}
             {\int e^{-H_t(x)}\,d\mu(x)},
\qquad H_t=\int_0^t h_u\,du,
\quad\text{(27)}\quad
```
for a unique $`\mu\in\mathcal P_\infty(\mathbb R^d)`$ attached to the complete path. Every positive-time record is determinate. The paths from a fixed valid initial record are in bijection with its representing laws.

**Proof.** Fix a finite horizon and its scalar shift. Put
$`a(t)=\exp(-\int_0^tL_u(g_u)\,du)`$ and $`A_t=a(t)L_t`$.
Then $`A_t'(p)=-A_t(g_tp)`$ and $`0<a(t)\le1`$.

**Finite backward expansion.** Repeatedly integrate
$`A_s(p)=A_t(p)+\int_s^tA_u(pg_u)\,du`$. For every finite $`N`$ this gives
```math
A_s(p)=\sum_{k=0}^{N}\frac{A_t(pK_{s,t}^{\,k})}{k!}+E_{N+1}(s,t;p),
\quad\text{(28)}\quad
```
where
```math
E_m(s,t;p)=
 \int_{s\le u_1\le\cdots\le u_m\le t}
 A_{u_m}\!\left(p\prod_{j=1}^{m}g_{u_j}\right)
 \,du_1\cdots du_m.
```
The remainder functional is evaluated at the **latest** time $`u_m`$. At each finite stage, continuous coefficients and bounded degree justify ordinary finite-dimensional integration. In the terminal terms the polynomial factors commute, so integration over the ordered simplex is $`1/k!`$ times integration over the cube, producing $`K_{s,t}^k`$. No convergent infinite operator expansion has been assumed.

For $`p=q^2`$, the remainder is nonnegative, since products of SOS polynomials are SOS. Let $`c=c(t)`$. Because $`K_{0,t}-cR`$ is SOS,
$`K_{0,t}^n-c^nR^n`$ is SOS by the difference-of-powers factorization. Hence
```math
\sum_{n=0}^{N}\frac{c^n}{n!}A_t(q^2R^n)\le A_0(q^2).
\quad\text{(29)}\quad
```
The coordinate moments obey
$`L_t(x_i^{2n})\le n!/[a(t)c^n]`$.
The multivariate Carleman existence and uniqueness theorem therefore supplies a unique positive-time probability $`\rho_t`$. Let $`\nu_t=a(t)\rho_t`$. Taking the **whole partial sum** in (29) and then using monotone convergence gives the endpoint estimate
```math
\int q^2e^{cR}\,d\nu_t\le A_0(q^2).
\quad\text{(30)}\quad
```
Using only the separate factorial bounds would prove this at smaller rates, not automatically at the endpoint $`c`$.

**From polynomial coordinates to a weak measure equation.** On an interior interval $`[\eta,H]`$, each $`A_t(q^2R^n)`$ is nonincreasing, because its derivative is the negative of an SOS evaluation. Thus the same Gaussian bound with $`c=c(\eta)`$ holds uniformly throughout that interval.

For $`\xi\in\mathbb R^d`$, approximate $`e^{i\xi\cdot x}`$ by its Taylor polynomial of degree $`N`$. With $`k=N+1`$, its integrated remainder is at most
```math
\frac{|\xi|^k\sqrt{k!}}{k!\,c^{k/2}}.
```
If $`|g_t(x)|\le B(1+|x|^D)`$ uniformly on this interval, the derivative remainder is at most
```math
\frac{B|\xi|^k}{k!}
\left(\frac{\sqrt{k!}}{c^{k/2}}
      +\frac{\sqrt{(k+D)!}}{c^{(k+D)/2}}\right).
\quad\text{(31)}\quad
```
Both tend to zero uniformly for $`t`$ and for $`\xi`$ in a compact set. For the last term, the ratio is
$`|\xi|\sqrt{k+D+1}/(\sqrt c\,(k+1))\to0`$.
Taking limits in the differentiated polynomial identities gives
```math
\frac{d}{dt}\int e^{i\xi\cdot x}\,d\nu_t
 =-\int g_t(x)e^{i\xi\cdot x}\,d\nu_t.
```
The Fourier transforms are jointly continuous. Fourier inversion now yields
$`\frac d{dt}\int\phi\,d\nu_t=-\int g_t\phi\,d\nu_t`$ for $`\phi\in C_c^\infty`$. The exchange with the Fourier integral uses the frequency-independent bounds $`\nu_t(1)\le1`$ and $`|\int g_te^{i\xi\cdot x}d\nu_t|\le A_t(g_t)`$, which are locally bounded. It does not integrate the growing estimate (31) over all frequencies.

For a time-varying test $`\psi_t`$ with common compact support, continuous time derivative, and with both $`\psi_t`$ and $`\partial_t\psi_t`$ smooth in space, the difference quotient gives
```math
\frac d{dt}\int\psi_t\,d\nu_t
 =\int(\partial_t\psi_t-g_t\psi_t)\,d\nu_t.
```
Choose $`\psi_u=\phi e^{K_{s,u}}`$. Its derivative cancels the energy term, giving
```math
\nu_s=e^{K_{s,t}}\nu_t,\qquad 0\lt{}s\lt{}t\lt{}T.
\quad\text{(32)}\quad
```
Initially this is equality against compactly supported tests. Both sides are locally finite positive measures, so exhaustion by compact sets makes it a global equality and proves finiteness of the right side.

**Recovery of the boundary law.** Let $`s\downarrow0`$ in (32). Since $`g_u\ge0`$, the weights increase to $`e^{K_{0,t}}`$. Monotone convergence for $`q^2`$ and continuity of $`A_s(q^2)`$ give
$`\mu=e^{K_{0,t}}\nu_t`$ with $`\mu(1)=1`$ and every polynomial square moment. Polarization recovers all coordinates. Undoing the scalar shift gives (27). Positive-time determinacy and inverse weighting make this $`\mu`$ unique for the whole path.

Conversely, $`e^{-H_t}\le\exp(\int_0^t|\beta(u)|du)`$ on each finite horizon. Polynomial domination and the local degree bound justify (26) for every initial law with all moments, including the boundary derivative. This proves the stated bijection. ∎

Only the supplied schedule is classified. A global extension follows when an appropriate schedule is supplied globally; the theorem does not choose future controls.

A related elementary point explains integration of SOS polynomials without selecting time-dependent square factors. In a fixed degree bound, write an SOS polynomial as $`z_m^{\mathsf T}Qz_m`$ with $`Q\ge0`$ and $`z_m`$ the monomials through degree $`m`$. The matrix
$`B=\int_{|x|\le1}z_mz_m^{\mathsf T}\,dx`$ is positive definite. Coefficient convergence bounds $`\mathrm{tr}(QB)`$, hence bounds $`Q`$. A convergent subsequence of these Gram matrices has a positive semidefinite limit. The SOS cone of bounded degree is therefore closed. Riemann sums and closure show that an integral of continuous bounded-degree SOS polynomials is SOS. Neither this fact nor Theorem 15 requires continuous choices of their individual square factors.

A two-atom moving example explains why the autonomous even-derivative argument cannot simply replace the time-ordered proof. On 0≤t≤1/5 set g_t(x)=(x−t)²+1/25 and U_t(x)=tx²−t²x+t³/3+t/25. Then ∂_tU_t=g_t and g_t−x²/2=(x−2t)²/2+1/25−t²≥0. Starting with equal mass at −1 and 0, define Z(t)=[exp(−U_t(−1))+exp(−U_t(0))]/2. This is an actual positive finite-law normalizer, and Z″ is the positive exponential weighted sum of g_t²−∂_tg_t. At t=1/10 those two coefficients are −51/80 and −79/400, so Z″<0 despite the uniform quadratic lower bound on g_t. The normalized atom-weight ratio exp(−t−t²) also genuinely changes. This does not contradict cumulative SOS coercivity: the additional time derivative is precisely what prevents importing the autonomous derivative-sign identity. The source requests these exact checks alongside Volterra and Fourier identities; no execution or new general reconstruction theorem is asserted. [G24–25-136](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/151cbf2ad4426a7688e53a44d3fb6e74273259bd3e388c4276dbad59cdb906b8/check_controls.py#L15-L45)

### 7.2 Rank-one rates with full cumulative control

For $`g_t(x,y)=(x+ty)^2`$,
```math
K_{0,t}=tx^2+t^2xy+\frac{t^3}{3}y^2.
```
Its matrix has determinant $`t^4/12`$ and trace $`t+t^3/3`$, so it is positive definite for every $`t>0`$. A completely explicit SOS certificate is
```math
c(t)=\frac{t^3}{4(t^2+3)},\qquad
a(t)=\frac{3t(t^2+4)}{4(t^2+3)},
```
```math
K_{0,t}-c(t)(x^2+y^2)
 =a(t)\left(x+\frac{2t(t^2+3)}{3(t^2+4)}y\right)^2
  +\frac{t^5}{12(t^2+3)(t^2+4)}y^2.
\quad\text{(33)}\quad
```
At each instant the energy vanishes along $`\lambda(-t,1)`$, so no scalar shift can make it dominate a positive radial quadratic there. Moreover $`c(t)`$ is of order $`t^3`$ at zero, not bounded below by a positive multiple of $`t`$. Thus this example lies genuinely beyond instantaneous radial coercivity.

For rotating rank-one energy $`(x\cos t+y\sin t)^2`$, the cumulative eigenvalues are $`(t\pm|\sin t|)/2`$, both positive for $`t>0`$. Control need not continue rotating. If
$`g_t=(x+\min(t,1)y)^2`$, then after time one every later subinterval has only rank-one cumulative energy, while
```math
K_{0,t}-\frac1{16}(x^2+y^2)
 =\frac{15}{16}\left(x+\frac8{15}y\right)^2
   +\frac{y^2}{240}+(t-1)(x+y)^2,\qquad t\ge1.
```
The earlier accumulated control is enough. Finally, the rank of the cumulative energy matrix is not the covariance rank of the law: an initial point mass remains a point mass with zero covariance.

### 7.3 Polynomial coordinate transport

A genuine drift can be included when it arises from a specified polynomial change of coordinates with polynomial inverse. Let $`\Phi_t`$ and $`\Psi_t`$ be inverse polynomial automorphisms, with $`\Phi_0=\mathrm{id}`$, locally bounded degrees and $`C^1`$ coefficients. Put
$`v_t=(\partial_t\Phi_t)\circ\Psi_t`$.
Suppose the pulled-back energy $`k_t=h_t\circ\Phi_t`$ satisfies Theorem 15. A square-positive functional solving
```math
L_t'(p)=L_t(v_t\cdot\nabla p)-L_t(h_tp)+L_t(h_t)L_t(p)
\quad\text{(34)}\quad
```
then has the law
```math
(\Phi_t)_*\left(
 \frac{e^{-\int_0^t k_s\,ds}\mu}
      {\int e^{-\int_0^t k_s\,ds}\,d\mu}
\right).
\quad\text{(35)}\quad
```

Indeed, set $`M_t(q)=L_t(q\circ\Psi_t)`$. The inverse relation gives
$`\partial_t(q\circ\Psi_t)+v_t\cdot\nabla(q\circ\Psi_t)=0`$.
The two transport terms cancel in (34), leaving exactly the hierarchy for $`k_t`$. Polynomial composition preserves square positivity. Apply Theorem 15, then push the resulting law forward. Any competitor with the same current moments pulls back, through the polynomial inverse, to a competitor for the determinate pulled-back law, proving determinacy. Gaussian control belongs to the pulled-back coordinates and need not be an ordinary Gaussian tail in the current coordinates.

For example,
$`\Phi_t(u,z)=(u,z+tu^m)`$ has inverse $`\Psi_t(x,y)=(x,y-tx^m)`$ and drift $`v_t=(0,x^m)`$. Taking
$`h_t(x,y)=[x+t(y-tx^m)]^2`$ gives
$`k_t(u,z)=(u+tz)^2`$, so (33) supplies the required cumulative control. General polynomial vector fields need not have polynomial global flows or polynomial inverses; no such generalization is asserted.

For an affine flow Φ_t(y)=F_t y+d_t generated by a supplied continuous affine velocity, local radial SOS domination transfers explicitly. On a compact time window choose σ>0 and D with |F_t y|≥σ|y| and |d_t|≤D. If h_t+C−c|x|² is SOS with c>0 uniformly there, then h_t(F_t y+d_t)+C+cD²−(cσ²/2)|y|² equals [h_t(F_t y+d_t)+C−c|F_t y+d_t|²]+(c/2)|F_t y+2d_t|²+(c/2)(|F_t y|²−σ²|y|²)+c(D²−|d_t|²). Every term is SOS, including the positive-semidefinite quadratic form and nonnegative constant. This supplies a sufficient affine instance of the pulled-back domination condition, not its automatic preservation by arbitrary polynomial flows. With locally bounded polynomial degree, continuous coefficients and all initial absolute polynomial moments, the source review also justifies the converse differentiation on compact windows. Its sign check distinguishes the weak generator v·∇−h from the density equation ∂tν=−div(vν)−hν: writing instead ∂tν=−v·∇ν+rν requires h=−r−div v. Constant divergence cancels on normalization; spatially varying divergence cannot generally be discarded. Future velocity and killing schedules remain supplied data, and the review’s controls are not new executions here. [AFTER3384-FOURTH25-094](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/0b047139447eda7f2d427d68490c56c01ad159613db8362cca41b93e94e76125/AFFINE_EXTENSION_REVIEW.md#L9-L40) [AFTER3384-FOURTH25-094](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/0b047139447eda7f2d427d68490c56c01ad159613db8362cca41b93e94e76125/AFFINE_EXTENSION_REVIEW.md#L42-L52)

A polynomial inverse can preserve joint determinacy even when an ordinary coordinate Carleman test fails. For an integer m≥3 take Φ_t(u,z)=(u,z+tu^m), Ψ_t(x,y)=(x,y−tx^m) and h_t(x,y)=x²+(y−tx^m)². The pulled-back energy is u²+z² and the drift is (0,x^m). For fixed t>0, the curve y=tx^m gives h_t+C−c(x²+y²)=(1−c)x²−ct²x^(2m)+C→−∞ for every c>0 and finite C, so original-coordinate quadratic domination fails even though h_t is coercive. Start with density π⁻¹exp(−u²−z²). After weighting, U and Z are independent centered Gaussians with variance σ_t²=1/[2(1+t)], and Y=Z+tU^m. Every nonzero term in the expansion of E[Y^(2n)] is nonnegative, hence E[Y^(2n)]≥t^(2n)σ_t^(2mn)(2mn−1)!!. Since (2mn−1)!!≥(mn)!≥(mn/e)^(mn), the Carleman term is at most t⁻¹σ_t^(−m)(e/(mn))^(m/2), whose series converges. The polynomial inverse nevertheless transfers determinacy of the full joint law. This is failure of a sufficient coordinate test, not proof of marginal indeterminacy; neither the estimate nor its constant is uniform as t↓0. The argument is ordinary analysis, with no fresh execution of the reported finite controls. [S30:L65–106](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/29f870391139cc1aa7a058a60623a40e2f09f2d1111f5c534f4ad282dd2c7dea/REVIEW.md#L65-L106)

The full argument, its examples, and this transport result incorporate [the cumulative damping proof][cumulative-source]. The [independent review][cumulative-review-source] matters particularly for the smooth time-varying test step: spatial smoothness of the time derivative is included explicitly above.



<a id="moving-objective-continuation-and-order"></a>

### 7.4 Frozen coercivity does not bound moving characteristics

The cumulative-damping theorem concerns a specified multiplication hierarchy; the polynomial-transport extension additionally requires a supplied global polynomial change of coordinates. General moving-gradient characteristics have a separate lifetime question. The escape guides report a smoothly changing, predetermined objective schedule whose frozen losses are coercive, yet whose characteristic escapes in finite time while the actual loss decreases. The stronger nonnegative example uses sum-of-squares frozen losses, has loss tending to zero, and retains positive surviving mass. It preserves the older signed example and the accepted common-energy continuation result. [GUIDE105-G001] [GUIDE105-G018]

There is no contradiction between these statements. Coercivity at each fixed time says that the sublevel sets of that time's loss are bounded. It does not give one compact set containing the relevant sublevels at every time approaching the escape horizon. The center or shape of the controlled region can move. Along a moving objective, a decreasing scalar value therefore does not by itself bound the trajectory in the spatial coordinates.

A fixed coercive Gronwall control would provide a different premise. Suppose a nonnegative coercive $C^1$ function $G$ obeyed, along the characteristics on a finite interval,

```math
\frac{d}{dt}G(x(t))\le a(t)G(x(t))+b(t),
```

with integrable $a,b$ and a finite initial value. Multiplying by $e^{-\int_0^t a}$ and integrating bounds $G(x(t))$ up to that horizon. Coercivity then confines the trajectory to a bounded sublevel. Subject to the usual local continuation hypotheses for the vector field, finite-time escape is impossible. Thus an actual escaping example rules out such a fixed coercive control; testing a finite collection of polynomial candidates would not establish that universal exclusion. This is the ordinary Gronwall reasoning identified in both guides, not a claim that a symbolic search exhausted all $C^1$ functions. [GUIDE105-G001] [GUIDE105-G018]

A constant-rate Gronwall comparison must also distinguish its terminal estimate from a uniform bound over the interval. If H(t)≤H₀e^(Ct) for 0≤t≤T, with H₀≥0 and any finite real C, then sup₀≤t≤T H(t)≤H₀e^(max(C,0)T). Replacing the right-hand side by H₀e^(CT) as a uniform bound is generally false when C<0, since the initial value need not lie below that smaller terminal bound. Assuming C≥0 is another valid repair. The received geometry reconciliation reports exactly this sign correction in its identified escape source, replacing exp(CT)H(2) by exp(max(C,0)T)H(2); it says the counterexample and theorem conclusion survive. This preserves the reported error without attributing it to the general integrating-factor argument above. The underlying escape proof was not reopened or executed here. [AFTER3384-FIFTH25-115](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/early_remaining/geometry_review_completion/REPORT.md#L9-L11) [AFTER3384-FIFTH25-115](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/early_remaining/geometry_review_completion/REPORT.md#L17-L21)

The guides do not supply their exact schedules or the full characteristic construction. Those remain unreceived proof dependencies. The reported escape consequently must not be redescribed as a newly proved endpoint moment counterexample or a failure of law representation before escape. It also does not refute the common-energy theorem, whose uniform control is precisely what the counterexample lacks. [GUIDE105-G001]

The separate exact-control body specifies the nonnegative moving fixture. Let f(s)=1−5s^5, a(s)=s−s^6 and V_s(x)=(x^4−a(s)x^5)²/2, with s′=−f(s), s(0)=1/2 and x=1/s while 0<s≤1/2. Its identities give x′=−∂_xV_s(x), V_s(1/s)=s²/2 and 27/32≤f≤1, so the schedule reaches its zero boundary within 16/27 while the candidate trajectory escapes and its moving loss tends to zero. Both x=0 and x=1/a(s) are global zeroes, but the orbit is not itself a zero: its distance from the moving zero is s^4/(1−s^5). The endpoint frozen loss is x^8/2 and diverges on that orbit. The integrated killing is bounded between 1/48 and 2/81, preserving positive unnormalized mass. The source also retains the external-work term in the moving energy chain rule; deleting it gives a false identity. Its exact algebra/sign controls do not replace the separate written inverse-schedule regularity and universal Gronwall arguments. [G23-151](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/178b01a82090cb6e754a4d0b567304d5e80d6bbb9592aee95f9f9b1d2dedbead/check_independent.py#L12-L65)

The full nonnegative-escape report now supplies the ordinary schedule and law argument left unreceived by the guides above. Define t(s)=∫_s^(1/2)(1−5u^5)^(−1)du and T=t(0). The denominator is between 27/32 and 1, so 1/2≤T≤16/27; the nonvanishing derivative and smooth integrand give an inverse s(t) smooth on a neighborhood of the closed interval [0,T]. Thus the predetermined coefficients a=s−s^6 of V_t(x)=(x^4−a(t)x^5)^2/2 remain smooth through T, although the actual solution X=1/s exists only before T. The preceding exact identity gives X′=−∂_xV_t(X) and V_t(X)=s²/2↓0; every frozen potential, including V_T=x^8/2, is coercive. The full functional L_t(p)=p(X(t)) is an actual Dirac probability solution of L′_t(p)=L_t(b_t p′)−L_t(V_t p)+L_t(V_t)L_t(p), since its covariance terms vanish. Its unnormalized weight has a positive finite limit because ∫_0^T V_t(X(t))dt≤T/8. Nevertheless L_t(x)=1/s diverges: there is no coordinatewise continuous full-moment continuation through T and no weak probability limit on the original real line. This is escape of surviving mass, not negative killing, normalization collapse or pre-escape nonrepresentability. A fixed nonnegative coercive C¹ control H with b_tH′≤CH would give H(X(t))≤exp(max(C,0)T)H(2), contradicting coercivity. That excludes the stated uniform certificate, not every possible successful moving flow, and does not make that sufficient certificate necessary for all continuation. The coefficient schedule is smooth, not asserted polynomial in time; the written proof and source-reported algebra controls add no fresh execution or kernel certification. [After4384 source 187, lines 13–60](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5bb21aa5aa388b3dff9a42cb48ad5e62a5b2c4da42971030a197caff583a980d/RESULT.md#L13-L60) [After4384 source 187, lines 62–97](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5bb21aa5aa388b3dff9a42cb48ad5e62a5b2c4da42971030a197caff583a980d/RESULT.md#L62-L97)

The signed moving fixture makes a different boundary explicit with a quartic rather than a nonnegative loss. For s=1−t, 0≤t<1, set V_s(x)=x²/2−(3s+s²)x³/3+s³x⁴/4 and X(t)=s⁻². Direct differentiation gives X′=−∂ₓV_s(X)=2s⁻³ and X(0)=1. Every frozen V_s is coercive, including V₀=x²/2, but V_s(X)=s⁻⁴/6−3s⁻⁵/4 tends to −∞ and has time derivative 2s⁻⁵/3−15s⁻⁶/4<0. The partial time derivative at the orbit is instead 2s⁻⁵/3+s⁻⁶/4>0; subtracting the gradient square 4s⁻⁶ gives the total derivative. Thus decreasing moving energy is compatible with finite-time spatial escape, without deleting the external-work term. Before t=1 the normalized law δ_X has positive-semidefinite rank-one Hankel moment matrix mᵢⱼ=s⁻²⁽ⁱ⁺ʲ⁾ and first moment s⁻²; its endpoint divergence is not a failure of law representation at earlier times. The integrated killing is 19/144+s⁻³/18−3s⁻⁴/16, which tends to −∞, so this signed example must not inherit the preceding nonnegative fixture’s bounded-killing argument. These explicit identities do not constitute a newly executed symbolic check or a universal search excluding every common coercive control. [AFTER1634-N9-207](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5ddfd3e29765a9982388c0333505348f7658d7f132248bc8c86f48c5929acc54/check_exact.py#L14-L60)

Confinement has a separate limit even for a fixed polynomial control. The independent algebra body includes the vector field b(x,y)=(−y,x) with H=1+x²+y². Here b·∇H=0 and H²−(x²+y²)=(x²+y²)²+(x²+y²)+1 is a sum of polynomial squares, so the coercive control bounds every orbit. Its displayed solution is (x cos t−y sin t, x sin t+y cos t); from (1,0) it runs around the unit circle and has no limit. That last conclusion follows directly by comparing times 2πn and (2n+1)π, rather than from a finite symbolic check. Thus this broader polynomial-vector-field example separates a coercive control and nonnegative dissipation from convergence to a stationary point. It is not a counterexample to a theorem requiring the particular negative-gradient field: the rotation is not −∇H. The same source separately checks genuine mobility dissipation for b=−BᵀB∇F as ‖B∇F‖², keeping that stronger structure distinct. Its identities and adversarial controls were not executed here and do not establish a general transport-and-killing existence or convergence theorem. [AFTER1384-S10-184](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3b12d94ac378d2dd7447619e7f4a31342e489bfaa15fe3f65eb39c51ffcfb12c/check_independent.py#L40-L59)

The independent sphere-well control gives a different limitation within genuine negative-gradient dynamics. For F(x)=(|x|²−1)²/4 and R=|x|², the radial equation is R′=2R(1−R), with R(t)=e²ᵗR(0)/[1+(e²ᵗ−1)R(0)]. The origin remains stationary at energy 1/4, although the unit sphere has energy zero. Thus confinement and gradient dissipation do not by themselves imply convergence to a global minimizer. The same control writes the accumulated killing as K(t)=t/4−log H(t)/8−(R(t)−R(0))/8, where H(t)=1+(e²ᵗ−1)R(0); differentiation gives K′=F along the characteristic and K(0)=0. A constant added killing rate multiplies unnormalized mass by its exponential decay factor but cancels from normalized moments. These explicit identities do not establish a general moment-representation, global analytic uniqueness or convergence theorem, and the symbolic requests were not executed.

A finite double-well control shows why endpoint merging must retain exponential accumulated cost. For F(x)=(x²−1)²/4 and x′=x(1−x²), particles at −1 and 1 stay fixed, while the particle starting at 2 follows X(t)=2/√(4−3e^(−2t)) and ends at 1. Its total killing cost is I=(3−log 4)/8>0, obtained by integrating (x²−1)/(4x) from 1 to 2. Starting with equal mass at −1,1,2 and writing a=e^(−I), the final label weights are (1,1,a)/(2+a), so the endpoint mass at 1 is (1+a)/(2+a). Averaging I arithmetically within that endpoint fibre before exponentiation would instead give mass 2√a/(1+2√a). Their positive difference has numerator (1−√a)² over the common positive denominator. The correct fibre factor is (1+a)/2 and its effective cost is −log((1+a)/2), equal to the tilted conditional KL cost plus tilted conditional transient cost. Merging preserves that combined variational quantity, not either term separately. Adding a stationary particle at zero gives a genuinely higher-energy losing basin; the remaining reference masses stay 1/4 rather than being silently renormalized. These are direct consequences of the displayed finite formulas, not a general convergence theorem or a newly executed symbolic check. [AFTER1884-E25-197](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7c5b3c05634f7aaf2fc49ed66544c7d6d26856e489e856a4b4f75629c0d4e712/check_independent.py#L49-L77) [AFTER1884-E25-197](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7c5b3c05634f7aaf2fc49ed66544c7d6d26856e489e856a4b4f75629c0d4e712/check_independent.py#L79-L101)

The separate nonconvex gradient/selection packet reports a broader finite-support endpoint result for positive atomic initial laws and coercive polynomial potentials: convergence to the occupied trajectories' critical endpoints, finite integrated excess energy, surviving label masses, losing exponential prefactors and the merged limiting law. Its winning energy is the least endpoint energy among occupied basins, not a guarantee of finding an unoccupied global minimizer. Its forward extension begins with a supplied Borel law and may retain infinite support; it is not reverse realization of an arbitrary moment hierarchy. Label-weight convergence, convergence of moving physical laws in total variation, and continuity of the limiting selection map remain different questions. The received README does not reproduce the full analytic hypotheses or proof of that extension. Its reported symbolic controls supplement ordinary analysis, including classical Łojasiewicz and related arguments; they establish no basin solver, computable rate, discrete-integrator convergence or kernel theorem here. [AFTER3384-SECOND25-041](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/07418d5bbb5afe7c6dddb25adaea2b323ecda8f67cb40921f72a8800cd79ab51/README.md#L1-L11) [AFTER3384-SECOND25-041](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/07418d5bbb5afe7c6dddb25adaea2b323ecda8f67cb40921f72a8800cd79ab51/README.md#L15-L23)

The same distinction survives an infinite arithmetic conditional cost. In the scalar gradient flow for F(x)=x²/2, start at xₙ=2√(n log 2) with probabilities μₙ=1/[n(n+1)], n≥1. Every particle ends at zero and its accumulated cost is Iₙ=n log 2. Telescoping gives Σμₙ=1, while ΣμₙIₙ diverges. Nevertheless the exponential fibre factor is R=Σμₙ2^(−n)=1−log 2>0, so the effective endpoint cost −log R is finite. Under the tilted probabilities μₙ2^(−n)/R, the mean cost is (log 2)(2 log 2−1)/R, also finite; the log-density identity then gives KL(tilted‖μ)+E_tilted I=−log R. Thus replacing exponential averaging by the arithmetic mean would turn a finite effective cost into infinity even in this explicit quadratic-flow example. The source requests symbolic summation checks of these convergent identities, not a general arbitrary-law limit theorem, and it was not executed. [AFTER1884-E25-197](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7c5b3c05634f7aaf2fc49ed66544c7d6d26856e489e856a4b4f75629c0d4e712/check_independent.py#L103-L121)

The general entropy transport has an exact conditional form once the independently established gradient-limit quantities are supplied: a probability μ, measurable endpoint map q, finite nonnegative transient cost I, selected basin S=q⁻¹(C), and A=∫S e^(−I)dμ>0. Then π*=1S e^(−I)μ/A uniquely minimizes KL(π‖μ)+∫I dπ over π≪μ with π(S)=1. For finite objective, the logarithmic-density identity gives KL(π‖μ)+∫I dπ=KL(π‖π*)−log A; the minimizer is admissible since I e^(−I)≤1/e. With ν=q#μ and r=Eμ[e^(−I)∣q], one has 0<r≤1 ν-almost everywhere and ρ*=q#π*=1C rν/A. Thus the endpoint objective uses J_eff=−log r, has the same unique minimizer ρ* and optimum −log A, and is not obtained by replacing J_eff with Eμ[I∣q]. Conditional Jensen gives J_eff≤Eμ[I∣q], with equality only for conditionally constant I; an infinite conditional arithmetic mean cannot equal the finite effective cost. Conditional expectation is defined almost everywhere, not as an assumed pointwise probability at each null endpoint. This establishes transport of the variational structure; the existence of q and I and the dynamic cumulative-gap identity remain inherited analytic premises, not consequences of entropy algebra or a finite control. [After3634 DISCOVERY 209](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/251d825754c3bcdc7611bf8e133759a87e9b763a1d90d3c3700d64e930b897e5/RESULT.md#L7-L73)

The independent Gibbs review makes the endpoint minimization domain explicit. Assign its objective +∞ whenever ρ is not absolutely continuous with respect to ν=q#μ or fails ρ(C)=1. On the admissible domain use KL(ρ‖ν)+∫J_eff dρ, extending the almost-everywhere cost −log r by any finite nonnegative measurable value on the exceptional ν-null set. Absolute continuity makes that choice immaterial; integrating an unspecified representative against a singular candidate would not. Likewise π(S)=1 and ρ(C)=1 mean full mass on the selected Borel sets, not containment of closed topological supports in those possibly nonclosed sets. The finite-objective density identity involves no infinity-minus-infinity: the negative part of f log f is integrably bounded, and finite KL plus finite transient cost make the logarithmic terms integrable. The initial optimizer has entropy and transient cost finite separately by I e^(−I)≤1/e. For the endpoint optimizer the same argument uses J_eff e^(−J_eff)≤1/e. Both therefore beat every +∞ competitor in their respective domains. These domain checks justify the extended-value optimum even when the original mean cost or initial expected energy is infinite; they do not reprove the inherited dynamic limit or turn the review’s finite symbolic controls into a universal proof. [After4384 source 33, lines 20–38](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/510755fc65d394b83138a12b8149fb22576d811d5fca46eac8a36eef2d113a86/REVIEW.md#L20-L38)

<a id="after3134-tenth25-common-energy-clock"></a>

A common polynomial energy gives a first-order moment estimate even when the transport and killing coefficients are only continuous in time. On a prescribed finite horizon assume common finite polynomial bases, a fixed coercive SOS polynomial H≥1, constants C,D≥0 and κ>0, and SOS certificates CH−b_t·∇H and K_t−κH, where K_t=V_t+D. Let the normalized square-positive full hierarchy satisfy L′_t(p)=L_t(b_t·∇p−V_t p)+L_t(V_t)L_t(p), with every polynomial coordinate C¹ through zero. Set a(t)=exp(−∫₀ᵗL_u(K_u)du), A_t=a(t)L_t and B_n(t)=exp(−Cnt)A_t(H^n). For n≥1 direct differentiation gives B′_n=−n exp(−Cnt)A_t(H^(n−1)(CH−b_t·∇H))−exp(−Cnt)A_t(K_tH^n)≤−κexp(Ct)B_(n+1); the mass equation gives the same inequality for n=0. Every discarded product is SOS, so no evaluation of a merely pointwise nonnegative polynomial is being assumed. In the clock θ(t)=κ∫₀ᵗexp(Cu)du, positivity and repeated integration yield 1≥θ(t)^n B_n(t)/n!, and hence A_t(H^n)≤n!r_C(t)^(−n) for 0<t≤T, with r_C(t)=κ(1−exp(−Ct))/C for C>0 and r_0(t)=κt. No coefficient derivative or smoothly varying SOS decomposition enters. The estimate alone supplies neither a joint representing law nor the compact-test PDE and characteristic identification needed for a reverse lift; those remain separate proof steps in the reviewed successor. Summing this bound justifies subcritical exponential rates, not its endpoint rate by a divergent series. [AFTER3134-TENTH25-242](https://github.com/theislampill/orthemology/blob/345f62310fd4895c26a20acb47ffb6b978667258/research/t20-v6-20261012/sources/04a4223bc4666a986b8c3a3c085913715a4a02ea7adb47b92dfbe5fd764f5930/REVIEW.md?plain=1#L7-L39) [AFTER3134-TENTH25-242](https://github.com/theislampill/orthemology/blob/345f62310fd4895c26a20acb47ffb6b978667258/research/t20-v6-20261012/sources/04a4223bc4666a986b8c3a3c085913715a4a02ea7adb47b92dfbe5fd764f5930/REVIEW.md?plain=1#L57-L65)

The full common-energy result now supplies the reverse-lift steps left separate from that clock estimate. Under exactly its prescribed finite-horizon, common finite-basis, continuous-coefficient, fixed coercive SOS H≥1 and uniform SOS-certificate assumptions, apply the inherited compact-fibre representation and compact-sublevel determinacy lemmas to A_t(Hⁿ)≤n!r_C(t)⁻ⁿ. At every positive time this gives a unique finite positive representative ν_t of A_t, with mass a(t), and ∫exp(σH)dν_t≤1/(1−σ/r_C(t)) for 0≤σ<r_C(t). On J=[η,B], ε=r_C(η)/4 gives uniformly bounded ∫|p|exp(εH)dν_t for each polynomial p; the same holds for bounded coefficient families in the common finite bases. To pass from polynomial equations to the measure PDE, define D_(u,v)(φ)=ν_v(φ)−ν_u(φ)−∫ᵤᵛν_r(b_r·∇φ−K_rφ)dr. Taylor approximation and analytic continuation in the scalar energy frequency give D_(u,v)(pχ(H))=0 for every polynomial p and χ∈C_c∞. The product rule retains p(b_r·∇H)χ′(H): its scalar signed-measure coefficients cancel together, not separately. Coercivity makes χ(H)D a compactly supported order-one distribution; polynomial annihilation and convergence of coordinate exponential Taylor series with their first derivatives make it vanish on compact smooth tests. Choosing χ equal to one around H(supp φ) yields the genuine weak transport-and-killing equation. Uniform finite-basis bounds justify the time integrals without differentiating coefficients or choosing continuous SOS factors. This is an ordinary proof using the explicitly inherited static lemmas, not a consequence of square positivity alone or a newly checked kernel theorem. [After4384 ninth25 source 203, lines 5–37](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5ccaf69ac4c3b5b74471bdea10be494482bfd121c05233a8bc67810bdf0bbf56/RESULT.md#L5-L37) [After4384 ninth25 source 203, lines 89–137](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5ccaf69ac4c3b5b74471bdea10be494482bfd121c05233a8bc67810bdf0bbf56/RESULT.md#L89-L137)

The same hypotheses identify one initial law and its complete continuation, not just separate positive-time representatives. Along the nonautonomous characteristic Φ_(t,s), dH/dr≤CH confines each trajectory to a compact H-sublevel and gives a unique forward flow through the prescribed horizon. Its spatial maps are injective diffeomorphisms onto their open images; global backward existence is unnecessary. Put E_(t,s)(x)=exp(−∫ₛᵗK_r(Φ_(r,s)(x))dr). The two-time cocycles give the backward equation for U(r,x)=E_(t,r)(x)f(Φ_(t,r)(x)), with |U|≤‖f‖∞ for compact smooth f. Spatial cutoffs, polynomial drift bounds and uniform higher moments remove the boundary term in the weak equation, giving ν_t=(Φ_(t,s))_*(E_(t,s)ν_s). Tightness and uniform polynomial integrability as s↓0 then give an all-moment probability μ representing L₀ and ν_t=(Φ_(t,0))_*(E_(t,0)μ). Positive-time determinacy, inverse pushforward on the image and division by the strictly positive weight recover μ uniquely from the whole normalized path. Along each trajectory, ∫₀ᵗK_rdr≥r_C(t)H(Φ_(t,0)(x)), so ∫exp(r_C(t)H)dν_t≤1 at the endpoint rate; this stronger bound is proved after characteristic identification, not by summing the earlier factorial series at its radius. Conversely the coercive-polynomial sublevel envelope and Gronwall bound give polynomial domination in the initial position, permitting continuous differentiation for every all-moment μ. Thus paths with a fixed initial full moment functional correspond to its complete representing-law fibre, distinct initial laws separate at every positive time, and finite initial rank r gives r distinct positive-weight atoms with constant full rank. The future schedule remains supplied data; no arbitrary adaptive policy, convergence, diffusion or finite-square-test theorem follows. [After4384 ninth25 source 203, lines 139–186](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5ccaf69ac4c3b5b74471bdea10be494482bfd121c05233a8bc67810bdf0bbf56/RESULT.md#L139-L186) [After4384 ninth25 source 203, lines 229–235](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5ccaf69ac4c3b5b74471bdea10be494482bfd121c05233a8bc67810bdf0bbf56/RESULT.md#L229-L235)

The moving quadratic gives a concrete transport discriminator for that theorem. On [0,T], take V_t=(x−t)², b_t=−2(x−t), H=1+x², C=T², κ=1/2 and D=T²+1/2. The exact SOS remainders are CH−b_tH′=4(x−t/2)²+T²x²+(T²−t²) and V_t+D−κH=(x−2t)²/2+(T²−t²). With τ=t−s and A=z−s+1/2, the forward map is Φ_(t,s)(z)=t−1/2+Aexp(−2τ), and the integrated unshifted loss is τ/4+A²(1−exp(−4τ))/4−A(1−exp(−2τ))/2. For equal initial atoms at −1 and 0, their surviving weight ratio is exp(−(1−exp(−2t))/2), while both positions move. This differs from the fixed-position pure-killing example. For differentiable coefficients only, the unshifted mass has second derivative ν_t^V(V_t²−b_t∂ₓV_t−∂_tV_t). Starting from δ_(−1/4), at t=(log2)/2 on horizon 1 its integrand is −687/4096. Thus a real transported positive-law path defeats the unshifted even-derivative route; the chosen shift D changes that derivative and is not claimed to share the negative sign. The theorem itself needs only continuous coefficients and first-derivative estimates. These displayed formulas are ordinary algebraic controls, not newly executed symbolic tests. [After4384 ninth25 source 203, lines 188–227](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/5ccaf69ac4c3b5b74471bdea10be494482bfd121c05233a8bc67810bdf0bbf56/RESULT.md#L188-L227)

<a id="after3134-tenth25-c1-not-c2"></a>

Continuous coefficients genuinely permit less than twice differentiable moment paths. On [0,1] take H=K=1+x², V=K, b_t(x)=|t−1/2|x, C=κ=1 and D=0. The required remainders are K−κH=0 and CH−b_tH′=1+(1−2|t−1/2|)x², both SOS on this horizon. Starting from a nonzero point z, the normalized Dirac path has position x(t)=z exp(g(t)), where g(t)=t/2−t²/2 up to 1/2 and g(t)=t²/2−t/2+1/4 thereafter. The values and first derivatives agree at the join, but x″ jumps by 2z exp(1/8). Every polynomial moment is C¹ and the first moment is not C². This direct calculation prevents a proof from silently differentiating the time coefficients or moment coordinates twice under the preceding contract. It is a finite-horizon regularity discriminator reported in the independent review, not a new symbolic replay or an assertion about arbitrary schedules. [AFTER3134-TENTH25-242](https://github.com/theislampill/orthemology/blob/345f62310fd4895c26a20acb47ffb6b978667258/research/t20-v6-20261012/sources/04a4223bc4666a986b8c3a3c085913715a4a02ea7adb47b92dfbe5fd764f5930/REVIEW.md?plain=1#L79-L88)

### 7.5 Ordered transport differs from pure reweighting

The order neutrality in (5) and (27) comes from multiplication of scalar weights. A moving transport operator changes where those weights act. The moving-objective guide reports, for its specified transport-and-selection operators, compact initial support and sufficiently short common times, that the first order-sensitive term is a transport commutator. The direct killing contribution cancels at that order. This does not make all reaction effects vanish at higher orders. [GUIDE105-G057]

The ordered-control continuation makes the distinction between formal and actual expansions explicit. Formal finite operator jets have identity constant term; its projective separation ranges over all finitely supported laws and polynomial outputs. Actual finite-order asymptotics require a fixed finite control, compact initial support and a common compact set containing the relevant characteristics. The reported quadratic protocols have positive durations and are forward complete, but this does not establish convergence of an unrestricted infinite operator series. Nor does projective separation mean that every different raw control word has a different action. [GUIDE105-G059]

The exact operators and universal separation proof are not contained in these guides. Their scoped claims refine the operation contract without supplying empirical meanings for the objectives or a global classification of all schedules. Their classical operator-series ancestry remains source-owned. The preservation record distinguishes mathematical controls from hash and count checks, and distinguishes excluded full-paper byte checks from unchanged mathematical identities. None of those accounting facts supplies renewed paper reading or an additional independent proof. [GUIDE105-G057] [GUIDE105-G059]

The independent moving-order controls supply the explicit operator B_Fp=−∇F·∇p−Fp. Their three-coordinate expansion gives [B_F,B_G]p=(Hess(G)∇F−Hess(F)∇G)·∇p, so this commutator annihilates 1; independent drift and killing fields do not in general share that scalar cancellation. In the shifted-quadratic fixture F(x)=x²/2 and G(x)=(x−a)²/2, write q=e^(−t). The physical F-then-G endpoint minus G-then-F endpoint is a(1−q)². With a=1 and initial law (δ_0+2δ_2)/3, the exact control expressions put the normalized x²-observable difference at (8/3)t²+O(t³), while the difference of the second label's weights first returns as −(4/9)t³+O(t⁴). Thus second-order cancellation of direct killing is not all-order reaction neutrality. These are specified exact algebraic controls alongside a separate author replay, hash and seven-control count audit; reading them supplies no replay result or proof for unrestricted schedules. [G23-126](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/13d29866361ee843a7b161accdc7b3de42bd4e315a708e30c91e9efea05aced1/check_independent.py#L29-L101)

The independent moving-order review also supplies the analytic bridge behind that second-order comparison. For physical F followed by G, L_G(t)L_F(t) on measures is dual to T_F(t)T_G(t) on observables, fixing the sign. The product rule in every finite dimension cancels the second-derivative and scalar terms and gives [B_F,B_G]p=(Hess(G)∇F−Hess(F)∇G)·∇p. With polynomial objectives and observable and compact initial support, a sufficiently small common time keeps both-stage characteristics in one compact neighborhood; smooth ODE dependence bounds third derivatives there and yields a uniform O(t³) remainder, which may be integrated. Linearity and homogeneity make intermediate normalization cancel exactly. Since the commutator annihilates 1, the two unnormalized masses first differ only at O(t³), so division preserves the displayed t² coefficient without a missing mean-subtraction term. This is a local observable expansion for supplied compactly supported laws, not a total-variation derivative of moving Dirac laws, arbitrary-law estimate, all-order reaction cancellation or global commutation theorem. The review's reported controls were not rerun. [AFTER3384-SECOND25-049](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/07dedeae7b12f2e9e9012fabed9acb0ba1ceb8df6c900da163255c93ea94631c/REVIEW.md#L17-L63)

The ordered-control body supplies a distinct cubic comparison for symmetric protocols. For the free-word jets P=e^(tA/2)e^(tB)e^(tA/2) and Q=e^(tB/2)e^(tA)e^(tB/2), all terms through degree two agree and the cubic difference is −[A+B,[A,B]]/8. Substituting B_Fp=−xp′−x²p/2 and B_Gp=−(x−a)p′−(x−a)²p/2 gives the cubic operator Dp=−ap′/4+(a²/8−ax/4)p. Normalization therefore retains μ(Dp)−μ(p)μ(D1), not μ(Dp) alone. For the mean observable of a finitely supported probability law the cubic difference is −a(1+Var_μ X)/4: it is −a/4 on a Dirac law and −a/2 on the equal mixture at −1 and 1. The exact stage formulas separately give endpoint difference a(q−1)³(q+1) and logweight difference a(2x−a)(q−1)³(q+1)(q⁴+1)/4, with q=e^(−t/2). Thus direct killing cancellation at the first commutator does not remove the nonconstant mass term at this nested order. These are the displayed finite algebra and quadratic-flow expressions, not a newly executed symbolic result or a convergence theorem for an unrestricted operator series. [AFTER1634-S6-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/56bf57b8f5b79915b10840a0dc41f30a231d1a08a994c60891e983521050e294/check.py#L13-L38) [AFTER1634-S6-144](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/56bf57b8f5b79915b10840a0dc41f30a231d1a08a994c60891e983521050e294/check.py#L45-L102)

A separate three-coordinate control makes the normalized Lie convention explicit. With L=(u,v,1−u−v) and arbitrary real 3×3 operators B,C, let V_A be the first two coordinates of LA−(LA1)L. The requested symbolic identity is DV_C·V_B−DV_B·V_C=V_(BC−CB). The identity matrix gives the zero field, whereas diag(1,2,3) gives a nonzero field, so coordinate-dependent diagonal multiplication is not automatically a common normalization gauge. Nor can the scalar identity be killed by a nontrivial unital associative quotient: an ideal containing I contains B=IB for every B. These finite-dimensional algebraic controls support the distinction between normalized Lie behavior and associative multiplication; they do not prove an all-dimensional projective-separation classification, positivity preservation, realizability or global flow existence, and no execution is claimed. [AFTER1634-S6-148](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/572d85442af4e6c42a718aaf0feb565a3340dc61c7aff72d6648eebecfbdd8b6/check.py#L1-L16)

The independent ordered-control source distinguishes a linear lift from an algebra embedding. For B_Hp=−H′p′−Hp, the vector field −H′∂x−Hz∂z applied to z p gives z B_Hp, but p↦z p is not multiplicative: (z p)(z q)=z²pq rather than z pq. Likewise, testing normalized invisibility only on Dirac laws is insufficient. Multiplication D=M_x has μ(Dp)−μ(p)μ(D1)=0 on every Dirac law, yet on μ=(δ_−1+δ_1)/2 and p=x this quantity is 1. Thus the all-finitely-supported-law qualification in the separation claim cannot be replaced by testing points alone. The same body specifies an order-four noncommuting formal-jet control in which a common scalar factor changes unnormalized mass and cancels from normalized cross-products. These finite identities supplement the already displayed cubic protocol calculation; they supply neither an executed symbolic verification nor an unrestricted infinite-series or global-flow result. [AFTER1884-Q25-092](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7081c6125c2774b9b62ff0ade370e0387efc63f23669ea661ce0f5425c64c5dd/independent_checks.py#L68-L186)


## 8. A fixed controlled subspace and hidden coordinates

Write the state as $`(z,y)\in\mathbb R^r\times\mathbb R^k`$, with $`r\ge1`$. Suppose the SOS energies $`g_t(z)`$ depend only on the controlled coordinates, and
```math
K_t(z)=\int_0^t g_u(z)\,du,\qquad
K_t-c(t)|z|^2\ \text{SOS},\quad c(t)>0\ (t>0).
\quad\text{(36)}\quad
```
The full functional still acts on **all** polynomials in $`z`$ and $`y`$, and is assumed square-positive on that entire algebra. The schedule has the same coefficient continuity and local degree bounds as in §7. An admissible scalar shift may be made as before.

Partial control does not justify asserting joint existence first and disintegrating afterward. The following construction instead extracts the parts that can be represented without that assertion.

### 8.1 Canonical signed measures on the controlled space

**Lemma 16 (controlled projections).** For every such square-positive hierarchy and every hidden polynomial $`b(y)`$, there is a canonical finite signed measure $`\sigma_{t,b}`$ on $`\mathbb R^r`$ at each positive time, with
```math
\int f(z)\,d\sigma_{t,b}(z)=A_t(f(z)b(y))
\quad\text{for every polynomial }f.
\quad\text{(37)}\quad
```
For hidden squares these measures are positive. On every compact interior interval they have uniform Gaussian absolute-moment bounds and satisfy
```math
\sigma_{u,b}=e^{K_s-K_u}\sigma_{s,b}
\quad(s,u>0).
\quad\text{(38)}\quad
```

**Proof.** The same finite Volterra expansion as (28) gives
$`\sum_{n=0}^N c(t)^n A_t(b(y)^2|z|^{2n})/n!\le A_0(b^2)`$.
The controlled functional $`f\mapsto A_t(f(z)b(y)^2)`$ is square-positive. If its mass is zero it is identically zero by Cauchy–Schwarz. Otherwise normalization and the factorial bounds give Carleman in all $`r`$ controlled coordinates, so there is a unique positive representative $`\tau_t^b`$, with
$`\int e^{c(t)|z|^2}\,d\tau_t^b\le A_0(b^2)`$.

For an arbitrary hidden polynomial $`b`$, define
```math
\sigma_{t,b}=\frac{\tau_t^{\,b+1}-\tau_t^{\,b-1}}4.
```
It has the moments (37), and
```math
\int e^{c(t)|z|^2}\,d|\sigma_{t,b}|
 \le M_b,\qquad M_b=\frac{A_0(b^2)+1}{2}.
\quad\text{(39)}\quad
```
A finite signed measure with a Gaussian absolute moment is determined by its polynomial moments. Indeed, its Fourier transform has an everywhere convergent Taylor expansion, using the same factorial estimates as in (31). Thus polarization gives a unique signed measure, is linear in $`b`$, and agrees with the positive representative when $`b`$ is a square.

For $`t\ge\eta>0`$, the mixed square bounds at $`\eta`$ propagate because $`A_t(b^2|z|^{2n})`$ is nonincreasing. Hence (39) holds uniformly with $`c=c(\eta)`$. Apply the Fourier argument of Theorem 15 in the $`z`$ variables alone to $`A_t(f(z)b(y))`$. With $`|g_t(z)|\le B(1+|z|^D)`$, the integrated derivative remainders are bounded by $`M_b`$ times the expression in (31), and the Fourier derivative itself has the frequency-independent bound
$`BM_b(1+\sqrt{D!}\,c^{-D/2})`$.
Consequently
$`\partial_t\sigma_{t,b}=-g_t\sigma_{t,b}`$ against compact smooth tests. Compactly supported integrating factors give (38) locally as signed measures. Equality on a compact exhaustion identifies the full signed measures; their finite total variations, rather than an unproved exchange of an unbounded weight with an integral, supply the global conclusion. ∎

This proof does not choose any family of joint measures. The scalar projections are canonically fixed by the mixed moment record.

### 8.2 One positive-time law is enough, and when it is automatic

**Theorem 17 (persistence and the one-hidden-coordinate threshold).** Under (36), if the full joint record has a representative at one positive time, then the entire path is the record of
```math
\rho_t=\frac{e^{-K_t(z)}\mu(dz,dy)}
                 {\int e^{-K_t(z)}\,d\mu}
\quad\text{(40)}\quad
```
for some $`\mu\in\mathcal P_\infty(\mathbb R^{r+k})`$. Every representative at that time gives exactly one such lift. Positive-time joint representability is therefore an all-or-none property along the path.

For $`k=0`$, representation is automatic and unique at every positive time. For $`k=1`$, representation is automatic, but it may not be unique. For $`k\ge2`$, the one-positive-time representation hypothesis cannot be dropped.

**Proof.** Suppose $`\rho_s`$ represents $`L_s`$ and put $`\nu_s=a(s)\rho_s`$. Its controlled projection weighted by any hidden polynomial is the canonical $`\sigma_{s,b}`$: the Gaussian bounds follow from the full partial-sum estimate, and signed uniqueness identifies it. Define the positive measure
$`\nu_u=e^{K_s-K_u}\nu_s`$ for any $`u>0`$.

Its mass is finite and equals $`A_u(1)`$ by (38) with $`b=1`$. For each hidden even monomial $`y^{2\alpha}`$, positivity and (38) identify its controlled projection with $`\sigma_{u,y^{2\alpha}}`$. Monotone integration of $`|z|^{2m}`$ against this positive measure gives finite mixed even moments. Cauchy–Schwarz therefore gives every absolute mixed polynomial moment. Only after that integrability is established may signed mixed moments be transported; (38) then gives all coordinates $`A_u`$.

As $`u\downarrow0`$, the positive weights increase to $`e^{K_s}`$. Monotone convergence for polynomial squares and continuity of the corresponding coordinates give
$`\mu=e^{K_s}\nu_s`$, with mass one and all moments. This proves (40) and its inverse correspondence.

For $`k=0`$, Theorem 15 applies. For $`k=1`$, the full positive functional has Carleman bounds in $`r=d-1`$ coordinates. The multivariate Carleman existence theorem therefore supplies a joint measure; it does not promise determinacy in the remaining coordinate. This proves automatic existence in that case. The counterexamples in §9 prove the final assertion for $`k\ge2`$. ∎

With no controlled coordinates and exactly one hidden coordinate, a purely scalar-time energy gives a stationary Hamburger moment problem: existence follows from positivity, while uniqueness can still fail. This degenerate case is not a radial-control theorem.

The partial-quadratic review transports this threshold to every lower-bounded affine quadratic on a finite-dimensional real space. Write h(x)=xᵀQx+bᵀx+c with Q symmetric positive semidefinite. Lower boundedness holds exactly when b belongs to Ran Q: a nonzero component along ker Q gives an unbounded linear restriction, while otherwise completing the square removes the linear term. Orthogonal diagonalization and invertible rescaling of the positive eigenvalue coordinates then give h=Σᵢ₌₁ʳzᵢ²+c′, with r=rank Q; the constant cancels in the normalized hierarchy. The invertible affine pullback preserves the full polynomial algebra, square positivity, all absolute moments, representability, determinacy and lift multiplicity. Thus nullity at most one ensures an entire-path law lift and unique admissible coordinate continuation; universal law uniqueness holds only at nullity zero, and nullity at least two admits strictly square-positive nonrepresentable paths. The zero-damping case is stationary, and particular lower-rank paths may still have unique laws. This is a coordinate-transport application of the established rank results, not a classification of arbitrary noncoercive energies, a finite-degree criterion, or a fresh kernel or execution result. In particular, a linear term in a null direction is outside this lower-bounded contract. [After4134 seventh25 source 152, lines 5–16](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/470b3b58e4f4b2afcc7d3b7a31701fd44d5e674c5f66df86f34b2c527810eac8/REVIEW.md#L5-L16) [After4134 seventh25 source 152, lines 62–66](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/470b3b58e4f4b2afcc7d3b7a31701fd44d5e674c5f66df86f34b2c527810eac8/REVIEW.md#L62-L66) [After4134 seventh25 source 152, lines 28–36](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/470b3b58e4f4b2afcc7d3b7a31701fd44d5e674c5f66df86f34b2c527810eac8/REVIEW.md#L28-L36)

There is a distinct direct proof for quadratic controlled energies that is useful to retain. Suppose $`g_t(z)=z^{\mathsf T}Q_tz`$ with $`Q_t\ge0`$ and continuous. On an interior compact interval choose $`C`$ with $`g_t\le C|z|^2`$ in the SOS order and write $`B=C|z|^2`$. The identity
```math
B^m-\prod_{j=1}^{m}g_{u_j}
 =\sum_{i=1}^{m}B^{m-i}(B-g_{u_i})
        \prod_{j\lt i}g_{u_j}
```
is SOS. Uniform Gaussian factorial bounds therefore imply
```math
A_v\!\left(q^2\prod_{j=1}^{m}g_{u_j}\right)
 \le m!(C/c)^m A_0(q^2).
```
The backward Volterra remainder has functional time $`u_m`$, as in (28). The analogous forward, alternating expansion has functional time $`u_1`$, the **earliest** time. The simplex volume makes both remainders at most
$`A_0(q^2)(C|t-s|/c)^m`$.
For $`C|t-s|<c`$, they tend to zero. Monotone convergence in the backward expansion and domination by $`q^2e^{K_{s,t}}`$ in the forward expansion give both exponential transport identities for any endpoint representative. Patching finitely many such intervals and then taking the boundary limit proves the lift without assuming joint determinacy.

This argument explains why both time directions are needed when representatives are nonunique. It is also specifically quadratic: an energy such as $`g_t(z)=z^4+t^2z^2`$ has cumulative energy $`tz^4+t^3z^2/3`$, but cannot be bounded by $`Cz^2`$. Lemmas 16–17 cover it through the Fourier projection argument, without importing that false quadratic bound. They reconcile [the original partial-control theorem][partial-control-source], [the general SOS extension][partial-sos-source], and [the arbitrary-hidden persistence theorem][hidden-persistence-source].

### 8.3 Exact information retained by fixed-subspace operations

For an actual initial law define the finite signed measures
```math
m_{\mu,\alpha}
  =(\pi_z)_*(y^\alpha\mu),
\qquad \alpha\in\mathbb N^k.
\quad\text{(41)}\quad
```
They record the controlled distribution and all hidden polynomial averages conditional on the controlled variable, in an integrated form.

**Proposition 18 (fixed-subspace continuation equivalence).** Two initial laws with all moments have the same full positive-time moment record under one schedule satisfying (36) if and only if
$`m_{\mu,\alpha}=m_{\nu,\alpha}`$ for every $`\alpha`$. This condition is also equivalent to equality of their full paths under every such schedule acting on the same controlled subspace. It identifies their moment continuation, not necessarily their joint laws.

**Proof.** At positive time the signed controlled measures weighted by $`y^\alpha`$ have a Gaussian absolute moment. Equality of all mixed moments identifies these signed measures by Fourier uniqueness. For normalized laws this says
$`Z_\mu^{-1}e^{-K_t}m_{\mu,\alpha}=Z_\nu^{-1}e^{-K_t}m_{\nu,\alpha}`$.
Invert the positive weight on these already known finite measures. For $`\alpha=0`$, integration over the controlled space gives $`1/Z_\mu=1/Z_\nu`$, since both initial laws are probabilities. This removes the scalar factor for every $`\alpha`$ and proves (41). Conversely, (41) gives every damped mixed moment and normalizer directly for any allowed controlled schedule. ∎

Thus a complete path has a unique joint lift exactly when its record is determinate at one positive time. An extension along the same supplied controlled space is unique as a **moment path**: every such extension contains the old positive-time representative and must obey the same canonical signed-projection transport. It need not identify the original joint law.

A useful sufficient condition for joint identification is determinacy of the hidden conditional law for almost every controlled value. Equality of (41) gives equal controlled marginals and, outside one common null set for the countable hidden monomials, equal conditional hidden moments. Conditional determinacy then identifies the conditional laws. No necessity statement is inferred from this argument.

An indeterminate hidden marginal does not prevent conditional identification. Let $`Z`$ be Gaussian and let $`Y=e^Z`$. Its lognormal marginal is indeterminate, but the conditional law of $`Y`$ given $`Z=z`$ is the point mass at $`e^z`$. The measures $`m_0=\gamma`$, $`m_1=e^z\gamma`$, and $`m_2=e^{2z}\gamma`$ already force the relation: any compatible joint law satisfies
$`\int(y-e^z)^2=0`$.
The nonpolynomial cross integral is legitimate because the specified conditional signed measure gives $`\int ye^z=\int e^{2z}d\gamma`$, with finiteness supplied by Cauchy–Schwarz. Under $`g_t=(1+t)z^2`$, the conditional graph persists while the hidden marginal remains a nondegenerate lognormal.

Conversely, full-support ambiguity is possible. Let $`\eta_\pm=(\mu_\pm+\gamma_1)/2`$, where (8) is embedded on the real line and $`\gamma_1`$ is a standard Gaussian. Then $`\gamma_r\otimes\eta_\pm`$ are distinct full-support joint laws with all the same mixed moments, and every fixed-subspace controlled schedule leaves their hidden factors untouched. Rank-one controlled matrices at different times may fail to commute as matrices; the scalar polynomials in the weighting factors still commute. These are different algebraic questions.

### 8.4 Enlarging the allowed operations can reveal hidden distinctions

The preceding equivalence depends on the declared controlled subspace. At a positive time $`s`$, the last example has the form
$`\zeta_s\otimes\eta_\pm`$, with a Gaussian exponential moment in the controlled variables. Activate the previously hidden coordinate by applying $`e^{-\varepsilon y^2}`$, $`\varepsilon>0`$. The resulting laws remain distinct: equal normalized hidden factors would, after inverse multiplication by $`e^{\varepsilon y^2}`$ and normalization, identify $`\eta_+`$ and $`\eta_-`$.

The new joint laws have a Gaussian exponential moment in every coordinate. They are therefore moment-determinate, so distinctness now implies a difference in at least one finite polynomial moment. This proves existence of a finite distinguishing record, not a uniform degree or a practical discovery algorithm. It does not contradict Proposition 18, because activating $`y`$ changes the admitted operation family. The complete activation argument is incorporated from [the public activation proof][activation-source].



## 9. Sharp failure with two hidden coordinates

The distinction between squares and all nonnegative polynomials is essential, not an artifact of a truncated matrix calculation. We first construct a functional on the **whole** polynomial algebra, then place it inside the dynamics.

A separate degree-scoped certificate isolates a finite version of the positivity distinction in three variables. Parameterizing every polynomial of degree at most two as a quadratic, the written moment-form argument gives Lambda(p²)>0 for each nonzero such p. Its Choi-Lam witness has degree at most four, is nonnegative at every real point, and has Lambda value −2. Consequently no functional positive on all nonnegative quartics can agree with these data through degree four. This is a truncated-degree obstruction and does not establish strict square positivity on the whole algebra or construct an extension of the finite data. The coefficient, parameterization and scalar-nonnegativity interfaces remain imported, and the requested axiom prints are not received verification. [AFTER750-F50-238](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/dbbcd76b73bc428023b113e8a047359576c5abd822f9219ab179d1275476645a/Certificate.lean#L8-L100)

The supplementary heat control evolves that same finite-degree obstruction without constructing an all-degree functional. Define Tₜp=Σₖ tᵏΔᵏp/k! on polynomials and f=1−4xyz+x²y²+x²z²+y²z². Its finite sum gives Tₜf=f+4t(x²+y²+z²)+12t², and at t=1/9 the displayed decomposition is 31/27+(xy−2z/3)²+(xz−2y/3)²+(yz−2x/3)². Adding 4(t−1/9)(x²+y²+z²)+12(t²−1/81) gives an SOS for t≥1/9. Under fₐ(x,y,z)=f(ax,ay,az), a≠0, the scaling relation Tₜfₐ=(T_{a²t}f)(ax,ay,az) provides the corresponding displayed SOS at 1/(9a²). This is a sufficient entry time; the body supplies no lower-bound proof making it minimal, so its divergence as a→0 alone proves no absence of an earlier uniform entry time. For the already specified degree-four L, the same formula gives L(Tₜf)=−2+48t+12t², hence −3797/2500 at t=1/100. The strictly negative value still precludes a positive representing measure for that heat-transformed finite record. The program’s sample square-heat identities, matrix checks and inverse-heat tests were not executed and do not establish infinite-dimensional positivity, functional existence or an all-degree extension. [AFTER1634-F5-113](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/52e487b8946ece4e8d08bb9882ab978e33498a796c73a56ac55f300f9624a45e/check_controls.py#L28-L93) [AFTER1634-F5-113](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/52e487b8946ece4e8d08bb9882ab978e33498a796c73a56ac55f300f9624a45e/check_controls.py#L126-L168)

The separate truncated review supplies the missing uniform-window counterexample by scaling the functional and the witness together, not merely by observing a sufficient SOS entry time. On polynomials of degree at most four in three variables, set Λ(1)=1, Λ(x_i²)=4, Λ(x_i⁴)=50, Λ(x_i²x_j²)=1 for i≠j, Λ(xyz)=3/2, and every other nonconstant monomial value to zero. Its quadratic moment matrix splits into a block whose Schur complement has eigenvalues 4,49,49 and three blocks ((4,3/2),(3/2,1)); hence it is strictly positive definite. For f=1−4xyz+x²y²+x²z²+y²z²≥0, Λ(H_t f)=−2+48t+12t². Fix any finite T≥0, let S_a p(x)=p(ax), Λ_a=Λ∘S_a and f_a=S_(1/a)f, and choose a>0 with a²≥100T. Heat scaling gives Λ_a(H_T f_a)=−2+48T/a²+12T²/a⁴<0. Yet L=Λ_a∘H_T satisfies L∘H_(−T)=Λ_a, strictly positive on every nonzero square of degree at most four, because dilation preserves the quadratic-polynomial domain and the finite heat exponentials are inverse. Thus every fixed backward-heat window admits a nonmoment truncated L passing that strict-square test. This does not refute a pointwise theorem with polynomial-dependent time, construct an all-degree extension, or evolve an assumed measure backward. The ordinary finite-dimensional argument is distinct from the review's reported symbolic executions, which were not repeated here. [AFTER3384-EIGHTH25-193, lines 5–34](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/122a055dd09e341625a7d65d2ffaacad373f68e28178cddc08f05b8fcb67baee/TRUNCATED_DIAGNOSTIC_REVIEW.md#L5-L34) [AFTER3384-EIGHTH25-193, lines 36–57](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/122a055dd09e341625a7d65d2ffaacad373f68e28178cddc08f05b8fcb67baee/TRUNCATED_DIAGNOSTIC_REVIEW.md#L36-L57) [AFTER3384-EIGHTH25-193, lines 59–63](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/122a055dd09e341625a7d65d2ffaacad373f68e28178cddc08f05b8fcb67baee/TRUNCATED_DIAGNOSTIC_REVIEW.md#L59-L63)

The independent heat review supplies the necessity argument missing from the earlier sufficient-time control. For Hₜ=e^(tΔ) and f=1−4xyz+x²y²+x²z²+y²z², any SOS representation of Hₜf uses quadratics whose x²,y²,z² coefficients vanish, because the corresponding fourth-power coefficients are zero. Writing their remaining coefficient vectors as c,u,v,w,A,B,C gives ∥u∥²=∥v∥²=∥w∥²=4t, ∥A∥²=∥B∥²=∥C∥²=1 and ⟨u,C⟩+⟨v,B⟩+⟨w,A⟩=−2. Cauchy–Schwarz forces 2≤6√t, hence t≥1/9. Combined with the displayed endpoint decomposition, this proves exact entry time 1/9. For fₐ(x)=f(ax), a>0, HₜSₐ=SₐH₍ₐ²ₜ₎ and invertible dilation preserves SOS, so the exact time is 1/(9a²). The review therefore contradicts only the uniform-time quantifiers it reports in Corollary 3.22 of the pinned arXiv:2211.04416v3 witness, not the polynomial-dependent finite-time assertion of Theorem 3.21. As a↓0, fₐ tends coefficientwise to 1 while these times diverge and T(1)=0; positive amplitude normalization leaves entry times unchanged and cannot repair that discontinuity. This is the review’s version-bound source attribution: its supplied-PDF identity and page inspection were not independently renewed here, and no later-correction or whole-paper claim is made. [After4134 source 23, lines 13–27](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3ca0dd42eb066da481ad07cfad5a79dc4d665ad3f1d4aa305acc3cd953afd771/heat-review.md#L13-L27) [After4134 source 23, lines 29–73](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3ca0dd42eb066da481ad07cfad5a79dc4d665ad3f1d4aa305acc3cd953afd771/heat-review.md#L29-L73)

### 9.1 A complete strictly square-positive functional without a measure

**Theorem 19 (an explicit nonmoment functional).** There is a normalized functional $`\Lambda:\mathbb R[u,v]\to\mathbb R`$, with computable dyadic values on every monomial, such that $`\Lambda(p^2)>0`$ for every nonzero polynomial $`p`$, but
```math
F(u,v)=1+u^4v^2+u^2v^4-u^2v^2\ge\frac34,
\qquad \Lambda(F)=-1.
\quad\text{(42)}\quad
```
Consequently $`\Lambda`$ has no positive representing measure.

Keeping an arbitrarily long finite prefix of these moments does not retain strict positivity on every nonzero square. If moments of total degree above N are set to zero, the resulting functional still agrees on every exponent of degree at most N, but sends the square of the nonzero monomial with exponent (N+1,0) to zero. This works for every finite N, whereas the full functional is positive on every nonzero polynomial square without a degree premise. The cutoff argument excludes strict positivity of that particular truncation, not all possible extensions or even nonnegative square positivity; its exponent-code and functional-evaluation equations remain supplied dependencies. [A750-F50-006](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ae91d32c8f068ba757eb1987c3b52d3444059e76695ca181804a4ca016efd0e8/PositiveChecks.lean#L19-L54)

**Proof.** Order the first ten monomial exponents as
```math
(0,0),(2,1),(1,2),(1,1),(1,0),(0,1),
(2,0),(0,2),(3,0),(0,3).
```
For total degree $`a+b\ge4`$, assign index
$`m(a,b)=b+1+(a+b)(a+b+1)/2`$. This orders successive degree blocks, giving a bijection with the positive integers.

If two distinct exponents have an integral midpoint, that midpoint occurs before the later exponent. In degrees at least four, either its total degree is smaller, or its second coordinate lies strictly between the two second coordinates in the same degree block. The exceptional low-degree pairs, stated as index pairs followed by their midpoint index, are
```math
(1,7;5),(1,8;6),(2,6;4),(2,10;3),(3,5;4),
(3,9;2),(5,9;7),(6,10;8),(7,8;4).
```
They exhaust the pairs in the parity classes
$`\{1,7,8\},\{2,6,10\},\{3,5,9\},\{4\}`$.
Thus all required off-diagonal entries below are already defined when their later index is reached.

Set $`j_1=j_2=j_3=1`$, $`j_4=4`$, and $`A_4=\mathrm{diag}(1,1,1,4)`$, with $`B_4=A_4^{-1}`$. For basis exponents $`p_i,p_j`$, the intended entry is zero when their sum has an odd coordinate, and otherwise is $`j_{m((p_i+p_j)/2)}`$. Suppose the first $`n-1`$ diagonal choices and matrices are constructed. Let $`v_n`$ be the already determined off-diagonal column, and put
```math
w_n=B_{n-1}v_n,\quad
q_n=v_n^{\mathsf T}w_n,\quad j_n=1+q_n,
```
```math
A_n=
\begin{pmatrix}
A_{n-1}&v_n\\
v_n^{\mathsf T}&1+q_n
\end{pmatrix},
\qquad
B_n=
\begin{pmatrix}
B_{n-1}+w_nw_n^{\mathsf T}&-w_n\\
-w_n^{\mathsf T}&1
\end{pmatrix}.
\quad\text{(43)}\quad
```
Direct block multiplication proves $`A_nB_n=I`$. The quadratic form identity
```math
(a,t)A_n(a,t)^{\mathsf T}
 =(a+t w_n)^{\mathsf T}A_{n-1}(a+t w_n)+t^2
```
proves strict positive definiteness by induction. The Schur complement is one, so $`\det A_n=4`$. All entries are dyadic and computed by finite rational operations; there is no unbounded search for a positive completion.

The independent ordinary review supplies a second all-stage construction of this same sequence. With the earlier moments fixed and det A_(n−1)=4, midpoint precedence fixes every off-diagonal entry of the next symmetric block C_n(t). Expanding only its new diagonal gives det C_n(t)=det C_n(0)+4t. Hence t=[4−det C_n(0)]/4 is dyadic and forces determinant four using one fixed nonzero divisor. Starting from diag(1,1,1,4), all leading principal determinants are then 1,1,1,4,4,…, so Sylvester’s criterion proves positive definiteness at every stage. For a fixed old block and border there is exactly one such t; the Schur construction also has determinant four, so induction identifies the two sequences at every index, not just a computed prefix. This independent mathematical route is distinct from the review’s finite Bareiss checks and its then scalar-only Lean replay; it neither replaces the full-algebra argument nor narrows the later formalization described below. [AFTER3884-FIRST25-S25, lines 90–102](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/2926c2a925563612e152fdd93b6f3bd295bb4a8f9b8f603a0d563011c5e7bd7d/REVIEW.md#L90-L102) [AFTER3884-FIRST25-S25, lines 136–156](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/2926c2a925563612e152fdd93b6f3bd295bb4a8f9b8f603a0d563011c5e7bd7d/REVIEW.md#L136-L156)

The FalseSchurNoSlack variant removes the one from the lower-right entry in its completed-square and positivity statements, using vᵀw with Aw=v while retaining a +t² term in the claimed square. The nonzero vector (−w,1) then has quadratic value zero, so that block is not strictly positive definite. Its later inverse theorem separately retains the correct entry 1+vᵀBv and is not refuted by this zero-slack calculation. The current construction’s Schur complement one is therefore substantive; these are exact algebraic distinctions, not newly observed compiler results. [AF750-Q4-178](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ce83b6dee57ee82b4d6d34d4c301bd7d2e19e902057f7f9f06c53a200e8b0b42/FalseSchurNoSlack.lean#L14-L76) [AF750-Q4-178](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ce83b6dee57ee82b4d6d34d4c301bd7d2e19e902057f7f9f06c53a200e8b0b42/FalseSchurNoSlack.lean#L109-L136)

Define $`\Lambda(u^av^b)=0`$ if either exponent is odd, and otherwise define it as $`j_{m(a/2,b/2)}`$. Midpoint precedence makes every finite Gram block agree with the corresponding $`A_n`$. A nonzero polynomial uses a finite number of these basis monomials, so its square has strictly positive evaluation. Also $`\Lambda(1)=1`$ and the four terms of $`F`$ have values $`1,1,1,4`$, giving $`\Lambda(F)=-1`$.

To verify nonnegativity, put $`s=u^2+v^2`$. Then
$`F=1+u^2v^2(s-1)`$. For $`s\ge1`$ this is at least one. For $`s\le1`$, the bounds $`u^2v^2\le s^2/4\le1/4`$ and $`1-s\le1`$ give $`F\ge3/4`$. A positive measure could not integrate it to $`-1`$. ∎

Neither a large finite positive prefix nor setting an uncomputed tail to zero proves this theorem. The recursive diagonal choices need not be monotone; the predecessor computation has $`j_{11}=479723268580926`$ and $`j_{12}=5/4`$. A zero tail after the ten-term prefix can even give a negative square. The full recurrence and the proof that every polynomial lies in a compatible positive block are the essential ingredients.

The seed ordering and positive nonmoment witness belong to the classical construction discussed by [Schmüdgen](#references), *The Moment Problem*, Propositions 13.4–13.5, with attribution there to J. Friedrich. The explicit Schur-complement recurrence is the public constructive treatment incorporated from [the full algebraic proof][nonmoment-source]; this exposition does not claim a new discovery.

The formal status has also advanced beyond an early scalar-only certificate. The received later [formalization result][full-formal-source], its [independent review][full-formal-review-source], and the actual [final Lean declaration][countermodel-lean-source] establish the scope of a construction on $`\mathrm{MvPolynomial}(\mathrm{Fin}\ 2,\mathbb R)`$: a full linear functional, normalization, strict positivity for every nonzero polynomial square, the pointwise witness bound, and its negative evaluation. This is stronger than merely checking the four scalar witness values. The executable dyadic algorithm, determinant identity, and measure-integration contradiction remain distinct ordinary mathematical claims. The present chapter has not rerun that kernel build; its formal sources and verification inputs remain independently necessary.

### 9.2 Strict positivity can persist without any joint law

Apply Theorem 19 in two hidden coordinates and tensor it with Gaussian laws in any additional hidden coordinates. Denote the resulting hidden functional by $`\Lambda_k`$, $`k\ge2`$. Under an arbitrary controlled schedule satisfying (36), define
```math
A_t(p)=\int
 \Lambda_k\!\bigl(p(z,\cdot)\bigr)e^{-K_t(z)}\,d\gamma_r(z),
\qquad
L_t=\frac{A_t}{A_t(1)}.
\quad\text{(44)}\quad
```
Every evaluation is a finite sum of Gaussian polynomial integrals. Dominated differentiation proves the hierarchy. For a nonzero joint polynomial, its hidden polynomial is nonzero on a nonempty open set of the remaining variables; the Gaussian measure gives that set positive mass and the hidden functional is strictly square-positive there. Hence $`L_t(p^2)>0`$ for every nonzero $`p`$. Yet $`L_t(F)=-1`$ for every time, so no joint law exists.

This example is not necessarily stationary. Freeze a time at which the controlled energy is nonconstant. The derivative of its expectation, holding that polynomial fixed while differentiating, is minus its variance under the actual controlled Gaussian tilt, and is strictly negative. One must not include a time derivative of the polynomial itself in this diagnostic. Cumulative radial control ensures that the energy is nonconstant at some time.

This proves the sharpness of the hidden-coordinate count in Theorem 17. It does not yet start from a valid joint record. The following stronger construction does; it incorporates [the full hidden-boundary argument][hidden-boundary-source] rather than treating (44) as the answer to a different question.

### 9.3 A positive measure can dominate a nonmoment functional

The next auxiliary construction explains how an initial genuine law can conceal the nonmoment component.

**Lemma 20 (signed moment realization).** Every real array $`(c_\alpha)_{\alpha\in\mathbb N^k}`$ is the polynomial moment array of a finite signed atomic measure with every absolute polynomial moment. If $`c_0=1`$, it can be written as $`P-N`$, with $`P,N`$ positive, $`P(1)=1+N(1)`$, and $`N(1)\le1/2`$.

**Proof.** Begin with $`c_0\delta_0`$. For a multiindex $`|\alpha|=n\ge1`$ and integer $`R\ge1`$, define
```math
D_{\alpha,R}
 =\frac1{\alpha!\,R^n}
   \sum_{0\le j\le\alpha}
    (-1)^{n-|j|}\binom{\alpha}{j}\delta_{Rj}.
\quad\text{(45)}\quad
```
Repeated finite differences give
$`\int x^\beta\,dD_{\alpha,R}=\delta_{\alpha\beta}`$ whenever $`|\beta|\le n`$. Indeed, a lower total degree has some coordinate below its difference order; at equal degree, the only surviving multiindex is $`\beta=\alpha`$, with value one. For $`m\ge0`$,
```math
\int |x|^m\,d|D_{\alpha,R}|
 \le\frac{2^n n^m}{\alpha!}\,R^{m-n}.
\quad\text{(46)}\quad
```

Suppose degrees below $`n`$ have already been matched. Let $`r_\alpha`$ be the degree-$`n`$ residuals, put
$`B_n=\sum_{|\alpha|=n}|r_\alpha|2^n/\alpha!`$, and choose a strictly increasing integer
$`R_n\ge\max(1,2^n n^{n-1}B_n)`$.
The block $`\rho_n=\sum_{|\alpha|=n}r_\alpha D_{\alpha,R_n}`$ corrects that degree without changing lower degrees. For every $`m<n`$, (46) gives
$`\int|x|^m\,d|\rho_n|\le2^{-n}`$.
Thus the series of blocks converges in total variation, and for each fixed absolute moment its tail is summable. Later blocks have zero contribution to every already fixed moment, so the resulting signed measure has exactly the prescribed array.

When $`c_0=1`$, combine coincident atoms within each finite block before taking its positive and negative parts. Each block has total mass zero; therefore its negative mass is half its total variation and at most $`2^{-n-1}`$. Set
$`P=\delta_0+\sum\rho_n^+`$ and $`N=\sum\rho_n^-`$. This gives the required masses and moments. ∎

Apply the lemma to the functional $`\Lambda`$ in Theorem 19. The positive measure $`P`$ dominates that functional on squares, because $`\Lambda=P-N`$ and $`N`$ is positive. Tensor with Gaussian laws for extra hidden coordinates if needed. Write $`n_0=N(1)`$ and $`C=1+n_0`$, so $`1<C\le3/2`$; the strict inequality follows because $`N=0`$ would make $`\Lambda`$ a positive measure.

### 9.4 Immediate loss of joint representability from a genuine initial law

**Theorem 21 (valid-initial escape).** With at least two hidden coordinates, there are normalized, strictly square-positive, coordinatewise $`C^1`$ hierarchies satisfying (36) (smooth for autonomous energies) whose initial record is represented by a genuine probability with all moments, but which have no representing measure at any positive time. Their initial record is indeterminate. The theorem makes no such assertion for a determinate joint initial record.

**Proof.** On one controlled coordinate, let $`\alpha_1`$ be the continuous standard lognormal law. Define the discrete law
```math
\beta_1=\frac1S\sum_{j\in\mathbb Z}e^{-j^2/2}\delta_{e^j},
\qquad S=\sum_{j\in\mathbb Z}e^{-j^2/2}.
\quad\text{(47)}\quad
```
For every integer $`m\ge0`$, shifting the index in the sum gives
$`\int z^m\,d\beta_1=e^{m^2/2}=\int z^m\,d\alpha_1`$.
Tensor both with the same Gaussian in the other $`r-1`$ controlled coordinates, obtaining $`\alpha,\beta`$. They have equal moments and are mutually singular: for
$`E=\{z:z_1=e^j\text{ for some }j\in\mathbb Z\}`$,
$`\alpha(E)=0`$ and $`\beta(E^c)=0`$.

Use the positive measures $`P_k,N_k`$ from Lemma 20, with $`\Lambda_k=P_k-N_k`$, and put
```math
\alpha_t=e^{-K_t}\alpha,\quad \beta_t=e^{-K_t}\beta,
\qquad
A_t=\frac{\alpha_t\otimes\Lambda_k+\beta_t\otimes N_k}{C},
\qquad L_t=\frac{A_t}{A_t(1)}.
\quad\text{(48)}\quad
```
The expression defines a polynomial functional; it is not asserted to be a positive joint measure. Its mass
$`A_t(1)=(\alpha_t(1)+n_0\beta_t(1))/C`$ is positive. Strict positivity on every nonzero square follows from the first tensor term: the controlled law has positive density on an open half-space, the remaining Gaussian factors are positive on open sets, and $`\Lambda`$ is strictly square-positive. The second term is positive. Finite polynomial expansion and domination by the original all-moment measures justify the hierarchy and all needed derivatives.

At zero, the equal controlled moments make (48) agree on every polynomial with the genuine probability
$`\mu_0=\alpha\otimes(P_k/C)`$.
It also agrees with $`\beta\otimes(P_k/C)`$. Those two laws are distinct, so the initial record is indeterminate.

Fix $`t>0`$. If a positive measure $`\nu`$ represented $`A_t`$, then the controlled exponential moment obtained from its moments would be finite, because $`K_t\ge c|z|^2`$. The measure
$`\sigma=(\pi_z)_*(F\nu)`$ would be positive, since $`F\ge3/4`$. Cauchy–Schwarz with $`F^2`$ gives a Gaussian absolute moment for $`\sigma`$ at a smaller rate. Its polynomial moments, from (48), are those of
```math
w_t=\frac{-\alpha_t+N_k(F)\beta_t}{C}.
\quad\text{(49)}\quad
```
The latter signed measure also has a Gaussian absolute moment. Signed moment uniqueness therefore gives $`\sigma=w_t`$. But
$`w_t(E^c)=-\alpha_t(1)/C<0`$, contradicting positivity. Hence no positive-time representative exists. ∎

The genuine initial law $`\mu_0`$ also has its ordinary tilt, which is a second, realizable hierarchy with the same initial record. For autonomous controlled energy, both paths are smooth and all their initial derivatives agree, because repeated hierarchy differentiation uses only initial polynomial moments. Thus full initial jets do not exclude this escape. The all-or-none statement of Theorem 17 concerns **positive times** and does not turn a valid boundary point into a positive-time representative.

There is also a finite polynomial separator at every positive time. Let $`m_t=\alpha_t+\beta_t`$. Polynomials are dense in $`L^2(m_t)`$: a function orthogonal to them would define a signed measure with a Gaussian absolute moment, by Cauchy–Schwarz, and with all moments zero; Fourier uniqueness makes that measure zero. Choose a nonzero smooth controlled function $`\phi`$ supported in a strip $`1<z_1<e`$. The discrete measure gives it zero mass while the continuous measure gives positive mass. Thus $`\int\phi^2\,dw_t<0`$. Approximate $`\phi`$ in $`L^2(m_t)`$ by polynomials $`q_n`$. The density of $`w_t`$ relative to $`m_t`$ is bounded, and $`q_n^2\to\phi^2`$ in $`L^1(m_t)`$, so some $`q_n`$ satisfies
$`L_t(q_n(z)^2F(y))<0`$ although $`q_n^2F\ge0`$ pointwise. This is an existence proof for a finite separator. Its later effective and explicit refinements appear in §10.

The signed-moment construction and the escape theorem incorporate [the genuine-initial escape proof][valid-initial-escape-source]. The earlier permanently invalid path (44) remains a useful independent control; it is not substituted for this stronger result.

### 9.5 Every fixed finite prefix can remain genuinely valid

**Theorem 22 (finite-prefix validity delay).** Let $`L_t`$ be a normalized polynomial-coordinate path continuous at zero. Suppose $`L_0`$ is an actual all-moment probability functional and $`L_0(q^2)>0`$ for every nonzero polynomial $`q`$. For each total degree $`D`$, there is $`\varepsilon_D>0`$ such that, for $`0\le t<\varepsilon_D`$, the restriction of $`L_t`$ to degree at most $`D`$ is represented by a probability on at most
$`\binom{d+D}{D}`$ atoms. Moreover $`L_t(P)>0`$ for every nonzero globally nonnegative polynomial of degree at most $`D`$.

**Proof.** Let $`V_D`$ be the finite-dimensional coefficient space of those polynomials, and let $`C_D`$ be its closed cone of globally nonnegative polynomials. A nonzero $`P\in C_D`$ has $`L_0(P)>0`$: otherwise positivity of the representing measure would give $`P=0`$ almost surely and thus $`L_0(P^2)=0`$, contrary to strict square positivity. The intersection of $`C_D`$ with the coefficient unit sphere is compact. Hence $`L_0`$ has a positive minimum $`\delta_D`$ there. Coordinate continuity makes the dual norm of $`L_t-L_0`$ less than $`\delta_D/2`$ for sufficiently small $`t`$. This proves strict positivity uniformly on that cone.

Let $`v_D(x)`$ be the vector of monomials through degree $`D`$, and let $`M_D`$ be the conic hull of its evaluation vectors. Its dual cone is exactly $`C_D`$, so finite-dimensional separation gives $`\overline{M_D}=C_D^*`$. The strict margin just obtained places the moment vector of $`L_t`$ in the interior of $`C_D^*`$. This is an ordinary full-dimensional interior: the evaluation vectors span the space, since a polynomial vanishing at every point is zero.

For a full-dimensional convex set, the interior of its closure equals its interior. One direct proof chooses a small simplex around an interior point, approximates its vertices by points of the original convex set, and keeps the point inside the perturbed simplex by continuity of the positive barycentric coordinates. Thus this moment vector belongs to $`M_D`$ itself, not merely to its closure. Conic Carathéodory reduces its representation to at most $`\dim V_D=\binom{d+D}{D}`$ evaluation vectors. The constant coordinate is one, so their nonnegative weights sum to one. ∎

Apply this theorem to (48). At every positive time the complete record is invalid, yet each fixed finite degree remains exactly representable on its own initial interval. The least degree of **any** nonnegative polynomial separator therefore tends to infinity as time approaches zero. This strengthens the corresponding conclusion for separators of the special form $`q^2F`$. The finite representing laws need not be compatible across degrees, have a common support, or extend to a joint representing law. No effective bound on $`\varepsilon_D`$ is claimed.

The theorem also covers odd $`D`$ and $`D=0`$; it does not require the cone of nonnegative polynomials itself to span $`V_D`$. The full finite-prefix proof and its later completed review are incorporated from [the finite-prefix refinement][finite-prefix-source] and [its independent review][finite-prefix-review-source]. An earlier pending-review label does not override that received successor.



<a id="polynomial-obstruction-and-measure-bridge"></a>

### 9.6 A polynomial obstruction and an unbuilt measure bridge

The distinction between polynomial positivity and measure representation also fixes the scope of formal corroboration. The development-intermediates guide explicitly excludes its exploratory files from every successful compiled-module list. Its direct measure-theory bridge stopped at an unavailable import before that file was checked; the reported missing dependency closure was not rebuilt. The unsuccessful lemma probes likewise carry no theorem qualification. [GUIDE105-G079]

The mathematical implication remains straightforward: if a positive Borel measure represented a functional, every everywhere nonnegative integrable polynomial would have nonnegative integral. A negative value on such a polynomial therefore excludes representation. The guide assigns that conclusion to an ordinary corollary of a checked polynomial obstruction, not to a separately checked measure-theory theorem. The full ordinary arguments in §§9.1–9.5 stand on their stated assumptions; this historical failed import neither refutes them nor extends their formal verification scope. [GUIDE105-G079]

There is also an obstruction to repairing every truncated nonnegative polynomial by one fixed filtered linear operator. On the finite-dimensional space of polynomials of degree at most 2d, let P be the globally nonnegative cone and S the SOS cone, with P≠S. Suppose T=mI+N is real linear, m>0, and N strictly lowers degree. For D_a f(x)=f(ax), the component of D_(1/a)ND_a from degree k to degree j<k is a^(k−j)N_jk, so D_(1/a)TD_a tends to mI as a↓0. Dilations and inverse dilations preserve both cones. If T(P)⊆S, every conjugate would map P into S; the closedness of S proved above would imply mP⊆S and hence P=S, a contradiction. Convolution by a positive measure of nonzero finite mass m and moments through degree 2d has exactly this scalar-leading form by polynomial Taylor expansion. The statement is not a prohibition on every positive linear operator: Gaussian averaging followed by multiplication by the constant polynomial sends P into S but has zero associated-graded action in positive degrees. [AFTER3634-FOURTH25-088](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/1c1c89a83d884a563c6e3f7b0b80a975255d9e4017120ae479bc540d2b14fb66/FILTERED_OPERATOR_REVIEW.md#L7-L27)

The same argument gives a strict-square-positive countercertificate at this truncated scope. Degree lowering makes N nilpotent and T invertible by a finite geometric sum. Choose f∈P with Tf∉S. Separation from the closed convex cone S gives a linear Λ nonnegative on S with Λ(Tf)<0. Adding a sufficiently small positive multiple of nondegenerate Gaussian integration preserves that negative value and makes Λ strictly positive on every nonzero SOS polynomial. Set L=Λ∘T. Then L∘T^(−1)=Λ is strictly square-positive, but L(f)<0, excluding a positive representing measure for L. This does not assert pointwise nonnegativity of Tf, extension of either functional to the whole polynomial algebra, an effective separation algorithm, or a result for polynomial-dependent transformations or degree-raising coercive dynamics. The received item is an ordinary proof review with an explicitly repaired linearity premise, not a fresh kernel or executable verification. [AFTER3634-FOURTH25-088](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/research/t20-v6-20261012/sources/1c1c89a83d884a563c6e3f7b0b80a975255d9e4017120ae479bc540d2b14fb66/FILTERED_OPERATOR_REVIEW.md#L7-L27)

Pure heat also admits an all-degree obstruction distinct from the preceding truncated certificates. Take n≥2 and a normalized square-positive functional Λ on R[x₁,…,xₙ] with no representing measure, as in the classical full-functional existence input identified by the review. Haviland’s criterion supplies P≥0 with Λ(P)=−η<0. Define Lₜ(p)=Λ(Hₜp) for t≥0. The finite polynomial heat series makes every coordinate smooth, Lₜ(1)=1 and L′ₜ(p)=Lₜ(Δp). The identity Hₜ(q²)=Σα(2t)^|α|/α!·(Hₜ∂αq)² proves all-time square positivity. If cαxα is a nonzero maximal-degree term of q, its constant derivative term gives Lₜ(q²)≥(2t)^|α|α!cα²>0 for t>0. Nevertheless write Lₜ(P)=−η+Σⱼ₌₁ʳcⱼtʲ and B=Σ|cⱼ|; for ε=η/[2(B+η)] the value is below −η/2 throughout [0,ε], so no representing measure exists there. For each prescribed finite H>0, changing the initial functional to Λₐ=Λ∘Sₐ and witness to Pₐ=S₍₁/ₐ₎P with a²>H/ε gives Λₐ(HₜPₐ)=Λ(H₍ₜ/ₐ²₎P)<0 on [0,H], while retaining all-time square positivity. The initial functional depends on H: this proves neither one fixed path nonrepresentable for all time nor failure from a representable initial law. It prevents transporting the damping reverse-existence or negative-square-witness theorem to pure heat solely by retaining normalization, coordinate smoothness and dynamic square positivity. The external full-functional existence/Haviland inputs remain explicit; finite controls are not their proofs. [After4134 source 23, lines 81–142](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3ca0dd42eb066da481ad07cfad5a79dc4d665ad3f1d4aa305acc3cd953afd771/heat-review.md#L81-L142)

The valid-initial-law case has a different positive conclusion and a separate uniqueness limit. Since Δ lowers polynomial degree by two, induction on degree makes Lₜ=Λ∘Hₜ the unique coordinate solution of the heat hierarchy for any initial full functional Λ. If Λ is represented by an all-moment probability μ, then μ*γ₂ₜ represents Lₜ for all t≥0, where γ₂ₜ is the centered Gaussian with covariance 2tI; convolution preserves the required absolute moments. But distinct all-moment laws μ and ν with the same complete moments retain equal heat moments and remain distinct after convolution. Equality of their convolutions would equate their characteristic functions after multiplication by the never-zero factor exp(−t|ξ|²), and cancellation would force μ=ν. Thus a moment-indeterminate initial record remains law-indeterminate at every positive heat time even though its moment-coordinate evolution is unique. Gaussian smoothing does not supply the arbitrary initial law’s Gaussian tail integrability, positive-time determinacy or the damping theorem’s selection of one actual law. [After4134 source 23, lines 144–152](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/3ca0dd42eb066da481ad07cfad5a79dc4d665ad3f1d4aa305acc3cd953afd771/heat-review.md#L144-L152)


## 10. Effective recovery and finite certificates

The preceding existence and uniqueness theorems concern exact mathematical records. They neither supply a practical finite-data reconstruction method nor make validity or determinacy decidable. Some effective statements are nevertheless available under explicit input promises.

### 10.1 Computing an actual determinate law from all its moments

A **uniform moment name** is an oracle which, on input $`(r,k)`$, returns a rational number within $`2^{-k}`$ of the $`r`$th moment. Giving a finite prefix, or giving separate nonuniform existence claims for each moment, is weaker.

**Theorem 23 (promised determinate recovery).** Given a uniform moment name, promised to be the valid moments of a Stieltjes-determinate probability $`\mu\in\mathcal P_\infty([0,\infty))`$, one can compute the law in the weak topology and in ordinary $`W_1`$, every normalized tilt by $`e^{-tx}`$ for computable $`t\ge0`$, all its polynomial moments, and any finite set of its time derivatives. The procedure is uniform under the promises; it does not decide validity or determinacy and has no asserted practical complexity bound.

**Proof.** Compactify by $`y=x/(1+x)`$ and work in the probability measures on $`[0,1]`$ with their $`W_1`$ metric. This is effectively compact. Explicitly, move a probability onto the grid $`j/n`$, then round the first $`n`$ weights down to multiples of $`1/Q`$ and place the remainder at the final grid point. The resulting finite list of rational atomic laws is a $`(1/n+n/Q)`$ net. By refining nets and checking a positive margin, finite covers by rational open balls can be semidecided; a genuine finite cover has a positive Lebesgue margin.

Define the continuous clipping functions
```math
c_N(y)=\min\!\left(\frac{y}{1-y},N\right),\quad c_N(1)=N.
```
They are Lipschitz with constant $`(1+N)^2`$, and $`c_N^r`$ has Lipschitz constant $`rN^{r-1}(1+N)^2`$. The compactified representing fibre is exactly the set of probabilities $`\lambda`$ satisfying, for every $`r,N\ge1`$,
```math
m_r-\frac{m_{r+1}}N
 \le\int c_N^r\,d\lambda\le m_r.
\quad\text{(50)}\quad
```
The tail inequality $`x^r-\min(x,N)^r\le x^{r+1}/N`$ proves necessity. Conversely, the upper bound for $`r=1`$ excludes an atom at $`y=1`$. Monotone convergence and both bounds as $`N\to\infty`$ give exactly every prescribed moment.

Strict violations of (50) are semidecidable open conditions, by the uniform names and the explicit Lipschitz constants. Thus this fibre is an effectively closed subset of an effectively compact space. The determinacy promise makes it a singleton. To approximate its point, enumerate rational atomic centers $`q`$ and search for a finite cover of the whole probability space by $`B(q,\varepsilon)`$ together with finitely many enumerated open pieces of the fibre's complement. Such a cover certifies that the singleton lies in that ball. Some search terminates because there is a rational center close enough to the point. This is an explicit instance of effective compact singleton extraction; see [Galatolo, Hoyrup and Rojas](#references).

To recover a law on the original half-line, push the rational approximation through $`c_R`$. If $`H>m_1`$, the mass beyond $`R`$ is at most $`H/R`$, while compactified $`W_1`$ error is magnified by at most $`(1+R)^2`$ on the clipped part. For ordinary $`W_1`$, the discarded first-moment tail is at most $`m_2/R`$. Computable rational upper bounds on these moments therefore give an effective original-space approximation.

For tilted moments, let $`U>t`$ be rational and use the clipped integrand
$`c_R(y)^r e^{-t c_R(y)}`$. For $`r\ge1`$ it is bounded by $`R^r`$ and has the explicit Lipschitz bound
```math
\bigl[rR^{r-1}+UR^r\bigr]\bigl(1+R\bigr)^2.
\quad\text{(51)}\quad
```
For $`r=0`$ use $`U(1+R)^2`$. Changing $`t`$ by $`\Delta t`$ changes the clipped integral by at most $`R^{r+1}|\Delta t|`$. The unclipped tail error is at most $`2m_{r+1}/R`$ for $`r\ge1`$, and at most $`m_1/R`$ for $`r=0`$. This computes
$`A_r(t)=\int x^r e^{-tx}d\mu`$, including $`t=0`$ without trying to decide whether a real input is exactly zero.

Jensen's inequality gives $`Z(t)\ge e^{-Um_1}`$, so a computable positive rational lower bound $`D`$ is available. If numerator and denominator are approximated within $`\eta<D/2`$ and the true numerator is at most $`K`$, the quotient error is at most
$`2\eta/D+2K\eta/D^2`$. Hence every normalized moment is computable. The identity $`A_r'=-A_{r+1}`$ supplies finite derivatives. On bounded time intervals,
$`|A_r'|\le m_{r+1}`$ and
$`|m_r'|\le m_{r+1}/D+m_rm_1/D^2`$, providing effective continuity as well. The actual tilted law follows by weighted integration or by applying the same recovery argument to its now computed determinate moment record. ∎

One can equivalently place computable upper envelopes $`B_r>m_r`$ on all clipped integrals. On that effective compact class, the bound $`B_{r+1}/R`$ makes each unbounded moment a uniformly computable continuous functional. This is the tail control behind the proof, not an implicit appeal to computability of arbitrary unbounded integrals from weak convergence. The relevant effective integration framework is developed by [Hoyrup and Rojas](#references).

Computability need not come from a convergent Taylor series. The density $`\tfrac12e^{-\sqrt x}`$ on $`[0,\infty)`$ has moments $`(2r+1)!`$ and no positive exponential moment in $`x`$. It is nevertheless determinate. Given any competitor, symmetrize $`Y=\pm\sqrt X`$. For $`0<b<1`$, the even moment series gives
```math
E\cosh(bY)=\sum_{r=0}^{\infty}(2r+1)b^{2r}
          =\frac{1+b^2}{(1-b^2)^2}<\infty.
```
Both symmetric laws have an exponential absolute moment and the same moments, hence are equal; squaring identifies the original laws. Yet the ratio of successive absolute terms in the formal Laplace series is
$`|t|(2r+3)(2r+2)/(r+1)`$, tending to infinity. Theorem 23 computes the continuation despite zero Taylor radius at the origin.

A calibrated Fisher jet can be another input format, but only with its actual-law and fixed-parameter promises. If $`F(t)=\log Z(t)`$, $`q=-F'`$, and $`V=F''`$, then
```math
\kappa_1=q(0),\qquad
\kappa_n=(-1)^nV^{(n-2)}(0)\quad(n\ge2),
```
```math
m_{n+1}=\sum_{j=0}^{n}\binom nj\,\kappa_{j+1}m_{n-j},
\qquad m_0=1.
\quad\text{(52)}\quad
```
The second relation follows by differentiating the exponential generating identity between moments and cumulants coefficient by coefficient; only finitely many quantities enter each coefficient. It converts a uniform calibrated jet name into a moment name. An uncalibrated metric jet does not determine the missing mean or parameter scale, and no nonsingular inverse mean coordinate is automatically supplied.

There is a readout-only variant. If a computable continuous readout on an effectively compact representing fibre is promised constant there, its image is an effectively compact singleton and the same extraction computes that common value, even when the law is not unique. For the entire half-line mean continuation, constancy over the fibre is equivalent to determinacy, by Laplace uniqueness. Neither fibre constancy nor determinacy is decided by the extraction.

Two controls show why the promises matter. For any finite cutoff $`D`$, put $`n=D+1`$ and distribute the binomial weights $`\binom nj/2^{n-1}`$ on the even, respectively odd, integers $`j\in\{0,\ldots,n\}`$. Finite differences show equality of the first $`D`$ moments. Their probability generating functions are
$`[(1+z)^n\pm(1-z)^n]/2^n`$.
With $`h(z)=((1-z)/(1+z))^n`$, the difference of their logarithmic derivatives contains $`2h'(z)/(1-h(z)^2)`$, which is nonzero at $`z=1/2`$. Thus their damped means differ at $`t=\log2`$.

Moreover a weakly computable law need not have computable unbounded moments. For a machine that halts at a late stage $`j`$, use
$`(1-1/j)\delta_0+(1/j)\delta_j`$; if it never halts, use $`\delta_0`$. A finite simulation approximates the law weakly uniformly, because a late halt changes only mass at most $`1/j`$. Its mean, however, is the halting bit. This family does not provide the uniform moment name required above. Nor does Theorem 23 recover an indexed hidden $`\ell^1`$ representation from an unlabelled law. The complete argument is incorporated from [the exact original effectivity proof][effective-law-source], including the corrected bound (51).

### 10.2 What can be detected by enumerating negative witnesses?

Under the promise of an exact coercive hierarchy with computable coefficients and uniformly certified polynomial coordinates at rational times, Theorem 12 gives a semidecision for failure of realizability somewhere: if the path is not representable, it cannot be square-positive throughout. Some square evaluation is strictly negative. Continuity and finite dependence on polynomial coefficients give a rational time and rational-coefficient polynomial with the same strict sign. Dovetailing their certified upper bounds eventually finds such a witness. A negative boundary value also persists at a nearby positive time. This does not verify a positive path in finite time, decide the hierarchy promises, or provide a uniform degree or running time. It is different from the hidden-coordinate case, where **every** square may remain positive and a nonnegative nonsquare witness is needed.

For the explicit valid-initial escape (48), that second type of witness can also be searched effectively in one controlled coordinate with energy $`g=z^2`$ and two hidden coordinates. The Schur values are rational, and the finite-difference construction uses computable rational residuals and a least admissible integer radius at each step. For a hidden polynomial $`p`$ of degree $`d`$, the uncomputed positive/negative-block tail after degree $`M\ge d`$ is bounded by its coefficient-sum constant times $`2^{-M}`$. In particular,
$`N(F)`$ has a tail bound $`4\cdot2^{-M}`$, and $`n_0=N(1)`$ has bound $`2^{-M-1}`$.

Define at a fixed rational $`t>0`$
```math
I_m(t)=E[e^{mZ-te^{2Z}}],
\qquad
J_m(t)=\frac1S\sum_{j\in\mathbb Z}
 e^{-j^2/2+mj-te^{2j}}.
```
For $`R>m`$, the continuous tails are at most
$`2e^{m^2/2}e^{-(R-m)^2/2}`$. On $`[-R,R]`$, the integrand derivative is bounded by a computable multiple of
$`(m+2te^{2R}+R)e^{mR}`$, giving certified interval quadrature. If $`J+1\ge\max(1,4m)`$, the discrete tail is bounded by
```math
\frac{2e^{-(J+1)^2/4}}{1-e^{-(2J+3)/4}},
```
and $`S\ge1`$. Thus all these quantities and the full coordinates
```math
L_t(z^mu^av^b)=
\frac{\Lambda(u^av^b)I_m(t)+N(u^av^b)J_m(t)}
     {I_0(t)+n_0J_0(t)}
\quad\text{(53)}\quad
```
are uniformly computable. Jensen's inequality supplies the positive denominator bound
$`I_0+n_0J_0\ge(1+n_0)e^{-te^2}`$.

Set $`B=N(F)`$ and, for a rational polynomial $`q`$, put
```math
W_t(q)=-I_t(q^2)+B J_t(q^2),
\qquad
L_t(q^2F)=\frac{W_t(q)}{I_0+n_0J_0}.
\quad\text{(54)}\quad
```
The existence argument after Theorem 21 gives a real polynomial with negative $`W_t`$; finite-degree continuity gives a rational one. Enumerate rational polynomials and precision requests, dovetailing strict negative upper bounds. The search terminates at every fixed rational positive time. It is $`q^2F`$ that is nonnegative; $`q`$ need not be. If the certified intervals are $`W_t\in[w_l,w_h]`$ with $`w_h<0`$ and denominator $`D\in[d_l,d_h]`$ with $`d_l>0`$, the correct normalized interval is
```math
L_t(q^2F)\in[w_l/d_l,\ w_h/d_h].
\quad\text{(55)}\quad
```
The order of the denominator endpoints reflects the negative numerator.

This is a proof of a terminating search under exact input promises, not a claim that a generic search was executed here. The least degree can diverge near zero. For this special family, $`W_0(q)=(B-1)\int q^2d\alpha`$ and $`B-1=P(F)>0`$, so every fixed-degree quadratic form remains positive on some initial interval. Theorem 22 is stronger: it protects the entire finite truncated moment problem, not just the family (54). These effective refinements incorporate [the corrected witness-search proof][effective-escape-source] and preserve [its review's actual first corrections][effective-escape-review-source].

### 10.3 An actually computed sparse separator

The later public work goes beyond existence and a terminating-search proof. For $`t=1`$, it supplies the explicit polynomial
```math
H(z,u,v)=z^{2048}F(u,v),
\qquad
-3^{2097161}\lt{}L_1(H)<-\frac43.
\quad\text{(56)}\quad
```
It has four monomials, total degree $`2054`$, and is nonnegative everywhere. This is the square choice $`q=z^{1024}`$ in (54). The analytic bounds are given here, while the exact finite hidden-arithmetic input remains a separately retained computational dependency.

That input is the strict rational bound $`B=N(F)<2^{171}`$, obtained by summing the negative parts of the finite-difference blocks through degree six and adding the tail $`1/16`$. The exact radii used are
```math
\begin{aligned}
R_1&=1,& R_2&=544,& R_3&=5326848,\\
R_4&=1210631850670080,\\
R_5&=114502302747635522324083834880000,\\
R_6&=1631190472850543123295836647062767816302697363159516479654977517978.
\end{aligned}
```
Only Schur indices through ten are needed for this hidden polynomial. The finite atomic counts through degree six are $`0,5,7,13,19,26`$. The source and its independent review report exact rational reproduction of this bound. Their arithmetic input and checker are retained; reading the result and review does not constitute a fresh execution of those files.

For the continuous term, on $`x\in[69/20,7/2]`$ the exponent is bounded by
```math
2048x-e^{2x}-x^2/2
 >2048\frac{69}{20}-1097-\frac{49}{8}
 =\frac{238499}{40}>5962,
```
using $`e^7<1097`$. Since the interval length is $`1/20`$, $`1/\sqrt{2\pi}>1/3`$, and $`e^5>60`$,
```math
I_{2048}(1)>\frac{e^{5962}}{60}>e^{5957}.
```
For the lattice exponent $`h(j)=2048j-j^2/2-e^{2j}`$, the sum over $`j\le2`$ is less than $`2e^{4096}`$. At $`j=3`$, $`h(3)<5740`$ because $`e^6>400`$; at $`j=4`$, $`h(4)<5204`$ because $`e^8>2980`$. For $`j\ge4`$,
$`h(j+1)-h(j)=2048-j-1/2-(e^2-1)e^{2j}<-1`$.
Thus the remaining tail is less than $`2e^{5204}`$. The two outer contributions together are less than $`e^{5740}`$, since $`e^{536}>4`$. Dividing by $`S\ge1`$ yields
```math
J_{2048}(1)<2e^{5740}\lt{}e^{5741}.
```
Since $`2^{171}<e^{171}`$, the witness numerator satisfies
$`W_1<-e^{5957}+e^{5912}<-2`$.
The denominator is at most $`1+n_0\le3/2`$, so $`L_1(H)<-4/3`$.

For the lower bound, $`W_1\ge-I_{2048}(1)\ge-e^{2048^2/2}>-3^{2097152}`$.
Jensen gives the denominator at least $`I_0(1)\ge e^{-e^2}>e^{-9}>3^{-9}`$. Dividing gives the lower bound in (56). The elementary inequalities used above can all be certified by finite rational Taylor sums and geometric remainder bounds; the source uses orders $`12,20,30,40,50,60`$ for exponents $`1,2,5,6,7,8`$ respectively. No floating eigenvalue, quadrature estimate, or numerical sign guess enters this separator proof.

The [computed separator result][computed-separator-source] and [independent exact-arithmetic review][computed-separator-review-source] supersede the older statement that no actual separator had been computed. They do not turn this chapter's source receipt into a new run, a general complexity result, or a reason to discard its unique computational inputs.



## 11. What the consolidated results establish

A hierarchy is a record of how expectations must change. Its equations alone do not make the record a probability law, and a law-level existence theorem alone does not make the record identify its law. The results above give the following exact distinctions.

| State and operation class | Sufficient record or condition | Warranted conclusion |
|---|---|---|
| Known finite numerical support of size $`N`$ | Moments through degree $`N-1`$ | Exact finite closure and complete continuation under the specified linear controls |
| Fixed compact numerical support | All polynomial moments | Unique law and exact bounded exponential reweighting |
| Half-line linear damping | Actual realizability, or nonnegative hierarchy plus one positive-time representative | Unique initial law for each complete realizable path; multiple paths can share an indeterminate initial record |
| Half-line coordinate-positive hierarchy | Valid initial record satisfying Stieltjes–Carleman | Actual evolution forced; mere initial determinacy is insufficient |
| Autonomous coercive polynomial energy | Full square positivity and the full hierarchy | Joint existence, positive-time determinacy, and exact exponential tilt |
| Arbitrary signed polynomial energy | Full square positivity and determinacy of every initial square-weighted energy distribution | Exact tilt on its actual weighted-integrability horizon |
| Time-dependent SOS energy | Cumulative radial SOS control from the origin | Joint existence and positive-time determinacy, even with instantaneously rank-one rates |
| Fixed controlled subspace with one hidden coordinate | Full joint square positivity and cumulative control | Joint existence, possible ambiguity, and exact signed-projection continuation |
| Fixed controlled subspace with at least two hidden coordinates | The preceding conditions alone | No automatic joint existence; a valid initial record may lose it immediately |
| Uniform full scalar moment name | Promised validity and Stieltjes determinacy | Computable law and nonnegative tilt, without a finite validity test or complexity guarantee |

For actual laws under a fixed operation, inverse positive weighting preserves null sets. At the polynomial-functional level, Corollary 14 establishes the stronger algebraic null-ideal identity for every autonomous square-positive hierarchy, even before joint existence is known. Neither statement supplies quantitative stability. Likewise, the rank of a cumulative energy form measures which directions its weighting controls; it is not a covariance rank, a dimension of persons, or a count of independent scientific explanations.

The counterexamples also distinguish different failures. The lognormal pair gives two genuine laws with the same complete initial record and different future responses. The scalar atom-deletion example begins with a determinate law but preserves only coordinate positivity. The hidden-coordinate escape preserves strict positivity of every square and begins with a genuine **indeterminate** joint record. Its explicit nonsquare witness and the finite-prefix delay theorem show why arbitrarily many successful finite tests do not imply full realizability.

Some conditions can be checked within narrower models, but the general statements do not supply uniform finite certificates of success. No degree cutoff independent of the support is available for compact moment recovery. No uniform detecting degree near time zero follows for the escape examples. A computable complete record under a determinacy promise need not yield a stable or efficient inverse, and positive-time analyticity need not extend to the initial boundary. For the lognormal examples, $`\int e^{cX}d\mu=\infty`$ for every $`c>0`$: the term $`ce^z`$ overwhelms the Gaussian exponent in logarithmic coordinates. The bounded perturbations in (8) preserve this divergence. Thus forward nonnegative damping cannot be promoted to unrestricted signed amplification.

A point-concentration defect is also too coarse to distinguish the relevant unbounded states. If it is defined as $`1-\sup_x\mu(\{x\})`$, it equals one for every atomless law, including distinct continuous moment-equivalent laws and many determinate ones. It does not decide moment determinacy, continuation equivalence, or the admissibility of a new operation.

The exact hierarchy remains indispensable. For example, taking the flat function $`b=1-\varepsilon e^{-1/t}`$, setting the odd moments to zero and $`A_t(x^{2n})=(-1)^n b^{(n)}(t)`$ gives a formal solution for the coercive energy $`h=x^2`$ with initial record $`\delta_0`$. But $`A_t(x^4)=\varepsilon e^{-1/t}(2t-1)/t^4`$ is negative for $`0<t<1/2`$. Coercivity does not repair a violation of the square-positivity hypothesis. Conversely, with $`h=0`$, Theorem 19 gives a constant strictly square-positive nonmoment hierarchy; the lack of compact energy fibres is substantive.

The arguments here do not decide whether additional hypotheses can prevent hidden-coordinate escape from every **jointly determinate** initial law. They do not classify all noncoercive polynomial energies, general polynomial transport flows without polynomial inverses, or continuously varying signed schedules on unbounded state spaces. Those questions require their own hypotheses and evidence. The proofs do settle the previously narrower gaps addressed here: arbitrary coercive polynomial energies, general controlled SOS rates, all-or-none positive-time joint representation, the full nonmoment functional, an actual sparse escape certificate, and exact finite-prefix representability.

For Orthemology, these results provide a rigorous account of what a numerical tensor state does and does not preserve under corrective reweighting. They can support a theory of inquiry only after its state variables, observations, and admissible operations are specified. They do not establish that a tensor is a complete semantic state, that numerical symmetry identifies distinct cognitive roles, or that a finite-dimensional probability model constitutes the original unfinished n-person noetic field. The accepted papers retain their editions and scientific authority; constructive companions and broader geometric programmes remain distinct. The present contribution is the coherent mathematical treatment of this particular family of state, existence, continuation, and diagnostic problems.


## References

1. Marc Harper. *Information Geometry and Evolutionary Game Theory*. 2009. [arXiv:0911.1383](https://arxiv.org/abs/0911.1383), especially §§2.2–2.4 for the Fisher–Shahshahani setting.
2. Konrad Schmüdgen. *Ten Lectures on the Moment Problem*. 2020. [arXiv:2008.12698](https://arxiv.org/pdf/2008.12698). Theorems 1.9, 1.12, 1.15 and 2.7 supply the Haviland, Hamburger, Stieltjes and Stieltjes–Carleman statements; §2.1 treats indeterminate lognormal examples.
3. Mihai Putinar and Konrad Schmüdgen. *Multivariate Determinateness*. 2008. [arXiv:0810.0840](https://arxiv.org/pdf/0810.0840), Theorem 25 for the multivariate Carleman existence and uniqueness conditions. The stronger base hypothesis in Theorem 31 and Corollary 32 is kept separate.
4. Konrad Schmüdgen. *Chapter 12: The Moment Problem on Compact Semi-Algebraic Sets (Revised Version)*. 2023. [arXiv:2309.10052](https://arxiv.org/pdf/2309.10052), Corollary 12.34(iv).
5. Konrad Schmüdgen. *The Moment Problem*. Graduate Texts in Mathematics 277. Springer, 2017. [DOI:10.1007/978-3-319-64546-9](https://doi.org/10.1007/978-3-319-64546-9). Propositions 13.4–13.5 and the chapter's historical notes give the classical nonmoment-functional antecedent. [Public text](https://www.imath.kiev.ua/~golub/ref2/The-Moment-Problem.pdf).
6. Christian Berg and J. P. R. Christensen. “Density questions in the classical theory of moments.” *Annales de l'Institut Fourier* **31**(3), 99–114, 1981. [DOI:10.5802/aif.840](https://doi.org/10.5802/aif.840); [full text](https://www.numdam.org/article/AIF_1981__31_3_99_0.pdf). Theorem 7 is the full-atom-deletion result used in Proposition 7.
7. Zenon Jan Jabłoński, Il Bong Jung and Jan Stochel. *A Non-hyponormal Operator Generating Stieltjes Moment Sequences*. 2011. [arXiv:1110.0249](https://arxiv.org/pdf/1110.0249), §2.1, especially the Krein extremal measure and its zero atom.
8. Markus Kuba and Alois Panholzer. *On Moment Sequences and Mixed Poisson Distributions*. 2014 author version. [Full text](https://www.dmg.tuwien.ac.at/kuba/preprintMomseq.pdf), Lemma 1. Its Hamburger Carleman formulation is distinguished from the Stieltjes transfer proved in Theorem 8.
9. Stefano Galatolo, Mathieu Hoyrup and Cristóbal Rojas. *Dynamics and Abstract Computability: Computing Invariant Measures*. [Author text](https://members.loria.fr/MHoyrup/computinvmeas.pdf), §2, especially Proposition 1, Remark 4 and Lemma 2.12 for effective compactness, singleton extraction and probability-measure spaces.
10. Mathieu Hoyrup and Cristóbal Rojas. *Computability of Probability Measures and Martin-Löf Randomness over Metric Spaces*. [Author text](https://members.loria.fr/MHoyrup/random_metric.pdf), especially §4.3 for effective integration.

Historical source-inspection records dated 10 October 2026 distinguish proof inheritance from fresh verification. The [tensor-realizability source note](https://github.com/theislampill/orthemology/blob/eb3cfed15f2b4462959d6e7345d23e27559bdeb6/research/t20-v6-20261012/sources/244fb0da0ea906a65baaf4324c817e5283c8d216d9e008164c02784ad4fb3161/SOURCE_CHECKS.md) reports reading seven hash-bound project inputs and parsed primary passages for Putinar–Schmüdgen Theorem 25 and Theorem 31/Corollary 32; the strictly determinate base premise of the latter remains distinct from ordinary determinacy, as explained in §5.4. The [coercive-square-positivity source note](https://github.com/theislampill/orthemology/blob/eb3cfed15f2b4462959d6e7345d23e27559bdeb6/research/t20-v6-20261012/sources/17b963ca916b0893f0e58fe4066a8381e8e7bfcd52c4fffce0dcd7a71f0e7213/coercive-square-positivity-20261010__SOURCE_CHECKS.md) records the compact-ideal, Hamburger, Haviland and nonmoment existence inputs, inherited scalar uniqueness, and unchanged predecessor bindings. Both distinguish participating proof development from classical mathematical inputs and limit their searches to targeted checks, not field-priority findings. These exact historical records preserve the reported inspection and input-checking provenance; this edition does not claim to have rerun those checks, reread the primary PDFs, visually verified their pages, or authenticated local PDF hashes. Their algebraic controls are not proofs of the imported representation theorems.

The [10 October 2026 independent review](https://github.com/theislampill/orthemology/blob/eb3cfed15f2b4462959d6e7345d23e27559bdeb6/research/t20-v6-20261012/sources/1428a820718c4ae109e17bdc6c42827ae9a4faea85c56041572736ecdaffbc96/REVIEW.md) reports PASS for the exact coercive-square-positivity proof `204f63e544b1afd9538230f95f8ebfbc613b9847c579dfb901de6d10e40ebb10`, after independently reconstructing the proposed central-Taylor/fibre route; this was not a blind review. It reports 761 author-checker checks and 394 independently written controls passing, parsed-primary-text inspection, and six predecessor proof/review files preserved and rechecked. These are historical reports, not executions or primary-source checks rerun for this edition. The controls supplement the universal proof assessment; they do not certify the imported representation theorems, the abstract Radon–Nikodym construction, or an infinite proof kernel.

The public Orthemology proofs cited in the text authenticate the particular statements and corrections consolidated here. They are linked at fixed historical editions so that the derivations can be compared without making historical file reconstruction part of ordinary reading. Full mathematical arguments are given above; the accompanying source-incorporation review distinguishes redundant prose from independently necessary formal, computational and review evidence.



[FORM] Orthemology, *Graded Representations, Witnessed Revision, and Inquiry Landscapes: A conditional mathematical extension of Orthemology*, version 1 research draft, 8 September 2026. [Exact public source][FORM]. Sections 1.1–1.4 develop its finite typed-record construction, degree-shift and contraction arguments, parity calculation and continuation boundaries. The source itself distinguishes these elementary conditional results from the production extractor, semantic interpretation and empirical comparison still needed for an application. The explicit history sum clarifies its infinite-event example. These finite record tensors are separate from the moment hierarchies studied in the rest of this chapter; neither construction completes the original unfinished N-person programme.

[activation-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/research-v6/type_collective/cumulative_damping_prose/ACTIVATION_BOUNDARY.md
[coercive-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/204f63e544b1afd9538230f95f8ebfbc613b9847c579dfb901de6d10e40ebb10/coercive-square-positivity-20261010__RESULT.md
[computed-separator-review-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/8e026e569b52b6495050111ce92a063291d298c6e496a13775c5fa222dc99ff6/COMPUTED_SEPARATOR_REVIEW.md
[computed-separator-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/b04978552464b25a93fe39c4a61ccf80dcf64bc04e17c23ff6fd6242667f1a20/RESULT.md
[coordinate-computation-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/862a4b005351c1f980e1daf2820d8d871fa16835d53029ce27941244d248915f/RESULT.md
[coordinate-counterexample-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/cafc520026c66f94442346ff308ed4e202d70e10be8963b8a24ad17bda4e1e0a/RESULT.md
[coordinate-diagnostic-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/5d0e97c5f4e50ac7981765292b6aa161076a4d0b6af7fbc46aa18e40bd89c2b2/DIAGNOSTIC.md
[countermodel-lean-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/7ebe9f1bc3b7e7e8d7fb966a5b0c82f7fa9a53d84e6d0887b260847fed1e443e/Countermodel.lean
[cumulative-review-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/6405258b6c2523f2e28d06d5cb9cb054fa876aa3744690856e79cc078dbd62ea/REVIEW.md
[cumulative-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/a530a5341497e3416345a7ec325e986a7e54f2c254954f80fd32f1f596e6244f/RESULT.md
[effective-escape-review-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/c4205f111e660f91a8f28f6987351af64f71dae95246c564055843e895132db4/REVIEW.md
[effective-escape-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/dbfb6e5190a12d943c4f2530350ad66760f1f093fe631b3c6884de5ab38d00d5/RESULT.md
[effective-law-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/9661eef2d88370d2d996e68f666777c6ac0ffb93155d102ec50873f155e91383/RESULT.md
[finite-prefix-review-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/477b75c8887e768f130b475f9e07516584e5780ce78f93d7a291c9fa0423d492/REVIEW.md
[finite-prefix-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/f7f06518e210b860502c0971aa9ad47a410198d84c519b149a49b953f67c242f/RESULT.md
[finite-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/03f027122c0a908f1f6bcfcc61951223ca1fca547d8599aac2aa3437e3c01a11/RESULT.md
[full-formal-review-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/e9f8ac99e4df6f23171028bcd3ef99eb562f69e2229e056ec3a13fbf3954ccec/REVIEW.md
[full-formal-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/d15611cd809d5aeeda80a124d1ef524b4ddf13f1b3fb1d55e2a51db49b6ecc97/RESULT.md
[hidden-boundary-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/12d3e23f4f01f934cce554503368ccc2755ad8cef9055c432380f7b6271abd3f/SHARP_HIDDEN_BOUNDARY.md
[hidden-persistence-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/cf9b6626b24329f8dd27d2ff2d78027ea4e222f45a6b7621209aa4d39b840fe3/RESULT.md
[moment-boundary-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/a0fa9117ff47df9f07133c1ed49c682c7c2e73d20881e83f3c242dfb3faeb9e3/RESULT.md
[nonmoment-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/08fdec67591a4a0639fa4ca721293bd8c480ec405dcd1a7c5a08d3244aa84c80/PROOF.md
[partial-control-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/047ec278a738cdc018b7118113afa93a8fa6d0aa1a315d33440f2aa0586a53ea/RESULT.md
[partial-sos-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/9f20a6b0125b98a659d87b0a3758630b4e3ded99ba376e1bf4fbcc31d49765db/GENERAL_SOS_BRIDGE.md
[scalar-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/c5aeeeed56b5bf5edfa9b87570249f142e3d1be9c06218d8007013c66f5eb688/RESULT.md
[signed-earlier-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/adbbea04d51ac90692d167c5d522fa4cda23558dcc2e093c6bcf76e24f3a3553/RESULT.md
[signed-review-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/a297237142d62fb1cb655dc08844103f60044fa4035cc865aa11fa94d8d5b2f8/REVIEW.md
[signed-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/2ac90188cc0cb17d3bb80f3ba63d9dfe62742db5919cf86d7001c7e0baf39e55/RESULT.md
[tensor-review-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/448ace340a04d56aaa26b1cab0d7f720dcda56c3fe1a37bdff76c8375c30ad07/tensor-realizability-independent-review-20261010__REVIEW.md
[tensor-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/449a28007af5a4d372d95be4d8f961a3ac577e723760f7a352327a05d4b6e17a/tensor-realizability-extension-20261010__RESULT.md
[valid-initial-escape-source]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/c6dc162591a6827b8ae09a3b0be902ee53573435ae5b4f4ecfb1fc66ed835ada/RESULT.md

[FORM]: https://github.com/theislampill/orthemology/blob/28679eaed33ee48cf0c5d15ba6dc3b27aac9067b/theory/lineages/h-formalisation/orthing_formalisation_v1.md

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored PR #40 owner-work reference definitions -->
[GUIDE105-G001]: https://github.com/theislampill/orthemology/blob/561b6bffea7af95a5eed767ba2e37d9dcc34f31e/research/t20-v6-20261012/sources/0174f088bc34d917efe251fb40e1bce4ad33f6896c14f08486edf360cce56fff/README.md
[GUIDE105-G018]: https://github.com/theislampill/orthemology/blob/561b6bffea7af95a5eed767ba2e37d9dcc34f31e/research/t20-v6-20261012/sources/2a154bdf328fece5f778af435e1df1b277d9c688b1380c8fba34587e1f38f21c/README.md
[GUIDE105-G057]: https://github.com/theislampill/orthemology/blob/561b6bffea7af95a5eed767ba2e37d9dcc34f31e/research/t20-v6-20261012/sources/91ed8c74c0d53f66af3f9e0fbdbab51910bc4be92d20e46e866a4434aabb0307/README.md
[GUIDE105-G059]: https://github.com/theislampill/orthemology/blob/561b6bffea7af95a5eed767ba2e37d9dcc34f31e/research/t20-v6-20261012/sources/98c88347b4bd9e4f2d09ad892b7d9f209ff2e93a43965d710596f39f127f5dd9/README.md
[GUIDE105-G079]: https://github.com/theislampill/orthemology/blob/561b6bffea7af95a5eed767ba2e37d9dcc34f31e/research/t20-v6-20261012/sources/d0b24497a9ddf2b34f91483b7ee7cfb61acf1ec2430c0aecb5b61c32239b392a/README.md
