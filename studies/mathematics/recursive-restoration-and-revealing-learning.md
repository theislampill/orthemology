# Recursive Restoration and Revealing Learning

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical packets.

[Studies Index](../README.md) · [Section Index](README.md) · Next: [Compiled Controllers and Irreversible Changes](compiled-controllers-and-irreversible-changes.md) →

---

### 7.12 Recursive restoration with zero observation probabilities

An observation of zero probability under a candidate can remove that candidate altogether. The actions permitted after this elimination may differ from those permitted before it. A useful controller must therefore preserve the observation that caused the change, interrupt an obsolete plan immediately, and account for the action that produced that observation. A recursive certificate supplies these obligations and a finite expected error budget. Its constructive proof uses the original probabilities of continuing observations; conditioning on continued survival would remove part of the information. [36–38]

#### The model and the recursive certificate

Let Θ,A,Y be nonempty finite sets of fixed hidden models, actions and observations. For every θ,a, the supplied law satisfies

```math
P_{\theta,a}(y)\ge0,\qquad
\sum_{y\in Y}P_{\theta,a}(y)=1.
```

An action is chosen before its observation. Conditional on the entire acquired history, the controller's private seed and the current action, the next observation has this fixed law. Thus the observations are fresh controlled acquisitions. Their laws may have zeros. Targets $`G_\theta\subseteq A`$ are fixed. A public menu $`\Gamma(B)\subseteq A`$ is supplied for each live model support $`B\subseteq\Theta`$; it may change nonmonotonically as the support shrinks. These probability, target and permission premises remain distinct.

For an action and its observed symbol, put

```math
B[a,y]=\{\eta\in B:P_{\eta,a}(y)>0\}.
```

Starting from a nonempty *B*<sub>0</sub>, a finite history determines its support by these successive updates. Call the history **feasible** when its resulting support is nonempty. It is **action-consistent** with a policy when every recorded action equals the policy's action at the preceding record. Legality will be required at every feasible action-consistent history, for every seed. It is not a claim about invented action fields or histories impossible under every initially live model.

Define a recursive certificate $`W(B)`$ by induction on $`|B|`$. The empty support is not certified. For nonempty *B*, each candidate $`\sigma\in B`$ must have a nonempty finite ordered action list v<sub>B,σ</sub> satisfying three requirements:

1. Every action in the list belongs to $`\Gamma(B)`$.
2. For every listed action *a* and every symbol *y*, if $`B[a,y]`$ is nonempty and strictly smaller than *B*, then $`W(B[a,y])`$ holds.
3. Either the list has a **progress witness**—some listed *a* and *y* with $`P_{\sigma,a}(y)>0`$ and $`B[a,y]\ne B`$—or it is **self-verifying among the live models**:

```math
\{a:a\text{ occurs in }v_{B,\sigma}\}\subseteq G_\sigma,
```

and every $`\eta\in B`$ whose full observation vectors agree with σ at every listed action accepts every action in the list.

The recursion refers only to smaller nonempty supports. A symbol impossible under every live model produces the empty set and does not require a certificate. The definition contains no successful-policy premise. Its universal continuation condition is stronger than finding one favorable exit. Action order and repeated occurrences will matter to the controller and its cost, even though acceptance and licensing depend only on which actions occur. [36]

The separate RecursiveWinningCertificate body must not be substituted silently for that positive-support definition: its filter retains nonnegative entries, while its following membership lemma requires strictly positive entries. A zero entry already separates the two. Its inductive witness and allowed-menu extraction preserve the displayed universal continuation premises, but do not repair this discrepancy or supply a policy or almost-sure conclusion. This is a source-local comparison, not a compiler result. [NEXT-CERT8-027](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2056d5dd23163a3bc08c5e7ac74d1d09fc83e5ba0e0cb10cfab751d6783488dc/RecursiveWinningCertificate.lean)


There is also a finite bottom-up test for this definition. After deciding smaller supports, retain precisely those actions in $`\Gamma(B)`$ for which every nonempty strict successor is certified. For each $`\sigma\in B`$, require either an available progress witness or a nonempty available action set that is self-verifying among *B*. This is equivalent to the list definition: a progress witness gives a singleton list; a self-verifying set can be listed in any fixed order. Conversely, each certified list supplies its progress witness or its underlying self-verifying set, and all its actions survive the continuation test. This is a combinatorial equivalence, without a policy-necessity conclusion. Equality and positivity of supplied exact probabilities are required operations; no general algorithm for comparing arbitrary represented real numbers follows. [36]

The rational winning-witness interface makes the finite certificate an option-valued output. A winning result supplies a returned deterministic action list for each live candidate; every returned list certifies table validity, candidate membership, nonemptiness, menu licensing, all nonempty proper-support continuations, and progress or live self-verification. Each such proper successor is classified winning by the same checker, using one less support fuel. Nonlive candidates return no witness. This is a source-level interface relative to the imported selection and correctness definitions, not a newly executed checker or a compiled infinite restoring policy. [NEXT-R6-056](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2571a21e9c7dfbad6919d4b17b910bea786efcc2cf0755f74c84555156211f23/RationalWinningWitness.lean)

For the self-verifying branch of this bottom-up test, let $`A_B`$
be the retained licensed actions after checking all strict successors.
Apply the greatest-set deletion calculation of §7.11 with rival
family $`B`$ and starting set $`G_\sigma\cap A_B`$. Its proof is
combinatorial: every self-verifying subset survives each contracting
iterate, and the final fixed point is itself self-verifying when
nonempty. It uses equality of supplied observation vectors, not
positivity of every symbol. Thus zero probabilities do not invalidate
this greatest-kernel subroutine. They do change the stochastic
necessity argument, which additionally needs the recursive exits
treated in §7.13. This is the explicit greatest-kernel step requested
by the support-elimination review [53].

The finite greatest-kernel calculation has two useful monotonicities. Keep the rival family and action universe fixed. Write fine(θ,η,a) and coarse(θ,η,a) for indistinguishability relations and suppose fine implies coarse at every action. Every support self-verifying for the coarse relation is then self-verifying for the fine relation: a rival agreeing in the finer sense on every action also agrees in the coarser sense and must already accept that support. Consequently the greatest coarse self-verifying kernel is contained in the greatest fine kernel. Likewise, enlarging every rival's target from Gη to G′η with Gη⊆G′η preserves every previously self-verifying support and enlarges the greatest kernel. These are combinatorial conclusions; for a fixed allowed menu they also apply to the intersected targets. They do not by themselves establish monotonicity of the whole recursive restoration problem when observation support updates, successor obligations or permission menus change. [N250-108]


#### One policy, with immediate interruption

Choose one witnessing list for every certified support and every live candidate, with a fixed tie rule. This is a finite collection of finite choices. At entry to a support *B*, reset the within-phase likelihoods to one. At each completed-plan boundary, choose a live candidate maximizing the likelihood of the observations acquired since this phase began, and load its list. During a plan, retain the remaining suffix rather than recomputing the plan after each observation.

After issuing each action *a* and acquiring *y*, perform the exact support update. If the support remains *B*, retain the acquired observation and continue the suffix. If it changes, preserve the action and observation in the public history, abandon the entire remaining suffix, enter $`B[a,y]`$, and reset the within-phase likelihoods there. A completed plan with unchanged support is followed by a new likelihood choice. Resetting a likelihood calculation does not erase the public record used to establish the new support or count physical actions.

The rule uses the supplied laws and acquired observations; it does not take the hidden true model as an input. It defines a deterministic history policy. It can ignore an arbitrary common private seed, so its existence holds for every common seed distribution. To make the policy total, give a fixed default response at infeasible or action-inconsistent records. The legality theorem does not cover those records; this choice of totalization need not match a source implementation's particular behavior there.

On every feasible consistent history, induction shows that the current support is certified. Continuing observations preserve the support and its licensed suffix; a strict nonempty successor is certified by requirement 2 and receives a new licensed plan. Every issued action therefore belongs to the current menu. Under a true $`\theta\in B_0`$, the next symbol has positive P<sub>θ,a</sub> probability almost surely, so the support retains θ at every time outside a single null event. Every strict change then lowers $`|B|-1`$, allowing at most $`|B_0|-1`$ changes.

The distinct RecursivePhaseExtraction body separates a useful support interface from its final rank obligation. It chooses a nonempty licensed plan for each winning support and candidate, substitutes a live initial candidate when needed, and uses a fallback phase only when the stopped support is not certified. On a positive-probability incomplete record retaining the true model, its displayed argument identifies the actual exit, obtains a nonempty winning successor and a strict subset of the old support. But phaseRank is then defined to be zero at every phase. The following strict-rank theorem therefore asks for 0<0 on any such admitted exit; strict decrease of support cardinality does not establish decrease of that constant function. This is a local definition/proof mismatch, not evidence that the positive-exit premises are impossible, a refutation of the ordinary support-cardinality rank, or an observed compiler failure. The stopped-support imports and the original source remain necessary and unchanged. [R134-005](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/df9277232046337e76d2bbd7e09f6b3dd4e193a02cebe1a2a5a8185adafc0647/RecursivePhaseExtraction.lean#L10-L54) [R134-005](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/df9277232046337e76d2bbd7e09f6b3dd4e193a02cebe1a2a5a8185adafc0647/RecursivePhaseExtraction.lean#L56-L92)

The exact RecursiveHistorySafety body has a different support chronology from the invariant just proved: historySupport returns its old value after every acquired pair instead of filtering by supportUpdate. Consequently it remains B₀ on all histories. Its LicensedTree definition and one-step advance theorem, however, correctly refer to supportUpdate after a positive receipt, and the final history induction decomposes membership as if the frozen historySupport had performed that filter. A model assigning zero probability to an acquired symbol is still present in the written historySupport, so membership there cannot supply the positive-probability premise used by that induction. The local first-exit tree and respawn interfaces remain distinguishable from this failed public-history connection. Their imports were not expanded or executed, and the displayed final licensing claim is not credited as a new validated theorem. [SUB-P21-155](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/6bd28c205dc355e0ce391204f0c01ef19beea8712c0ffb9414803624a527b2c1/RecursiveHistorySafety.lean#L14-L24) [SUB-P21-155](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/6bd28c205dc355e0ce391204f0c01ef19beea8712c0ffb9414803624a527b2c1/RecursiveHistorySafety.lean#L38-L98) [SUB-P21-155](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/6bd28c205dc355e0ce391204f0c01ef19beea8712c0ffb9414803624a527b2c1/RecursiveHistorySafety.lean#L103-L131)

This is a policy in the stated physical experiment. The probability of any consistent finite acquired history under θ is the product of its selected-action observation probabilities, obtained by induction from the conditional acquisition law. On an exit, that product includes the exit-triggering symbol; it is neither discarded nor renormalized. Finite-history probabilities determine the law on infinite histories. No extra law-equality or independent policy-realization premise is supplied. [37–38]

There are two invariants in this argument. A decreasing analysis rank
bounds how often phases can change; it does not alone prevent a removed
model from reappearing. For example, ranks $`2,1,0`$ and live sets
$`\{\theta,\lambda\},\{\theta,\eta\},\{\theta,\lambda\}`$ preserve the
true model and strictly decrease rank while reintroducing
$`\lambda`$. The actual update $`B[a,y]\subseteq B`$ rules this out:
induction makes every later support a subset of every earlier one.
Together with positive-probability retention of $`\theta`$, it gives
the support persistence used by the recursive proof. This is the
additional premise identified by the earlier generic-controller review
[53]. It says nothing about inclusion between permission menus:
$`\Gamma(B[a,y])`$ may differ nonmonotonically from $`\Gamma(B)`$,
which is why an exit must interrupt the old plan.

#### A survival-affinity estimate

Fix a certified support *B* and a live true model θ. For an action *a*, let

```math
S_B(a)=\{y:B[a,y]=B\},\qquad
\alpha_{B;\theta,\sigma}(a)=
 \sum_{y\in S_B(a)}
   \sqrt{P_{\theta,a}(y)P_{\sigma,a}(y)}.
```

For an ordered list $`v=(a_1,\ldots,a_\ell)`$, put

```math
c_{B;\theta,\sigma}(v)
 =\prod_{i=1}^{\ell}\alpha_{B;\theta,\sigma}(a_i).
```

This is the affinity of the two subprobability laws for completing the whole list without changing support. Each factor lies in $`[0,1]`$ by Cauchy–Schwarz and normalization. The full-row affinity equals one only when the two probability vectors agree: equality in Cauchy–Schwarz makes their square-root vectors proportional, and their unit norms make them equal.

A finite support block can also be represented on a common coordinate alphabet without revealing unused observations. Fix a finite action set A, a selected subset U, an observation filler y₀ and nonnegative normalized action laws p_a. For w∈Y^A define

\[
M_p^U(w)=\prod_{a\in A}b_{p,a}(w_a),\qquad
b_{p,a}(y)=
\begin{cases}
p_a(y),&a\in U,\\
\mathbf 1_{\{y_0\}}(y),&a\notin U.
\end{cases}
\]

Each coordinate has total mass one, so distributing the finite sum over coordinates proves that M_p^U is normalized. A nonfiller value at any unselected coordinate makes its mass zero. For two action-law families p,q, distributing the finite product and square roots gives

\[
\operatorname{aff}(M_p^U,M_q^U)
=\prod_{a\in U}\operatorname{aff}(p_a,q_a).
\]

The omitted coordinates contribute affinity one, not additional samples. If some selected action has different normalized rows, its affinity is strictly below one, while the other factors lie in [0,1], so the block affinity is strictly below one. Zeros in the rows are allowed. This is a law-encoding identity; binding it to an actual acquisition procedure still requires the fresh-feedback and causal-access argument. The ordered stopped lists above additionally retain multiplicity, first-exit truncation and the exit-triggering action; a finite-set encoding must not erase those distinctions. [N250-058]


Let $`b_{B,\theta}(\sigma)`$ be the number of occurrences in v<sub>B,σ</sub> that are outside G<sub>θ</sub>, counting multiplicity. If this number is positive, then

```math
c_{B;\theta,\sigma}(v_{B,\sigma})\lt{}1.
```

Indeed, suppose the certificate uses a progress witness at a listed action. Some positive σ probability lies outside $`S_B(a)`$, so the mass of its restricted row is strictly less than one. Cauchy–Schwarz then makes that action's affinity strictly less than one, and the entire product is strictly less than one. If the certificate instead uses self-verification, a plan containing an action bad under the live θ cannot have identical observation vectors under σ and θ at every listed action. At a differing action the full-row affinity is strictly less than one, hence so is the restricted affinity and the product.

The argument retains both possible sources of a strict deficit: distinguishable continuing laws and positive probability of leaving the support. It remains valid when some probabilities vanish. [37]

#### Finite expected error count in one phase

Until the first strict support change, let $`L_j(\eta)`$ denote the likelihood under a live model η of the acquired history at the start of plan *j*. Only completed continuing plans precede such a boundary. Their symbols have positive probability under every live model, so all these likelihoods are strictly positive.

For a fixed candidate σ, define

```math
R_j^\sigma=
 \mathbf 1\{\text{the phase is still active at boundary }j\}
 \sqrt{\frac{L_j(\sigma)}{L_j(\theta)}}.
```

After the phase exits, set this potential to zero forever. At its initial boundary it equals one. Given an active boundary and the chosen list *v*, summing over all complete continuing symbol strings gives the exact conditional identity

```math
\mathbb E_\theta[R_{j+1}^\sigma\mid\mathcal F_j]
 =R_j^\sigma\,c_{B;\theta,\sigma}(v).
```

For an exiting observation string the next potential is zero. For a continuing string, its true-model probability multiplies the square root of the likelihood ratio, producing the product of the square-root probability factors. Summing over its symbols yields the displayed product affinity. This calculation uses the unnormalized continuing mass. It does not condition the experiment on future survival.

For the candidate's own plan, abbreviate $`c_\sigma=c_{B;\theta,\sigma}(v_{B,\sigma})`$. If $`b_{B,\theta}(\sigma)>0`$, set $`\delta_\sigma=1-c_\sigma>0`$. Every other chosen plan has affinity at most one. When the chosen candidate is σ, likelihood maximization gives $`L_j(\sigma)\ge L_j(\theta)`$ and hence $`R_j^\sigma\ge1`$. Therefore

```math
\mathbb E_\theta R_{j+1}^\sigma
 \le \mathbb E_\theta R_j^\sigma
  -\delta_\sigma
      \Pr_\theta(\text{candidate }\sigma
                     \text{ is selected at boundary }j).
```

Telescope this inequality from the initial value one, retain the nonnegative terminal potential, and let the finite horizon grow. The expected number of selections of this candidate during the phase is at most $`1/\delta_\sigma`$.

A stopped execution of a plan incurs at most its full planned number of bad occurrences, including the action that triggered exit. Consequently the expected number of actual bad actions before the phase ends is bounded by

```math
C_{B,\theta}
 =\sum_{\substack{\sigma\in B\\ b_{B,\theta}(\sigma)>0}}
   \frac{b_{B,\theta}(\sigma)}
        {1-c_{B;\theta,\sigma}(v_{B,\sigma})}
 \lt{}\infty.
```

The direction of this charge comparison matters [53]. Saying that a
positive charge implies a bad planned block would still permit assigning
zero charge to every block. It would give no bound on executed errors.
Here the charge is instead the number of bad occurrences in the complete
plan. If the executed prefix has length $`e\le\ell`$, its count is

```math
\sum_{i=1}^{e}\mathbf 1\{a_i\notin G_\theta\}
 \le
\sum_{i=1}^{\ell}\mathbf 1\{a_i\notin G_\theta\}.
```

All discarded summands are nonnegative. The exit-producing action lies
in the executed prefix and is included on the left; repeated actions
are counted at each occurrence. Thus the charge actually dominates the
physical bad-action count. Positivity of a charge, correct candidate
selection and count domination are separate statements.

The conclusion also covers a phase that never exits. The proof neither assumes phase termination nor requires all candidates to be identified. It bounds precisely the actions that violate the true target. [37–38]

The finite transcript-tree form keeps the terminal affinity visible for nonnegative normalized rows K. Let $`m_\eta(h)`$ be the product of the actual selected-row probabilities along h, let $`A(h)=\sqrt{m_\theta(h)m_\sigma(h)}`$, and let $`F_n(h)`$ be the sum of these affinities at the leaves n selections later. Let $`C_n(h)`$ be the corresponding unnormalised true-model mass-weighted count of selections of σ. If the same causal selector is used in both trees and selecting σ implies $`m_\theta(h)\le m_\sigma(h)`$, then

```math
(1-\operatorname{aff}(K_{\theta,\sigma},K_{\sigma,\sigma}))C_n(h)
 +F_n(h)\le A(h).
```

The branch identity is $`\sum_y A((a,y)::h)=A(h)\operatorname{aff}(K_{\theta,a},K_{\sigma,a})`$. Induction uses this identity and the selector inequality only where σ is selected; it does not assume a conditional-expectation decrement. At the empty history, a strictly positive affinity deficit bounds every finite selection count by its reciprocal. For normalized rows, unequal rows give that deficit by the squared square-root-distance identity. The supremum bound on finite expected counts still needs the actual-law and monotone-count identification before it becomes an infinite-expectation statement. [Q250C-114]

The dependent-alphabet version permits each experiment a to have its own finite outcome type and each row to have mass at most one. It proves the same budget without normalising surviving rows. Its reciprocal conclusion explicitly assumes affinity less than one; normalization and mere row inequality are not silently imported into the subprobability statement. This is the relevant finite-tree interface for support-killed continuation mass, rather than a replacement law conditioned on survival. [Q250C-091]

The same raw affinity calculation constructs the local potential used in the general reset bound below. Fix a finite comparison-model set Θ. At phase p, each experiment label a∈Θ has its own finite outcome alphabet. Let K(p,η,a,y) be nonnegative and normalized for every model η, and let Q be the subprobability kernel obtained by setting its exit outcomes to zero. Use the same causal selector for every compared model. Write m_η(p,h) for its Q-history mass and

```math
H_\eta(p,h)=\sqrt{m_\theta(p,h)m_\eta(p,h)},
\qquad
V(p,h)=\sum_{\eta\in\Theta}w(p,\eta)H_\eta(p,h),
\quad w(p,\eta)\ge0.
```

Suppose the selected label a satisfies m_θ(p,h)≤m_a(p,h), and its real charge c(p,a) obeys

```math
c(p,a)\le w(p,a)
 \bigl(1-\operatorname{aff}(Q(p,\theta,a),Q(p,a,a))\bigr).
```

Each subprobability affinity is at most one. The child-affinity identity therefore gives

```math
\begin{aligned}
V(p,h)-\sum_yV(p,(a,y)::h)
 &=\sum_\eta w(p,\eta)H_\eta(p,h)
      \bigl(1-\operatorname{aff}(Q(p,\theta,a),Q(p,\eta,a))\bigr)\\
 &\ge w(p,a)m_\theta(p,h)
      \bigl(1-\operatorname{aff}(Q(p,\theta,a),Q(p,a,a))\bigr)\\
 &\ge c(p,a)m_\theta(p,h).
\end{aligned}
```

The middle step uses H_a(p,h)≥m_θ(p,h). Exit children have zero Q-mass and zero potential, so this is also the current-charge-plus-continuing-child inequality. At an empty local history, V(p,∅)=∑_ηw(p,η). A uniform bound C on these sums, invariant preservation on positive true-model exits, and strict decrease of a natural phase rank supply the generic guarded reset bound below. The local construction and that rank implication do not require a finite phase set when such a common cap is supplied. The coefficient inequality is a substantive hypothesis; an arbitrary choice of weights need not satisfy it. Real charges need not separately be nonnegative for this algebraic implication. [N250-073] [N250-074]

For the finite live-controller interface, require a live initial candidate in every phase and, for every live candidate's planned list, either a positive candidate-probability exit witness or live self-verification. Suppose the true model remains live and the rank decreases on every positive true-model exit. A nonnegative charge whose positivity implies a bad live candidate's plan has a strictly positive survival-affinity deficit. Taking its weight to be the charge divided by that deficit on true-live positive-charge phases, and zero outside those cases, discharges the displayed coefficient condition. A live likelihood maximizer supplies m_θ≤m_a. Finitely many phases and candidates then give a finite global cap. These premises do not require live sets to be nested: permanent exclusion of removed models remains a separate property of the support-update controller. [N250-072]

If the charge is specifically the full planned bad-occurrence count, the normalized full stopped kernel also generates the reset trajectory described below. Its actual finite-prefix expectation identity and the uniform bound imply that its integer planned charge is eventually zero almost surely. The resulting statement is eventual goodness of the selected **planned blocks at generated block-transition indices, including continuing blocks**. The abstract theorem does not require nonempty plans and supplies no physical-clock conclusion on its own. The existing executed-prefix domination, nonempty-record clock and acquired-history information arguments are the additional steps needed for actual physical actions. Merely knowing that a positive charge implies a bad plan would not establish that domination. These are written law and budget arguments, not new source-program or kernel execution receipts. [N250-071]

The distinct GeneratedLiveController body breaks precisely that charge alignment. It defines c(p,sigma)=0 for every phase and candidate, then obtains an eventual-zero natural-charge statement through the reset-cost and trajectory-expectation interfaces. For this c the conclusion is vacuous; it cannot be simplified into plannedBadCount(good,acts)=0 as the final step attempts. The positivity-implies-bad-plan premise is also vacuous at zero and cannot supply the missing converse. The normalized-law construction and the conditional cost-to-eventual-zero route remain separate useful interfaces, but these displayed bytes do not derive eventual good plans by that route. This is a source-local proof gap, not a counterexample to the correctly charged theorem or an observed compiler rejection. [NEXT250-Y25-159](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9d9b3eec813c3877dc6f07a999fe473f5c5861fa5f5ddcd36541085722badb60/GeneratedLiveController.lean#L46-L77) [NEXT250-Y25-159](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9d9b3eec813c3877dc6f07a999fe473f5c5861fa5f5ddcd36541085722badb60/GeneratedLiveController.lean#L78-L87)


#### Resetting likelihoods while retaining the probability of an exit

The phase proof above bounds actual errors directly. A complementary
identity explains the earlier source's generated-process calculation
[53]. It distinguishes an unnormalized history calculation from an
expectation under the actual probability law.

Write a controller state as $`x=(s,h)`$, with one of the finitely many public phases $`s`$ and
its within-phase acquired history $`h`$. A selected finite plan produces
a stopped observation record $`r`$ with probability
$`p_\theta(r\mid x)`$. These probabilities sum to one over all
continuing and exiting records. The shared update $`T(x,r)`$ either
extends the same phase history or enters a successor phase with empty
within-phase history. It retains the exit record when counting actual
actions, even though it resets the likelihood memory. The true
$`\theta`$ indexes the observation law used in the analysis, not the
selector or public update.

The transition kernel is

```math
K_\theta(x,x')
 =\sum_{\{r:T(x,r)=x'\}}p_\theta(r\mid x).
```

It is normalized on the countable state space of finite histories.
The generated trajectory law has finite-cylinder probabilities given
by products of these kernel entries from the declared initial state.
For a nonnegative finite current-state charge $`c_\theta(x)`$, put
$`V_0(x)=0`$ and

```math
V_{n+1}(x)
 =c_\theta(x)+\sum_r p_\theta(r\mid x)V_n(T(x,r)).
```

Backward integration, or induction on $`n`$ using those cylinder
probabilities, gives
$`V_n(x)=\mathbb E_{\theta,x}\sum_{j=0}^{n-1}c_\theta(X_j)`$.
Because the observation alphabet and each selected plan are finite, a
fixed finite horizon from one state has only finitely many possible
record sequences. With finite current-state charges, every $`V_n(x)`$
is therefore finite; no uniform bound over all states is needed for
this finite-horizon identity. [Q250C-124]

The convention charges states zero through $`n-1`$ for $`n`$
selections; it does not silently omit the initial selection or add a
terminal one.

The exact MarkovCharge variant does not use this current-state convention: pathCharge(c,a,n,x) sums c(x(a+i+1)), but its successor lemma and dynamic-programming recurrence charge c(x(a)) first. At n=1 the written path observable is c(x(a+1)), not c(x(a)). A deterministic transition from a unit-charge initial state to a zero-charge absorbing state gives expected written one-step path charge zero while markovExpectedCharge at horizon one is one. The later finite-cylinder projection similarly attempts to read one coordinate beyond its declared horizon. Measurability of the shifted sum does not identify these two costs. The ordinary backward-integration argument remains valid for a consistently indexed observable, but this exact body's expectation identity is not credited as freshly verified. [SUB-P21-215](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/76f3c7dd50de7b87b94ef944e8e702cdca1a9f895dedec479ffb369f92997abe/MarkovCharge.lean#L10-L32) [SUB-P21-215](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/76f3c7dd50de7b87b94ef944e8e702cdca1a9f895dedec479ffb369f92997abe/MarkovCharge.lean#L64-L121)

Let $`m_\theta(s,h)`$ be the true-model mass of the within-phase
history under its actually selected actions, with
$`m_\theta(s,\varnothing)=1`$. For a continuing record,
$`m_\theta(T(x,r))=m_\theta(x)p_\theta(r\mid x)`$.
For a reset record the successor's new local empty-history mass is
one. Define $`U_n(x)=m_\theta(x)V_n(x)`$. Multiplying the recurrence
therefore gives exactly

```math
\begin{aligned}
U_{n+1}(x)
={}&m_\theta(x)c_\theta(x)
 +\sum_{\text{continuing }r}U_n(T(x,r))\\
 &+\sum_{\text{reset }r}
       m_\theta(x)p_\theta(r\mid x)U_n(T(x,r)).
\end{aligned}
```

This is the unnormalized reset recurrence. It weights each
successor's reset-at-empty-history cost by the full exit mass.
There is no division by $`m_\theta(x)`$. If that mass is zero, every
continuing extension also has zero mass and every reset term carries
a zero prefactor, so the identity still holds. The equality is an
inductive relation between the two calculations, not an inference
from calling both of them a process.

On an actually continuing prefix, every observed symbol preserves the
current support. All survival indicators are therefore one, so the killed
and full likelihoods agree on that prefix; the killed calculation is zero
on an excluded continuation.

Conditioning a continuing observation on survival would replace
its original probability by a normalized value and would change this
recurrence. The partially revealing probe below displays the lost
information. With the actual generated law, a uniform finite bound
on the finite-prefix expected charges passes to the total charge by
monotone convergence. If charges are nonnegative integers, finite
total expectation implies finitely many positive charges almost
surely. A physical-action conclusion additionally needs the
stopped-prefix domination just proved, true-model retention along
positive exits, and the nonempty-block clock argument below.
This generic identity does not equate every historical implementation
with the particular policy of this section or supply a new kernel
execution receipt.

The final budget-to-eventuality step has an abstract form that needs no independence. For any measure μ and sets E_i, suppose one finite C≥0 bounds ∑_{i<n}μ(E_i) for every n. The nonnegative series is the supremum of these prefix sums, so ∑_iμ(E_i)≤C. The union of events after time N has measure at most the corresponding series tail, which tends to zero. Hence μ-almost every point belongs to only finitely many E_i. If the E_i are measurable, nonnegative integration also gives

```math
\int\sum_{i\ge0}\mathbf 1_{E_i}\,d\mu
 =\sum_{i\ge0}\mu(E_i).
```

Probability normalization of μ is unnecessary. To use a finite-tree bound, one must separately identify or bound the actual prefix event-measure sum by the tree cost, then bound that cost uniformly. This interface alone does not construct an infinite path law or prove its finite-cylinder contract; the generated-kernel construction above supplies those obligations in the controller application. [N250-069]


<a id="reset-budget-rank-and-full-exit-mass"></a>

The generic reset budget makes its hypotheses explicit. Let m(p,h) be the unnormalized continuing-history mass, r(p) a natural phase rank, and V(p,h)≥0 a local potential with V(p,∅)≤C for one C≥0. Suppose the current charge times m, plus the sum of V over continuing children, is at most V(p,h). Suppose also that every **positive true-model exit** strictly decreases r; no rank condition is needed on zero-mass branches. For the full-mass reset recurrence above, finite-horizon induction yields

```math
U_n(p,h)\le V(p,h)+r(p)C\,m(p,h),
\qquad
U_n(p,\varnothing)\le(r(p)+1)C.
```

At an exit the successor root bound is at most r(p)C and is multiplied by m(p,h)K_θ(p,a,y). At a continuing child the same rank term is multiplied by its continuing-history mass. Summing both kinds of branch uses the **full** normalized row, while the local-potential inequality pays the current charge. Thus no conditioning on the ultimately surviving phase enters the bound. The rank controls resets, not live-model exclusion or physical-action domination; those remain the separate invariants already stated. [Q250E-150]

The deterministic guard-deletion models separate three obligations hidden by a generic reset label. Both models assign probability one to observation True for either action. A single phase whose every selected action is bad and exits back to itself retains the true model but has no strict rank decrease; its literal bad count after n steps is n. In the two-phase example the first exit lowers rank from one to zero but deletes the true model: the first action is good, then the wrong singleton selects a bad action forever, giving max(0,n−1) bad actions. These formulas follow directly by induction on the displayed deterministic transitions, rather than extrapolating the requested checks at horizons zero through twenty. A separate off-live selector control makes the live-masked charge zero although one physically selected action is bad. Empty blocks also satisfy its self-verification predicate vacuously while performing no actions. Thus rank, truth retention, selector liveness and nonempty physical progress have distinct roles; none can be replaced by another's successful check. These are countermodels to deleted assumptions, not to the fully guarded theorem, and no test execution is claimed. [AFTER2134-S25-048](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/898298900c8ab28cb2a800be5f2eb691e5f022324ebb540e5a3cbe7622440434/test_guard_countermodels.py#L6-L56)

The same finite-horizon induction permits a state-dependent continuation reserve. Let m(p,h) be the continuing-history mass, V(p,h) a nonnegative local potential and D(p) a nonnegative reserve on an invariant family of phases. Assume that the local current-charge-plus-continuing-child inequality is paid by V, that every positive true-model exit preserves the invariant, and that each such exit to q satisfies

\[
V(q,\varnothing)+D(q)\le D(p).
\]

Then the full-mass reset recurrence satisfies

\[
U_n(p,h)\le V(p,h)+D(p)m(p,h).
\]

For an exit, induction bounds the successor at its empty local history by V(q,∅)+D(q), which is at most D(p); the term is multiplied by the original exit mass. For a continuing child, induction retains the local potential and scales the reserve by that child's continuing mass. Summing both kinds of reserve term uses the full normalized observation row and returns D(p)m(p,h). The remaining local terms are paid by the one-step inequality. Zero-mass exits contribute zero and need no fictitious successor witness. This real-valued recurrence theorem needs nonnegative V, D and kernel values; it does not separately assume nonnegative current charges. A physical nonnegative-cost application has that additional interpretation. [N250-055]

For a finite phase set with a directed admissible edge relation p→q and a natural rank strictly decreasing along every edge, fix real local charges c(p). Define the additive chain certificate by well-founded recursion:

\[
B(p)=c(p)+\max\bigl(\{0\}\cup\{B(q):p\to q\}\bigr).
\]

The zero baseline is present because strict rank excludes a self-edge. If c is nonnegative, so is B. Each successor budget lies below the displayed continuation term. If C≥0 bounds every local charge, strong induction on rank gives B(p)≤(rank(p)+1)C: each successor's rank plus one is at most rank(p).

More precisely, B is the least bound within the following additive certificate class. If W satisfies c(p)≤W(p) and c(p)+W(q)≤W(p) on every edge, then B(p)≤W(p). Inductively B(q)≤W(q); every successor term and the zero baseline are therefore at most W(p)−c(p), giving the claim. This leastness statement itself does not require nonnegative c or W. It compares certificates for the fixed graph and local charges, not statistical policies or possible observation schemes. The support-chain maximum below is the corresponding application-specific construction, and its warning against a globally optimal cost claim remains in force. [N250-055]

The distinct AcyclicPhaseBudget variant retains the chain-budget recursion and its certificate-class leastness argument, but its continuation-bound proof writes a stronger child inequality with zero in place of D(p) in the reserve term. That inequality is not implied by the stated assumptions. For a deterministic exit from p to q with zero current charge and potential at p, unit root potential and unit charge at q, D(p)=1 and D(q)=0 pay the permitted exit, yet the successor cost is one rather than at most zero. The later sum in the same proof uses D(p) again. This local discrepancy leaves the ordinary reserve argument above intact but prevents treating this exact proof text as a validated provider of it. The separate well-founded chain construction still concerns the fixed graph's additive certificate class, not optimality among statistical controllers; no source was executed. [SUB-P21-060](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/59530e564eb2707a5297188b4b638a47b760b44a84584e69c72c6005c83c11a8/AcyclicPhaseBudget.lean#L15-L80) [SUB-P21-060](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/59530e564eb2707a5297188b4b638a47b760b44a84584e69c72c6005c83c11a8/AcyclicPhaseBudget.lean#L87-L166)

Another AcyclicPhaseBudget variant changes the chain certificate itself: phaseChainBudget adds literal zero to the maximum of successor budgets, although phaseChainBudget_eq immediately identifies that result with phaseCost(p) plus the same continuation term. At a terminal phase with phaseCost(p)=1, the displayed recursion gives zero while the stated equation gives one. Rank decrease ensures termination but does not restore the missing local charge. This is separate from the earlier variant’s zero-reserve child inequality: the present continuation-bound proof retains D(p) in that child term. The subsequent chain proofs invoke the mismatched equation and cannot be credited as a validated additive-cost certificate for this exact definition. This is a source-text discrepancy, not an observed compiler failure. [NEXT250-F25-000](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7df95be5955dfeb594c28ed1c9a6882795e513b1bded82cee133983cb2fc7280/AcyclicPhaseBudget.lean#L15-L79) [NEXT250-F25-000](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/7df95be5955dfeb594c28ed1c9a6882795e513b1bded82cee133983cb2fc7280/AcyclicPhaseBudget.lean#L85-L166)

A further AcyclicPhaseBudget body reverses the edge in the recursive chain definition: its recursive call is selected by edge(q,p), while the declared rank premise and the following continuation budget use edge(p,q). The written decrease proof applies hRank(p,q) to the former witness, and phaseChainBudget_eq identifies the incoming-edge expression with the outgoing-edge one without an additional relation hypothesis. A rank decreasing along outgoing edges does not justify recursion in the opposite direction. This discrepancy is distinct from removing the local charge or continuation reserve: both are present here. The earlier full-mass continuation bound remains separately stated under its nonnegative potentials, normalized kernel, invariant and positive-exit budget premises. No source execution, repaired definition or validated chain certificate is supplied by this inspection. [T33-073](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f0a56f3ffd0d97b7faa2c451cfecbdee6138846d62c8ff7107410eabedc6efa4/AcyclicPhaseBudget.lean#L15-L79) [T33-073](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f0a56f3ffd0d97b7faa2c451cfecbdee6138846d62c8ff7107410eabedc6efa4/AcyclicPhaseBudget.lean#L85-L103) [T33-073](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f0a56f3ffd0d97b7faa2c451cfecbdee6138846d62c8ff7107410eabedc6efa4/AcyclicPhaseBudget.lean#L120-L166)

The selected ChainHellingerBudget specialization has a different missing-charge defect. recursiveHellingerWeight divides literal zero by the survival-affinity deficit when a live phase has positive bad charge, and is zero otherwise. Its final reset-cost proof nevertheless asks that positive charge be bounded by this weight times the deficit; even after proving the deficit strictly positive and cancelling it, the right side is zero. Thus this exact specialization does not supply its claimed charge budget. The earlier generic chain bound remains a separate conditional argument requiring nonnegative normalized kernels and weights, rank-decreasing positive exits preserving the invariant, an MLE comparison and the local charge-versus-deficit inequality, starting in the invariant at an arbitrary finite horizon and empty history. The displayed recursive exits retain their positive-mass incomplete-stop and live-model conditions. No repaired numerator, imported chain validation or observed compiler failure is inferred. [L34-109](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/faa20439c126508bd6d260c4e69d1cb9ca03ac70852beb136bf6d486d191d91f/ChainHellingerBudget.lean#L15-L78) [L34-109](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/faa20439c126508bd6d260c4e69d1cb9ca03ac70852beb136bf6d486d191d91f/ChainHellingerBudget.lean#L87-L106) [L34-109](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/faa20439c126508bd6d260c4e69d1cb9ca03ac70852beb136bf6d486d191d91f/ChainHellingerBudget.lean#L153-L193)

A supplied continuation reserve also has a conditional finite-prefix form. Use the local potential V(p,h) and true-model mass m(p,h) just described. On invariant phases suppose the current charge times m plus the continuing-child V values is at most V(p,h), and every positive true-model exit to q satisfies V(q,∅)+D(q)≤D(p). Define Ψ(p,h)=V(p,h)/m(p,h)+D(p) when m(p,h)>0, and Ψ(p,h)=0 otherwise. For any invariant state x with positive mass, under the original normalized observation row,

    c(x) + Σ_y K_θ(y|x) Ψ(T(x,y)) ≤ Ψ(x).

For a positive-probability continuation the new mass is m(x)K_θ(y|x), so multiplication by its observation probability cancels the corresponding denominator. For a positive exit the successor mass is one and the reserve inequality applies. A zero-probability branch contributes zero; nonnegativity of V handles its unused local-potential term. Divide the local step inequality by the positive predecessor mass and sum using normalization. This is conditioning on an acquired finite prefix, not on never exiting. Nonnegative D makes Ψ nonnegative; the displayed algebraic drift itself does not require a sign assumption on D or the current real charge. Existence of V,D and the local/exit inequalities remains a hypothesis, not a consequence of normalization. [N250-079]

The positive-mass guard cannot be erased. In a two-phase control, every observation exits from the initial phase to a zero-cost terminal phase. Give the initial empty history potential one, every nonempty killed history potential zero, and continuation reserve zero. The original observation row is normalized; the unnormalized local drift and exit allowance hold at every history. But an impossible nonempty initial-phase history has killed mass zero while its next charge is still one. Defining its normalized potential to be zero would make an unguarded normalized drift demand $1\le0$. This countercontrol leaves the zero-mass-valid unnormalized recurrence intact. It is a written source example, not a new execution result. [N250-114]


`ResetLaw` proves that the full finite tree has total leaf mass m(p,h), and that leaf-weighted accumulated cost equals U_n(p,h) plus the pre-existing accumulated charge times m(p,h). `ResetTrajectory` separately constructs a normalized reset kernel and an infinite Ionescu–Tulcea trajectory with the prescribed finite causal compositions. These are the finite-tree and law-construction providers for the expectation argument above, rather than an assumption that two objects called a process have identical laws. [Q250E-151] [Q250E-152]

[Q250E-150]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/d482ed24b70fa4501eefcd7878a7889af7b8f3fbf31f8c6de60b77ebffa758b1/ResetBudget.lean
[Q250E-151]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/f76f752f31565baa5262aa4aafcf21a7f3722d1f74c9681fe6d8a2a50bb02d12/ResetLaw.lean
[Q250E-152]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/c1bae278764e20b67382204474b62e8bba769463f812d5adfc2086b85b303f68/ResetTrajectory.lean

#### The complete physical-time guarantee

Define a finite bound by induction on support size:

```math
D_{B,\theta}
 =C_{B,\theta}
  +\max\Bigl(
      \{0\}\cup
      \{D_{B',\theta}:
          \theta\in B'\subsetneq B,\ W(B')\}
    \Bigr).
```

The maximum ranges over finitely many smaller certified supports. The bound is attached to the chosen witnesses; it is not an optimal cost claim.

For the same fixed finite phase-plan family, the maximum can be restricted to its potential positive-probability exits. Fix the true model θ for the analysis. Put p→_θq when θ is live in p and there are an experiment label a and an incomplete stopped record y with positive full stopped probability under θ whose public successor is q. This relation includes every such label and record in the declared total phase-plan family. It need not certify that a particular history makes the likelihood selector choose that label. The graph describes possible exits of the family, not an observed sample path or a graph supplied to the controller. Positive-exit invariant preservation and the natural rank make it acyclic. [N250-065]

Let c_p=∑_ηw(p,η) be the local nonnegative phase charge from the weighted estimate. Define

```math
D^{\mathrm{exit}}_{p,\theta}
 =c_p+\max\bigl(\{0\}\cup
       \{D^{\mathrm{exit}}_{q,\theta}:p\to_\theta q\}\bigr).
```

The full-mass induction now charges a successor only through an edge of this graph. Its continuation reserve is the displayed maximum; every positive exit's successor budget is at most that reserve. Continuing children retain the local potential, and the full normalized row pays the reserve exactly as in the reset recurrence. This bounds every reset horizon by D^exit at its initial phase. Induction on rank also gives

```math
D^{\mathrm{exit}}_{p,\theta}
 \le (r(p)+1)\sum_q c_q.
```

In the recursive support specialization, use the same fixed witnesses and local charges as in D_{B,θ}. Every potential positive exit leads to a smaller certified support containing θ, so induction on support size gives D^exit_{B,θ}≤D_{B,θ}. This comparison is an ordinary consequence of the two recurrences with those shared choices; it is not a claim that arbitrary historical implementations use the same phase family. General state-dependent continuation reserves and leastness within an additive-certificate class remain distinct from this kernel-induced choice of graph. [N250-065]

The recorded-block and physical-clock transfer proved below applies to this refined reset bound. Thus the specified recursive physical law has expected total bad-action count at most D^exit, every deterministic physical-time prefix has the same expectation bound, and for integer k≥1 the count tail is at most D^exit/k. The total bad count is finite almost surely. θ may index this analysis bound without entering the policy. The graph maximum is neither an optimal-policy cost nor a tail bound on the time of the final error. No fresh execution or stronger nonanticipation claim for a historical completed-record decoder follows. [N250-066]


**Theorem (recursive constructive restoration).** If $`W(B_0)`$ holds, the single policy just constructed is licensed on every feasible action-consistent finite history, for every seed. Under each $`\theta\in B_0`$, its total number N<sub>bad</sub> of physical actions outside G<sub>θ</sub> satisfies

```math
\mathbb E_\theta N_{\mathrm{bad}}\le D_{B_0,\theta}\lt{}\infty,
\qquad
\Pr_\theta(N_{\mathrm{bad}}\ge k)
 \le \frac{D_{B_0,\theta}}{k}
 \quad(k\ge1).
```

In particular, almost surely all sufficiently late physical actions belong to G<sub>θ</sub>.

**Proof.** The phase estimate holds conditionally after every actual finite entry history: future acquisitions have the stipulated conditional laws, and within-phase likelihoods restart at one. At a first support exit, the new nonempty support contains the true model and is certified. Induction on support size bounds the conditional future cost by its $`D_{B',\theta}`$. Summing over the countably many possible finite exit records, and adding the current phase's bound, proves the stated D<sub>B,θ</sub> inequality. A phase with no exit contributes no later phase. This argument conditions at actual observed entries and exits, not at the unobservable last error or on never exiting again.

For clarity, let *e*<sub>*j*</sub> be the number of actions actually executed in stopped plan *j*. Every loaded plan is nonempty, and an immediate exit still executes one action. Thus

```math
1\le e_j\le |v_j|,\qquad
T_0=0,\qquad T_{j+1}=T_j+e_j.
```

These intervals cover the physical action clock and *T*<sub>*j*</sub> tends to infinity. The old suffix contributes no executed actions. The initial controller state has no completed-action record and is not counted as a block. Every later block contains its actual exit action when present. Summing block charges therefore counts all physical bad actions exactly; domination by the full planned charge supplies the bound already proved.

The underlying cost identity is pathwise and permits some empty blocks. For a sequence b_n of finite executed lists, let T_n=Σ_{j<n}|b_j| and assume T_n tends to infinity. The map (n,i)↦T_n+i, for 0≤i<|b_n|, is a bijection from actual block positions to physical times: empty blocks contribute no positions, and unbounded total length covers every time. Thus for any nonnegative extended-real action cost c,

    Σ_{t≥0} c(flatten(b)_t) = Σ_{n≥0} Σ_{i<|b_n|} c(b_n[i]).

This is an equality even if both sides are infinite, obtained by reindexing a nonnegative series. It establishes neither a finite budget nor action-time nonanticipation. The source's displayed equality for its total fallback decoder uses the stronger assumption that every block is nonempty; unbounded length alone is not asserted to validate that decoder on every sequence. The concrete stopped blocks above satisfy the stronger condition on their stated probability-one event. [N250-081]

The least-crossing decoder also distinguishes an action-index locality bound from the weaker existence of a flattening. Write T_k=Σ_{j<k}|b_j| and, when T_k is unbounded, choose the unique nonempty block k with T_k≤t<T_{k+1}, returning its element at offset t−T_k. If every block is nonempty then T_k≥k, so k≤t and the first t+1 blocks determine the action at time t; arbitrary changes to later blocks cannot change it. With empty blocks permitted, unbounded cumulative length still gives a unique crossing but not that index bound. For any integer r≥2, let b_k=(1) when r divides k and let it be empty otherwise. Physical time t then lies in block rt, which exceeds t for t>0. The all-empty sequence has no crossing at time zero. Finally, if every block from index n onward contains only good actions, every physical time t≥T_n lies in a block of index at least n and is good. These pathwise implications explain the finite controls without treating their enumeration as a general proof or equating a block-prefix dependency with stochastic nonanticipation. [AFTER2634-SIXTH25-131](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d96f87719a5502a4d90bd74bbb130d99cd714d5f925e96483ed7cfea2fe4eee4/check_finite.py#L5-L39)

Two exact cost-transfer bodies introduce different record shifts. PhysicalCostConservation states the correct offset lemma at T_n+i but defines its claimed position bijection using T_(n+1)+i. With every block a singleton, the latter map is n↦n+1 and misses physical time zero; the inverse formula and flattening lemma still use T_n. Thus its reindexing does not establish the displayed total-cost equality. RecursivePhysicalBudget has a separate local mismatch: its decoder proof uses the nonempty post-initial blocks x(n+1), while the claimed right-hand cost sum starts at x(n+2), skipping the first such block. The written simplification does not supply that shifted equality, and its physical expectation, finite-horizon and count-tail consequences depend on it. The earlier recorded-charge bound and the definition of the recorded-law pushforward remain distinct interfaces, not an equality with the separate seeded action law. Import names alone do not establish that these two retained bodies are actual dependencies of one another. These are source-text diagnoses, with no new compiler result or change to the ordinary unshifted conservation proof above. [A1000-S33-057](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ebe4fa7a89d0b1d8244462a35ca2f12d8f9bc349e5a1c1e666e7aeaa215b2a7c/PhysicalCostConservation.lean#L11-L58) [A1000-S33-057](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ebe4fa7a89d0b1d8244462a35ca2f12d8f9bc349e5a1c1e666e7aeaa215b2a7c/PhysicalCostConservation.lean#L70-L91) [A1000-S33-064](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ee6d8091e7d4455655406e239923a6693deff9ea8a3db6cf33e52b781d8bacd9/RecursivePhysicalBudget.lean#L54-L114) [A1000-S33-064](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ee6d8091e7d4455655406e239923a6693deff9ea8a3db6cf33e52b781d8bacd9/RecursivePhysicalBudget.lean#L119-L178)

The retained RecursivePhysicalDecoder body has an explicit indexing discrepancy at this transfer: recursivePhysicalAction is defined from the records x(n), while the eventual-good proof's blocks and the measurable decoder supplied later use x(n+1). Its nonempty theorem applies to the latter, post-initial records. The displayed proof therefore needs that exact record shift reconciled; it does not establish that including the initial empty record satisfies the decoder's nonempty-block contract. [Exact retained source](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/1a927bf75b4f6dc804b546e647e34a9bfe8c4f22aa736d53da260538110cb689/RecursivePhysicalDecoder.lean)

The separate RecursivePhysicalBudget body has an action-charge polarity discrepancy. Its comment describes one unit per actually executed target-bad action, but badActionCost(G,a) is defined as 1 when a belongs to G and 0 otherwise. That literal function counts good-set membership rather than actions outside the target-good set. The following list-cost identity and physical-law bounds are presented as bad-count transfer, and the earlier positive-charge premise explicitly requires a plan not contained in good(θ); those meanings cannot be identified by the displayed definition. The written route still distinguishes a finite-horizon reset budget, executed-prefix domination, post-initial record flattening, measurable law pushforward and a C/k count tail. The transfers that identify this action charge with the intended bad count need the charge aligned first. The count tail is not a last-error-time bound, and no equality with the separate seeded actionLaw is asserted. These are exact-body limitations, not a new compiler result or a claim that its unexpanded imports are the other retained variants. [R134-015](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e1a30f6c0303783affeff45c83a4fe76f2b935962b22612567e736b6c70ad0e2/RecursivePhysicalBudget.lean#L13-L46) [R134-015](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e1a30f6c0303783affeff45c83a4fe76f2b935962b22612567e736b6c70ad0e2/RecursivePhysicalBudget.lean#L54-L114) [R134-015](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e1a30f6c0303783affeff45c83a4fe76f2b935962b22612567e736b6c70ad0e2/RecursivePhysicalBudget.lean#L119-L178)


Markov's inequality gives the count tail. Finite expectation of this nonnegative extended integer count implies that it is finite almost surely. A finite set of bad physical times has a finite maximum, which proves eventual target goodness. The controller continues to issue actions; no finite zero-error stopping declaration or observable final-error certificate follows. $`\square`$

The source's canonical policy theorem has this finite expected physical-cost interface. The ordinary proof above supplies a direct phase calculation and the displayed support-chain bound; it is not a fresh execution of the source's formal development or a claim that two historical implementations have identical whole-state laws. [38]

The preceding phase proof is one application of a general acquired-history drift principle. Fix a deterministic policy f on finite histories and nonnegative normalized finite observation laws P_a. Start a history PMF μ₀ at the empty record. From h, draw y with law P_{f(h)} and append (f(h),y); let μ_{n+1} be the resulting mixture over μ_n. Induction gives mass zero unless h has length n and is action-consistent, and otherwise gives the product of its acquired observation probabilities. The joint-history identity already established in Information and Inquiry, §9.9, therefore identifies μ_n with the original canonical experiment's n-step history marginal. A policy ignoring its common private seed has this same marginal for every probability law of that seed. This uses the actual acquired-law identity, not an assumption that equally named processes coincide. [N250-061] [N250-060]

The distinct CanonicalHistoryPMF variant drops that action-consistency guard from historyPMF_apply, keeping only the length test. Its own one-step equation still makes the mass zero unless the recorded action equals the policy at the preceding history. With two actions, a policy constantly choosing false and one certain observation, a forged one-step true-action history therefore has mass zero although the displayed unguarded product is one. The subsequent proof still splits action compatibility, so it does not justify the changed statement. The independently stated PMF-mean algebra does not repair this missing guard, and this inspection reports no execution or imported dependency validation. [AF750-Q4-163](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cb09f7df7677288f979d1cb4fbd66db813579815de49cb74f3e1590d9652d2a1/CanonicalHistoryPMF.lean#L62-L99) [AF750-Q4-163](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cb09f7df7677288f979d1cb4fbd66db813579815de49cb74f3e1590d9652d2a1/CanonicalHistoryPMF.lean#L101-L140)

Let c(a) and V(h) take values in the nonnegative extended reals. Suppose I holds at the empty history, is preserved whenever P_{f(h)}(y)>0, and implies the one-step inequality

\[
c(f(h))+\sum_y P_{f(h)}(y)V(h\mathbin{\frown}(f(h),y))\le V(h).
\]

Induction on μ_n places I on its positive-mass support. Expanding the next-step mixture then proves

\[
\mathbb E\!\left[\sum_{t<n}c(a_t)+V(H_n)\right]
\le V(\varnothing).
\]

The accumulated history cost is exactly the physical prefix cost, because the action stored in the newly appended pair is the action just issued. Dropping the nonnegative terminal potential and taking monotone limits yields

\[
\mathbb E\sum_{t\ge0}c(a_t)\le V(\varnothing)
\]

in the original canonical action law. Neither an optional-stopping argument nor a uniform pointwise path bound is required. A finite numerical conclusion requires V(∅)<∞; an arbitrary extended-real potential does not supply it. If I also implies f(h)∈D for one fixed action set D, take c=1 outside D and V=0. The expected total bad cost is zero, so almost every action path lies in D at every time. Fixing any seed r of a measurable shared policy gives the same conclusion for its Dirac-r law by applying this argument to f(h)=π(r,h). No conclusion about its other seeds follows. [N250-060] [N250-062]

A finite causal action tree supplies one systematic way to build such a potential. A shared, model-independent total spawning function assigns to every macro-state q an action-bearing node (label, observation-indexed children), not a leaf-only tree. Its erased label specifies the next physical action, which is issued before the observation chooses a residual subtree. A leaf records a macro-state q and resets directly to that state's specified action-bearing spawned node. Replay of the acquired history reconstructs the next node without reading a future observation. Labels may contain additional public state and be mapped to physical actions. Stored action fields do not validate forged histories: the probability argument still uses actual action-consistent histories. [N250-063] [N250-064]

For a real nonnegative terminal certificate F(q), define a leaf's value as F(q), and an action node's value as its real nonnegative action cost plus the P-weighted values of its children. Require the macro invariant only on leaves reached along positive observation branches. Suppose the tree rooted at the spawned node of every invariant macro-state is valid and has root value at most F(q). At a residual action node, replacing a positively reached leaf's terminal value by the value of its action-bearing spawned node cannot increase the one-step continuation value; zero-probability children contribute zero. The value of the replayed residual node, embedded into the nonnegative extended reals, consequently satisfies the history drift inequality. At initial invariant state q₀ this proves

\[
\mathbb E\sum_{t\ge0}c(a_t)\le F(q_0)<\infty
\]

for the constructed seed-ignoring policy in the original canonical action law. The certificate is real-valued and nonnegative; its existence and spawn inequalities are substantive hypotheses. Analysis costs, laws and potentials may be indexed by the true model, but the public spawned policy must remain the same policy in the comparison. [N250-063] [N250-064]

For an ordered stopped plan, unfolding the tree value gives exactly the stopped-record expectation of the cost of the executed prefix plus F at the recorded terminal state. It includes the action producing exit and excludes the abandoned suffix. This equality uses normalization; the further inequality replacing executed cost by full planned cost uses nonnegative action costs and stopped masses. This general tree certificate packages the existing physical-prefix accounting rather than weakening its chronology or importing the completed-episode measurability shortcut rejected below. These are source-backed algebraic and law arguments, not new execution or kernel receipts. [N250-063]

The selected CausalActionTree variant separates that value algebra from a broken continuation step. When the observed child is another node, advance returns the old state s rather than the child node; its validity and one-step drift arguments subsequently reason as if the child were selected. For a deterministic root with cost 1 leading to a zero-cost child and terminal value 0, the root value is 1. Keeping the root as continuation makes the proposed step inequality require 1+1≤1. The stopped-tree expansion and its executed-prefix sum can still be considered separately, but they do not repair the replay/drift bridge for this advance. No target execution or failure of a differently bound tree controller is inferred. [A750-T50-117](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c4d758744a55b8420292df855f40734e45d457d3e6a869cc1b9fffd7e0a8da1e/CausalActionTree.lean#L12-L55) [A750-T50-117](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c4d758744a55b8420292df855f40734e45d457d3e6a869cc1b9fffd7e0a8da1e/CausalActionTree.lean#L62-L130) [A750-T50-117](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c4d758744a55b8420292df855f40734e45d457d3e6a869cc1b9fffd7e0a8da1e/CausalActionTree.lean#L132-L201)

The selected CausalActionTree body chooses the observed child correctly but removes its action charge from treeValue: a node is assigned literal0 plus the weighted child values. Its one-step inequality still charges c(a), and its stopped-tree expansion later rewrites the same node as c(a) plus the continuation. With one action and observation, unit transition probability, c(a)=1 and terminal value0, the written one-node value is0 while that claimed executed-cost expansion is1. The causal stopped-prefix constructor and its positive-mass validity do not restore the omitted cost. This is a source-definition discrepancy, not an executed test or a defect inferred for every tree controller, and the separate imported likelihood and stopping interfaces remain unverified here. [L34-122](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe8a768ad5e1401eb4bc8035172fbc44a5a5e5dff53c44de9fd59122e409a986/CausalActionTree.lean#L21-L32) [L34-122](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe8a768ad5e1401eb4bc8035172fbc44a5a5e5dff53c44de9fd59122e409a986/CausalActionTree.lean#L62-L127) [L34-122](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe8a768ad5e1401eb4bc8035172fbc44a5a5e5dff53c44de9fd59122e409a986/CausalActionTree.lean#L132-L201)

For the source's recursive causal policy, the one-step certificate is derived from the chosen recursive witnesses rather than supplied as an additional assumption. A macro-state consists of a certified support p and its acquired continuing-plan history h. Its valid-state condition says that the true model θ is still in p and its continuing-history mass m_θ(p,h) is positive. This holds at the empty initial history. A positive completed outcome multiplies that mass by a positive observation-record probability. A positive exit retains θ in the exact smaller support and restarts the local history at mass one. Impossible outcomes need no true-model invariant. [N250-091] [N250-093]

Let Φ_θ(p,h) be the weighted sum of square-root products of the true and candidate continuing-history masses, with the guarded bad-count/survival-deficit weights, and let R_θ(p) be the continuation reserve from the potential positive-exit graph. On valid states the macro potential is Φ_θ(p,h)/m_θ(p,h)+R_θ(p). Live likelihood maximization and the recursive progress-or-self-verification witness give the local charge inequality; the chain reserve pays each positive exit. Thus the full normalized stopped-record law satisfies: full planned bad count plus expected successor macro potential is at most the current macro potential. At an empty history, this potential equals the recursive exit-chain budget. The true model indexes this analysis, not the policy. [N250-091]

Expand each stopped plan into a tree that issues one action before branching on its acquired observation, and respawn at a completion or exit leaf. The expected cost of the executed prefix plus its leaf potential is no greater than the full planned charge plus that same expected potential. The preceding inequality therefore supplies the tree certificate for the shared history-only policy directly in the canonical action law. Together with the separately proved licence invariant, this gives one measurable seed-ignoring policy licensed at every feasible action-consistent history, whose expected total bad-action count is bounded by its chain potential for every initially live model. No extra rank, drift, representation or law-equality premise is requested from the caller. [N250-087] [N250-089] [N250-086]

This canonical route is distinct from defining a physical law by pushing the recorded trajectory through its decoder. That recorded route has its own total-cost bound; its definition does not assert equality with the canonical action law. The canonical construction obtains its bound directly, so it does not need that equality or the invalid inference from completed-record measurability to physical-time nonanticipation. Neither route supplies a new execution receipt. [N250-094] [N250-095] [N250-087]

The distinct ChainPhysicalBudget body preserves a useful conditional transfer: any supplied uniform reset-cost bound C yields expected total decoded physical bad-action cost at most ofReal(C), using executed-prefix domination and the post-record identity. Its named total-chain endpoint, however, displays ofReal(0) and applies that transfer with the imported recursive_resetCost_le_chainBudget declaration, without displaying a zero-budget premise or a local proof that the chain budget vanishes. The later finite-prefix, count-tail and almost-sure-finiteness declarations depend on that endpoint. The general transfer alone therefore does not earn the strengthened zero bound. This is a bounded local proof obligation, not a claim about the unread imported theorem's exact type, an observed compiler failure, or a defect in the separately bound positive chain-potential construction. [NEXT250-V25-108](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/940f6daa1479ac06e461da576e92c3dda183141e5ef7cca9b7f4dc0264f290e4/ChainPhysicalBudget.lean#L11-L41) [NEXT250-V25-108](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/940f6daa1479ac06e461da576e92c3dda183141e5ef7cca9b7f4dc0264f290e4/ChainPhysicalBudget.lean#L46-L67) [NEXT250-V25-108](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/940f6daa1479ac06e461da576e92c3dda183141e5ef7cca9b7f4dc0264f290e4/ChainPhysicalBudget.lean#L69-L93)


#### Completed episode records and the information available at an action

The last step has two different obligations: reconstruct the physical
action stream correctly, and show that its decisions use only information
available at their physical times. The staged source review [53]
separates them.

A recorded transition must retain the old phase, selected candidate
and stopped observation record. Reconstructing the executed block
from the new phase after a reset can select a different plan and
discard the action that caused the exit. With the old record, the
block is exactly the executed prefix, including that exit action and
excluding the abandoned suffix. The initial placeholder has no
completed action. Every later recorded block is nonempty on the
specified probability-one event, so concatenation covers the physical
clock; a total decoder's fallback outside that event affects none of
these almost-sure conclusions. These are the record and clock
properties used in the preceding count argument.

Two stopped-process variants lose different parts of the executed-prefix contract. In StoppedBlock the exit branch is gated by not-stay, but the continuation branch assigns p(a,y) times the suffix mass without a stay gate. On a one-action deterministic row with stay=false, both the exit and continuation records then have mass one, contradicting the asserted normalization and leaving survival mass one where the stated stay-product is zero. In StoppedRecordActions, the exported completed record is the whole planned list rather than stoppedActions(plan,w), although the update theorem asserts the latter by reflexivity. An immediate exit from a two-action plan should export only its first action. The full-mass first-exit law and the physical decoder must preserve both distinctions. These findings concern the exact displayed definitions, not observed compiler failures or silent repairs of their imports. [SUB-P21-095](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/5f7abffc8b8d1ed3256815fa47b524caaa810dfff3d80181202e755217dedd6d/StoppedBlock.lean#L23-L73) [SUB-P21-095](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/5f7abffc8b8d1ed3256815fa47b524caaa810dfff3d80181202e755217dedd6d/StoppedBlock.lean#L75-L155) [SUB-P21-220](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/791249b37c57a257811310e726a2f21e1b1c5feaf9f41124299be092fb0b3fc7/StoppedRecordActions.lean#L8-L39)

The record transfer admits an explicit initial-charge convention. Let S_j be the recorded-state chain, X_j its controller projection, and g(S) and c(X) nonnegative extended-real charges. Suppose every possible update outcome satisfies g(update(S,y))≤c(X), and projecting that update gives exactly the controller update with the same original observation probabilities. Finite summation and induction give, from any initial recorded state S₀,

    E[Σ_{j=0}^n g(S_j)] ≤ g(S₀) + E[Σ_{j=0}^{n−1} c(X_j)].

The right sum is empty when n=0. The pointwise domination is a premise, including on zero-probability outcomes. If one finite C bounds every controller prefix expectation, monotone convergence bounds total recorded expectation by C+g(S₀). Natural-valued recorded charges are consequently eventually zero almost surely. The concrete completed-action charge assigns zero to the initial no-record placeholder; an arbitrary g need not, so its initial term cannot be discarded. Each transition stores the old phase, chosen label and outcome even when controller memory resets. These are generated block-transition steps, including continuing blocks, not only phase changes. [N250-082] [N250-083] [N250-084]

A related zero-cost implication is stronger in time but stronger in hypothesis. For a Markov kernel on a countable measurable state space with measurable singletons and any nonnegative extended-real f, assume the one-step integral of f is zero from every state. Finite trajectory integration then makes E[f(S_{n+1})]=0 for every n. Nonnegativity and countable intersection give f(S_{n+1})=0 for every n on one probability-one event, for each declared initial state. This says nothing about f(S₀); a merely finite nonzero budget gives eventual zero for integer charges, not this all-positive-times assertion. [N250-078]

The retained MarkovZeroEvent variant states f(x_n)=0 for every n, although its comment and marginal argument concern positive times: the proof constructs the one-step zero identity at coordinate n+1 after reducing the target to coordinate n. The stated hypothesis does not constrain the initial value. On two states, let every transition go to a zero-cost state and start at a different state with cost one. Every one-step integral is zero, but f(x_0)=1. This exact all-times conclusion therefore overreaches the valid positive-times implication above; the coordinate-integral helper and the intended successor-coordinate argument remain distinct from the missing initial premise. No compiler execution or rejection is asserted. [NEXT250-F25-013](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8084a91ef9d0d6042441f6e62ec9ae80b3c98422a43cac5a92431dfbc773b1af/MarkovZeroEvent.lean#L10-L47)


Measurability in finitely many completed episode records alone is
weaker than action-time nonanticipation. If one episode contains two
actions, its completed record also contains the observation after the
second action. A measurable function of that record can inspect this
later observation when choosing a purported first action. It is still
episode-record measurable. Thus a result that the first $`t+1`$
completed records determine physical action $`t`$ does not by itself
prove that only the first $`t`$ acquired physical observations are
used.

The policy constructed here supplies the additional invariant
directly. Start with its fixed initial support, empty likelihood
history and nonempty chosen queue. Given the same finite sequence
of acquired physical action/observation pairs, induction reconstructs
the same current support, within-phase likelihoods and residual queue.
The fixed tie rule chooses the same replacement plan whenever a
boundary is reached. Hence the next action is the same queue head
before its observation is received. After that observation, the
support update either retains the suffix or discards it immediately
and loads the new plan. Changing observations beyond this acquired
physical prefix cannot affect the action being issued. This proves
the physical-clock information property for this history policy,
in addition to the measurable decoding and eventual-goodness
argument.

The earlier decoder review correctly left that stronger inference
open for the endpoint it actually inspected. The acquired-history
construction in this section provides an ordinary proof of the
needed property for its own policy; it does not retrospectively add
a causality theorem to the earlier formal decoder's statement.

#### Positive cases and necessary boundaries

**Revealing evidence and a newly forbidden suffix.** Take two models and actions q,r<sub>0</sub>,r<sub>1</sub>. The probe *q* returns the model label with certainty; the repair actions always emit label zero under both models. Let $`G_i=\{r_i\}`$, let the initial menu be $`\{q,r_0\}`$, and let the singleton menus be $`\{r_0\}`$ and $`\{r_1\}`$. For both initial candidates, the list (q,r<sub>0</sub>) has progress and certified singleton successors. At a singleton, its correct repair is a self-verifying one-action list.

The policy executes *q*, updates the support and then issues the corresponding repair forever. Exactly one bad action occurs. Under model one, executing the abandoned suffix *r*<sub>0</sub> would violate the new menu. Dropping the exit record would instead erase the one real bad action from the count. The support must use strict positivity: retaining a model whose label had zero probability would lose the inference that makes the new action licensed.

**A partially revealing probe.** Let *q* emit an eliminating symbol *e* with probability 1/2 under model zero and with probability zero under model one; otherwise it emits *s*. Take $`G_0=\{r_0\}`$, $`G_1=\{q\}`$, initial menu $`\{q\}`$ and menu $`\{r_0\}`$ after eliminating model one. Let the repair always emit the symbol s, and use the initial probe menu also at singleton model one. Both initial candidates can use the one-action plan *q*: candidate zero has progress, while candidate one has a live self-verifying plan because the full observation vectors differ. Under zero, the number of probes is geometric with mean two; under one, every action is already good.

Conditional on observing only the continuing symbol, the normalized observation law is the same point mass under both models. Replacing the raw probabilities by these normalized rows would erase the survival information and the positive exit mass. The full stopped law and the affinity deficit keep both.

**Every possible strict successor matters.** Consider three models. A sole initially permitted probe separates model zero from the pair $`\{1,2\}`$. The singleton zero has a permitted good action. At the pair $`\{1,2\}`$, suppose the only permitted action is bad for both models and has the same deterministic observation under each. The favorable singleton branch does not certify the initial support: the other nonempty successor cannot progress or self-verify. Under models one and two, any lawful policy remains bad forever. Requiring one successful branch would therefore give a false positive.

**Impossible and forged histories.** An empty menu at a nonempty support cannot supply a nonempty licensed plan. An empty initial support cannot supply the theorem's certified starting point. Impossible observations need no continuation certificate, and a fabricated off-policy action can give a different inferred support from the controller's actual replay. The legality conclusion consequently retains both feasibility and action consistency. Legality for a fixed common menu can be stated without this support reconstruction; it is a different contract. [38]

**Counting errors is different from locating the last error.** Section 7.7 already supplies almost-sure finite recovery with infinite expected bad occupancy. Conversely, finite expected bad count need not bound the expected time of the last bad action. In a one-model system with a permitted good action *g* and bad action *b*, draw $`K\ge1`$ with $`\Pr(K=k)=2^{-k}`$, issue *g* for $`2^K`$ times, issue *b* once, and then issue *g* forever. The bad count is one, while the expected last-error time is infinite because each summand $`2^{-k}2^k`$ in its expectation equals one. This does not contradict the theorem's count bound.

The retained error-clock mutation does not implement that isolated late error. It defines the Boolean stream by t<2^(k+1), making every earlier time bad and the named error time itself good. At k=0 the true positions are 0 and 1, rather than the single position 2; their time-weighted sum is 1, not 2. The next two claimed single-error equalities therefore do not match the definition, and the subsequent unit-budget and expected-time arguments reuse those equalities. The geometric-weight calculation alone cannot repair the stream. This local defect does not weaken the ordinary one-late-error counterexample above, and no compiler outcome is inferred. [NEXT250-S25-033](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/85d1e1e0fe783eedf9e2cadab5f16fee1912ab91811bce5a8357240886f56ffd/Mutation.lean#L10-L13) [NEXT250-S25-033](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/85d1e1e0fe783eedf9e2cadab5f16fee1912ab91811bce5a8357240886f56ffd/Mutation.lean#L17-L40) [NEXT250-S25-033](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/85d1e1e0fe783eedf9e2cadab5f16fee1912ab91811bce5a8357240886f56ffd/Mutation.lean#L42-L68)

Another error-clock variant keeps exactly one bad action at time 2^(k+1), but changes the geometric parameter to 3/4 while retaining the calculation for parameter 1/2. Under the standard mass p(1−p)^k, its weighted summand is (3/2)2^(−k), not one, and the expected unique-error time is 3 rather than infinity. The unit total-error count is unaffected. Thus this distribution change differs from the preceding stream mutation and does not realize the infinite-expected-time counterexample, even though the ordinary half-geometric construction still does. This is an exact parameter/calculation mismatch relative to the stated geometric convention, not an observed compiler outcome. [AF750-Q4-164](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cb48b33facd3adf9aa234049bfb8f8c86fb6e51427e002b7db332cab4828573e/Mutation.lean#L10-L40) [AF750-Q4-164](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/cb48b33facd3adf9aa234049bfb8f8c86fb6e51427e002b7db332cab4828573e/Mutation.lean#L42-L68)

The certificate and constructed policy concern finite fixed controlled laws, exact support updates and support-dependent menus. They do not handle arbitrary moving plants, general history-dependent resource constraints, copied observations, empirical validation of a sensor or authentication of a normative target. They use exact probability comparison and finite classical witness choice, without claiming a general executable procedure for arbitrary real inputs.

A later source separately establishes necessity and an existence equivalence in the same finite seeded-policy interface. It also equates existence of an almost-surely restoring lawful policy with existence of a possibly different policy having finite expected bad count. That converse belongs to its own all-branch continuation and transfer argument; it is not derived here from the positive-probability criterion or from this constructive proof. Its existence statement does not upgrade every almost-surely successful policy to finite expected cost. [39]

RationalWinningPolicyEquivalence exposes the validation boundary for this equivalence. Given normalized nonnegative rational tables, nonempty support, inhabited receipts, a supplied default action and one common seed probability law, a winning decision is equivalent to existence of one shared measurable policy that is observably licensed almost surely and eventually stays in the target under every supported model. A losing decision negates that same policy class. A further equivalence uses existence of a policy with a finite expected total bad-cost bound; its witness need not be an arbitrary previously supplied restoring policy. These statements remain relative to the imported rational witness and almost-sure licensing bridges. They do not compile an infinite policy, validate unchecked tables or extend the nonempty-support statement to empty support. [A750-T50-137](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c74fa0d302653220cbee3c17fc996db99ff4a4d71978f72b679ddec7cd7ffe00/RationalWinningPolicyEquivalence.lean#L9-L39) [A750-T50-137](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c74fa0d302653220cbee3c17fc996db99ff4a4d71978f72b679ddec7cd7ffe00/RationalWinningPolicyEquivalence.lean#L41-L80)

### 7.13 When recursive restoration is necessary

The recursive certificate in §7.12 is also necessary for the same finite controlled-observation problem. Its necessity is a distinct result: zero-probability observations prevent the unrestricted finite-prefix transfer available under full support. The argument instead follows every feasible support-changing branch and transfers probability only on actions whose positive observations remain possible in the rival model. [39–40]

Retain the nonempty finite sets Θ,A,Y, fixed normalized nonnegative laws P<sub>θ,a</sub>, targets G<sub>θ</sub>, nonempty initial support *B*<sub>0</sub>, exact support update and support-dependent menus Γ of §7.12. Fix any common private-seed probability space (Z,ρ). A measurable policy $`\pi(z,h)`$ chooses an action from the seed and acquired finite history; the next observation, conditional on this entire information and the chosen action, has law P<sub>θ,a</sub>. The seed law is the same under every hidden model. Legality means

```math
\pi(z,h)\in\Gamma(B(h))
```

for every seed and every feasible action-consistent history. The model parameter is not an input to this policy or seed selection.

A finite rational implementation must preserve the whole conditional joint row, not merely separate branch and successor marginals. With common denominator D, assigning Dp copies of each joint outcome to D equally likely seed positions realizes that row exactly; zero-probability outcomes need no position. What matters after an action has been selected is the resulting conditional output law. A seed uniform before selection may be revealed by that action, whereas dependent seeds can still give fresh independent outputs: take U₀=2V₀+H and U₁=2V₁+H for independent fair bits V₀,V₁,H, and decode U by floor(U/2). The seeds share H, yet the two decoded outputs are independent. Conditional on H, each seed is uniform on its two-point fibre rather than on the full four-point alphabet, while its decoded output remains fair. The independent finite control checks precisely this two-time example and rational counting, not an infinite stochastic implementation. Neither marginal seed uniformity nor a demand for independence of every hidden seed coordinate replaces the theorem's conditional observation-law premise. [AFTER1384-05](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/23b5d2f1a55caf572e8e5e95b32cba9d2931bad442344ba905866ae2f5684c2f/independent_probability.py#L10-L45)

The rational lookup reference preserves a further implementation boundary. It merges repeated joint outcomes, checks exact nonnegative integer-or-Fraction probabilities summing to one on every supplied state/action row, and uses the least common multiple of the reduced denominators, or a supplied positive multiple, to allocate exactly D seed positions. Its Python step rejects an out-of-range seed and fails on an absent row, but the three total seed/coarse-state/tag coordinate tables instead fill absent state/action pairs with zero. That totalization is not a proof that an action was enabled: an execution using those tables needs its own legality invariant. The program also defines finite history laws by multiplying the joint kernels or enumerating every length-h seed word under a supplied policy; those definitions do not generate randomness, establish the required conditional seed law, or prove an infinite-horizon implementation. [AFTER1634-S6-140](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/560d1b02ffd9cd8404edf372054c19f6a1293ff3756ed9c96cd17df09a2493c4/rational_kernel.py#L9-L72) [AFTER1634-S6-140](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/560d1b02ffd9cd8404edf372054c19f6a1293ff3756ed9c96cd17df09a2493c4/rational_kernel.py#L74-L104)

**Theorem (recursive characterization).** The following conditions are equivalent:

1. The initial support has the recursive certificate $`W(B_0)`$.
2. One common legal measurable policy has almost-sure eventual target goodness under every $`\theta\in B_0`$.
3. One common legal measurable policy has finite expected total number of target-bad physical actions under every $`\theta\in B_0`$.

The existential policy precedes the universal model quantifier in both policy statements. The policies in conditions 2 and 3 need not be the same. A deterministic common policy suffices whenever these conditions hold. The constructive implication from 1 to 3 and the implication from 3 to 2 are established in §7.12; the proof below establishes 2 to 1. [39–40]

#### Fixing one common seed

For a fixed seed *z*, let $`\Pr_\theta^{\pi_z}`$ be the law generated by $`\pi_z(h)=\pi(z,h)`$ and the fresh controlled observations. The common experiment is the explicit mixture

```math
\Pr_\theta^\pi(E)
 =\int_Z \Pr_\theta^{\pi_z}(E)\,\rho(dz)
```

for measurable path events *E*. This follows from the common-seed construction and the finite-history product probabilities, then from extension to the generated path sigma algebra. It is not an arbitrary representation assumption about a separately supplied behavioral process.

If eventual goodness has probability one under θ, its fixed-seed probability is one for ρ-almost every seed. Intersect these full-measure seed sets over the finitely many initially live models. Their intersection still has measure one and is nonempty. Choose a single z<sub>*</sub> there. The resulting deterministic policy succeeds in every live model. Its pointwise legality follows from the original contract, which held for every seed. The seed is now fixed once, before any continuation or support induction. A model-dependent posterior over seeds is not used. [41]

#### What a positive acquired prefix permits

Use chronological histories in this proof. For a deterministic policy *f*, let $`h=((a_0,y_0),\ldots,(a_{n-1},y_{n-1}))`$ be action-consistent. Its probability under a model θ is

```math
p_\theta(h)=\prod_{s\lt{}n}P_{\theta,a_s}(y_s).
```

Induction over the acquisitions proves this formula. Exact support updating consequently gives

```math
B(h)=\{\theta\in B_0:p_\theta(h)\gt{}0\}.
```

Define the continuation by $`f_h(v)=f(h\frown v)`$, where $`\frown`$ appends a future acquired record. Its conditional future finite-history probabilities, given *h* under any $`\theta\in B(h)`$, are precisely the products generated by *f*<sub>*h*</sub> and P<sub>θ</sub>. Each action is chosen before its next observation. Cylinder equality therefore identifies the entire continuation law.

If *f* succeeds almost surely, its conditional failure probability after a positive-probability prefix is zero. Thus the **same** continuation *f*<sub>*h*</sub> succeeds for every model remaining in $`B(h)`$. It is legal there as well: every feasible consistent future record *v* yields a feasible consistent full record $`h\frown v`$, and

```math
B_{B_0}(h\frown v)=B_{B(h)}(v).
```

The public menu and original legality contract apply to that same support. No unobserved coordinate or hidden model selects the continuation. The source's newest-first storage convention writes the future before the retained older record; the acquired chronological order above expresses the identical causal continuation. [41,43]

The retained DeterministicContinuation source does not consistently implement that newest-first convention. Its rowHistory prepends each new receipt, but continuePolicy calls the original policy on h++future, while its measurability expression and continuation trajectory identities require future++h. These records agree only in special cases such as an empty future; for a policy that reads the newest action they can choose different next actions. The fresh-row Dirac-law representation is a separate interface. The one-observation continuation declaration retains positive branch probability and a fixed common seed, but those premises do not cure reversed history concatenation. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 185](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3dd9e69a145559ab2077bdf587090caa6fa517bf2bf377d4f64e1818052b16a8/DeterministicContinuation.lean)

A different DeterministicContinuation body uses the correct future++history order but weakens the selected observation’s likelihood from positive to nonnegative. Its proof still uses that likelihood to obtain a nonzero row cylinder, which requires strict positivity. A normalized deterministic-false observation law illustrates the gap: a policy can always choose a good action on histories containing only false receipts, yet remember any true receipt and choose a bad action forever. The original law is almost surely good, while continuation after the impossible true receipt is not; its zero likelihood satisfies the weakened premise. The fresh-row Dirac representation and the causal continuation identities remain separate subarguments. This is a null-branch overreach in the exact theorem, not a failure of positive-prefix continuation or an observed compiler result. [NEXT250-X25-147](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9b943d630cde300873e4ab29bae4a007bb33dda4b2a12f3fcbb975820da8f8f4/DeterministicContinuation.lean#L17-L90) [NEXT250-X25-147](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9b943d630cde300873e4ab29bae4a007bb33dda4b2a12f3fcbb975820da8f8f4/DeterministicContinuation.lean#L95-L126)

The retained WinningContinuation variant omits a different premise: FixedSeedWinning contains True where its comment and later proof require pointwise hard-menu safety. The one-step proof applies that conjunct as a safety function, although the displayed predicate records only measurability and almost-sure eventual goodness. A constant good action can satisfy those conditions while lying outside the menu. Consequently this body does not supply the lawful-restart interface merely from its written predicate; the original legality premise remains necessary. This source-local omission is distinct from the separate history-concatenation obligation and is not an observed compiler failure or a refutation of eventual-goodness continuation under a correct history interface. [NEXT-R6-183](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3dad72f8ccaeea327d322974e92905bfe146b1607fb5bcc0a65a0aa4220581de/WinningContinuation.lean)

#### Transfer with a guard on the entire earlier path

The needed replacement for full-support transfer is one-sided and restricted. Consider two fixed observation families P,Q under one common seeded policy. Let $`U\subseteq D\subseteq A`$. Assume

```math
P_a(y)\gt{}0\ \Longrightarrow\ Q_a(y)\gt{}0
 \quad(a\in D,\ y\in Y),
\qquad
P_a=Q_a\quad(a\in U).
```

Let *C* be a common measurable action-path event on which every action lies in *D* and every action after a deterministic time *N* lies in *U*. Then

```math
\Pr_P^\pi(C)\gt{}0\quad\Longrightarrow\quad
\Pr_Q^\pi(C)\gt{}0.
```

To prove this, split at the deterministic length *N*. Only prefixes whose recorded actions lie in *D* can contribute. For such a prefix *h*, let $`I_h(z)`$ indicate that its actions are consistent with the seeded policy, and put $`p_P(h)=\prod_{s\lt{}N}P_{a_s}(y_s)`$; define *p*<sub>*Q*</sub> similarly. The implication on positive atoms gives

```math
p_P(h)\gt{}0\quad\Longrightarrow\quad p_Q(h)\gt{}0.
```

For a fixed seed and prefix, kill the future process before executing its first action outside *U*. Its kernels coincide under *P* and *Q*. Hence there is one common measurable nonnegative continuation probability $`q_h(z)`$ for the section of *C* after this prefix. Its measurability follows from the finite-cylinder construction and extension to measurable events. The event's probabilities are

```math
\Pr_P^\pi(C)
 =\sum_{h:\,a_s\in D}
    p_P(h)\int_Z I_h(z)q_h(z)\,\rho(dz),
\qquad
\Pr_Q^\pi(C)
 =\sum_{h:\,a_s\in D}
    p_Q(h)\int_Z I_h(z)q_h(z)\,\rho(dz).
```

The sum has finitely many prefixes. A positive term in the first expression gives a positive term in the second. This proves the implication. The proof keeps the entire common seed and acquired prefix; it neither treats the last exceptional action as a stopping time nor asserts absolute continuity of different infinite observation products. [42]

The all-time restriction to *D* is essential. Agreement or one-sided support on *D* says nothing about a singular action outside *D* in the earlier prefix. It cannot be replaced merely by eventual membership in *D*.

The source also expresses this restriction by changing unused rows. Laws agreeing on *D* give identical probabilities to every measurable action event restricted to staying in *D* forever: kill at the first action outside *D*, compare the identical finite-cylinder kernels and then extend to their path laws. Thus replacing *P*<sub>*a*</sub> by *Q*<sub>*a*</sub> outside *D* leaves such guarded events unchanged. The patched family is globally dominated at the level of one-step atoms, while the original unused rows may be singular. This explains the guard's role without asserting equality of the unrestricted path laws or domination of the original infinite row arrays. [42]

#### A stable support supplies a self-verifying set

Suppose the same policy succeeds under every model in a nonempty support *B*. Fix a true model $`\theta\in B`$ and an action set *D* such that, under θ, all actions lie in *D* almost surely. Suppose also that

```math
P_{\theta,a}(y)\gt{}0
 \ \Longrightarrow\
P_{\eta,a}(y)\gt{}0
\quad(\eta\in B,\ a\in D,\ y\in Y).
```

There is then a nonempty self-verifying set $`U\subseteq D\cap G_\theta`$ among the live models.

Indeed, on every infinite action sequence over finite *A*, some nonempty set of actions recurs infinitely often. Almost-sure eventual goodness under θ puts this recurrent set inside G<sub>θ</sub>, and all-time membership in *D* puts it inside *D*. Some exact recurrent set *U* has positive probability. On that event, only finitely many actions fall outside *U*. For some deterministic *N*, the event

```math
C(U,N)=
 \{a_t\in D\text{ for every }t;\
   a_t\in U\text{ for every }t\ge N;\
   \text{each }a\in U\text{ occurs infinitely often}\}
```

has positive probability under θ.

Fix a rival $`\eta\in B`$ agreeing with θ on every action in *U*. The guarded transfer just proved makes $`C(U,N)`$ positive under η as well. If any member of *U* were outside G<sub>η</sub>, this event would contain infinitely many errors under η, contradicting its almost-sure success. Therefore every such rival accepts all of *U*, proving live self-verification. Exact recurrence matters: transferring only eventual membership in a larger set could silently drop the particular action rejected by the rival. [40,42]

#### Necessity by induction over live supports

Prove the claim simultaneously for every deterministic successful legal policy by strong induction on the size of its nonempty initial support *B*. The induction hypothesis therefore applies to each continuation policy on every smaller support. Fix such a policy for the current induction step. Let $`D(B)`$ be the set of actions in $`\Gamma(B)`$ whose every nonempty strict observation successor has a recursive certificate. This is exactly the bottom-up admissible-action set of §7.12.

First, every action that this policy issues after a feasible consistent history with unchanged support *B* belongs to $`D(B)`$. It belongs to $`\Gamma(B)`$ by legality. For every symbol *y* whose successor $`B[a,y]`$ is nonempty and strict, the acquired-prefix argument supplies a common successful legal continuation on that successor. Its cardinality is smaller, so the induction hypothesis supplies $`W(B[a,y])`$. This argument examines **every** such symbol at **every** feasible same-support history, not one favorable realized path. Thus the action is in $`D(B)`$. [40,43]

Now fix a candidate $`\sigma\in B`$. If some action in $`D(B)`$ has a progress witness under σ, this candidate satisfies the progress alternative in the stage certificate.

Otherwise, for every $`a\in D(B)`$ and every *y* with $`P_{\sigma,a}(y)\gt{}0`$, the support update must equal *B*: a strict change would itself be a progress witness. Starting at the empty history, induction over actual positive-probability acquisitions therefore preserves support *B*. At each stage, the policy's action is in $`D(B)`$ by the preceding paragraph. Taking the countable intersection over physical times shows that under σ all actions remain in $`D(B)`$ almost surely. This derives the invariant from positive branches; it is not an assumed permanent-safety property.

Furthermore, support preservation means that every live rival remains possible on each such positive symbol:

```math
P_{\sigma,a}(y)\gt{}0
 \ \Longrightarrow\
P_{\eta,a}(y)\gt{}0
 \quad(\eta\in B,\ a\in D(B)).
```

The stable-support argument now supplies a nonempty self-verifying set within $`D(B)\cap G_\sigma`$. Thus this candidate satisfies the other stage alternative. Every candidate has either progress or such a self-verifying set, so the combinatorial equivalence in §7.12 gives $`W(B)`$. The singleton case is included: no nonempty strict successor exists, and the same stable argument supplies its certified actions. This completes the induction and the necessity proof. Together with the already proved construction, it establishes all three conditions of the theorem. $`\square`$

**Positive observation laws as a special case.** If every observation probability is strictly positive, every support update preserves the entire live support. There are no progress witnesses or strict successors, and the recursive admissible menu is exactly $`\Gamma(B_0)`$. The certificate therefore reduces to the self-verifying-set criterion of §7.11, restricted to that common menu. The additional affinity argument in §7.12 supplies a policy with finite expected bad count also in this special case. Choosing an off-policy default inside the nonempty menu extends its legality to arbitrary histories. This budget is supplied by the additional argument; it is not an assertion that every almost-surely restoring policy has finite expected cost.

#### Controls that distinguish the hypotheses

**One-sided support can be enough.** Let $`D=\{a,b\}`$ and $`U=\{b\}`$. Under *P*, action *a* emits zero surely; under *Q*, it emits zero or one with probability 1/2 each. Action *b* emits zero under both. A policy first issues *a*, then uses *b* forever after zero and an action $`c\notin D`$ forever after one. The guarded event of staying in *D* and using *b* after time one has probability one under *P* and 1/2 under *Q*. The needed implication holds, although the positive supports of the first-action laws are not equal.

**An earlier singular action defeats an unguarded tail claim.** Keep identical laws at $`b\in D`$, but let the initial action $`a\notin D`$ reveal the model perfectly. After one outcome choose *b* forever, and after the other choose $`c\notin D`$ forever. Eventual membership in $`\{b\}`$ has probability one in the first model and zero in the second, despite complete agreement on *D*. The all-time guard excludes precisely this earlier unsupported acquisition.

The retained SafeSetTailTransfer source correctly keeps an eventual-stay premise in its general relative-positive-event declaration, but its visited-set equality has lost the all-time guard: canonical_event_eq_on_visited takes hstay : True while its proof applies hstay to an event-membership witness. Agreement on D cannot imply equality for arbitrary measurable action events when the policy can observe differing rows outside D. Its later safe-action tail consumer supplies the stronger inclusion into alwaysIn D that the equality argument actually needs. Thus this source-local omission does not remove the all-time guard from the mathematical transfer above. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 78](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2a7eef65d01e22ebaac109781be9eab1c277c7d0d8d729e4c490e3b176a7335a/SafeSetTailTransfer.lean)

Two further transfer variants keep other premises but break their displayed proof interfaces. SafeSetTailTransfer here retains the all-time inclusion into alwaysIn D; instead, its hybrid F uses P both inside and outside D. Its proof of global positive-atom domination by Q is then unsupported outside D, where the assumptions allow singular P and Q rows. The intended unused-row replacement requires Q there, without changing the guarded event. PolicyTailTransfer separately defines E=T but immediately supplies measurability, inclusion and set-membership arguments for T intersect finiteQueryTrace. Its run-tail lemma can justify equality of the two event measures on generated runs, not definitional equality of arbitrary trace sets. Neither discrepancy refutes the ordinary guarded transfer argument, but neither exact body supplies its claimed bridge as written. Imports and proof commands were not executed. [SUB-P21-116](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/6457cf31315cdcdd99dc0d4e421914fe11802a00190208988675153f536a687a/SafeSetTailTransfer.lean#L107-L169) [SUB-P21-236](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/7bb46ea7c602d68844e97ec394092f3d8011023669883cf4921f35a54a3d2671/PolicyTailTransfer.lean#L15-L82)

A different PolicyTailTransfer body retains the missing restriction explicitly. Tail membership for a generated trajectory implies eventual absence of queries and hence finite-query membership. It sets E=T intersect finiteQueryTrace and proves equality of the trace-law measures of E and T by equality of their generated-trajectory preimages, not by asserting E=T on the whole trace space. For a measurable policy, SFinite initial/oracle measures and a full-support probability row law, the finite-query transfer applies to E and monotonicity returns positivity of T. The canonical corollary invokes imported policy-row law equalities for finite action/observation types, a common probability seed and measurable policy, strictly positive normalized P and Q, and equality of their rows on U. It states positive tail transfer between the original policy action laws, without freshly auditing those binding imports or correcting the separately retained malformed variant. [L34-113](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fb5b4d488fd67772df936f2100634c1bb9ac0f9472462229b92d8c27151e1135/PolicyTailTransfer.lean#L15-L26) [L34-113](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fb5b4d488fd67772df936f2100634c1bb9ac0f9472462229b92d8c27151e1135/PolicyTailTransfer.lean#L30-L56) [L34-113](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fb5b4d488fd67772df936f2100634c1bb9ac0f9472462229b92d8c27151e1135/PolicyTailTransfer.lean#L60-L82)

**Unused singular rows do not obstruct a guarded event.** Let the policy always issue *b*, with identical laws there, while an unused action *u* emits zero surely under one model and one surely under the other. The complete arrays of potential observations for *u* are singular. The policy's actual action laws are nevertheless the same constant sequence. Requiring domination of the original unused row laws would add an unnecessary hypothesis.

**The seed cannot contain the hidden answer.** With identical observation laws under two models and disjoint singleton targets, give each model a different deterministic seed and let the policy choose the corresponding target action. This creates model-specific successful experiments but no common-seed solution. Their success does not contradict the theorem: the common seed distribution premise has been violated. The identical-law, disjoint-target obstruction remains the one already explained in §7.11.

**Feasibility does not replace action consistency.** In a one-model system, let both actions g,b be permitted, let every observation be zero, and let only *g* be good. A policy chooses *g* at the empty record and at every record containing only *g*, but chooses *b* forever after any record containing *b*. Its actual behavior is always good. The fabricated prefix $`((b,0))`$ is feasible in the observation model but inconsistent with the policy; its continuation is bad forever. Thus the continuation lemma cannot be extended to arbitrary feasible records.

A zero-mass observation branch likewise cannot inherit a success statement by conditioning on it. The exact support restriction removes that branch from every model for which it is impossible. Finally, nonempty *B*<sub>0</sub> is necessary: with no live models the policy's universal success and feasible-history legality conditions are vacuous, whereas $`W(\varnothing)`$ is false.

This characterization concerns the stated finite fixed controlled laws, exact support menus and common causal history policy. It establishes neither a finite-memory bound nor a finite zero-error declaration, and it does not convert every successful policy into a finite-expectation one. The public menu and target assignments remain application premises. The source's formal closure and original reviewer controls retain their separate execution scope; the ordinary proof here does not claim a fresh kernel build or an unrestricted policy-realization theorem.

The existence characterization also has an almost-sure observed-licensing form. For each initially live model, require that under the actual observed-history law the action issued at time t belongs to Γ(B(H_t)) for every t, outside one null set of histories. This checks the support before acquiring the next observation. It is weaker than requiring the original randomized policy to be licensed for every seed at every feasible action-consistent history. For example, let the seed be Boolean with law concentrated at false, let the policy always issue its seed, and let every observation be a fair bit. With menu {false}, its observed experiment is licensed almost surely, while the unused true seed issues an unlicensed action. That seed has measure zero. [N250-053]

Retain finite fixed nonnegative normalized laws, measurable common policy, a common probability seed law and nonempty initial support B₀. Under these hypotheses the following existence conditions remain equivalent: the recursive certificate W(B₀); a policy almost surely licensed in this observed-history sense and almost surely eventually target-good under every live model; and a possibly different almost surely observed-licensed policy having finite expected total target-bad physical cost under every live model. The finite bound may depend on the live model. This does not give every almost-sure winner finite expectation or alter the original policy on its null seeds. [N250-054]

For the forward necessity argument, common seed selection must preserve two properties, not only target success. More generally, let E_θ be any measurable observable-history event with probability one under model θ, in addition to almost-sure target success. Pull both events back to the same product experiment of private seed and feedback. Their intersection has full product measure. Product-measure integration gives, for almost every seed, both properties almost surely over feedback. Intersect these seed sets over the finitely many live models and choose one common seed. The selected deterministic policy simultaneously preserves success and E_θ for every model. No model-dependent seed or success-conditioned posterior is introduced. [N250-054]

The retained AELicensedEquivalence proof does not carry both events through that selection step as written. It obtains hga for eventual target success and hsa for the observable-history event, but passes hga.and hga to product-measure integration. The resulting duplicated success assertion does not provide the Eθ component required by the declared common-seed conclusion. Its subsequent licensing-necessity and finite-budget-necessity paths rely on that missing component; the canonical-policy sufficiency route is separate. The ordinary argument above intersects success with the history event and keeps the same common seed across the finite model family. This local discrepancy supplies neither a repaired source proof nor an observed Lean failure, and it does not identify a similarly named retained licensing mutation as the file’s actual import. [A1000-S33-056](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ebcece2f771d7aa90258d7b090b2c2fa18375d5efa41171fdb120c662e7b517a/AELicensedEquivalence.lean#L16-L49) [A1000-S33-056](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ebcece2f771d7aa90258d7b090b2c2fa18375d5efa41171fdb120c662e7b517a/AELicensedEquivalence.lean#L51-L107)

Apply this with E_θ equal to the all-time observed-license event. If the selected fixed-seed policy issued an unlicensed action at a feasible action-consistent prefix h, some model remaining in B(h) would assign that prefix positive product probability. On that prefix its next action is already fixed and violates the pre-action menu. The observed-license event would therefore fail with positive probability under that model, contradicting the selected seed's almost-sure licensing. Thus the fixed seed satisfies the feasible action-consistent pointwise contract needed by the necessity proof. This argument does not apply to an impossible observation branch or a forged action prefix. [N250-053] [N250-054]

Conversely, the recursive certificate already constructs a policy licensed at every feasible consistent history with a finite physical-cost budget; its actual histories have that property almost surely. Finite expected integer bad count implies eventual goodness as proved above. These two implications give the stated existence equivalences. The original action sequence alone cannot replace the acquired history in this license: the same constant action paired with two different revealing observations can yield different singleton live supports. The source controls isolate precisely this feedback dependence and the pre-action time index. They are written mathematical examples, not newly executed tests, and neither licensing formulation authenticates the menu's normative authority. [N250-053] [N250-054]

The exact ObservedHistoryLicensing source has a time-index discrepancy at this interface. LicensedHistoryPath tests the action at n against the support of H(n+1), after its receipt, but its measurability proof describes a pair (H(n+1),H(n)) with the menu read from H(n), and its fixed-seed pointwise and converse arguments use that pre-action support. A revealing receipt can shrink the support and change the menu, so the two predicates cannot be identified without an additional menu hypothesis. The source’s positive-cylinder argument requires a feasible action-consistent history and a live model; its deterministic-seed licensing statement still does not license null seeds of the original randomized policy. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 69](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2870ba14126b7365db811219ba05feffb908dc28f4d05eabaafed906c67a21d4/ObservedHistoryLicensing.lean)

A further ObservedHistoryLicensing variant uses the pre-action support H(n) but weakens the positive-cylinder lemma's compatibility premise to hc:True. Its own marginal formula still multiplies the likelihood product by the Dirac mass of the ActionCompatible event, and the positivity proof passes hc to membership in that event. Nonempty live support and positive observation likelihoods do not establish that a fixed policy issued the recorded actions: a forged action prefix can have zero probability. The later fixed-seed licensing theorem still supplies ActionCompatible, so the weakened intermediate declaration and its use cannot be silently read as the correct compatibility-preserving proof. The true-model-survival and converse constructions remain separately visible. This is an exact-source premise/interface discrepancy, not a newly observed elaboration failure or a refutation of the ordinary compatible-history argument. [SUB250-F28-086](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5e6fbccb00e250b0404ea8ebefc2fa96c2a45aa0282f7caa81205f96118b6a93/ObservedHistoryLicensing.lean#L82-L164)

A distinct ObservedHistoryLicensing body keeps pre-action support and genuine action compatibility but weakens its likelihood-positivity helper to initial membership θ∈B. That does not ensure positivity along an arbitrary recorded history: a model initially live in B may assign a recorded symbol probability zero and then be removed. The proof nevertheless destructs that premise as membership in the updated support, and the positive-cylinder argument later supplies membership in the final history support to this differently typed helper. With one initial model and a recorded zero-likelihood symbol, the helper’s stated conclusion is false. The later feasible-cylinder and fixed-seed statements retain the needed live-model and compatibility premises, and the true-model-survival and converse constructions are separate arguments; they do not repair this exact helper. This is a source-local premise discrepancy, not an observed compiler failure or a failure of the correctly guarded licensing argument. [NEXT250-X25-132](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9877d6781e978ed735809c20f55f02507dd6c1b1407f945681be4e3942dd00cb/ObservedHistoryLicensing.lean#L19-L35) [NEXT250-X25-132](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9877d6781e978ed735809c20f55f02507dd6c1b1407f945681be4e3942dd00cb/ObservedHistoryLicensing.lean#L82-L164) [NEXT250-X25-132](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9877d6781e978ed735809c20f55f02507dd6c1b1407f945681be4e3942dd00cb/ObservedHistoryLicensing.lean#L174-L231)

Another ObservedHistoryLicensing source retains pre-action support, actual action compatibility and positive likelihood for surviving models, but its measurability proof changes the event to a preimage under H↦(H(n),H(n)). The measurability term immediately supplied is instead for H↦(H(n+1),H(n)). Those coordinate maps are not equal on arbitrary history paths, so this displayed proof step has an unresolved time-coordinate obligation even though the later finite-cylinder and fixed-seed statements retain their substantive guards. In particular, the source separately derives positive probability only for compatible histories and live models, and pointwise licensing is claimed only after fixing a seed, not for null seeds of the original randomized policy. No imported historyAction definition was expanded, and this is a local mismatch between the written maps rather than an observed compiler failure or a refutation of the intended observed-license argument. [T33-094](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f53f4b831a3da285ed869648ab21efcc56609989b3aaec3b6e558cd4afd61f02/ObservedHistoryLicensing.lean#L19-L35) [T33-094](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f53f4b831a3da285ed869648ab21efcc56609989b3aaec3b6e558cd4afd61f02/ObservedHistoryLicensing.lean#L82-L164) [T33-094](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f53f4b831a3da285ed869648ab21efcc56609989b3aaec3b6e558cd4afd61f02/ObservedHistoryLicensing.lean#L166-L231)


### 7.14 Stateful learning with revealing observations

The controlled-observation results extend to a visible state that changes with the selected action. Two obligations then interact: every revealing transition must enter a winning continuation for the models that survive, and navigation within an unchanged support must remain viable. A finite recursion over model supports, with a greatest fixed point over physical states at each level, characterizes eventual correctness. A deterministic scheduling refinement also supplies a computable policy with finite expected total errors. The stateful argument and its scheduling refinement are distinct from the controlled independent-observation proofs in §§7.12–7.13. [44–46]

#### The experiment and the state-region criterion

Let Θ, S and A be finite nonempty sets of hidden models, visible states and actions. The fixed unknown model θ determines supplied rational transition probabilities $`P_\theta(s,a,y)`$, normalized over y in S. Conditional on the complete acquired history, the current action and any common independent private seed, the next state has this row law. The controller observes states and its own actions, but neither θ nor the acceptance bit. The accepted pairs form a supplied set $`G_\theta\subseteq S\times A`$.

The nonempty live support B is updated after the transition from s through action a to y by

```math
C(B,s,a,y)=\{\eta\in B:P_\eta(s,a,y)>0\}.
```

The true model remains live almost surely. A supplied hard menu $`\Gamma(B,s)\subseteq A`$ may depend arbitrarily on the live support and visible state; it need not vary monotonically with B. An empty menu cannot sustain an infinite lawful continuation. As in §7.13, legality applies at every feasible action-consistent history from the declared initial condition. The policy has no extra information correlated with θ. Define its total number of errors by

```math
\mathrm{Bad}_\theta
 =\sum_{t\ge0}\mathbf 1\{(S_t,A_t)\notin G_\theta\}.
```

Compute winning regions $`W_B\subseteq S`$ in increasing order of the cardinality of nonempty B. When processing B, the regions for its proper nonempty subsets are already fixed. For any proposed region W, let $`\mathcal A_{B,W}(s)`$ consist of the actions in Γ(B,s) such that every possible nonempty successor satisfies

```math
\begin{aligned}
C(B,s,a,y)\subsetneq B&\ \Longrightarrow\ y\in W_{C(B,s,a,y)},\\
C(B,s,a,y)=B&\ \Longrightarrow\ y\in W.
\end{aligned}
```

These tests cover outcomes possible under any live model. Checking only a favored candidate's outcomes would permit an irreversible failure in another model.

Call an edge **internal** when it leaves the support equal to B, and put

```math
I_B(s,a)=\{y:C(B,s,a,y)=B\},\qquad
q_\theta(s,a)=\sum_{\varnothing\ne C(B,s,a,y)\subsetneq B}P_\theta(s,a,y).
```

Every internal edge is positive under every model in B. For a candidate θ, a qualifying component consists of a nonempty set D of states in W and nonempty action sets $`U(s)\subseteq\mathcal A_{B,W}(s)`$ on D with the following properties. Every internal successor of a used pair stays in D, and the graph of these internal edges is strongly connected. Every used pair is θ-accepted and has zero θ-exit probability. Finally, every live model σ agreeing with θ on the **full transition row** of every used pair accepts every used pair. This last condition is self-verification. The zero-exit condition makes the θ-rows on the component genuine normalized internal transition rows. Other models can have revealing exits. Equality after conditioning on no revelation would discard relevant probability mass and is not the criterion.

Let $`T_\theta(W)`$ be the union of qualifying component states, and let $`E_\theta(W)`$ contain the states having an allowed action with positive θ-exit probability. Define $`R_B(W)`$ to contain the states in W from which, for every θ in B, an internal path of allowed actions reaches $`T_\theta(W)\cup E_\theta(W)`$. Paths of length zero count. Start with S and iterate $`W_{j+1}=R_B(W_j)`$. All component, action and reachability conditions are monotone in W, and $`R_B(W)\subseteq W`$. There are at most |S| strict decreases. The stable set is *W*<sub>*B*</sub>, the greatest fixed point for this support. [44]

The retained RegionAlgorithm variant does not implement that all-branch licensing condition. Its regionAllowed quantifier first assumes liveUpdate=B, so the subsequent proper-support else branch is unreachable. The following membership theorem instead quantifies over every nonempty child support. A proper nonempty child whose state lies outside its lower region is consequently ignored by the definition but rejected by the claimed characterization. The bounded descent and support-fuel machinery cannot repair this missing licensing premise, and downstream region equivalence claims using that characterization do not establish the intended region as written. This is a local definition/proof mismatch, not an execution report or a refutation of the correctly licensed finite algorithm. [AF750-Q4-182](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ceff47d624be1ebc0dc8f84a76af20866ae7713b97e0bd800f542a0f636a57fd/RegionAlgorithm.lean#L21-L46) [AF750-Q4-182](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ceff47d624be1ebc0dc8f84a76af20866ae7713b97e0bd800f542a0f636a57fd/RegionAlgorithm.lean#L57-L89)

Two exact Python support-solver bodies fail at different stages of the region construction. The first forms successor supports with the required strict test Pθ(s,a,y)>0, but its region loop ends with an unconditional if True and break after the first intersection of reachability sets. It therefore computes one pass rather than checking that the new region equals the old one; later unsafe predecessors need not have been removed. The second restores the equality-based stopping condition but uses Pθ(s,a,y)≥0 in the support update. Because its input guard requires every probability to be nonnegative, that update equals the whole current support for every successor state, including impossible outcomes. Proper-support progress is then absent, and the constructed internal-support sets include every visible state. These conclusions follow directly from the two displayed definitions and their guards, without assuming any result from the unreceived component and backward-reachability helpers. The first defect concerns convergence within a support; the second destroys the observation-based elimination relation itself. Neither body is a qualified implementation of the stateful-restoration theorem, and this comparison is not a new runtime failure or a refutation of the correctly specified mathematical algorithm. [A1634-F25-231](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/614c405f87eec468dc4a9c54becc0d6885e3f83e865b83cd6117bff382cfed50/support_solver.py#L21-L58) [A1634-F25-238](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6217f0fa28161f591cf4e67b75624d9f8c5798d5909a90ae0c00ec19348f0316/support_solver.py#L21-L56)

A third, distinct Python support-solver body retains both missing guards: it forms successor supports using Pθ(s,a,y)>0 and repeats the region update until the intersected successor equals the current region. It first checks nonempty model and observed-state families, compatible table dimensions, nonnegative normalized Fraction rows, good-pair membership and menu actions; it does not separately require a nonempty action alphabet. At each support it filters every nonempty successor against the current or already computed lower-support region, removes positive-exit pairs from candidate good sets, then delegates qualifying components and backward reachability to common_graph. A separate enumeration body provides a different comparison design without that graph helper: it visits every proposed state subset and every nonempty internal-action selection, computes transitive closure directly, tests full-row agreement against every live model, and unions the postfixed state subsets. This distinguishes a stable strict-support implementation and an exhaustive reference from the two faulty variants above. It is not a received agreement test, a new proof that the imported graph routines implement the criterion, or an executed certification of either program; the enumeration body assumes its input dimensions and menus rather than independently validating them. [AFTER1884-S25-049](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6999ad310e8c98ed36d1add132b0fac8d4acfde4a4a35af48bd9281fe1922912/support_solver.py#L9-L54) [AFTER1884-S25-029](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/674b1d6ed95618be60c06e94a8eb0a7f212a678760ee26595caba29fcfcc31ec/exhaustive_oracle.py#L7-L62)

The two separately retained support solvers agree on strict positive-likelihood updates and equality-based region iteration, but disagree on which edges remain internal to a fixed live support. One uses C(B,s,a,y)=B, while the other includes every nonempty C(B,s,a,y), thereby also including revealing exits. For two live models whose rows at one state/action are deterministic at distinct successors y0 and y1, the updated supports are the respective singletons. The same-support internal set is empty, whereas the nonempty-support variant includes both successors. Its separate all-branch licensing and progress predicates do not change the support field passed to the imported component and reachability helpers. Thus this exact variant does not supply the stipulated same-support graph, even though its probability rows are normalized and it iterates to stability. This is a definition-level counterexample, not a calculated winning-region mismatch or an execution failure: the helper bodies were not received, and neither import is identified with another common_graph by filename. [AFTER1884-Z25-233](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/818cfd1854e3e3cf6cfb448bcbaa0a5e1c6153a741c5199dcae121457e6a201d/support_solver.py#L25-L56) [AFTER1884-Z25-245](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/83388d828eb763332c726211310562e3e97de7613ae2bfd7005b68af52435b3c/support_solver.py#L25-L56)

A further strict-support Python variant changes the licensing quantifier itself. It computes positive-likelihood successor supports, keeps only same-support internal edges and iterates to equality, but admits a menu action when any successor obligation is satisfied rather than every possible nonempty successor. In a one-model, two-state local region test with W={0} and transition row (0,1) at state0, the impossible successor0 has empty updated support and makes that existential test true; the actual successor1 retains the model but lies outside W. The universal licensing condition rejects this action. Thus an impossible outcome can admit an unsafe positive branch even when support elimination and the stopping test are correct. This is a definition-level comparison at a proposed region, not a claim that this region is reached by the solver or that its final output differs: the imported component and backward-reachability helpers were not received or executed. [AFTER2134-Q25-088](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/8f01b1c1066aef72bd96ea5374ae4da39487b9200bf939a31c9505496d4f33fc/support_solver.py#L25-L56)

Another strict-support solver changes the final model quantifier rather than the branch-licensing test. It validates normalized rational rows, forms successor supports with strict positivity, uses only same-support internal edges, and checks every possible nonempty successor against its current or lower-support region. But within the region loop it initializes successor to the empty set and applies successor.update(reachable) for each live model. This takes the union of the modelwise reachability sets, whereas R_B(W) above requires their intersection. For two hypothetical helper-return sets R₀(W)=W and R₁(W)=∅ with W nonempty, this reducer returns W and meets its equality stopping condition, while the stipulated universal reducer returns ∅. That is a direct distinction between the two set operations, not an asserted plant-level output from the imported helpers. Equality-based iteration cannot restore the quantifier lost by the union. The unreceived common_graph dependency is not identified by filename with the separately retained matching-row implementation, so no concrete winning-region mismatch, stochastic-policy theorem or execution result is claimed. [AFTER2634-FOURTH25-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d494c54a48466bef202eec64bca949d4b6c6a2fd3eca6f5409eeb002c84f5c88/support_solver.py#L27-L57)

The separately received strict-support solver retains a universal successor loop but omits its lower-region obligation. Its allowed-action expression checks y∈W when the updated support C equals B and returns True for every proper nonempty C, rather than checking y∈winning[C]. The code computes the lower-support regions in increasing cardinality but never consults them in this expression. For a local predicate comparison, take B={0,1}, W={0}, one action, and two observed states. At state zero let model0 go surely to zero and model1 go surely to one, so the two positive successor supports are {0} and {1}. If the supplied lower regions omit state one from W_{ {1} }, the stated all-branch criterion rejects the action, whereas this body accepts both branches. These normalized rational rows establish the branch-test discrepancy without specifying what the unreceived graph helpers return or claiming that this particular W is reached by the full iteration. Strict support updates, same-support internal edges, intersection across models and equality-based stopping remain present; they cannot supply the missing proper-support test. This is an exact-body analogue of the earlier missing lower-region premise, distinct from the existential-successor and union-of-models variants, not a new execution or a refutation of the correctly licensed restoration theorem. [AFTER2634-NINTH25-220](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/e46b77afbb0d6838e915918f942156112d45ba7b3d1860db0e621da86c8e781f/support_solver.py#L27-L56)

**Theorem (stateful restoration).** For any nonempty initial support B and state s, the following conditions are equivalent:

1. The state s belongs to *W*<sub>*B*</sub>.
2. One common lawful history policy has finite $`\mathrm{Bad}_\theta`$ almost surely for every θ in B.
3. One common lawful history policy has finite $`\mathbb E_\theta\mathrm{Bad}_\theta`$ for every θ in B.
4. A computable deterministic common history policy has the property in 3.

The policy is chosen before the universal model quantifier. Condition 4 uses the exact finite rational input. Its policy may ignore any prescribed common seed, including a constant seed. The original construction for 1 implies 3 uses fresh independent private action choices; the deterministic refinement below removes that additional resource requirement. The theorem supplies existence of a suitable finite-expectation policy, not finite expectation for every almost-surely winning policy. It does not require a finite observed certificate that no more errors will occur. [44–46]

#### Necessity: safe prefixes and recurrent components

Let *V*<sub>*B*</sub> be the states admitting a common almost-surely winning policy. Induct on |B|, assuming the theorem for every proper nonempty support. For necessity, the common-seed selection argument of §7.13 applies to the present Markov acquisition law as well: intersect the finitely many full-measure successful seed sets and fix one common seed. This gives a deterministic history policy whose successful continuation can be examined after any positive acquired prefix. Equivalently, a common behavioral policy has model-independent action factors in its finite-history probabilities.

Every surviving model assigns positive probability to such a prefix. Its residual policy must win under all survivors, since positive conditional failure would give positive unconditional failure in that model. Consequently every action used at a history with live support B has its same-support successors in *V*<sub>*B*</sub> and each proper-support successor y in $`V_C=W_C`$. It belongs to $`\mathcal A_{B,V_B}`$.

Fix an actual θ. A positive-probability proper support exit supplies a finite internal path to $`E_\theta(V_B)`$. If there is no positive exit event, or if a positive event remains at B forever, consider the state-action pairs used infinitely often on a no-exit run. Almost surely, an infinitely repeated pair cannot have a positive θ-exit probability: each repetition would give a fixed positive conditional chance of exit. The same repeated-trial bound makes every positive internal successor recur. After the finitely occurring pairs disappear, the run supplies paths between the recurrent states. Its recurrent pairs therefore form an internally closed strongly connected component, with zero θ-exit probability and only θ-accepted pairs. [Q250C-085]

There are finitely many recurrent pair sets. Some fixed component D occurs on a positive-probability no-exit event. If a live σ agrees with θ on all full rows used by D, choose a finite positive prefix after which the run uses only these pairs and each recurs. Such a prefix exists by a countable-union argument; it is not a stopping time defined as the last bad action. Kill the residual process at its first pair outside D or first support change. Its θ- and σ-laws have identical transition rows and action kernels before killing. Equality of finite cylinders gives equality of the measurable event of staying in D and visiting all its pairs infinitely often. The prefix has positive probability under σ, and full-row equality also gives zero σ-exit probability on D. If σ rejected any recurrent pair, the transferred event would contradict σ's almost-sure success.

Thus D is a qualifying θ-component. It is reached by an internal path from the initial state. For every θ, either the exit argument or the recurrent-component argument supplies the required path. Hence $`V_B\subseteq R_B(V_B)`$, and monotonicity gives $`V_B\subseteq W_B`$. This uses the original process throughout; conditioning on no exit does not turn its physical trajectory into an independent sequence. [44]

#### Navigation when a predicted exit never occurs

For sufficiency, fix a nonempty winning support region W and a candidate φ. First use a baseline navigation policy that chooses uniformly from $`\mathcal A_{B,W}(s)`$ until a candidate target is reached, the candidate is rejected, or the support changes. Every state of W has a nonempty allowed menu: a path to a target or exit supplies an action, and a target has component actions.

Write N=|S|, a=|A| and M=Na. Let p be the least positive transition probability in the supplied finite system. Use the conservative constants

```math
q=(p/a)^N,\qquad L=N/q.
```

For a fixed actual θ, let H contain the allowed state-action pairs whose full rows differ under θ and φ, and put d=|H|. H is an analysis device; the controller tests every sampled row and does not know θ or H.

From every active state the fixed-point condition supplies a simple internal path of length at most N−1 to a φ-target or a φ-positive exit pair. Its internal edges are all θ-positive. At a target, navigation ends. At an exit pair, either the full row differs, completing an H-row sample, or the rows agree and a revealing outcome is also θ-positive. Thus within N physical actions the conditional probability of target entry, a support exit, a completed H-row sample, or earlier rejection is at least q. The conditional mean wait for the next such event is at most L. A candidate's exit that is impossible in the actual model still provides a sample of a differing row; it cannot justify waiting indefinitely for revelation. [44]

To test rows, let Δ be the least positive coordinate difference between supplied model rows at the same pair; if none differ, take Δ=1. Put $`c=\Delta^2/2`$ and $`r=(1+c)^{-1}<1`$. Choose a rational allowance $`0<\varepsilon<1`$ and an integer $`n_0\ge1`$ satisfying

```math
\frac{2MN r^{n_0}}{1-r}\le\frac{\varepsilon}{2}.
```

After each completed k-th sample of a pair, for $`k\ge n_0`$, reject the candidate if any empirical coordinate differs from its candidate probability by at least Δ/2. At each new stage, the Markov experiment can be realized by fresh independent next-state tapes, one for every pair, consuming its next entry when that pair is selected. Conditional on the stage's starting history, each tape has its actual row law. Physical state trajectories need not be independent. Hoeffding's bound at a fixed tape count is at most $`2\exp(-ck)\le2r^k`$. Union over the M pairs, N coordinates and all deterministic counts from *n*<sub>0</sub> onward bounds a matching stage's false-rejection probability by ε/2.

Call a completed navigation event either an H-row sample or termination; a transition satisfying both ends the stage. Let J count completed events through termination, with J=0 if the stage starts in its target. Before termination, all completed events are H-row samples. If d>0 and $`j\ge dn_0`$, survival after j events forces one differing row to have at least $`\lceil j/d\rceil`$ samples without rejection. Fix a differing coordinate for each row of H. Survival at that count forces a deviation of at least Δ/2 from its actual probability. Since both the row and its count are selected by the data, take a union over every H-row and every deterministic count $`k\ge\lceil j/d\rceil`$ on the preallocated tapes:

```math
\Pr(J>j\mid\text{stage start})
 \le \frac{2d r^{\lceil j/d\rceil}}{1-r}.
```

No fixed-count concentration inequality is applied after conditioning on a selected count. Summation gives an upper bound $`dn_0+2d^2r^{n_0}/(1-r)^2`$ on the mean event count. If d=0, the next event is terminal. A bound valid in every case is

```math
J_{\rm nav}=1+Mn_0+\frac{2M^2r^{n_0}}{(1-r)^2}.
```

Let τ<sub>j</sub> denote successive completed-event times, extending them by the terminal time after termination. Whether J is at least j is known at τ<sub>j−1</sub>. The bounded-block argument bounds the conditional mean wait for the next required event by L. Conditional expectation and monotone convergence therefore give

```math
\mathbb E\tau_J
 =\sum_{j\ge1}\mathbb E\left[
    \mathbf1_{\{J\ge j\}}(\tau_j-\tau_{j-1})\right]
 \le L\mathbb E J\le L J_{\rm nav}.
```

Each required next event is almost surely finite by the block bound, and the event-count tail makes J finite almost surely, justifying the stopped sum. This bounds all navigation actions, without independence between event counts and waiting times. [44]

#### Operation, candidate cycles and the physical error budget

Cycle through the candidates in B. Start fresh counters for each navigation stage. On rejection, begin the next candidate at the current state. On target entry, choose a qualifying component containing that state, reset the statistical counters once, and choose uniformly among its U-actions. Test after each completed row sample as before. A revealing transition immediately invokes the already constructed policy for its winning lower-support state, taking precedence over simultaneous rejection. The action producing that transition is counted at the old support; the continuation begins afterward.

<a id="stationary-operating-pair-kernel"></a>

When the actual rows are normalized and all their positive successors remain in the component, the uninterrupted stationary operating policy has the following pair-chain construction. Give every retained pair f a strictly positive weight w(f), with the weights at each used source state summing to one. Its transition from e to f is P_θ(e,source(f))w(f). Grouping the sum over f by source state, using those local normalizations and closure of all positive P_θ-successors, gives total mass one. Its positive edges are exactly the positive physical successor edges followed by a retained choice. A state-graph path therefore lifts to a pair-chain path; the nonempty-successor clause supplies its initial step. Strong connectivity of the component yields irreducibility of this pair chain. Uniform weights are obtained from the reciprocal of each nonempty source fiber's cardinality. This construction concerns the uninterrupted stationary policy; it neither makes the rotor's physical projection Markov nor conditions on future nonrejection. [Q250E-168]

[Q250E-168]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5b7e23bf7aca12b0529cb77362bf1cb93d54fc1567fe5db7e9d8d000b5d50d99/StationaryPairChain.lean

For actual θ and an operated φ-component, three cases exhaust the possibilities.

* If all full rows match, self-verification makes every used pair θ-good and gives zero θ-exit probability. The stage may last forever with no bad cost; its false-rejection probability is at most ε/2.
* If some used pair has a θ-positive exit, the strongly connected internal graph and uniform action choice give a conditional exit probability at least q within N actions. The expected time to exit is at most L, and statistical rejection can only end the attempt earlier.
* If there is no θ-exit but some full row differs, the uninterrupted uniform component policy is a finite irreducible θ-chain. Ignore other rejection tests for analysis and let K be the first tape count at which one fixed differing coordinate would reject. Then $`\Pr(K>k)\le2r^k`$ for $`k\ge n_0`$, so

```math
\mathbb E K\le J_{\rm op}
 :=n_0+\frac{2r^{n_0}}{1-r}.
```

The conditional mean wait to the next completed sample of this row is at most L. Survival to its next sample is determined after the previous sample, so the same stopped-sum calculation bounds mean rejection time by $`LJ_{\rm op}`$. Other tests can reject sooner. Since $`J_{\rm op}\ge1`$, this is a common conditional bound on harmful operating cost in the last two cases.

For the true candidate, navigation falsely rejects with probability at most ε/2. Given target entry, fresh operation falsely rejects with probability at most ε/2. Except on their union, the attempt either hands off to a winning smaller support or remains permanently in an actually good component. Every completed candidate cycle includes a true-candidate attempt. Iterated conditioning bounds the expected number of attempts begun at support B by $`|B|/(1-\varepsilon)`$. Thus its local expected bad cost is at most

```math
C_B=\frac{|B|L(J_{\rm nav}+J_{\rm op})}{1-\varepsilon}.
```

Only one proper-support handoff ends this level. If *H*<sub>*C*</sub> bounds the lower-support continuation from every state in its winning region, set

```math
H_B=C_B+max_{\varnothing\ne C\subsetneq B,\ W_C\ne\varnothing}H_C,
```

where an empty maximum is zero. Induction gives a finite bound, with the simpler global estimate

```math
H_B\le
\frac{|B|(|B|+1)L(J_{\rm nav}+J_{\rm op})}{2(1-\varepsilon)}.
```

No exit-triggering action is lost or counted twice. Finite expected nonnegative bad count implies almost-sure finiteness. Together with necessity this proves equivalence of conditions 1–3 under the stated randomization resource. [44]

#### Deterministic scheduling without resetting away progress

The action coins can be removed by retaining a local round-robin counter at every state. Fix an order on each allowed navigation menu, or each selected operating menu. On a visit to s, select its next action and advance its counter modulo its menu size; leave other counters unchanged. Reset the counter vector only at a new navigation or operating stage. In particular, tests, returns to an anchor and the analysis-only H-row milestones do not reset it. [45]

For a fixed stage, augment the physical state with the whole counter vector. With at most a actions per state, this finite chain has at most $`Z=Na^N`$ states. Every positive augmented transition has probability at least p. Consider a closed strongly connected class of the augmented chain and its physical projection D. A positive cycle through an augmented vertex over s returns to the same counter vector. Its positive number of departures from s must be a multiple of the menu size. Consequently every prescribed action at s occurs on the cycle. Closure includes every supported successor of each such action. Thus D is closed under all prescribed actions at all of its states. The physical process alone need not be Markov, and the augmented chain need not be irreducible.

For navigation, kill this auxiliary chain on an H-row sample, target entry or support exit. A closed nonterminal class would project to states avoiding the target and using every allowed action. Avoiding H makes all their θ- and φ-rows agree. Avoiding exits makes their θ-exit probabilities zero and therefore their φ-exit probabilities zero. Their internal successors stay in the projection, contradicting the fixed-point path to a φ-target or φ-exit. Thus every active augmented state has a path to a terminal event.

A shortest such path uses at most Z transitions, each of probability at least p. The conditional probability of an event within Z steps is at least $`p^Z`$, uniformly over **every** counter vector. Therefore the conditional mean wait is at most

```math
L_{\rm rr}=Z/p^Z.
```

For operation, a closed augmented class avoiding a possible exit would project to a nonempty set closed under every internal U-edge. Strong connectivity forces that projection to be the entire component, including its exit-bearing pair, a contradiction. If no exit is possible, kill at the next sample of any specified used pair; the same projection argument rules out a closed class avoiding that pair. Both waiting times are bounded by L<sub>rr</sub>.

Per-row tapes remain independent with their actual row laws under this deterministic action schedule. The deterministic-count concentration, selected-count union, completed-event stopping argument and candidate-cycle proof therefore remain valid with L replaced by L<sub>rr</sub>. The resulting policy has

```math
\mathbb E_\theta\mathrm{Bad}_\theta
 \le\frac{|B|(|B|+1)L_{\rm rr}(J_{\rm nav}+J_{\rm op})}
               {2(1-\varepsilon)}.
```

Take ε=1/2 so each stage receives allowance 1/4. All threshold searches then compare exact rational expressions and terminate; no noncomputable real testing parameter enters the effective construction. Its expectation is over the random transitions, not private action coins. The policy needs only local counters and empirical counts; the augmented graph is a proof device, not a structure it must construct during execution. The rotor has finite memory, but the full learner retains unbounded sample counts. Condition 4 is proved without asserting a stationary finite-state implementation or a practical learning-time bound. [45–46]

<a id="after2134-tenth25-changing-menu-residue"></a>

A changing cyclic menu requires a different residue contract from a fixed menu. Counts 0 and 2 agree modulo 2 but select different positions modulo 3. If every menu has size at most a≥1, all menu orders are fixed, and the count advances only on departures from its own source, retaining n modulo L=lcm(1,…,a) preserves n modulo every possible menu size: each such size divides L. Among single-modulus representations preserving these residues for every nonnegative count, L is minimal in the divisibility order, since counts 0 and M have the same residue modulo M and force every k≤a to divide M. This is elementary divisibility reasoning, not extrapolation from the source's bounded loops. It preserves the cyclic selection for a supplied menu, not the history-dependent rule that chooses that menu, the phase index or empirical statistics. In the source's two-action control, counts 1 and 3 have equal rotor parity and zero successes, but the phase 1 rejection test with target frequency 1/2 and tolerance 1/4 is false at count 1 and true at count 3 because its strict count gate changes. This is a row-test collision, not equality of complete generated-controller states. The source was read without running its finite assertions. [AFTER2134-T10-227](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/research-v6/controller_chain/interface_checks.py#L15-L35)

Resetting at every action would always select the first action. Resetting at every first return to an anchor similarly starves later actions there. For a state whose first action is an uninformative self-loop and whose second is informative, retained round-robin uses the second on the next visit; repeated reset never does. The proof's uniformity over accumulated counter vectors is therefore substantive, not an initialization convention.

The retained RoundRobinPolicy body exhibits the same starvation risk at its actual policy definition: it computes the visible state from the newest receipt but passes the constant counter zero to cycleAction. Its later membership, actual-action and fairness arguments instead use historyVisits or visitsBefore. A recurrent state with two retained actions therefore need not cycle through both under the written policy. The total seed-independent history interface and reconstructed departure-count identity are separate from the missing connection between that count and the chosen action. These are exact-source inspection findings, not a fresh compiler or dependency validation. [Baseline250 source 99](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/303af660150264f1424c5e7fa2b2d66362c2aeda2b8471ae630c35a0f3b083fd/RoundRobinPolicy.lean)

The additional scheduling variants expose two different ways to lose local fairness. RoundRobinSchedule defines cycleAction with 0 modulo the menu size, ignoring its n argument, although its following at-index and recurrence declarations use n modulo that size. With two actions the written selector is constant. The distinct RoundRobinPolicy instead passes the complete history length, while its action-trajectory proof uses the departure count of the current source state. Even with an ordinary correctly cycling selector, a state revisited only at even times can always receive the same position in a two-action menu, leaving its other action unused. Membership in the menu and measurability remain weaker than fair cycling. The exact imported selector for either body was not resolved or executed, so these are separate local-interface discrepancies, not a claim that the two files necessarily belong to one compiled closure. [SUB-P21-101](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/60bf2ae106a7d5feea7d8964110cfe938e37cf5a9c76484e2d806a1acd5fee76/RoundRobinSchedule.lean#L10-L93) [SUB-P21-113](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/63abc64f8858c7089e47c9e33675e69390a3cb67be505494610a780b7f12a5ce/RoundRobinPolicy.lean#L17-L101)

#### Exact computation and reduction to the earlier models

The component calculation has a finite pruning algorithm. For fixed B,W,θ, retain the allowed θ-good pairs with zero θ-exit probability. Compute their maximal end components. Within each, remove any pair rejected by a model agreeing with θ on every full row of that component, then recompute. Every valid self-verifying subcomponent survives: it lies in a current maximal end component, and a model matching that larger component also matches the subcomponent and accepts all its pairs. Pairs outside every end component cannot belong to a valid one. At termination the surviving maximal end components are good and self-verifying. The invariant places every originally valid component inside a returned one, and any larger valid extension would contradict maximality. Their outputs are exactly the maximal qualifying components. Intersecting valid components have a valid union, so maximal qualifying components have disjoint state sets. Target entry therefore admits a definite component choice. [44–45]

At most M pairs can be deleted in one such computation. Exit positivity is a finite rational sum; internal reachability is a graph search. At most N strict region decreases occur for each of at most $`2^{|\Theta|}-1`$ nonempty supports. Region decision takes $`2^{|\Theta|}`$ times a polynomial in the explicit finite state, action, model and rational input. With a fully listed support-indexed menu table the operations are polynomial per table entry, with the stated graph work. A succinct menu representation requires its own analysis. This bound excludes the threshold search, rational-expression sizes, statistical running time and controller memory; none is asserted small.

If all live models have common transition supports on every lawful pair, no proper support update occurs. All exit sets are empty, the support recursion is unused, and the criterion becomes the greatest fixed point of common-support safe reachability to self-verifying components. Replacing graph reachability by per-model almost-sure target reachability gives the same greatest fixed point: the latter operator is contained in the former, while at a graph fixed point uniform navigation, or the retained round-robin proof, reaches the required target with a geometric bound. Intermediate iterates can differ. A state forced to branch to a target or a bad trap has a target path but lacks almost-sure target reachability until viability removes the trap and its unsafe predecessors.

The exact common_graph variant inspected here omits the rival test required by that criterion. In verifying_components it sets same=[theta], so intersecting its already theta-good action sets with good[j] for j in same removes nothing; deleted_actions is consequently zero. Consider one observed state s, two licensed actions a,b, and two hidden models with identical deterministic self-loop rows for both actions. Let the good-pair sets be {(s,a)} and {(s,b)}. Each per-model calculation returns its own singleton-action component and target {s}; backward reachability therefore retains {s}, so the written iteration returns that state as winning. But the intended success condition is eventual perpetual membership in the true model’s good-pair set under one common observed-history policy and common seed law. Identical observations give the same action-sequence law in both models. The events “eventually always a” and “eventually always b” are disjoint, and cannot both have probability one under that law. The missing matching-model deletion is therefore consequential for that semantics. This is a manual counterexample to this exact source body, not a runtime failure, a defect attributed to another published implementation, or identification of any separately named common_graph import with these bytes. The input validator’s exact rational rows and common positive supports do not repair the omission. [AFTER1884-X25-146](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/76315fbba8d74d1adb4b130ec3d6d1e0c9af91d9c22ef04720b004b551f874a8/common_graph.py#L15-L42) [AFTER1884-X25-146](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/76315fbba8d74d1adb4b130ec3d6d1e0c9af91d9c22ef04720b004b551f874a8/common_graph.py#L89-L129)

A different common_graph body errs in the opposite direction: its verifying_components sets same to every hidden model, rather than to the models whose full transition rows agree on the component. Thus it deletes a pair rejected even by a statistically distinguishable rival. For an exact finite comparison, take two observed states, two lawful actions a,b, and two hidden models. At either state and under either action, let the first model's next-state row be (3/4,1/4) and the second's be (1/4,3/4). Let only a be good at both states in the first model and only b in the second. Supports coincide and all displayed input-validation conditions hold. Each model's own good-action graph is a closed strongly connected two-state component; the other model disagrees on every used full row, so the stated matching-model criterion does not require that rival to accept its pairs. The written all-model intersection instead removes every allowed pair, leaving no target and then no winning region. This hand-worked distinction concerns the exact finite selector body, not an executed failure, a replacement for the ordinary stochastic theorem, or identification with the earlier same=[theta] implementation. The program itself supplies no learning runtime. [AFTER2134-F5-115](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/93e5dee53c6499d4d635203bfea57c0680f8c40495cb4384a632c78359279130/common_graph.py#L15-L42) [AFTER2134-F5-115](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/93e5dee53c6499d4d635203bfea57c0680f8c40495cb4384a632c78359279130/common_graph.py#L72-L129)

The separately received common_graph body implements the numerical matching condition omitted by those two variants. Its candidate component E forms same from exactly the models whose full probability rows equal the candidate’s on every pair in E; it then retains only actions good for all of those matching models and recomputes end components after any deletion. In the preceding one-state example with identical rows and disjoint good actions, both models match, so the candidate’s only good action is deleted and the region becomes empty. In the two-state example with rows (3/4,1/4) versus (1/4,3/4), only the candidate matches its own component, so its two-state good-action component survives and the outer iteration retains both states. These hand traces separate this exact body from both the candidate-only and all-model selectors. Its input contract requires exact rational normalized rows and common transition supports on lawful actions, and its output explicitly remains a finite candidate region and component witness. Reading the correct selector does not independently qualify the entire graph implementation, construct its learning policy, validate stochastic correctness or establish a new execution. [AFTER2634-SECOND25-029](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ca972c22bea5596132cdd3b634beebe209891a0c548ceea598e13c9a2d67fa32/common_graph.py#L15-L38) [AFTER2634-SECOND25-029](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ca972c22bea5596132cdd3b634beebe209891a0c548ceea598e13c9a2d67fa32/common_graph.py#L68-L125)

If the row, acceptance and menu depend only on the action and live support, regard the current state as the last observation. Inductively each *W*<sub>*C*</sub> is either all of S or empty, and $`\mathcal A_{B,S}`$ is exactly the set of actions with winning proper observation successors in §7.12. A progress action makes $`E_\theta(S)=S`$. Without progress, a qualifying component supplies a self-verifying action set by taking its used labels. Conversely, for any nonempty self-verifying action set with no θ-progress, take D to be the union of its θ-observation supports and use every action at every state of D. Every row stays in D, the union graph reaches each state of D from each other state in one step, and any initial state can enter D. Hence $`R_B(S)=S`$ exactly when every live model has progress or a self-verifying action set; otherwise it is empty. This is the recursive criterion already established in §§7.12–7.13. Their formal endpoint evidence does not by itself kernel-check this stateful theorem. [36–44]

#### Examples, boundaries and antecedents

A revealing initial action can send two models deterministically to different terminal states, each with an accepted singleton continuation. The initial state wins even when the whole-family self-verification condition at either terminal would fail. If one revealed singleton instead has no accepted continuation, the child-region test prohibits that action. Learning the model does not repair an irreversible losing successor. Support- and state-dependent menus must change to Γ(C,y) on the actual observed successor, not retain the old menu or consult an unindexed union of winning states.

A second example isolates navigation cost. At state 0 let candidate φ, under either action a or b, return to 0 with probability 1−η and reveal itself at state 1 with probability η, for rational η>0. Under θ both actions always return to 0. State 1 has a φ-good continuation; at 0 only b is θ-good. Then φ can win by revelation, and b supplies a θ-self-verifying component. A false φ-navigation attempt under θ never reveals φ or reaches its target, but every observed row differs. Once either action has *n*<sub>0</sub> samples the test rejects, which occurs within $`2n_0-1`$ actions for two actions. Untested uniform navigation would use the bad action a infinitely often. At η=0 the row distinction and revelation disappear; choosing incompatible acceptance requirements then makes the initial state losing. Exact zero versus positive probability cannot be replaced by a numerical tolerance.

Full rows are also essential. With one action, let θ₀ remain at 0 and accept there, while θ₁ stays at 0 with probability 1/2 and moves to its revealed state 1 with probability 1/2, accepting only at 1. Both terminal rows self-loop. Repetition succeeds, with zero bad count under θ₀ and mean bad count 2 under θ₁. The full rows at 0 differ, so its component is θ₀-self-verifying. Conditional no-exit rows coincide; substituting them would wrongly eliminate that target. Irreversible traps and identical transition laws with incompatible targets remain obstructions, and a single reachability pass cannot replace the state fixed point.

The model and tools have established antecedents. Chadès and collaborators' hidden-model MDP includes visible states and model-dependent transition and reward functions; its finite-horizon value-threshold result has a different objective and quantifier structure. [47] Support refinement, belief-restricted winning regions and common components occur in work on multi-environment MDPs, including Suilen, van der Vegt and Junges and the common observed-state parity formulation cited in reference 31. Those results retain their own objective hypotheses. [31,48] POMDP-lite likewise represents a family of visible-state MDPs indexed by a hidden parameter and studies Bayesian planning guarantees. [49] Duan and collaborators synthesize policies for asymptotically detecting a fixed MDP from its state-action history. Correct eventual action need not identify the model, while identification through infinitely many rejected probes need not give finite bad count. [50]

The concentration estimate is classical; the completed-event and augmented-state arguments supply the required physical-cost obligations here. The source's separate common-support regenerative and bounded-regret comparisons remain distinct evidence, as does its comparison with the later journal edition of the detection work. A later corrigendum alone establishes no mathematical correction to the result used here. These bounded comparisons neither establish priority nor prove absence of a published equivalent theorem. This section supplies ordinary proofs of the stated conditional claims, not a new kernel execution, recovered historical review seal, empirical validation or inference of understanding or normative authority from successful control.


#### Hidden priorities and recurrent fairness

The same finite model can attach an integer priority $`d_\theta(s,a)`$ to each state/action pair. The objective is that the minimum priority seen infinitely often is even. The model is fixed but hidden, and its priority values are not extra observation feedback. A policy is selected before the actual-model quantifier and must attain probability one under every initially live model. A supremum of success probabilities equal to one is a different statement. [56]

There is a direct parity version of the state-region criterion above. Preserve the support recursion, safe actions, internal edges and candidate exit sets. In a candidate φ-component, retain zero φ-exit probability, internal closure and strong connectivity. Replace the requirement that every matching model accepts every pair by

```math
\min\{d_\sigma(s,a):s\in D,\ a\in U(s)\}\text{ is even}
```

for every live σ whose full rows agree with φ on all used pairs. This includes φ itself. Let the target be the union of these components and take the same greatest reachability fixed point inside each support. Membership is equivalent to existence of a common lawful almost-sure parity policy. The statement permits arbitrary history memory; it supplies neither a finite expected odd-visit count nor a memory bound.

The semantic boundary controls make the seed quantifier explicit: empty support cannot satisfy SemanticWinning, and an empty seed type cannot carry the required probability law. The computed-region equivalence used by these controls is stated for Unit with its deterministic witness, not for every fixed seed space. This does not weaken the separate arbitrary-seed impossibility direction. [NEXT-BOUNDARY12-079](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2ac064d40a30e83f617bb8d8ffa41e369243bfe22588888472eba12794f4870a/SemanticBoundaryProbes.lean)

For necessity, parity is unchanged by deleting a finite prefix. The positive-history continuation argument therefore puts each used action inside the same safe region conditions. On a positive no-exit tail, the exact recurrent pair set is a zero-exit end component. Choose a finite positive prefix and kill at the first outside pair or support change, as in the preceding proof. Equality of full rows transfers the measurable event on which exactly those retained pairs recur. Each matching model must have an even minimum on that same set, or its transferred event would be a positive-probability failure. This supplies the parity target and the post-fixed-point inclusion.

The deterministic revealing control shows why the initial support cannot be treated as an already stable one. Under model m every receipt equals m, and one common history policy switches after its first receipt to action m. Thereafter its state/action pair is (m,m), with recurring priority two, so the source states almost-sure parity under each actual canonical law and all-time membership in the full allowed set. Nevertheless, at the two-model initial support its common internal-successor sets and computed target are empty, and no pair has zero exit probability. Winning here uses revelation and the resulting smaller support, not an initial-support stable target. This is a written canonical-law countercontrol to deleting stability, not an observed run or a refutation of the support-recursive criterion. [SUB250-C20-008](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4dbfdb98c61f7f2390c330dd026a20e810627374db99d27e11b7412a7d9d91af/ReviewerAdaptiveControls.lean#L76-L170)

The exact fixed-model continuation interface makes the restart in this necessity argument explicit. Histories in the provider are newest first: a future record t extends an old record h as t++h. Condition the original observed-history law on $`H_{|h|}=h`$ and read $`(H_{|h|+n}).\mathrm{take}(n)`$. For a positive-probability h, this whole infinite continuation law equals the canonical law of the policy that appends h, started at its latest observed state and using the common posterior private-seed law. The proof first establishes the actual extended-prefix probabilities, reconstructs every finite path prefix from its last history, and then uses uniqueness of the sequence measure. Equality of isolated time marginals without that reconstruction would not suffice. [Q250C-088] [Q250C-090] [Q250C-115] [Q250C-126]

With the same policy and seed law, two models whose full rows agree on E have identical complete killed-history laws: the first outside action's receipt and all later receipts are erased, while alive/dead flags retain the killing time. Consequently their original laws restricted to never leaving E agree on every measurable observed-history event. After h the same conclusion holds provided h has positive probability in both models; their old prefix rows may differ. The event used for parity is the intersection of never leaving E with **exactly** E as recurrent set, not mere containment in E. Restriction preserves original almost-sure properties, and finite-shift invariance identifies the continuation's action parity, so conditional success is derived rather than supplied as an additional assumption. This supplies an even attained minimum for a matching rival whenever that exact surviving recurrence event has positive mass. It neither normalises the never-leaving event to probability one nor assumes a conditioned process is iid or Markov. [Q250C-087] [Q250C-089] [Q250C-119] [Q250C-120] [Q250C-121] [Q250C-125] [Q250C-132]

For arbitrary private-seed policies, the formal lawfulness quantifier is: for each finite history with nonempty live support, almost every seed chooses a menu action whenever that history is action-compatible. It is equivalent to zero probability, under every initially live model, of each history followed by an illegal next selection; no receipt of that next action is conditioned on. A positive history has a positive row-likelihood factor, so cancellation recovers the seed-level condition, while a null history contributes zero. Compatibility, live-support concatenation and restriction to the common posterior prove lawful restart. This seed-almost-everywhere contract must not be strengthened to legality of every individual null-seed branch, nor weakened to a single chosen-model simulation. The deterministic constructed policies separately prove their all-compatible-history invariant. [Q250C-122] [Q250C-123]

The selected LawfulRestart variant does not retain that compatibility premise: its Lawful definition uses True instead. This demands menu legality at almost every seed for each nonempty-support history even when that seed could not have generated it. The proof nevertheless treats the new True premise as a compatibility witness for the restarted history and later passes a compatibility proof to a menu implication whose displayed premise is True. Support concatenation and posterior absolute continuity remain separate useful steps, but they do not reconcile these proposition mismatches. The stronger restart statement may admit a different proof; this finding is a defect in the displayed contract/proof pairing, not a proof that that stronger statement is false or an observed compiler result. [A750-F50-005](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ae803d807773a5de12d87d9a258542e35eae8fc535a9ca7da9dce1b9c2c6edcc/LawfulRestart.lean#L19-L61) [A750-F50-005](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ae803d807773a5de12d87d9a258542e35eae8fc535a9ca7da9dce1b9c2c6edcc/LawfulRestart.lean#L63-L84) [A750-F50-005](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ae803d807773a5de12d87d9a258542e35eae8fc535a9ca7da9dce1b9c2c6edcc/LawfulRestart.lean#L88-L113)

For sufficiency, the navigation, empirical-row testing and conditional milestone estimates use transition rows and candidate target/exit reachability, not binary acceptance labels. They remain valid. In a matching operating component, uniform choice of its actions gives an uninterrupted finite irreducible chain in which every retained pair recurs almost surely. Intersect this full-measure recurrence event with the event of no later rejection; it is unnecessary to claim that the process conditioned on no rejection stays Markov. The actual recurrent minimum is then the even component minimum. A positive actual exit or a differing row terminates the phase almost surely by the inherited waiting and rejection bounds; a matching phase that later rejects contributes only a finite prefix. Each completed candidate cycle includes the true candidate, whose conditional chance of continuing to another cycle is at most the fixed allowance ε<1. Only finitely many attempts occur almost surely. Support can shrink only finitely many times, so a final matching operating phase persists and wins parity. Merely remaining somewhere in a valid component would not prove this: full-pair recurrence is required. [56] [Q250C-097] [Q250C-101] [Q250C-102] [Q250C-118]

The target computation also has an explicit finite pruning proof. For fixed B,W,φ start with all allowed pairs having zero φ-exit probability and compute maximal end components. In a current component D, if a row-matching model σ has odd minimum priority d, delete **all pairs at that attained minimum**, then recompute components, matching models and minima. Any valid subcomponent E⊆D still matches σ. No σ-priority in D is below d, so if E retained a priority-d pair its own minimum would be the same odd d. Such a pair cannot belong to a valid E. Every valid subcomponent therefore survives each deletion and remains inside some current maximal component. At stability each returned component satisfies every matching model's parity condition. Preservation and maximality make the outputs exactly the maximal valid components. Intersecting valid components have a valid union: a model matching the union matches each part, and the minimum of their two even minima is even.

<a id="pruning-across-intersecting-maximal-components"></a>

For a round that deletes bad pairs globally across all current maximal components, preservation needs one more containment step. If a protected valid component E meets a current maximal component D in a pair, the graph-component union property makes E∪D a component inside the retained universe. Maximality of D then forces E⊆D. Hence **every** maximal component capable of deleting a pair of E contains all of E, and the odd-minimum argument applies to that deletion as well. Choosing only one maximal envelope for E would leave this global-deletion case unproved. The exact `PruningKernel` uses this graph-union fact, finite cardinal maximization and the independently defined validity predicate; its powerset selector is an exhaustive reference, not the polynomial SCC implementation. [Q250E-143]

A distinct retained pruning variant changes the output horizon to U.card−1 while its characterization proof introduces the kernel after U.card rounds and then changes the output goal to that kernel. Its coverage proof likewise uses U.card. The displayed stability theorem only supplies the bound n≥U.card; no equality of the two horizons is supplied in this body. The graph-union preservation argument is still visible, but this variant cannot be silently substituted as evidence for the exact stabilized-output characterization. This is a source-text mismatch, not a recorded compiler or runtime outcome. [NEXT-G9-191](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/3ec947139d4a49672622220662d647fb32e220e3d68121e392a6af7b85af3e50/PruningKernel.lean#L224-L289)

Another PruningKernel variant changes the deletion predicate rather than the horizon: BadPair requires priority modulo two to equal zero. Its preservation proof still invokes the odd-minimum avoidance lemma, and its stability proof still constructs a bad pair from an odd minimum. A one-model singleton component of priority zero is valid under the independently displayed parity test but is deleted by this predicate. The graph-union/maximal-envelope argument and cardinal stabilization of the contracting iteration do not repair that loss of preservation. Consequently the copied exact-output characterization is not established by this body. This is an elementary source-level countercontrol, not an observed execution failure or a change to the correct odd-layer algorithm. [A750-F50-030](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b46ef9f32ca1036dc4a4d43025a42b52ad1f976f1529ba847fca553c54964164/PruningKernel.lean#L30-L74) [A750-F50-030](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b46ef9f32ca1036dc4a4d43025a42b52ad1f976f1529ba847fca553c54964164/PruningKernel.lean#L113-L187) [A750-F50-030](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b46ef9f32ca1036dc4a4d43025a42b52ad1f976f1529ba847fca553c54964164/PruningKernel.lean#L224-L289)

[Q250E-143]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/d16d51d77c59f0538952e1401e105e699fd6d2648df3aa3db8dbf3c09888a253/PruningKernel.lean

<a id="finite-parity-output-harness-boundary"></a>

A separate `IndependentOracle.lean` supplies a finite output harness rather than an in-file oracle comparison. It decodes two states, four pairs and three models, with base-4 row labels, priorities 0–5, live/allowed masks and a candidate reduced modulo three. Its 4,096 literal inputs include eight row/priority choices for each of the 256 graph codes with all models and pairs enabled, followed by 2,048 inputs varying the masks. This exhausts the first block's graph coordinate, not the full input product. `solve` calls the imported `SCCPruning.parityOutput`; `main` prints the case index, encoded component family and used-source-state union. No expected answers, comparator or semantic correctness theorem occur in this file. The title alone therefore supplies no independent verification, and the fixture count is not a newly observed passing result. Imported definitions and any external comparison remain separate obligations. [B141-031]

The separate Python oracle supplies a direct expected-answer construction for this finite interface. It enumerates all nonempty allowed pair subsets, requires nonempty successors confined to their source states, checks strong connectivity by Warshall reachability, and tests an even attained minimum for every live model whose row labels match the candidate on that same subset. It then retains inclusion-maximal valid subsets and encodes both that family and its used-state union. This does not use the author’s pruning rounds to compute the expected value. Its seeded corpus specifies eight row/priority choices for every one of the 256 graph-support tuples and 2,048 further mask-varying inputs. It also generates a Lean driver calling SCCPruning.parityOutput, but contains no comparison of that driver’s actual output with the expected JSON. The generator was read, not run; generated-byte identity with any retained harness, imported SCC implementation, compilation and the final expected-versus-actual comparison remain separate obligations. Thus the expected-answer algorithm adds useful independent finite evidence design without turning the earlier harness into an already completed verification. [QM-107](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/10256e40895172a0d0c32035aeeba63d59abe0fb7985eda4d2d91888df2f6d9b/oracle.py#L8-L63) [QM-107](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/10256e40895172a0d0c32035aeeba63d59abe0fb7985eda4d2d91888df2f6d9b/oracle.py#L65-L109)

A second two-state IndependentOracle body uses the same six-field finite-case interface but calls the imported executableOutput rather than SCCPruning.parityOutput. Its source assignment is e↦floor(e/2), graph digits choose successor subsets, row labels are base four and priorities base six; live/allowed masks and the candidate modulo three enter that call. The returned family is encoded by powers indexed by pair masks, together with the union of its used source states. Its 4,096 literal tuples have a first block of eight inputs for each graph code 0–255 with all models and pairs enabled, followed by 2,048 mask-varying inputs. Definitions and output driver were read semantically and the dense tuple interior structurally. The file only prints index and result codes: it supplies no expected-answer comparator, external solver comparison, full-product exhaustion or observed successful run. The executable solver dependency and literal fixtures remain necessary. [T33-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f61ae4837d5308f6125b375f08b30690d3d61c4a678a39be4805f87876f137b7/IndependentOracle.lean#L5-L30) [T33-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f61ae4837d5308f6125b375f08b30690d3d61c4a678a39be4805f87876f137b7/IndependentOracle.lean#L31-L4126) [T33-099](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/f61ae4837d5308f6125b375f08b30690d3d61c4a678a39be4805f87876f137b7/IndependentOracle.lean#L4127-L4133)

The separate two-model Oracle harness uses two states and state/action pairs, with eight base5 row digits selecting probabilities0,1/3,1/2,2/3,1 and their complements. Menu bits depend on the support mask, state and action; priorities use base6 digits. For each of512 literal triples, its driver calls the imported winningRegion under all four two-bit support masks and prints the index and four result masks. This is a finite fixture/output contract, not an expected-answer comparison, an independent solver, an exhaustive input-product claim or an observed passing run. The selected table and imported region implementation remain necessary; they are not identified with the differently parameterized normalized or4096-case harnesses. [L34-124](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe9f0b6160ed1de4007af28e58e86873e66fbde52484f5a16667c4f66539b295/Oracle.lean#L4-L18) [L34-124](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe9f0b6160ed1de4007af28e58e86873e66fbde52484f5a16667c4f66539b295/Oracle.lean#L19-L530) [L34-124](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/fe9f0b6160ed1de4007af28e58e86873e66fbde52484f5a16667c4f66539b295/Oracle.lean#L531-L536)

A separate Python source supplies an expected-side reference algorithm for a two-model, two-state, two-action instance class. It solves singleton model supports before the two-model support. Within a candidate state set W it retains an action only when every nonempty successor support either stays in W or enters the previously computed smaller-support region. It then enumerates all nonempty subsets of retained state/action pairs, requiring nonempty internal successors, closure, strong connectivity and no positive exit under the chosen model. A component qualifies only when every rival with the same full numerical rows on those pairs has even minimum priority. The next W retains exactly the states with an internal path to an exit or a qualifying component for each live model; iteration stops at stability. These are explicit finite reference operations, not a proof that a general implementation is correct. [AFTER2134-F25-014](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/84fff403fe54400387a68d1be015dee8319047dcfd23c48101105c18726f5ab9/region_oracle.py#L9-L45)

The requested case population comprises all 256 deterministic row tables and 256 seeded additional tables with entries from {0,1/3,1/2,2/3,1}, together with supplied support-dependent menus and priorities. It would write four expected support masks per case and a Lean output harness calling imported winningRegion. The body neither runs that harness nor compares its output with the expected masks. Its compatible 512-case numeric format does not establish that its generated bytes equal the earlier frozen output-only harness. Thus it supplies a separately readable comparison design, not observed agreement, an exhaustive menu/priority product, a newly verified solver or an identity binding for the unreceived imported implementation. [AFTER2134-F25-014](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/84fff403fe54400387a68d1be015dee8319047dcfd23c48101105c18726f5ab9/region_oracle.py#L47-L86)

[B141-031]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/07154b236eb9d635c08e069fe79c09d6aca25b3ea71ba4e503657ac4f89809ca/IndependentOracle.lean

The outer region reference has a different fuel bound. Its state-set descent stabilizes within the finite state count. Its support recursion is independent of excess fuel once the fuel is at least |B|: the allowed-pair test consults lower regions only for proper child supports, whose cardinalities are smaller. Strong induction on B therefore equates those child regions for any two sufficient fuel values, equates the stage operators, and identifies the bounded result with a fixed point using the canonical child regions. This is the support-recursion argument, not a bound on statistical running time. [Q250E-148]

The retained baseline RegionAlgorithm variant does not perform that state descent: computedRegion passes zero rounds to descend, so every nonempty support with positive recursion fuel returns the full state set. Its later fixed-stage proof invokes a stabilization lemma requiring at least the initial state-set cardinality. Under the canonical target and exit semantics described above, a nonempty state carrier, nonempty support and empty menus give an empty next region step, whereas this zero-round definition returns the full state set; that counterexample is not an independently verified evaluation of the uninspected imports. The canonical account requires bounded state iteration separately from support fuel. This exact-source discrepancy neither changes that mathematical argument nor reports a fresh compiler failure; imported target and reachability bodies were not inspected. [NEXT-R6-130](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/34731eb783051dad67f9d4b0280c6c3f36ba99362d9bc4b6374f890027e749b3/RegionAlgorithm.lean)

Another RegionAlgorithm variant retains the full state-cardinality descent but defines winningRegion(B) using support fuel |B|−1. Its fuel-independence theorem requires both fuel values to be at least |B|, while the final fixed-point proof changes the target to computedRegion at |B| and compares each child with fuel |C|, not the displayed winningRegion fuel |C|−1. No equality bridging these lower horizons is supplied. In particular, the definition returns the empty region on every singleton support because its fuel is zero. The sound contracting-descent and proper-child-support arguments remain visible, but they do not justify identifying this wrapper with the sufficient-fuel region. This source-text mismatch is different from the zero-state-round variant above and is not a reported compiler or runtime result. [SUB250-F28-087](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5e9b1645e6ec73126cd3cf7022075aadad39c2562c5ab5bde91834af0c60a4d8/RegionAlgorithm.lean#L61-L73) [SUB250-F28-087](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5e9b1645e6ec73126cd3cf7022075aadad39c2562c5ab5bde91834af0c60a4d8/RegionAlgorithm.lean#L137-L229)

[Q250E-148]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ca456e211d02a994192809bac318ae3a75684f163daf2f9037346b84517b347a/RegionAlgorithm.lean

Recomputation matters because removing one layer can reveal another odd minimum or a newly matching rival. Deleting all odd-priority pairs at once would be stronger and incorrect. The number of deletion rounds is bounded by the number of pairs, not by the largest numerical priority. Together with the outer region iteration and support recursion, this gives an exponential-in-model-count, polynomial-in-explicit-state/action/rational/priority-bit decision upper bound. It is a mathematical algorithm bound, not qualification of a production solver API or of its learning time. [56]

The newly matching rival has a concrete two-round witness in the finite component control. Use two states and three actions at each state. Candidate 0 and model 1 give every action row (1/2,1/2); model 2 differs only at action 0, where its row is (3/4,1/4). At both states the three priority lists are respectively (2,2,2), (1,2,4) and (2,1,2). Initially model 1 matches the candidate on the full component and its odd minimum deletes action 0 at both states; model 2 does not yet match. On the remaining component model 2 now matches, and its odd minimum deletes action 1. Action 2 at both states remains, with minima 2,4,2, all even. Every row has both states in its positive support, so the retained nonempty two-state action sets are closed and strongly connected throughout this hand trace. Freezing the matching-model list before the first deletion would miss the second obligation. This example illustrates the stated recomputation rule; it is not an executed comparison of the source’s 350 generated systems or a fresh proof of the infinite-policy theorem. [AFTER2634-FIFTH25-119](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d753e7ee96c3ca683d6dbb0a9df63290385c97942356dc449fd3a7b4f2f5193e/components.py#L15-L37) [AFTER2634-FIFTH25-119](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/d753e7ee96c3ca683d6dbb0a9df63290385c97942356dc449fd3a7b4f2f5193e/components.py#L56-L59)

The depth-first control separates the scheduling of this support recursion from the validity of its local parity routine. For fixed finite rational transition tables and a deterministic support/state/action menu, its bottom-up version stores the complete region for each nonempty model support; its alternative answers a requested state-membership question recursively and retains only that Boolean for each proper child query. Both use the same menu, child-support rule and local region calculation. Induction on support cardinality proves their equality: singleton supports have no nonempty proper children, and, once all proper-child answers agree, every lower-safety flag and therefore the common deterministic region computation agree. Skipping further checks after a false flag does not alter that conjunction. Along a nested call, support cardinality strictly decreases, so the stack depth is at most the initial number of models, although children may be recomputed repeatedly. The source specifies eight named systems and a complete small rational-kernel grid, including a four-model case intended to reach depth four; these controls were not executed. Because both schedules share the local pruning code, their agreement cannot independently validate that code, the parity policy-existence theorem or an end-to-end complexity claim. The scalar depth/call counters are finite controls, not an empirical proof of asymptotic memory use. [AFTER2634-FIRST25-018](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c90c5b10edf2e84fc939a38dfa348c30e60f80c63fb557160848ce8077c118ce/depth_first_regions.py#L50-L129) [AFTER2634-FIRST25-018](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c90c5b10edf2e84fc939a38dfa348c30e60f80c63fb557160848ce8077c118ce/depth_first_regions.py#L131-L178)

A forced cycle of priorities 2 and 3 wins while visiting priority 3 infinitely often. Thus general parity has no finite odd-visit guarantee. The exact eventual-good special case assigns 1 to bad pairs and 2 to good pairs. Assigning 0 to good and 1 to bad would allow infinitely many bad visits when good visits also recur. These distinctions are retained by the literal signed service in §§7.15–7.18; its separately proved compiled policy is not silently identified with the stage-local construction here.

One narrow obstruction explains why a hidden objective cannot simply be replaced by an arbitrary finite observable monitor. With a constant action and two full-support coin laws, a fixed finite deterministic monitor driven only by observed receipts has the same positive transition graph in both models and the same monitor priority labels. Its reachable bottom classes therefore cannot yield success probability one in one model and zero in the other. This does not rule out every reduction or an infinite-memory monitor. It is a boundary example, not a novelty argument. [56]

The original generated-policy providers distinguish a semantic witness from a law-preserving transformation. Necessity derives safe actions until a support exit from positive-history restarts, proves that the semantic region is postfixed, and uses strict support-cardinality induction together with finite descending state iteration to place it in the computed region. Sufficiency constructs one deterministic history policy with Unit seed, one finite-family separating tolerance and shared finite choices before the actual model is quantified. Thus an arbitrary measurable-private-seed winning policy entails existence of this deterministic witness; it does **not** entail equality of their action or history laws. Empty support has no computed winner. These are the original generated-region endpoints, not the later literal-body compiler's executable identity theorem. [Q250C-112] [Q250C-113] [Q250C-116]

The separately frozen witness-field clarification narrows what is promised by that returned object. The literal observed-history recursion generatedPhasePolicy has the reported measurability, direct lawfulness and actual-law almost-sure parity proof, with its common parameters fixed before the true model is quantified. But computedRegionWinningPolicy selects from a Nonempty WinningPolicy proof using Classical.choice. Its policy field is therefore a genuine common Unit-seed witness without a theorem here identifying that selected field definitionally or extensionally with the displayed literal recursion. The existence equivalence needs the exhibited nonemptiness proof, not executable extraction of that particular selected field. Nor does it assert equality to an arbitrary original randomized policy's law. This is the clarification's exact source-relative boundary; it leaves the separately proved generator properties intact and is not a failure of the existence iff or a fresh kernel replay. [After4134 fourth25 source 99, lines 3–9](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/42d73619e6f84f904662990b7babd12af2c180cd7c8cfefa3ab2eb756056cae2/WITNESS_FIELD_CLARIFICATION.md#L3-L9)

In that generated controller, the all-compatible-history safety invariant holds for **every** Boolean rejection test, including arbitrary false positives. Statistical accuracy is needed for convergence, not for hard-menu licensing. The actual-run equations reconstruct the source labels from observed receipts, keep the global departure count, test the newly completed history, and clear retained components on support change or rejection. Once support is fixed, the index changes by zero or one; equal index preserves the retained component. The true-candidate non-rejection argument and the cyclic barrier then supply eventual phase constancy, after which an option-valued retained mode either stays empty or keeps one component. The latter arithmetic fact needs no finiteness assumption on the type of retained objects. Fair closed-set navigation and recurrent-row matching exclude the permanently empty mode and yield the stated parity result. [Q250C-095] [Q250C-098] [Q250C-104] [Q250C-105] [Q250C-106] [Q250C-107] [Q250C-108] [Q250C-128] [Q250C-130] [Q250C-133]

The two retained ObservedPhaseController bodies differ at substantive guards. One preserves the correct source-departure counter but returns unchanged memory even after the observed state leaves the retained component; its MemoryValid conclusion still requires membership of that new state in the component, and its last proof branch treats the retained option as if it had been cleared. The other clears memory and increments the phase on component exit, but selects its action using total history length rather than the source state's historyVisits count. The first discrepancy concerns the all-history containment invariant; the second concerns the later local-fairness connection and need not destroy basic menu membership. Both reconstruct source labels from observed receipts and reset on support change or rejection. Those common features do not repair either exact variant, and no fresh compilation or imported-controller qualification is asserted. [SUB-P21-100](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/60bc91dbe929d44223424f99857123a60463975cda8341a93ee285a8ec1c335a/ObservedPhaseController.lean#L18-L76) [SUB-P21-100](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/60bc91dbe929d44223424f99857123a60463975cda8341a93ee285a8ec1c335a/ObservedPhaseController.lean#L104-L192) [SUB-P21-202](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/73f944c23147d27f810dfa4d2cbb49cefe965a8c13535015f3ae12013a34aec3/ObservedPhaseController.lean#L70-L112) [SUB-P21-202](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/73f944c23147d27f810dfa4d2cbb49cefe965a8c13535015f3ae12013a34aec3/ObservedPhaseController.lean#L124-L192)

The distinct observed-phase body keeps support-change priority, component normalization, retained-component exit and generated pair-count reconstruction, but calls its rejection test on the old augmented history h while processing the new receipt (a,y)::h. The support C already includes that receipt. This differs from the completed-history test in the retained controller. A test that is false on the empty history and true on every nonempty history already distinguishes the calls after one receipt when support is unchanged: the old-history version supplies false and the completed-history version true. The memory-safety arguments quantified over an arbitrary rejection Boolean, normalization invariants and explicit history-visit/count identities need not fail because of this timing change. They do not by themselves establish equivalence to the intended empirical controller or its eventual-cost theorem. [NEXT250-Z50-237](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ab75bda498b69399793d93165f60431fa64e02feec8fac7d9589cfbcc83a5569/ObservedPhaseController.lean#L10-L76) [NEXT250-Z50-237](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ab75bda498b69399793d93165f60431fa64e02feec8fac7d9589cfbcc83a5569/ObservedPhaseController.lean#L78-L100) [NEXT250-Z50-237](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/ab75bda498b69399793d93165f60431fa64e02feec8fac7d9589cfbcc83a5569/ObservedPhaseController.lean#L102-L194)

Another ObservedPhaseController body changes the support-change branch itself: advanceMemory returns the unchanged memory m when C≠B. A retained component qualified at B need not qualify at the new support C or contain the new state. The subsequent advanceMemory_valid proof treats a retained component in this branch as impossible, although the written branch has not cleared it. Current-history counting, completed-history rejection and normalization elsewhere cannot restore that missing reset. This differs from the separate old-history rejection and retained-component-exit mutations already recorded. It leaves the exact MemoryValid obligation open for this source, without asserting a compiled counterexample or discarding the unaffected history reconstruction. [A750-T50-120](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c52415b42473bb43247c02bf6cf20f20930b98b90dad34d1f5dc6c96cb2c2d28/ObservedPhaseController.lean#L48-L92) [A750-T50-120](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/c52415b42473bb43247c02bf6cf20f20930b98b90dad34d1f5dc6c96cb2c2d28/ObservedPhaseController.lean#L124-L194)

There is a restrictive case in which an exact law-preserving simplification is available. Fix a selector select(s) and make every support-indexed menu at s the singleton {select(s)}. For any lawful Unit-seed policy, every supported raw-stack run then takes that action at its current observed state. Induction using the same next-unused stack cells identifies its complete acquired-history trajectory with the observation-only policy h↦select(observedState(s₀,h)). The supported stacks have full measure, so their complete Markov history laws agree for each initially live model. The original generated controller specializes this way when the initial state is winning, for any Boolean rejection test. This does not assert equality on arbitrary unsupported histories or compile its unused classical phase choices, and it gives no such simplification for general menus. [C250-131]

[C250-131]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/9e29299170a95e9c0c6845df2ae03def4ff28d5465d2f70fc53f4e93f1073942.lean


#### Posterior determinism as a law-preserving visible-state construction

A finite hidden-state system can meet the observed-state hypothesis through an exact information-preserving construction, provided its **actual joint kernel** is posterior-deterministic. Let Q be a finite hidden-state set, O an observation alphabet and A the actions. The supplied rational probability row is $`T(o,q'\mid q,a)`$, summing to one over (o,q′). Posterior determinism means that for each (q,a,o) at most one q′ has positive mass. Define

```math
p_o(q,a)=\sum_{q'}T(o,q'\mid q,a),
\qquad
\delta(q,a,o)=\text{the unique positive successor when }p_o(q,a)>0.
```

The successor is undefined at zero observation probability. Independent observation and next-state marginals cannot replace this joint kernel: two correlated positive pairs can determine a unique state after each observation even though their product marginals would not. The controller is not given q or the hidden initial state. [57]

A separate exact finite control addresses hidden transitions without requiring posterior determinism. For a fixed stationary choice of a nonempty licensed action subset at each mixed-label support B, it builds reachable product states (x,B), where x is the actual hidden state but the policy chooses from B alone. Positive rational transition weights give the nonterminal substochastic matrix Q. Almost-sure arrival at a homogeneous-label support from every represented initial state is equivalent to nonsingularity of I−Q: in a finite absorbing chain, failure leaves a reachable closed nonterminal class, while absence of such a class gives a positive bounded-block escape probability. The control uses rational elimination and checks (I−Q)t=1 with t≥1; an already terminal initial state has zero remaining cost. Its two-action example lets a reveal only label 0 and b reveal only label 1, so neither fixed action succeeds from both hidden states, while choosing both with positive probability does. A one-sided reveal instead leaves limiting failure mass 1/2 under the displayed equal initial mixture, despite a support-level path to a goal. These examples separate hidden-state product recurrence from bare support reachability. The source only requests finite comparisons with an imported candidate solver, including exhaustive three-state one-action and seeded larger cases. Reading it establishes no successful run or completeness of stationary support policies for arbitrary history-dependent policies, and the criterion does not replace the stronger law-preserving posterior-deterministic construction. [AFTER1884-Q25-077](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/6e106619bdc802667052d6afbcfb884580f84ee675935c1519db2a35cbf933d9/independent_controls.py#L24-L171)

<a id="baseline141-checker-derived-posterior-determinism"></a>

The exact CheckerKernel source supplies a concrete posterior-deterministic joint kernel. At a universal live state it pushes one normalized fair bit through the receipt/successor map; otherwise it uses the action-selected point mass. Distinct branch tags separate live successors, while a shared terminal receipt identifies the same absorbing top or bottom state. The cell update checks a claimed head-symbol mismatch and the shifted-head bounds before interpreting even an accepting destination. Thus this construction derives posterior determinism rather than assuming it; it does not by itself supply a whole-machine simulation, complexity lower bound or fresh compiled verification. [Exact source](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/074270a22703df806c0615cb6ed17ad90de60e37a9d7e6dcefdcd2695e5a696c/CheckerKernel.lean#L37-L122)

The honest-step lemma supplies a narrower positive tape invariant. Initialize every cell-checker from the same complete tape, control and head, and announce the actual head symbol. For an in-bounds running transition, all successor checkers represent the tape with exactly that head cell overwritten and the same new control and head. Their public branch receipts agree, including terminal merging, so pushing the constructed fair or point-mass rows to receipts gives equal receipt laws for all checker indices. This one-step result does not establish a whole-machine language reduction or strategy simulation; it complements rather than replaces the separate state-observation lift. [SUB250-U25-218](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/77a6d3e711c26a58a482d31df0847df2f30bb8fb3a3d845d99fd633c3752fba3/HonestCheckerStep.lean#L9-L47)

The original checker mixture is explicit rather than a hidden boot transition. For a nonempty finite tape, initialAt(i) stores checker index i and its tape symbol together with the common control and head; injectivity in i makes the pushforward of the uniform index PMF supported exactly on those states. Every such state has positive mass 1/m, and with finite control and alphabet the total state mass is one. This fixes the initial-belief support and weights without inserting a transition whose single receipt hides distinct successors. It does not itself prove the subsequent checker simulation or posterior determinism of an arbitrary kernel. [NEXT250-Y25-160](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9dcb8abe7dae57e48678b3865acf960c608e645acb87f196fa013987657967a9/InitialCheckerBelief.lean#L9-L51)

The independent checker controls also give two normalized counterexamples to posterior determinism. Starting from a known boot state and privately selecting one of two distinct checkers under one ordinary receipt leaves two positive successors for that receipt. Suppressing the fair branch tag in the displayed fork likewise gives the same ordinary receipt to two distinct physical successors. In each counterexample both successors have mass 1/2. Conversely, branches may share a terminal receipt when they reach the same absorbing state. Thus moving this initial hidden mixture into the displayed hidden boot transition, or erasing a branch receipt so that distinct positive successors share one receipt, breaks posterior determinism. These are dependency-relative source-level proofs, not a new execution. [NEXT-BOUNDARY12-082](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/2c1e55ed843ac11bac8e248ad1cf174dbf7e771e470bb135a7daebc693f6d158/CheckerControls.lean)

A separate state-observation lift retains only the last live receipt tag, with ordinary and two universal-branch values, plus absorbing top and bottom states. It maps each actual joint receipt/successor outcome to that labelled state. The source first shows every supported original outcome has a compatible label; on that support, observing and erasing the lift recovers the joint outcome exactly. This yields an exact joint-row pushforward and preserves posterior determinism of each original row, rather than replacing the row by independent marginals. The initial lifted checker mixture erases to the original belief and gives every possible checker the same ordinary label, so it exposes no initial index. With m tape positions, alphabet Γ and control set Q, its state count is 3m²|Γ||Q|+2, bounded by five times the original state count. This constant-factor label lift is distinct from the later exponentially sized initial-tag descriptor construction. The imported original-kernel facts remain dependency-relative; no new whole-machine simulation or compilation is claimed. [SUB-P21-188](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/71bf2c2dc8ab5adabe54a9e0fa2d393408a5f54cc6cd2907f4cefca85d6babb1/CheckerStateObservation.lean#L8-L124) [SUB-P21-188](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/research/t20-v6-20261012/sources/71bf2c2dc8ab5adabe54a9e0fa2d393408a5f54cc6cd2907f4cefca85d6babb1/CheckerStateObservation.lean#L126-L181)

The actual label lift has a finite-history consequence beyond one-step posterior determinism. For finite S,X,A,O, erasure e:X→S and observation o:X→O, assume e_*ν=μ and the exact joint row identity (o,e)_*L(x,a)=K(e(x),a) for every x,a. Use the same behavioral policy π(h), allowed to randomize from the entire recorded action/receipt history. Induction gives (h,e(x))_*H_n^X=H_n^S: after appending (a,r), sum H_n^X(h,x)π(h)(a)L(x,a)(x′) over o(x′)=r,e(x′)=s′, replace the inner sum by K(e(x),a)(r,s′), then group by e(x) and apply the induction hypothesis. Observable history laws and conditional erased-state laws at positive-probability histories consequently agree at every finite horizon. For the reported original checker instance the initial label is deterministic ordinary. Both policy interfaces must omit it or prepend it identically: a policy choosing false at an empty receipt list and true at every nonempty list already changes its first action if only one interface exposes that label. No random boot transition or extra action is licensed. The source reports fresh formal checking of its finite-history corollary, but no such compilation is performed here, and no infinite-path theorem, whole-machine language equivalence or EXPTIME lower bound is added. [AFTER3384-THIRD25-066](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/type_collective/pd_checker_annex/FINITE_HISTORY_TRANSPORT.md#L5-L41) [AFTER3384-THIRD25-066](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/research-v6/type_collective/pd_checker_annex/FINITE_HISTORY_TRANSPORT.md#L43-L47)

Let Θ be the positive support of the initial distribution on Q, with k=|Θ|≤|Q|. Treat the initial state θ as a fixed hidden tag. A visible descriptor is a partial function f:Θ⇀Q, together with the last observation $`\ell\in O\cup\{\bot\}`$. Initially f(θ)=θ for each tag and ℓ=⊥. Given action a and new observation o, define the next descriptor by

```math
\operatorname{dom}f'
=\{\eta\in\operatorname{dom}f:p_o(f(\eta),a)>0\},
\qquad
f'(\eta)=\delta(f(\eta),a,o),\qquad \ell'=o.
```

For a defined tag θ, its visible transition row assigns mass $`p_o(f(\theta),a)`$ to (f′,o). Different observations yield distinct visible successors because the last-observation field is retained. This remains necessary when two observations happen to produce the same f′ but different likelihood evidence. The row is normalized and each positive entry is one original joint-kernel entry under posterior determinism. For an undefined tag, choose any normalized completion; that row will never govern an actual reachable history for that tag.

Induction on acquired histories proves the invariant

```math
B=\operatorname{dom}f,\qquad q=f(\theta)
\quad\text{for the actual live tag }\theta.
```

Initially it is immediate. After an observation, the actual tag has positive observation likelihood and remains, its unique next hidden state is the updated coordinate, and every other tag is retained exactly when its likelihood is positive. The live-support update is therefore precisely coordinate deletion. Distinct tags whose current coordinates merge remain distinct possible initial models; replacing the tag set by the image of f would be wrong. Menus may permit the original actions when the nonempty live support equals dom f and reject inconsistent pairs (B,f). From the designated start this guard neither removes an available action nor reveals hidden information. Arbitrary definitions on impossible histories and off-domain rows do not affect the reachable law. [57]

The complete acquired action/observation history computes the descriptor sequence. Conversely, the last-observation field recovers each original receipt from a consistent visible history. These history maps are inverse on reachable histories. Pulling a causal policy through either map preserves the same independent private seed and the same available information; one does not replace a history policy by a policy using only its current descriptor. For every fixed initial tag and seed, induction gives the same selected action and the same next observation mass at every finite history. Finite cylinder equality extends to the full path laws. Equivalently, coupling the receipts path by path makes posterior determinism recover the hidden trajectory from the fixed tag and shared history.

In particular, if the original bad indicator at action index n is $`b(q_n,a_n)`$, assign the lifted indicator $`b(f_n(\theta),a_n)`$. They agree **before** receipt n+1. Initial action n=0 is included with no dummy-action shift. The entire indicator stream, all finite sums, total count, extended expectation and eventual-acceptance event are preserved. Model-dependent priorities are transported in the same way, preserving the full hidden priority stream and its min-even parity event without revealing those priorities to the policy. [56–57]

For a prior with finite positive tag weights wθ, the same policy has prior-almost-sure success exactly when it succeeds almost surely under every positive tag. It has finite prior expected count exactly when every corresponding conditional expected count is finite. Writing $`w_{\min}=\min_\theta w_\theta>0`$, the quantitative relation is

```math
\sum_\theta w_\theta C_\theta
\leq\max_\theta C_\theta
\leq\frac1{w_{\min}}\sum_\theta w_\theta C_\theta.
```

Zero-prior states are not added as adversarial environments. If an initial observation is genuinely supplied before the first action, condition on each of its positive-probability branches and use the corresponding posterior initial tags; this does not shift the action clock. It supplies no authority to invent an initial receipt or expose the hidden tag when the original interface does not do so.

For n=|Q| and m=|O|, there are at most $`(n+1)^k(m+1)`$ visible descriptors: each tag has n defined images or is absent, and the last observation has m+1 possibilities. Dense transition rows and explicit consistency menus have polynomial size in this descriptor count, times an exponential-in-k factor. Nonzero probabilities retain the original rational bit size. Substituting into the finite observed-state procedure yields a singly exponential upper bound in the original explicit input encoding: attained almost-sure hidden co-Büchi winning, and the parity extension, lie in EXPTIME for this finite rational posterior-deterministic class. This is an upper bound, not a matching lower bound or an efficient learning-time theorem. In the co-Büchi instance the criterion also supplies existence of a finite expected bad-count witness. The separately proved deterministic scheduler can be transferred through the same history maps, with its unbounded empirical memory. General parity carries no odd-visit cost conclusion. [56–57]

A deterministic monitor can also be adjoined without enlarging the observation channel, provided its state stays hidden. Let T(y,q′|q,a) be a normalized posterior-deterministic joint row, let L(q,a) be a label read at the current hidden state and action, and let D(z,L) be the monitor update. On hidden pairs (q,z), define P(y,q′,z′|q,z,a)=T(y,q′|q,a)·1{z′=D(z,L(q,a))}. Each row remains normalized and posterior-deterministic: for fixed q,z,a,y there is at most one positive q′, and z′ is fixed. With initial law b(q)·1{z=z₀}, the positive initial support has |supp b| elements, not |supp b| times the number of monitor states. For a common policy using only its seed and the original action/observation history, induction identifies the product's finite joint history law with that obtained by applying the monitor recursion to each original hidden path. In particular the priority stream c(z_t) is recorded before the update at step t. This is an ordinary consequence of the displayed finite kernel, not a new run of the source's 700-system controls or a parity-decision, determinisation or finite-odd-visit theorem. [AFTER2134-N9-204](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9dc9fd85411ed9e1e34b118a19b66b37809966cd47042025bc179ec2fdc7d8ef/check_product.py#L12-L78) [AFTER2134-N9-204](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9dc9fd85411ed9e1e34b118a19b66b37809966cd47042025bc179ec2fdc7d8ef/check_product.py#L113-L123)

Exposing that monitor changes the task. In the source's two-tag example, q∈{0,1} is fixed, every original receipt is zero, L(q,a)=1{q=a}, D copies the label, and priorities are c(1)=2 and c(0)=1. After first choosing action zero, observing z₁ identifies q and permits matching actions forever. Without that added signal, every common seeded policy has the same action-sequence law under both tags. Success for tag zero requires eventually always choosing zero, and success for tag one requires eventually always choosing one; those events are disjoint, so one policy cannot succeed almost surely under both tags. This argument is not inferred from enumerating the finite periodic schedules. Label timing is another separate premise: when q and the chosen action alternate together, the current-state match label is always one, whereas substituting the next state with the same action makes it always zero and reverses the recurring parity. The hidden product preserves the stipulated channel and timing; a visible monitor, randomized initial monitor or stochastic monitor fork is a different construction. [AFTER2134-N9-204](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/9dc9fd85411ed9e1e34b118a19b66b37809966cd47042025bc179ec2fdc7d8ef/check_product.py#L79-L122)

Attainment remains essential. Consider two fixed full-support coin models with distinct parameters, for example 1/3 and 2/3. A policy can wait for a sufficiently long finite sample and then make an irreversible commitment to one model, with error probability as small as desired. Assign priority 1 to waiting and an incorrect committed sink, and priority 2 to a correct committed sink. Almost-sure success would require a finite correct commitment. Some finite commitment event then has positive probability in one model, and full support together with the common seed/history transfers positive probability of that same commitment to the other. There it is wrong forever. No common almost-sure policy exists although the supremum of success probabilities is one. Moreover, any positive probability of an infinitely bad sink makes expected bad count infinite. High-probability commitment is therefore not a finite-expectation witness. [57]

The reviewed descriptor idea credits earlier initial-tag and state-tuple constructions. Its cited observation-compatible parity and reachability-value approximation results retain their own objective and normalization hypotheses; they are not automatically the hidden co-Büchi statement proved through this crosswalk. The full-law, hidden-priority and clock arguments above make the necessary distinctions explicit. They establish ordinary mathematical consequences at the stated finite-model scope, without restoring vanished formal closures, qualifying compiled runtime behavior, establishing field-wide priority, or deriving understanding or normative authority from a controller.


### 7.15 A finite signed service for common lawful parity policies

Section 7.14 characterises eventual restoration in a finite class with a fixed hidden model and fully observed states. A related finite service supplies both positive policy certificates and complete negative evidence for a more general parity objective. The *Mathematical Companion*, entries 12–13, separates two additions to the inherited positive-certificate theorem: exhaustive finite syntax with checkable refutations, and an executable controller compiled from the **literal accepted body**. The theorem about the returned controller concerns its actual observation-history law. It is not obtained by replacing that controller with a previously known successful policy. [Finite signed certification and direct compilation][signed-companion]

#### 7.15.1 The exact finite input and the semantic question

Fix positive integers q,n,k. Models are $`M=\mathrm{Fin}(q)`$, observed states $`S=\mathrm{Fin}(n)`$ and actions $`A=\mathrm{Fin}(k)`$. The actual model σ is fixed but hidden. A valid input supplies exact rational rows

```math
p_\sigma((s,a),y)\geq0,\qquad
\sum_{y\in S}p_\sigma((s,a),y)=1,
```

natural priorities $`d_\sigma(s,a)`$ and sparse menus $`\mathrm{menu}(B,s)`$ for surviving model sets B. Validity includes the positive dimensions, all array shapes, in-range and distinct sparse keys and members, and every row's normalisation. Absent menu entries are not filled in by guesswork. The full interpretation and coding data are part of the input's structured identity.

For an observed action pair $`e=(s,a)`$ and receipt y, define

```math
L_B(e,y)=\{\sigma\in B:p_\sigma(e,y)>0\}.
```

The observed history determines the current state and live support by retaining exactly the initially possible models that give every acquired transition positive probability. A nonempty $`L_B(e,y)`$ equal to B is an internal receipt; any nonempty proper subset is an information-bearing support reduction. The policy knows the history and supplied rows, but has no actual-model argument.

The question is whether **one common lawful policy**, selected before quantifying over $`\sigma\in B_0`$, achieves parity almost surely for every initially possible model. Lawfulness means menu compliance on every feasible, policy-compatible finite history with nonempty live support. Parity means that the minimum model-dependent priority among the state/action pairs occurring infinitely often is even. The probability law is the original Markov observation-history law induced by that policy and the actual row family.

This differs from a hidden-state partially observed process: the physical state is fully observed. It also differs from a changing hidden model, adversarial sure-winning play, and an objective that demands success by a fixed finite deadline. Empty initial support and invalid input are separately rejected admissions, not negative certificates of the same well-posed policy question. The source supplies typed finite starts; it does not thereby supply an external wire parser.

#### 7.15.2 What the positive syntax actually certifies

An accepted body is a finite list of nodes with distinct nonempty support keys. A node for B contains a retained state set W, an allowed pair set D, and exactly one obligation for each $`(s,\theta)\in W\times B`$. Every pair in D starts in W and uses an original permitted action. Its closure obligation covers **every** receipt with nonempty $`L_B(e,y)`$:

- if the support remains B, the next state belongs to W;
- if it shrinks, the body contains a child node with exactly that smaller support and containing that next state.

A rare adverse receipt cannot be omitted merely because an existential exit witness names a more favourable one. Every listed node, including a node not reached from the requested start, remains subject to the body's validity checks.

An obligation at (s,θ) supplies an internal, action-witnessed path to one of two targets. The first is an allowed pair with a θ-positive receipt that strictly reduces support. The second is an entry state of a submitted component $`E\subseteq D`$. The path checks every stored edge and its declared endpoints. It certifies possible internal reachability, not a power to command a stochastic receipt or a bound on the time taken by a policy to reach the endpoint.

A component is a nonempty end component for the common internal-successor relation, with explicit root and linking paths proving closure and strong connectivity. It has nonempty internal successors. For its selected candidate θ, every positive successor of a pair in E is internal, so that candidate has no support exit there. Finally, for every rival $`\sigma\in B`$ whose **full numerical transition rows** match θ on all pairs of E, the attained minimum of d<sub>σ</sub> on E is even.

That last condition permits a candidate to be globally wrong while operationally adequate on the retained component. Equality of positive supports alone would be insufficient: persistent frequencies can distinguish rows with the same support, and the controller uses those frequencies. Nor is it enough that the component is good only for the candidate; an observationally indistinguishable actual rival must satisfy the same parity condition.

The inherited positive theorem states that acceptance of some body is equivalent, for this exact valid input class and initial query, to common lawful almost-sure parity-policy existence. Its policy-to-certificate direction also covers the source's arbitrary measurable private-seed policies. The new signed service uses that theorem at this declared scope; it neither reproves a different game semantics nor infers a finite-body certificate from a finite simulation trace.

The bounded-path provider earns the syntax bound without substituting a reachability oracle for local checks. It first extracts an action witness from each edge of a reachable walk. On extending a simple witnessed walk, a repeated endpoint is handled by retaining the already witnessed prefix ending there; a fresh endpoint is appended with its actual action/receipt edge. The visited-state list stays duplicate-free, so its length is at most the number of states, and the edge count is at most one less. Equal endpoints use the empty path. This is proof-side completeness for the locally checked start, end and every literal edge, not an online stochastic travel-time bound. [F939A-793]

`PathEdgesMutant` retains the start, endpoint and length tests but replaces the edge-validity conjunct by `True`. With at least two states it can then admit a one-step jump in an empty allowed graph. The retained local `Edges` definition does not help if the actual acceptance predicate omits it. The mutant is a rejection target, not another accepted reachability provider; no compiler rejection was newly obtained here. [F939A-766]

[F939A-766]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/d222268e08b6a8960dd349b9b20dd00c2ed53ec1805061b10ddfe915860da41e/PathEdgesMutant.lean
[F939A-793]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/d8e26f21fa37cd8ddf250ab9b440a1b25da481d201e66f3913ce822620e799f8/CertificatePath.lean

#### 7.15.3 Exhaustive finite syntax without replacing the submitted body

Finite semantic state alone does not justify a finite search over arbitrary proof syntax. The source derives explicit syntax bounds from the unchanged positive checker. An accepted path has at most $`n-1`$ edges. Component link lists have no repeated state keys and length at most n. Node obligation lists have no repeated state/model keys and length at most $`nq`$. Distinct nonempty support keys bound the body length by $`2^q-1`$. These bounds apply to the actual admitted syntax, including unused nodes.

For a finite alphabet X and bound b, enumerate all lists of length at most b by the recursion that includes the empty list and extends every shorter list by every element of X. This enumeration retains arbitrary orders and repeated elements. Enumerating all sublists of a fixed finite list gives every finite subset without a choice operation. Assemble the domain in syntax order: paths, links, components, exit or component witnesses, obligations, nodes, then bodies. The checker filters the many malformed or redundant candidates.

Every accepted literal body occurs in this domain. The coverage argument uses its own checked bounds and membership facts; it does not first sort it, shorten its paths, discard unused nodes, identify isomorphic components, or replace it with a semantically equivalent body. This literal coverage is what later lets a negative certificate exclude an arbitrary accepted positive body.

The size can be made explicit. Put $`S(m,b)=\sum_{i=0}^{b}m^i`$ and define the following elementary enumeration-scale expressions:

```math
\begin{aligned}
P&=nS(kn,n-1),&L&=nP^2,\\
C&=2^{nk}nS(L,n),&H&=P(n^2k+nC),\\
Z&=nqH,&N&=2^q2^n2^{nk}S(Z,nq),\\
M&=S(N,2^q-1).
\end{aligned}
```

They expose the growth of nested list and subset enumeration; the source does not present them as a separately formalised tight cardinality theorem. In its one-state, one-model, one-action finite example, the successive enumerated lengths are 1,1,4,5,5,48,49. These are source-reported historical counts. The general positive result is finiteness and literal coverage, with potentially enormous cost.

#### 7.15.4 Refuting a reconstructed finite formula

For each exact input, query and body, reconstruct a Boolean formula from constants, signed atomic tests, conjunction and disjunction. A bounded universal is a conjunction with empty value true; a bounded existential is a disjunction with empty value false. Negation is pushed to literals by exchanging conjunction and disjunction and flipping signs.

The atoms are closed finite tests: exact rational and natural comparisons, finite membership, order and the declared structural conditions. They do not include the aggregate positive checker, a body-validity oracle or the semantic winning predicate as a black box. The formula explicitly expands dimension and array checks, sparse-key validity, row conditions, layout, all node obligations, all positive-receipt closure, strict child support, paths, component row matching, attained even minima and the requested start. Conditionals are represented by the appropriate two implications, so both branches are accounted for. The reflection theorem is

```math
\mathrm{eval}(\mathrm{positiveFormula}(I,c,B,s))
=\mathrm{check}(I,c,B,s)
```

for **all** inputs, not merely valid ones.

A refutation is a finite syntax tree dual to this formula. A false constant or false literal has a leaf. A false conjunction has a refutation of a designated false child. A false disjunction requires refutations of both children. The checker rejects mismatched formula and refutation shapes. Induction proves soundness: an accepted refutation entails that its formula evaluates to false. A structural recursive procedure gives the converse, returning a refutation exactly when the formula is false. No excluded infinite search occurs in this construction.

The receiver reconstructs the formula from the bound input and body. Accepting a submitted list of convenient atomic truth values would not establish the same theorem: those values could describe a different problem. This is why the finite refutation mechanism and the exact source-input binding are both required.

#### 7.15.5 A complete negative certificate and a terminating solver

A negative certificate binds the entire original input, initial support and state, including interpretation and authority-bearing data already present in that input. Reconstruct the complete ordered body domain $`c_0,\ldots,c_{m-1}`$. The negative packet must supply exactly

```math
(0,r_0),(1,r_1),\ldots,(m-1,r_{m-1}),
```

where r<sub>i</sub> refutes the reconstructed formula for c<sub>i</sub>. Validation advances through the expected indices and requires both lists to end together. Omission, duplication, reordering, an extra entry, or a refutation for a different formula is rejected.

**Signed correctness.** An accepted negative packet excludes every accepted positive body. If no positive body is accepted, a negative packet exists and can be constructed.

**Proof.** If a positive body were accepted, literal coverage would place it at some index in the reconstructed domain. Reflection makes its formula true, while the accepted indexed refutation makes that same formula false. Conversely, if all domain bodies fail, reflection makes every reconstructed formula false. The finite refutation procedure supplies its refutation; collect them in the prescribed index order. $`\square`$

Combining this exact finite result with the inherited semantic equivalence gives a negative answer precisely when no common lawful almost-sure parity policy exists, for the valid nonempty query. The inherited reduction from arbitrary measurable private-seed winning policies to positive certificates makes the negative result exclude those policies too. It does not assert that an adversary can force failure on every run, that failure must occur within a fixed horizon, or that the negative certificate is compact.

The solver first checks the declared input and query admissions. It then searches the finite domain in order, returns the first accepted positive body if one occurs, and otherwise constructs the full negative packet. It mathematically terminates. The nested enumeration scale provides no practical deadline or claim that a large negative packet can be produced with available resources.

On the positive branch, the compiled service returns that literal accepted body together with the direct controller described next. Its correctness includes equality to the policy constructed from the actual body and the original actual-history-law theorem for that policy. Returning some extensionally related successful policy without this binding would be a weaker result.

<a id="third-cohort-b-literal-certificate-controls"></a>

The exact-index obligation has a particularly small mutation test. `SkippedIndexMutant` replaces each submitted index by its position in the received list before calling `indexedCheck`. With two submitted entries both numbered zero, this laundering fabricates indices zero and one. Its final guard demands rejection, contrary to what the mutated preprocessing permits. The unmodified index check must consume the supplied indices, not reconstruct a compliant declaration in their place. This is a source-specified failing mutation, not a newly observed test failure. [T750B623]

The path and enumeration controls distinguish literal evidence from its target relation. An overlong cyclic walk can genuinely reach the endpoint and still fail the admitted path-length bound, even when another short witness exists. Changing the stored start, endpoint or a used edge invalidates that particular witness; enlarging the allowed set preserves it. At the smallest dimensions, a valid unused node remains in the enumeration, whereas an invalid unused node rejects the whole body. These facts support the literal-coverage argument above rather than an algorithm that silently repairs or discards inconvenient submitted evidence. [T750B584] [T750B598]

[T750B584]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/9bfe96341b130524ee86c4706bc2e996396ff471f3c03e183928d0c2e74825c5/PathControls.lean
[T750B598]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a1c782816cd0c906fc191e7b29d0777c67a4a18432520b63ad08b8183c6ffe78/EnumerationControls.lean
[T750B623]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a988f2558354481f0e13d920d78e3f19cb7de2ee728e72d4d2e3d67bc94a2470/SkippedIndexMutant.lean
---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored Reference Definitions -->
[signed-companion]: https://github.com/theislampill/orthemology/blob/7b385e4116b052a0132dd740d07b918d3103f648/experiments/orthemology-v5-successors/source-store/10903b3260522cec902c7213a1b93a2c3280922126994c76f95755baadc2a91e/FULL_READER_TEXT_v5.md

<!-- Restored PR #40 owner-work reference definitions -->
[N250-053]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/4d1a2a93b929d3fbac602ff474d9c9d0073e7ec74daa841916f15d4ae226828f.lean
[N250-054]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/1a4efc42a9a182af53edc3a25b96efef555df58d2f97db486ff59acf22f00810.lean
[N250-055]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/27948e1a1aed25219306410c6c81fa531b1df6837dbd60b654d01f52d0aa270b.lean
[N250-058]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/ca68bf5fbf40b48fa167681754349c1a4810ed2648894b078da3a316609dc40d.lean
[N250-060]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/a2f15697c1af301d038255706cf3ebd5b3ea7f18a4c3dd37c0e957b9956c7ae9.lean
[N250-061]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/3b3edbf54647b1347fede8b3a86fcdd17a9b5523d205fdc24bb9c53c7965370c.lean
[N250-062]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/65752a2ce2e7252d52efa6b4a9c9ecc1d2135c03134b5a423dab0ed973ca9354.lean
[N250-063]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/1d42a06db22cc2e080d50483c68df519d268e4ed50d0a23c9209b88064bbc7c9.lean
[N250-064]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/406c9522933dd4fc8dc32bdb73c161984999d9201c69717d3447b3d5f7a1e97b.lean
[N250-065]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/3a13128e581c70a00e1f64501293f2ba3b4137c3fbff21e7c57911d4a291bcf0.lean
[N250-066]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/bd2f2cfb8b72caa988325ac5f62355fe2812e3f28aa3a4dd37ea3193e12b0f27.lean
[N250-069]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/3e43549488d2af9f0b02f9e63733ae8a304c3e46c2efe7687aa5e7ea58b10e0a.lean
[N250-071]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/36d2033ee4f3ab03315ac39eb3d5d5136f303a0f4e82b0fc8dacf872a617761a.lean
[N250-072]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/af2e47783b00fafb9ec13633b8480acc962bd343c943d1d4f03673d5a54ffed7.lean
[N250-073]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/735a5da929af86fa1996e756f5debdabf77b3be983f2b373e4d320ad3245e067.lean
[N250-074]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/5e14a625c10df302da844b569995bedf42645ca3c624d9b5fcef920892742f10.lean
[N250-078]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/30f92e1727d50f112a79b8ab92237bc71d931dfa21e5591a992f5b991acfaee5.lean
[N250-079]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/188335c22604c9606c73bec89e9987d32036d74d28f2c8df655ec70efa85e33c.lean
[N250-081]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/2e5d03186629139de5b9fd786e812dde4869ae550fb752a4828fa4839d88572a.lean
[N250-082]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/f8f7e9ff23cfeb214b7ed284e38fe7e57ed9a69f844c7ec3a36e1945091d038a.lean
[N250-083]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/b9d7a503652c0476ec10b1825ccc882ca9e23ca53b1b9d7b9ab2c9a2e1308347.lean
[N250-084]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/a2ca7fd6c6527081fe8f2783686755724cbecba1ed838c2a1c3d725ab190b479.lean
[N250-086]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/1a784e59481b23df540b1627523ac79fcd9dfc2c02228483c6957f701d3e7397.lean
[N250-087]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/6d4bebc7005e13148507bfb1673e395cc7d405c19c7eb5efc3844087365ce119.lean
[N250-089]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/cf9ae1b55c3159c813495af65224155e4ddf12e5c8245fbbf4e90645751ef655.lean
[N250-091]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/7b4d87b65c97d0d42b61d25aa81635ee6f1be7d72bcb0d49a08ea859aa960e44.lean
[N250-093]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/5ab7faee89f837fe1e53325f9b496f5c6a9567e36514f12056a4abf9681f9943.lean
[N250-094]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/7e1836f52ebe4ea8d57dddf716e8b47ba294384195c764f3a3f45dd68683ceb0.lean
[N250-095]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/3bcf5f5e350078473135778e0a9c0c81d4fde3e19426a0ea20541b5fed787fd8.lean
[N250-108]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/e69b816ffff722823cba3f4d90ec5bc89c78f5c1315ecbc3057e3abd022bc72f.lean
[N250-114]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/95cb6d9955e1dbf8634cf96c3558cf43a2537b53ba1358da90046895a0a89486.lean
[Q250C-085]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/24cf86efc439d077f7860aabf90f455d75269130094d94c46bc6734bacc2aaf9.lean
[Q250C-087]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/06d403f36ee3cb95094a53b4a53eea72810565fc66ac1fb0607fef9b01922a9b.lean
[Q250C-088]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/1547d34d2a53302e070e7a02131f242f9cb1d80f6aa0f96fc478844f630703a3.lean
[Q250C-089]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/48f69898de357b1cce90acfa6d575cf0688fae41821c8376a4a395bea1ba04c8.lean
[Q250C-090]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/987df7f2262b0b2a5e74bd4aee521b3315d61ca97d1e308ef6b10223f20d48f2.lean
[Q250C-091]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/cfcafcc7e1ebcda71370644b4b89c84a9948353e9115ed2e3a7807b78079a97e.lean
[Q250C-095]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/eb29e22c35c3a366d440669da516663f9fe56601794f98ba8dbc81958ab7d5b7.lean
[Q250C-097]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/566f01a571617215b71386917896044a7dc150e84130dcd0f92f36e45038f414.lean
[Q250C-098]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/c497220e36e59578dc8d1efa53bfac17014446fcc84826f3af37f270d9f6e8f3.lean
[Q250C-101]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/f7af0f36a68359e8b20b5c85ca527e07191c43686ec345b7d08f582bb4741e24.lean
[Q250C-102]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/71acea2c2028a111c1e15ddc85f76f0dd59efb639f9a0372bc35a320c7f4e3ef.lean
[Q250C-104]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/db9ec6cae92ba47810fd360afa3eda2b4447327378a032b17d87afef743a67c4.lean
[Q250C-105]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/3c52bf3ff7d270ef0343f1d41223b3aacc8a748df216d130a580ff338dd94174.lean
[Q250C-106]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/df0a80d810a176bb32b8a5574039115e823bfbeaa588a3ed23a52a7d7aa10a91.lean
[Q250C-107]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/6a52c99c8bfe581ed13dcec6a396dcb7227656e6eba937a4cf73c7e36a8f4100.lean
[Q250C-108]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/bdd551d8c61ae4c78332b957eba7ecab5718747747a51a91902ea55e2306aca9.lean
[Q250C-112]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/7b54bfb8cd869bbe72f7ebeb42504a616c216a1912d09a6fc0d2ab35ca9d39c3.lean
[Q250C-113]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/4a93ef96999718cc4fc6ac566da899c6f9938d5a8cbce269d8ee20a3f459d9a3.lean
[Q250C-114]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/3c5dc0288543e481971f9ccdbf811102b191fa4067ff65ed1e0e3cd8e0da06b2.lean
[Q250C-115]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/2fc036ffd94d213ad5215c447308132dd08edaad19d5f893dd130780382cc146.lean
[Q250C-116]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/2870a3c2d0dd125a59b49600e0fa0853e8d5c46a98153f27846a9f43f860bea5.lean
[Q250C-118]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/1792831c1af1628fae2c31b821f40d6d3a67be22303595f66ca14d273223228a.lean
[Q250C-119]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/ff7c13f5212d6b5f9cfdf64979e664e51934422189528d6169b8a72c57cfff56.lean
[Q250C-120]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/17793ba9787eb9c3fc1618d4acfc368804be8309197156f22d440508f8ad22a0.lean
[Q250C-121]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/5de3075faa5e7041d31cb7c18868c0a91db7ef8d47a0630d26cb63dfcd6dd60b.lean
[Q250C-122]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/feef9755524c9f08ad782339f0c60cbbd5c82391d992b48d59d30e191b1da17e.lean
[Q250C-123]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/f163f76a1fdab9b12bd96122780339901fcb76b5a3c75cdec56b8d3d505e32dd.lean
[Q250C-124]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/97e0f881af3140b625d45642c06cecc20dbb49773528f8345dd4c948b1ddfc68.lean
[Q250C-125]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/7d828069e42926c9e7acb36bfb683a6b3bd8c6f46907d00ccd8c643e27555c04.lean
[Q250C-126]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/adc48e40e89c35782be3f30eafb0a62bb6100de48bf853a84e081631da8092e0.lean
[Q250C-128]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/3fd4a3d8e4a7a2c74343087c8f3a31714b569ff209b3d63b9764f70c2462fe25.lean
[Q250C-130]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/9814025d9195fe98c7df8a8839fd37b8696f0b61d3970cb3dd61cb257a0009f1.lean
[Q250C-132]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/1dc8c0e40a86a205498af32bd7c4a0d96afca6020f2fbd321e21fae2beee0077.lean
[Q250C-133]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-continuations/source-store/b4d8348961420e0b0ec7459d0ddc0276090fb34349e6b26823ac90afb8ef4183.lean
