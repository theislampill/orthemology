# Physical Realisation and Robust Channels

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · Next: [Stateful Continuation & Viability](stateful-continuation-and-viability.md) →

*Part 1 of Physical Realisation and Continuation: support changes, robust physical messages, bounded fluid-dynamics bridges, and boundary crossing.*

---

## 1. The problem: continuing a computation through a change of support

A computation can depend on a particular device without depending on that device's material composition as a matter of definition. Conversely, an abstract description of a computation does not establish that some other physical system can implement it. The question developed here is precise: **under what declared physical, informational and temporal conditions can an existing stateful computation continue after a specified support is removed?**

The answer requires several connected results. A sender must be able to produce a receiver-distinguishable effect. A receiving system must implement the required state transitions and outputs. The handover must convey enough of the particular current state, not merely a description of the task. The channel, computation, memory, clock, power supply and controller must coexist within one resource and failure model. Finally, continued safety must be accompanied by the progress demanded by the task. Each requirement can hold separately while their conjunction fails.

The development consolidates *The Last Moat, Third Edition: Physical Realisability, Cross-Substrate Communication, and Holarchic Agency* [LM]. Its positive results are conditional mathematical statements and, where expressly identified, reports of other researchers' physical demonstrations. Its own bistable construction is a model with a proof and reported finite computations, not a newly demonstrated apparatus. The distinction matters: a useful research programme can contain proved consequences without having established that an arbitrary present-day model, an autonomous agent, or a large trained network can be transferred into an arbitrary environment.

### 1.1 Four objects of continuity

An **organisation type** specifies a state space, transitions, observable outputs and relevant constraints. An **organisation instance** has a particular initial state and history. A **continuation relation** says which later state and trace preserve the chosen instance's contractual obligations. **Numerical personal identity** is a further philosophical claim. Equality of input-output organisation, successful copying, and a causal chain of state transfers do not by themselves settle that fourth question.

This separation prevents two mistakes. A device that can implement the same parity function as another device need not contain the parity accumulated by the first device's actual input history. Conversely, changing a state coordinate need not change the organisation at all. When two copies receive different inputs, their subsequent states can diverge while each remains a correct instance of the same type. Selecting one copy as the authoritative successor can be a legitimate institutional or protocol decision; it is not derived from behavioural equivalence alone.

A stored checkpoint is not an active process. To become active it requires an interpreter, admissible initialisation, energy, timing and a functioning interface. Dormant preservation and uninterrupted service are therefore different contracts. A task can explicitly allow a pause, a bounded outage or delayed delivery; it cannot obtain those allowances retrospectively from a successful final output.

### 1.2 A physical ecology and a declared boundary

Represent the surrounding system by a state x, admissible control u, disturbance w and observation y:

```math
x_{t+1}=F_\theta(x_t,u_t,w_t),
\qquad
y_t=H_\theta(x_t,v_t).
```

The parameter θ indexes a declared model family; v represents observation error. Continuous-time components can be included between interfaces. The boundary of the state must include every component on which the proposed execution actually depends: interconnects, stored code, control logic, clocks, actuators and readout devices as well as the named processor. Energy, power, time, storage, access, precision and maintenance are separate resources. A battery and a clock are not made independent merely by giving them different names in a diagram.

A physical influence graph records possible causal effects. A **usable communication edge** additionally requires admissible actuation, a readout, a code, a decoder, a timing convention and error bounds. Even usable edges need not be usable simultaneously. A joint rate region or a scheduled resource model is needed when edges share power, spectrum, hardware or deadlines. Summing independently measured capacities can describe a physically impossible joint configuration.

A failure domain is a set of components whose availability can fail together under the declared threat or environment model. Material, mechanism, architecture and failure domain are distinct axes. Moving a computation from a CPU to a GPU changes architecture without necessarily changing the power domain. An optical mechanism can be fabricated on silicon. A service running on another machine can remain dependent on the first machine's clock, state server or credentials.

The dependence question is always relative to a fixed task and declared exclusions. For every named support there might be a different admissible replacement, without there being a single arrangement independent of all supports:

```math
\forall h\ \exists r\,[r\text{ avoids }h]
\quad\not\Rightarrow\quad
\exists r\ \forall h\,[r\text{ avoids }h].
```

Nor does the existence of a replacement prove that a feasible, state-preserving campaign can reach it from the present configuration.

### 1.3 Holarchies, interfaces and authority

A holon is a whole for one task and a constituent of a larger whole for another. This is a useful relational description of nested organisation. Nesting alone establishes neither fractal self-similarity nor approximate dynamical independence. Claims of self-similarity require a specified rescaling and preserved structure; claims of near-decomposability require coupling, time-scale or contraction conditions. Bousquet and Slotine supply one explicitly conditioned contraction and singular-perturbation treatment, rather than a theorem that all hierarchies are modular [BS].

The source-grounded organisational-continuation disposition identifies a further bearer question. The recovered companion is reported to distinguish an externally administered move from an organisation's own re-realisation faculty, while allowing external support; that distinction is inherited content, not a newly admitted result. When nested or overlapping organisations each contribute to maintaining and renewing one episode, a successful intervention on a specified function does not by itself warrant the boundary of the organisation to which that function is attributed. Enlarging the candidate to include an external coordinator changes the referent, even if the enlarged collective genuinely has the capacity. The outstanding task is an independently justified bearer discriminator and an account of its preservation through the proposed re-realisation. This is not a theorem that bearer attribution is impossible. It neither disqualifies copying by terminology nor derives numerical identity, legitimate authority or original existential possession from organisational continuation; repeating the inherited capacity and provenance conditions does not settle this additional boundary. [AFTER3384-FIFTH25-105](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/0bc2f042a7ab3d10c4ce41e93b3e1024b28acadd8745c58cdcbca5d896951514/DISPOSITION_FINAL_v2.md#L7-L25) [AFTER3384-FIFTH25-105](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/0bc2f042a7ab3d10c4ce41e93b3e1024b28acadd8745c58cdcbca5d896951514/DISPOSITION_FINAL_v2.md#L29-L35)

Terms such as a “kernel above an ecology” can be given a limited operational meaning: a fixed abstract contract is realised by different joint physical configurations. They need not assert a disembodied process or an additional planetary subject. “Orchestration” then concerns permitted observation, scheduling, adaptation and allocation among components. It does not follow from a graph's size, a large fan-out or a shared name that its components have one goal or form one conscious agent.

Physical possibility, evidential warrant and permission are also independent. A proof that a controller could keep running does not authorize it to do so. An operator's legitimate stop instruction is not an adversarial disturbance to be defeated. Human participation requires a specified, observable and consented interface; private cognition is not silently included as a readable machine state. These boundaries constrain the admissible controls and supports in the mathematics rather than appearing as exceptions after a theorem has been applied.

## 2. Fixing what a replacement must preserve

### 2.1 A contract before an experiment

Let a deterministic kernel be

```math
K=(Q,A,O,\Delta,\Lambda),
\qquad
\Delta:Q\times A\to Q,\quad
\Lambda:Q\to O.
```

Here Q is the logical state, A the accepted input alphabet and O the output space. A fuller contract Γ specifies admitted initial states Q₀, admitted input histories, state and output metrics, tolerances, a horizon, resource budgets, allowed failures and permissions. If responses have deadlines, their timing is part of Γ. Freezing these choices before testing prevents a failed state transfer from being reclassified as a successful transfer of a simpler task.

The state is task-relative. A fixed program's parameters may be constants in Δ rather than mutable members of Q. A contract for updating, preserving provenance of, or reproducing an exact parameter file can make those parameters part of the required state. A contract for one fixed input-output behaviour can be weaker. Neither convention is universally right; changing between them changes the claim being assessed.

For a fixed transformer, an exact behavioural contract may need to name the tokenizer, model version, arithmetic, context handling, output distribution, randomisation and mutable cache. Reproducing selected benchmark answers is a different contract. Relearning an equivalent function and directly copying parameters are different methods, either of which can be relevant once the required equivalence is fixed. The label “same model” does not supply the missing definition.

### 2.2 Realisation includes outputs, memory and the actual interface

A physical realisation r has an admissible interface-state domain Dᵣ, an execution map Φᵣ and a decoding map ρᵣ into Q. Exact transition preservation requires, for every admitted physical state, input and disturbance,

```math
\Phi_r(x,a,w)\in D_r,
\qquad
\rho_r(\Phi_r(x,a,w))
   =\Delta(\rho_r(x),a).
```

The physical output map λᵣ must also satisfy

```math
\lambda_r(x)=\Lambda(\rho_r(x)).
```

The second equation is not redundant. A machine can update its internal bit correctly while displaying the inverted bit. Transition correspondence would then hold and the observable contract would fail. If output noise is admitted, the output condition is imposed on the specified decoder and noise family, or replaced by the declared metric or distributional tolerance.

The state x is the complete operative state within the boundary. If an external controller stores the history and supplies the next answer, that controller is part of the implementation. A decoder fixed in advance can be useful; an unrestricted decoder that consults an uncharged answer oracle makes the realisation claim vacuous. Readout computation, stored tables, calibration and access have to be included in the resource account.

This formulation belongs with refinement and approximate simulation, not with an assertion that every interpretation is physically realisable. Abadi and Lamport study conditions for refinement mappings; Girard, Julius and Pappas study approximate simulation with metric observation guarantees; contract theory treats assumptions, guarantees and compatibility explicitly [AL], [GJP], [BC]. The elementary results below expose the particular conditions needed here. They do not claim to replace those broader theories.

### 2.3 Coordinate freedom and substantive memory

A bijection h between two physical state domains gives a simple positive equivalence construction. Define

```math
\Phi_s=h\circ\Phi_r\circ h^{-1},
\qquad
\rho_s=\rho_r\circ h^{-1},
\qquad
\lambda_s=\lambda_r\circ h^{-1}.
```

Substitution shows that the transition and output equations for s follow from those for r. This is a change of coordinates. It proves no bound on the cost of implementing h, and many valid realisations contain extra physical variables and are not related by a bijection of their whole state spaces. Coordinate conjugacy is sufficient in this special construction, not a necessary definition of all substitution.

A task is genuinely stateful when two admitted histories can leave different required states whose outputs differ under a common future input sequence. Such a pair supplies a memory test. Suppose a deterministic purported implementation has the same complete operative state after both histories. Under the same next input it has the same next physical state and output. Induction gives the same future trace for every common continuation. It therefore cannot meet both requirements.

This proves a memory necessity statement relative to the specified histories and future observations. It does not prove that memory must reside in the component bearing the “processor” label. An external state register, a persistent readout circuit or an environmental degree of freedom can carry it if it is admitted and counted. For stochastic implementations, the corresponding comparison concerns conditional laws, not whether two independent samples happen to agree.

A useful negative control holds the proposed memory-bearing variable fixed or removes it while retaining the readout protocol. If performance persists, the actual memory may be elsewhere. Failure of that control can locate a dependency without proving a unique smallest physical implementation.

### 2.4 Existing mathematical context

Three earlier results in this collection clarify the scope of these conditions. [Information and Inquiry](information-and-predictive-states.md), sections 2 and 9.1, constructs predictive quotients and a coarsest finite information partition relative to specified observations, actions, costs and transition laws. Those are precise task-relative reductions; continuous coordinate dimension is not automatically a bit count. [Collective Inquiry and Strategic Coordination](collective-inquiry-and-strategic-games.md), sections 2.1–2.3, separates numerical encoding, order, interpretive meaning and implementability from local observations.

The same collective work's sections 7.5–7.6 establish a stronger stochastic controller-transfer result with matched full joint laws, initial couplings, information restrictions and interface composition. A deterministic physical commuting square here is a useful special situation, not a substitute for those stochastic and observational obligations. In particular, preservation of possible outcomes without preservation of their probabilities can destroy a progress guarantee. The new question is what physical controls, margins, supports and state exports make the interface equations true.

### 2.5 Certified representation changes do not repair a mismatched decoder

A change of coordinates can preserve an implementation exactly while preserving a defect in how its output is interpreted. The finite-selector development gives a precise example. Its A1–A3 results concern the delivered sparse fixture and the original selector certificate, not arbitrary semantic choices or an executable method for extracting selectors from an arbitrary environment. The certificate compares **raw digit numerals**, rather than merely the values of a decoder on a few examples. It covers all sixteen cycle cells, sixteen target cells and four stage cells. Target payload0 means absence; payload1 means a present empty set. Payloads17 through31 cannot satisfy that original contract. Finite code injectivity and complete cell coverage justify reconstructing the record from its digits. [Selector classification and scope][SEL8]

For that fixture, the unique bounded normal form uses moduli $`2^{16}`$, $`2^{80}`$ and $`2^{16}`$ for the cycle, target and stage records. A record is certified exactly when its normal form is the literal record for the retained initial orientation. All certified unbounded records are obtained from that literal by adding arbitrary multiples of those three moduli. This classification does not choose the orientation: for **supplied certified data**, it recovers the orientation from cycle bit12. Certifying one preselected literal would itself require the corresponding retained-choice equality. The two orientation cases and their many high-digit encodings are not independent semantic counterexamples.

The restriction to actual calls is essential. A malformed support code4 reads cycle bit16, so it can distinguish certified records agreeing on every legitimate cell. Normalisation therefore does not imply extensional equality of the selector functions on arbitrary natural arguments. `SelectorCallDomains` supplies the missing operational premise rather than assuming it: initialization from an encoded acquired history establishes the register invariant; every real history-fold step preserves it; the interpreter's fresh loop-index write is included; and every prefix of the exact eighteen-component parallel collection preserves the protected old argument vector. Exhausted sentinel padding performs no source step. At actual calls, support codes are below4, Boolean fields below2, optional target payloads at most16, and cycle/target addresses below16. The final readout is proved to use these derived source arguments. These are properties of the actual compiler boundary, not of an arbitrarily fabricated register store. [Derived call domains][SEL197]

With those premises, normalisation preserves the full certificate and the source action on every encoded acquired history. It also preserves every physical output coordinate on **every** input tape in the existing runtime wrapper, including tapes on which sampling never finishes. The reviewer controls explicitly include an all-one forever-rejection tape and equality of the output law under every input measure. Report extraction and the total receipt decoder remain equal even where a report does not complete. Equality of the physical outputs is stronger than equality only on a successful sampling event, but it still does not identify the execution configuration with the decoder configuration. [Transport boundaries][SEL91]

Let the executed and decoder configurations be separate parameters. Normalising their selector representations preserves their mixed decoded histories and the exact measure of the inherited old-execution/computed-decoder failure event. Consequently the inherited positive-measure mixed failure survives, while the matching computed-execution/computed-decoder control retains its positive result. The mixed and matching histories remain distinct. It would be an error to describe representation normalisation as fixing the old/computed mismatch, or to move its failure to the matching pair. None of these comparisons establishes that an arbitrary kernel environment satisfies the original implementation premises.

`CertifiedSelectorFamily` packages **every supplied record** satisfying the original sparse-fixture certificate. It retains that selector record literally, while the other configuration fields retain the fixture kernel, initial state, full initial support and winningness premises. The false literal used as a record template supplies no false-orientation hypothesis: its whole selector field is replaced. Normalisation yields the exact literal configuration indexed by the recovered orientation. That recovered model is fixed from the record **before** the quantifiers over tapes and fallback pairs. The actual-law mixed failure therefore holds for every supplied certified representation and every fallback pair, including arbitrary ignored high-digit additions. [Supplied certified family][SEL42]

The independent supplied-record controls verify that this packaging neither strengthens nor weakens the original certificate, that the recovered model is bit12 without a tape argument, and that ignored high digits do not change it. They also retain the old action's constant-model identity on acquired histories, measurability of the mixed failure event, the matching positive control and the nonidentity of mixed and matching readouts. The conclusion is a uniform representation-family corollary of one inherited mechanism, not a collection of new policies or a closed evaluation of the opaque original selector. [Supplied-record consumer][SEL217]

The scope source reports historical independent rebuilding of the167-module inherited positive-runtime closure, thirteen endpoint axiom readbacks,138 added declarations and45 independent control theorems. Its axiom boundary retains the pinned official external cache and the declared uses of `propext`, `Classical.choice` and `Quot.sound`. Those are attributed historical observations, not fresh executions here. A public receipt view or an object-identity check is not a kernel replay. No equality of bytes, meters, costs or finite-fuel thresholds, arbitrary-kernel selector extraction, arbitrary-raw-input equivalence, Python/CPython refinement or compiler correctness is added. Historical timeouts and interrupted whole-denotation probes remain inconclusive, and corrected proof-script or namespace failures are not promoted into mathematical refutations. [SEL8]

<a id="third-cohort-b-radix-proof"></a>

The finite-radix provider explains the arithmetic behind this bounded-record classification. For natural a,c,b,n, equality of the residues a mod bⁿ and c mod bⁿ is equivalent to equality of every used digit, (a div bⁱ) mod b=(c div bⁱ) mod b for i<n, using the source's natural-arithmetic conventions. A digit below n is unchanged by reduction modulo bⁿ because b^(i+1) divides bⁿ. Conversely, induction on n reconstructs the residue from the lower-width residue and the next digit. If a,c<bⁿ, the residue equality is exactly a=c. The binary selector application uses b=2. [T750B650]

This proof does not require a no-leading-zero convention or evaluate a retained selector. It removes unused high digits while retaining all used digits; it does not select an orientation or equate arbitrary off-domain executions. The separate selector-certificate construction supplies existence by packing all finite support/state cells, including off-target cells, but its target choices and `certifiedData` remain noncomputable. Arithmetic normal form and existence of a certified table therefore do not by themselves produce a callable extractor. The predecessor's `labelList` native-evaluation probe marks a further code-generation boundary, not a semantic counterexample to the policy propositions. No native evaluation is performed here. [T750B624] [T750B642]

[T750B624]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a98dd426230e649153162c405065e69fad46c538b56cb5dd73064f59532a3efc/SelectorCertificateConstruction.lean
[T750B642]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ae0d5b1e2e0bb5c4bfb7a07c54aa77ea787d07ef3e60fb671751a6bb225a12c1/PredecessorCallableFailure.lean
[T750B650]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b031dccba7de3cf461cf46caa84bb8c3dad71593b149622775bd7f9300058541/FiniteRadixNormalForm.lean

The direct `SelectorSemanticTransport` source proves a reusable congruence behind §2.5. `normalizeConfig` changes only the selector representation, is idempotent, preserves the certificate, and commutes definitionally with `withComputedTolerance`; its induced policy and representation are definitionally unchanged. The actual source-program equality is required only at encoded acquired histories. `normalization_with_derived_domains` keeps **both** original and normalized compiled call-domain derivations beside that equality and the runtime-output equation. Agreement on malformed arbitrary register inputs is unnecessary. [T750-C688]

More generally, if p implements executed policy a and q implements executed policy b, equality of their acquired-history policies gives equality of each runtime frame at `4*n+j` and hence of their complete output functions. Decoder-policy equality is a separate premise. The mixed readout congruence allows the executed and decoder configurations to have different kernels, menus, priorities and tolerances, provided each has its own certificate and each normalization comparison is made within its own role. Pointwise equality gives equal mapped laws under every input measure and equal preimages of every event. In particular it preserves the exact old-execution/computed-decoder parity-failure event and the equivalence of its positive-measure claims; this equality uses literal function rewriting, not an extra measurability assumption. It does not itself establish positivity, configuration correctness or a runtime resource bound. [T750-C688]

The associated raw-contract control preserves the distinction between payload 0 for no target and payload 1 for a present empty target, and exhibits why unused high digits can affect malformed raw calls. The padding control establishes that the exhausted sentinel and every below-four guard execute `skip`; duplicate-free collection also retains the protected low source registers. Together these controls locate the domain on which the semantic transport operates rather than claiming arbitrary-input extensionality, byte identity, finite fuel, Python refinement or wall time. [T750-C695] [T750-C729]

[T750-C688]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b9a5504f7519646341af9c2cbef93848bb364fce87a1dc701d44450b70018ecb/SelectorSemanticTransport.lean
[T750-C695]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/bdf5d1569d2339f324b19171b1b40ee82fabff6f15d00d41d05cd8d1e310bd9f/ReviewerRawContract.lean
[T750-C729]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/c53801c0426e6ec2b350efe41064804469092355a24b090475d743eece8e8299/ReviewerPaddingBoundary.lean


<a id="final189-b08-nontrivial-fixture-and-mixed-law"></a>

The earlier permissive fixture has a separate nontrivial mathematical role. Both modes have full-support rows and both actions are permitted, so observation never eliminates either mode. Priority is2 when the action equals the candidate and1 otherwise. Each candidate has exactly its good-action component, both states lie in the winning region, and the selector/configuration certificate exists. Nevertheless tolerance2 exceeds every possible empirical row discrepancy, making rejection false on every finite history. The old source policy consequently keeps its initial candidate and its corresponding component forever. The initial orientation is a noncomputable retained choice in this source, not a computed Boolean. These facts expose a tolerance-sensitive behavior omitted by the selector certificate; they do not deny existence of a correctly calibrated winning policy. [F189B-846](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/e655233c8119f0f41b897f230ca2bca528955237e040d9f391f0f955aac83dcc/NontrivialFixture.lean)

The mixed receipt-law theorem proves why an output-law match need not identify that executed policy. It gives the implementation certificate only to a₀, whose actual action is constantly the actual model. Its physical receipt row is the fixed blind row (false:2/3, true:1/3). An independent decoder a may label those same receipts by its own action history. Row-likelihood equality, exact finite marginals and reconstruction from the last history give equality of the complete decoder-labelled history law with the blind Markov law for a. Measurability and the implementation/constant-action premises remain explicit; no implementation certificate for a or equality a=a₀ is inferred. This is a constructive whole-law ambiguity, not just a comparison of a few displayed outputs. [F189B-854](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/e8d177b38fd63681f5402805f7ee237e113cbea9e75d2d7b58bb693f1570e5c1/MixedReceiptLaw.lean)

#### Local contracts compile the complete acquired history

The history compiler supplies a local route to that full source-policy identity. The empty acquired action/receipt history has code 1; adjoining (a,y) replaces the code h by 4h+2·bit(a)+bit(y). This newest-first encoding is injective and retains neither rejection symbols nor timing. The compiler reverses its digits, initializes a finite statistic vector, replays accepted pairs in chronological order and applies a final readout. Initialization, one-step preservation and readout contracts suffice to derive the result for every encoded history; a complete observed-law equality is not an input. The history numeral bounds the loop, and exhausted sentinel padding skips the source step. This is a totality construction, not a practical fuel or polynomial-time guarantee.

For the Boolean full controller, the vector has eighteen entries: phase index, retained target, live support, observed state, two global departure counts, four pair counts and eight pair/receipt counts. The newly completed receipt updates the full-history statistics before the old-phase test; phase or target changes do not reset the counts. Supplied selector digits are bound to the exact retained choices. The empirical code tests all eight coordinates using natural arithmetic: for row u/v and tolerance t/d with positive denominators, the rejection condition is k<n and tnv≤d((mv−un)+(un−mv)), where subtraction is truncated natural subtraction. Thus equality at the tolerance rejects, whereas a zero count fails the strict gate. The program does not divide by the empirical count or call a real-comparison oracle.

The source contracts then yield the complete arity-one retained policy on encoded histories. The separate callable parser/stack API returns its value with sufficient fuel and returns none, rather than zero, on parse, arity or fuel failure. This API does not change the binary observer's conventions. In the existing 1/3-versus-2/3 environment, the full-runtime theorem further binds every physical frame to the retained history dynamics on the same input tape, with false initial state. This fixed-wrapper result is not an arbitrary-row environment compiler. To invoke the matching positive law below, the computed tolerance is installed in both the executed program and the decoder; this replacement need not preserve the old policy. Source compilation does not erase the old/computed mismatch. [C250-069] [C250-077] [C250-079] [C250-080] [C250-081] [C250-085] [C250-087] [C250-088] [C250-090]

[C250-069]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/ed52e6e170f60c295433db53d6b22b3e68ecda53576135f341fda5d751124d1d.lean
[C250-077]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/f31458f71160f08b4497d557e7d580003a6a81938fef24d98120826d659fd2be.lean
[C250-079]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/4907343c789529a0d38244b1e7ecf5a97ff269e0d5c8ce6c04deac9b4b2faa7a.lean
[C250-080]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/8454e9786174b72ef57354a017e54d715eb3ab47a33f6625ba640f75decbc913.lean
[C250-081]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/e08cce6cdc7034ed6ffa1ff45a7f1d056f75a9c5ec2924fa80a9207fc37c96d9.lean
[C250-085]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/e5925724cb9f32deffc6aac3c06d23d6026fea14b34280016b7e3f0240d91b56.lean
[C250-087]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/68ac15406f7ddcb72a17283643ebb19b5f18a0818cebd40f20e38d1af9ca6db9.lean
[C250-088]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/d74aacce6e5f7a52a9579b450ebda2d6f67054706c817a9825b7638f4db9b988.lean
[C250-090]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/060386df73d9b80f1156ddb4a5da8d2d3e286d796b3cdcf029eb7006fd87fca8.lean


#### Exact full-controller laws and what the controls establish

The positive full-controller boundary has two explicit proof stages. `FullControllerReceiptLaw` identifies each finite receipt cylinder with a chronological kernel product. Its recursion multiplies the next row probability at the state and action computed from the acquired history, then extends that history by the actual action/receipt pair. The source-program implementation theorem and the supplied selector certificate connect the generated program to that policy; equality of the configured kernel with the fixed Boolean fixture remains a premise. Cylinder agreement determines the entire finite measure, so the resulting path-law equality is derived rather than assumed as a sampler specification. The same source factors the joint receipt/rejection-count probability into the kernel product and `clockMass 2 3`. That factorization concerns the logical rejection clock, not machine instructions or wall time. Infinitely many reports occur almost surely; no timeout invents a receipt, and forever-rejection tapes are not declared impossible. [N250B-078]

The underlying rejection calculation starts from a deterministic table with D entries and a common L-bit proposal width, where 0<D≤2^L. Read the first acquired bit as most significant, reject codes at least D, and otherwise return the indexed table entry. If w_y entries return y, the event of exactly r rejected proposals followed by y has fair-tape probability (1−D/2^L)^r w_y/2^L. Summing the disjoint first-acceptance events gives w_y/D. The rejection count has geometric mass (1−D/2^L)^r D/2^L and factors from that receipt; its law does not depend on the table's row labels. Eventual acceptance has probability one; when D<2^L, forever-rejecting tapes still exist.

The existing Boolean wrapper realizes D=3 and L=2. Each core acquisition emits the ordered four-bit frame [accepted, observed state, action, accepted-and-receipt]; only the first acquisition of a frame invokes the policy, and the remaining three serialize its fixed payload. Two such frames make one proposal. Its first frame never acknowledges; output coordinates 8k+4 and 8k+7 supply the kth proposal's acknowledgment and receipt. Given the per-call history-policy implementation certificate, this readout equals the literal adaptive sampler on the tape subsequence x₀,x₄,x₈,…. Rejections leave the acquired history unchanged; only accepted action/receipt pairs are appended. The equalities hold on every tape, including the all-one tape that never reports. The corresponding fair-tape cylinder and rejection-clock laws use the separately imported adaptive-cylinder and fair-subsequence results.

The receipt decoder is a noncomputable mathematical readout of the optional proposal sequence. At coordinate n it chooses the unique available accepted prefix of length n+1 and returns its last receipt; if no such prefix exists it uses a fixed default. For the finite receipt alphabet and measurable proposal events, the resulting map is measurable on all tapes. Almost-sure existence of every finite accepted prefix makes the default irrelevant to every decoded cylinder probability. A finite target measure with those same cylinder masses is then the entire decoded law. That target-cylinder hypothesis characterizes the comparison law; it does not assume a sampler-law equality. The totalized readout creates no executed receipt and gives no termination guarantee on the null noncompletion set. [C250-127] [C250-091] [C250-092] [C250-095] [C250-129] [C250-128] [C250-130]

[C250-091]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/a0b92099123636fdc7c42679dce3375c739ea0083cbf5df1ef7a49fb60a72906.lean
[C250-092]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/c8f078876a9ffabfc3201da4ee8b265580798b0ea8456067fb0302626485cf91.lean
[C250-095]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/84b196458bb2ebc6809dc015d130a0b2f15f1c59003fb0229163e67667f1ea5c.lean
[C250-127]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/182a163ebc20bc5ec381eacfcc3b1b460f4cb2efa9f5ccd2e00b9431c4571572.lean
[C250-128]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/233c0a05c5938b4da2f8aadc2c823230702be3597f64413dc0ecfebb061ff65d.lean
[C250-129]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/ebd79d6c905adde49c20b199f8c6045d21a5a3ba8e62021fe2f949c8119ff0a3.lean
[C250-130]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/4b04250322843306880c2e1dfaf67178136b887a19063e80e8f9b3e5ea552856.lean


`FullControllerCanonicalLaw` then proves the exact history-policy identity and transports the runtime law to the canonical Markov history law. Its physical formulation applies one measurable decoder to the actual output stream: that decoder has no hidden-model or original-input-tape argument. The positive computed-tolerance theorem changes **both** the executed program and this decoder to `withComputedTolerance c`, carries the certificate across that change, and retains the fixed kernel, false initial state, winning-region and actual-model-support premises. Parity success is a statement about the decoded history under the physical output law, not parity of the raw Boolean stream. The receipt-law source imports `FullControllerRuntime` and `RuntimeReceiptPath`; the canonical-law source additionally uses `ComputedToleranceSource` and `CanonicalHistoryBinding`. Reading these two proof bodies is not a fresh check of those imported closures. [N250B-077] [N250B-078]

Even two valid separating tolerances need not preserve a literal guard. In the retained 1/3-versus-2/3 fixture, two receipts at one source/action with frequency 1/2 give discrepancy 1/6. For candidate false at phase index zero, tolerance 1/10 rejects and tolerance 1/5 does not, although both are positive and below the inter-model gap 1/3. A sufficiency condition on the tolerance is therefore not an identity theorem for observed-history decisions. [C250-126]

[C250-126]: https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/75b809af1f8bf8d2791c5df1ddee746f056eb349486f79e300a502ed57d897a9.lean


These dependencies explain the corrected negative control. Keeping the old program while using the computed decoder does not satisfy the matching implementation boundary. In the permissive fixture above, tolerance 2 prevents rejection on every finite acquired history and fixes the actual action at the retained initial model. Its receipt stream has the blind row with true probability 1/3. The corrected argument uses the computed policy's parity result under the opposite model, positive finite-prefix support and agreement of the relevant tail rows to obtain a positive-measure failure of the mixed readout. The retained model is chosen before the tape quantifier. The independent source review checks that the negative argument uses the computed-policy theorem, not the positive full-runtime theorem it is testing. Matching old/old and computed/computed controls remain positive. This establishes the precise mixed statement's failure under its retained hypotheses, not failure of the matching theorem. [N250B-074] [N250B-075] [N250B-086] [N250B-089]

The literal companion has a narrower computational role. It retains the opaque orientation as a two-case disjunction, using cycle codes 44812 and 24332, the common target code 428783445879334172098560 and stage code 64080. The off-path singleton-menu restriction gives complete selector certificates without selecting the opaque orientation by native evaluation. At least one of the two certified records realizes the semantic failure; it is not asserted that both do so for one fixed retained enumeration. The recorded native check parsed four 48,389-byte arity-one programs and compared 340 encoded histories of lengths zero through three. The zero-step run reports resource exhaustion. These finite checks support literal source correspondence on their stated cases; they are neither a direct Lean whole-denotation evaluation nor a proof of all-history Python refinement. The interrupted whole-denotation probe, exit 130, remains inconclusive. [N250B-060] [N250B-061] [N250B-087] [N250B-088]

The codec matters to that interpretation. Its bounded-loop program syntax denotes primitive-recursive functions for each well-formed program; its universal evaluator is not thereby a uniformly primitive-recursive evaluator. It distinguishes malformed syntax, interpreted as zero, from step, bit and recursion resource limits, which raise `ResourceLimit` rather than masquerading as output zero. Inlining renames and reinitializes temporary registers on every invocation, preventing a previous call from becoming hidden state. The rational prefix and bounded counter-machine utilities remain implementation support, not extra runtime-law hypotheses. [N250B-062]

Finally, the replay and identity scripts preserve different evidence. They check exact source manifests and dependency identity, build positive dependencies before interpreting mutation failures, and keep explicit resource limits. The read-only dependency verifier accepts either the pinned clean Git checkout or the specified exact source archive; acceptance of the external object cache is not a claim to have rebuilt it. The portable review wrapper corrects path/working-directory assumptions without changing proof sources, while retaining the original historical records. Historical rebuilding of the 167-module runtime and 146-module cost closures, review controls and literal checks is reported by the reviews. No replay script, compiler, source program or proof checker has been executed in this consolidation. [N250B-063] [N250B-076] [N250B-079] [N250B-080] [N250B-086] [N250B-087]

[N250B-060]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/0ce9886d63c9b890e1b6b2c560646a4f437c11c2cdde31d2a7004f772cc4a6af/README.md
[N250B-061]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/15ad3c3ef916810047f18dad43e465b6194276e0272f98063bfe3d63862a1b95/check_literal_native.py
[N250B-062]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/dd79f63f5af91bbe1c3695fa401a41a726b224fa5e3d80aa9c589de95949da6c/prcodec.py
[N250B-063]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/4ea6ca77e7fcbac28051e214173d51b9caf82b2778bd1e8531b2cb064856c3c3/replay.py
[N250B-074]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/160a3b2d5109cfb199a0fc2a8bbfe3db2c68fb159409a14fb6a067b6158ad15e/README.md
[N250B-075]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/8ceccb1dd4ed96945bd27fc190111ae993d2b9fca36d685e337f1b8afd5baf6b/RESULT_INTERPRETATION.md
[N250B-076]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/abef8d7017860e73b131c499357654323f0cf5f43ff0154439427ebb8a4e5dcc/replay.py
[N250B-077]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-continuations/source-store/47df70da9ffde6c5c8f4e7e443e7d4d7389b36001ebd60d15d5c9cb60b2ff1b3.lean
[N250B-078]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-continuations/source-store/c695053bcead7d268b6598b1e7823e1224b2bb28411089b836d517a752036311.lean
[N250B-079]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/7deeab885edfa67829f733766a1d8e9f08439157dec5bd54f05681371ed0e10e/verify_dependency_identity.py
[N250B-080]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/113a31ecdbef8566900fdffd36550b20458315d0508a45880b81f3af1202bb7c/README.md
[N250B-086]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/33aee6f3c86f311ab1e778e4b265a2000a6a732826f8dd18b9ca3f8a31df6592/CORE_REVIEW.md
[N250B-087]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/0898a17498cbe1b488ef2efdd9f256684c13e66c40b758e1333c3cef7b6fdbb7/LITERAL_REVIEW.md
[N250B-088]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/49b2ff378c1bffda370eff5f1af956e30ea2514a43e2b65768dde842eb32cddc/LITERAL_SOURCE_REVIEW.md
[N250B-089]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/0577b8bfcb99a87758160543804959403442591344556a89955a07055898a7cc/SOURCE_REVIEW.md

#### Source review, artifact verification and replay are distinct evidence

The three selector source reviews independently explain the existing A1–A3 derivations: exhaustive raw digits recover the bounded record, actual interpreter calls supply the range restrictions, and supplied certified data fix the recovered model before all tape/fallback quantifiers. They add no arbitrary-input extensionality or closed evaluation of the retained opaque choice. The finite arithmetic control enumerates both literal orientations, tests used-bit mutations and impossible retained payloads, and exhibits the malformed support 4 high-bit difference. It expressly does not evaluate the opaque initial candidate. These are source-specified controls; their asserted outcomes were not regenerated here. [N250C-115] [N250C-116] [N250C-117] [N250C-119]

The public verifier checks more than a top-level digest. Its explicit exception-based guards require exact file census, unique records, unchanged original manifest identities, complete original-to-public maps, null destinations and reasons for omissions, exact required scientific/control preservation, and the full proof-source binding census. Those guards remain active under optimized Python. Its negative tests reseal altered public manifests when testing deeper projection errors, so they distinguish binding failures from a simple stale top-level hash. The test program also checks wrong proof binding, extra Lean source and host-path leakage. This is artifact integrity and projection qualification, not an authorship or mathematical-soundness theorem. [N250C-124] [N250C-122]

The separate Pilot 0 freeze helper has a weaker raw framing contract. It sorts relative paths and hashes, for each file, path bytes, a NUL byte, unrestricted binary content and another NUL, excluding the basename FREEZE-HASH.txt. At this function’s interface, one packet containing exactly file a with content x and file b with content y produces the same prehash bytes as another containing only file a with content x followed by NUL, b, NUL and y: both serialize as a, NUL, x, NUL, b, NUL, y, NUL. The paths contain no NUL and neither is excluded. Thus the raw concatenation is not injective; no cryptographic SHA-256 collision is needed. An independently enforced file census, length framing or content restriction could distinguish or exclude these inputs, but this function supplies none of those checks. This is an analytic example at the displayed binary interface, not an executed packet collision, evidence that either historical pilot contained such bytes, or a diagnosis of the separate public verifier above or current publication tooling. The actual packet contents and surrounding constraints were not inspected. [AFTER2384-EIGHTH25-192](../../scripts/freeze_pilot0.py#L21-L35) [AFTER2384-EIGHTH25-192](../../scripts/freeze_pilot0.py#L38-L50)

The public replay wrapper treats reuse separately. A qualified core result must report completion, bind exactly 167 source/object pairs and the endpoint readback, have the exact object-file census, and contain no symlinks. Its fixture tests include duplicate module records and missing readback as well as altered/missing objects. Reuse records zero new kernel checks. A fresh path instead invokes the inherited runtime closure and then 15 source/control stages, with 183 requested axiom declarations. File-only intake ends with an explicit no-new-kernel-check status. The original assertion-based A2 census helper and its controls remain historical sources; the public wrapper disables optimization for those historical subprocesses while keeping its own guards active. [N250C-114] [N250C-118] [N250C-120] [N250C-121] [N250C-123]

The selector-continuation validator specifies a narrower route for finishing a missing target audit without relabelling old production as new work. It binds the earlier receipt as FAILED with proof scope NONE and sends only that unchanged receipt through the ordinary validator. Its separate continuation envelope retains one physical selector run, 45 children, 15 selector objects and 167 qualified core objects, while declaring zero new producer runs, child compilations, custom objects and independent-evidence increments. The fresh process is the target audit. Recollected child records must match the retained physical-run, parent-log and output bindings; their new observation times are not substituted for original execution. Before/after source, object, dependency and cache identities are required to agree. The no-follow custody inventory permits exactly its pinned negative-fixture symlink literal and separately hashes its nonexecutable sibling; this exception grants neither proof-import nor execution credit. Qualification additionally requires a completed zero-exit fresh audit and all seven exact target readbacks with their closure, type, axiom and log associations. A completed unsuccessful audit remains FAILED, while timeout or interruption is RESOURCE_INCONCLUSIVE; neither receives partial target or proof credit. These are requirements written in an unexecuted validator, with the producer, audit implementation, imported API and retained receipts still separate dependencies. Reading the envelope cannot itself qualify the suite, restore the old failed receipt or establish faithful execution. [AFTER1384-S13-246](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_selector_continuation.py#L33-L55) [AFTER1384-S13-246](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_selector_continuation.py#L58-L110) [AFTER1384-S13-246](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_selector_continuation.py#L119-L211) [AFTER1384-S13-246](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_selector_continuation.py#L215-L273)

The separate P1 tail recipe continues a retained failed attempt without relabelling its production as new work. It requires the old receipt to remain FAILED with proof scope NONE and exit one, binds its original child ledger and nine retained object/source/capture pairs, and preserves the old never-started inventory. The prescribed new work is four finite Python children followed by one audit of forty-one targets; new Lean producer builds, original-wrapper reruns and independent-evidence increments remain zero. Its finite report distinguishes identity-only source shape, two contract tests, twenty-six edge cases, 266,760 differential cases, 1,593 seeded boundary cases and eighteen internal mutation comparisons. Those internal comparisons are not eighteen rejecting subprocesses. Complete qualification additionally requires ordered successful child captures, report/source/copy/log joins, safe target readbacks and matching dependency checks before and after. A failed or partial continuation retains NONE rather than partial proof credit. The subsequent finite view is a zero-process join of that same qualified continuation, not another run. The body fixes source Python 3.12.3 separately from orchestration Python 3.11.9; these are historical recipe requirements, not evidence of present tool availability. None of its API, metadata, retained receipts, tools or private parameters was requalified by reading this source. [AFTER2134-S7-159](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_assets/p1_tail_recipe.py#L97-L197) [AFTER2134-S7-159](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_assets/p1_tail_recipe.py#L383-L461) [AFTER2134-S7-159](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_assets/p1_tail_recipe.py#L516-L599) [AFTER2134-S7-159](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_assets/p1_tail_recipe.py#L627-L671)

The separate P1 finish recipe starts from a later failed tail whose first three finite children, SourceShape, SourceContract and PythonEdges, already completed; it retains their exact captures and leaves that parent FAILED with proof scope NONE. It prescribes only the remaining IndependentPythonControls child followed by the forty-one-target audit, and forbids recreating the three retained observations as new output captures. Qualification still requires the remaining child’s source, raw/projected log and finite-report associations, successful target readbacks and unchanged dependencies after the audit. Its accounting retains nine builds and three finite observations while assigning zero new builds, original-wrapper runs and independent-evidence increments; its subsequent finite view is a zero-process join of that same qualified completion. These are requirements of this unexecuted successor recipe, not evidence that a continuation succeeded or permission to count the earlier four-child tail and this remaining-child finish as independent replays. [AFTER2884-SECOND25-39](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_finish_assets/p1_tail_finish_recipe.py#L7-L55) [AFTER2884-SECOND25-39](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_finish_assets/p1_tail_finish_recipe.py#L79-L155) [AFTER2884-SECOND25-39](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_finish_assets/p1_tail_finish_recipe.py#L183-L224) [AFTER2884-SECOND25-39](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_finish_assets/p1_tail_finish_recipe.py#L248-L341) [AFTER2884-SECOND25-39](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_p1_tail_finish_assets/p1_tail_finish_recipe.py#L373-L417)

The original-driver tracing body specifies a different association contract. It requires assertions to remain enabled, the exact driver and input-tree inventory, pinned tools and unchanged source arguments, and fresh external output and trace locations; check-only mode cannot qualify the complete recipe. Its direct, controller and nested branches insert capture transport around the original driver. In the nested branch the source-facing command remains distinct from the added transport vector, and both belong in the physical ledger. The wrappers restore the replaced process functions and recheck source inventories. These are requirements of an unexecuted instrumentation layer, whose capture helpers, data tables, drivers and receipts remain separate dependencies. The code alone proves neither that every actual child was captured nor that a physical replay occurred, and it adds no independent-review credit. [AFTER2134-S7-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_operational_assets_v1/runtime.py#L60-L94) [AFTER2134-S7-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_operational_assets_v1/runtime.py#L97-L158)

The G1 membership view is a different metadata operation, not another producer or audit. Its declared 109-member source map extends the original 107-file projection by the two named path-length and path-edge mutation controls, while retaining the original 127-member archive inventories. The validator requires the exact two-source suffix and associates each source with its existing physical child, expected exit-one mutation rejection, observation, target control, result and shared log. It retains the original executable descriptor separately and marks the enlarged view metadata-only. Its receipt binds the unchanged prior execution, permits only the declared membership-related field changes, and requires zero new processes, builds, audits and independence credit; an unsuccessful original execution cannot be promoted by this correction. Thus source membership, projected files, archive contents and physical runs are different counting units. These are the written requirements of the supplied module, whose adapter, catalogue and retained receipt remain unreceived dependencies here, not a fresh validation of those associations. [AFTER1634-S3-055](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_g1_membership.py#L1-L35) [AFTER1634-S3-055](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_g1_membership.py#L53-L72) [AFTER1634-S3-055](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/v5_g1_membership.py#L82-L189)

The Task 4 domain-C probe gives a concrete reason to distinguish process completion from control success. It specifies thirty malformed or semantically inconsistent cases and ten positive controls, including order permutations, consistent checkpoint renaming and an additional nonselected claimant assessment. Some adverse cases recompute their checkpoint or assessment digests after moving a cutoff before its subject, binding two checkpoints to one target, or hashing unresolved authorities; correct hashing alone is therefore not the intended semantic acceptance condition. The driver classifies zero as acceptance, exit one without its TRACEBACK marker as bounded rejection, and other outcomes as traceback; each case passes only when its expected exit is matched without that traceback class. It prints the detailed summary, including all_expectations_met, but then exits zero unconditionally. A zero outer exit consequently does not establish that those cases met their expectations. The separate Task 14 adapter derives acceptance from a returned issue list or CLI result, raising for CLI codes other than zero or one rather than assigning success from the requested control/mutation role. These are distinct source-level reporting contracts, not observations that either production validator passed, rejected the intended semantics, or was deployed. [AFTER1884-E25-175](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/scripts/task14_direct_probes.py#L29-L45) [AFTER1884-E25-184](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/tests/task4_parallel_c_regressions.py#L167-L174) [AFTER1884-E25-184](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/tests/task4_parallel_c_regressions.py#L244-L269) [AFTER1884-E25-184](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/tests/task4_parallel_c_regressions.py#L341-L405) [AFTER1884-E25-184](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/tests/task4_parallel_c_regressions.py#L410-L461) [AFTER1884-E25-184](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/tests/task4_parallel_c_regressions.py#L176-L339)

A separately retained unittest union consumes those same three historical Task 4 lane definitions under a stricter outcome contract. It requires 13 lane-A cases, 25 lane-B cases and 40 lane-C cases, calls each lane’s production-entry adapter on its supplied baseline or mutation, rejects exit 99 and any output containing TRACEBACK, and asserts the case’s expected exit. Lane A assigns one to invalid cases and zero to controls; the other lanes retain their declared expectations. Consequently this wrapper’s case acceptance is not inferred from the standalone lane-C driver’s unconditional zero outer exit. That distinction does not repair or relabel the historical driver, establish the imported adapters or mutations correct, or turn 78 retained cases into 78 independent reviews. The union source was read without running its tests, so no fresh acceptance, rejection, coverage outcome or independence increment is claimed. [AFTER2134-S6-147](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/tests/test_task4_parallel_review_union.py#L1-L66)

The separately retained waking/somnic unittest suite sharpens the distinction between presentation order and operational order. Reversing candidates, event-emission lists or ordinary target lists is expected to pass, as are neutral predecessor prose and a consistently renamed support identifier; reversing actuator stages is expected to fail. Its fifth-review cases also mutate a historical selector version or add a future-dated event, recompute the target-history digest from the altered records, and still expect rejection. These are specific instances of the semantic-boundary requirement above, not a new hash-authentication principle. The adapter calls production main on temporary document copies and maps ordinary exceptions from that call to exit 99; module import and document setup lie outside that handler. The negative-case assertions require exit one without a TRACEBACK marker. These are suite expectations, not observations that the unread production validator or fixtures passed, a complete hostile-input proof, an additional independent review, or evidence of deployed writeback. [AFTER2384-FIFTH25-123](../../tests/test_somnic_orthing.py#L50-L135) [AFTER2384-FIFTH25-123](../../tests/test_somnic_orthing.py#L1392-L1442) [AFTER2384-FIFTH25-123](../../tests/test_somnic_orthing.py#L1508-L1527) [AFTER2384-FIFTH25-123](../../tests/test_somnic_orthing.py#L1593-L1678)

The dependency packets, compiler and official cache are explicit prerequisites. Neither the verifier nor the wrapper downloads them, and a source-only read does not supply them. Preservation of the source reviews' historical successes, failures and limitations is compatible with this incorporation performing no replay. These evidence distinctions supplement the mathematical account above without creating another selector result.

## 3. What physical examples establish

### 3.1 Channels and processors have different roles

An air gap excludes the declared direct logical or physical connections; it does not assert universal causal isolation from the surrounding world [NIST]. Thermal, acoustic and electromagnetic research demonstrates particular channels under particular access and equipment conditions. BitWhisper, Fansmitter, AirHopper and GSMem are examples of that limited proposition [CHAN]. They are not evidence that an unmodified system admits every desired channel, that arbitrary initial access is available, or that the surrounding medium can execute the sender's computation. Their relevance here is the separation between a physical influence, a controllable signal and a demonstrated usable channel.

NIST's TEMPEST definition concerns the investigation and control of unintentional compromising emanations [TEMPEST]. Such unintended emissions, deliberately modulated covert transfer and authorised unconventional communication are related but distinct objects. The same physical path can be relevant to more than one, without determining its permission or security-policy status. Host replacement can also be an operator-approved service migration; its authorisation remains separate from its physical feasibility.

Ionospheric conditions affect particular radio paths, as NOAA's technical account explains [NOAA]. Molecular communication models likewise require transport, emission and detection assumptions [ECK]. These are carrier and channel examples. A medium's ability to carry a signal is not a proof that it stores the relevant state, implements a decoder or realises Δ. A propagation model alone also does not provide an autonomous system that can find and maintain the proposed link.

There are genuine processor examples as well. The appropriate inference is bounded by the demonstrated role:

| Research example | Positive contribution | Boundary relevant to continuation |
|---|---|---|
| Prakash and Gershenfeld's microfluidic bubble logic | Logic and a bistable toggle/flip-flop mechanism in a fluidic device | The device still has engineered preparation, flow and interfaces; it does not demonstrate arbitrary processor migration. |
| Benenson and colleagues' biomolecular machine | A programmable finite automaton using molecular representations and transformations | This is a bounded computational construction, not a demonstration of every program or a transferred running large model. |
| Shen and colleagues' nanophotonic network | Physical optical linear transformations in a neural computation | In the inspected early experimental preprint, training is conventional and the nonlinear stage is electronic; the whole system is not all-optical. |
| Wright and colleagues' physical neural networks | Physical computation with a hybrid physical-digital training method across several platforms | A demonstrated trained task is not a proof of a specified large model's complete stateful contract. |
| Wright, Wang, Onodera and McMahon's physical foundation models | A concrete proposal for fixed hardware implementations of large neural networks | The 2026 version inspected is a proposal, with scaling and engineering questions, not a reported large-scale implementation. |

The historical claims in this table are supported by the cited authors' papers or primary abstracts [BUB], [BIO], [SHEN], [WRIGHT], [PFM]. They rule out a blanket claim that nonstandard physical processors are unknown. They do not turn a new implementation or handover into an accomplished experiment.

Learning methods do not erase the interface obligations. Sparse identification of nonlinear dynamics and data-driven PDE discovery use structural assumptions, candidate libraries and measurements; they are not universal discovery oracles [SINDY], [PDE]. Information-processing capacity of a driven dynamical system is a task-and-readout question with explicit conditions [DAMB]. A reservoir's richness is useful only insofar as an accessible encoding, readout and error account make it useful for the declared task.

### 3.2 A substitution profile, not a ladder of intelligence

A substitution statement should identify a source realisation, destination realisation, fixed contract, role-class map, excluded support set and environment. Changes of component, host, carrier, processor, joint organisation and online configuration are different axes. One may occur without the others. A processor can remain in the same host; a channel can change while the processor remains fixed; a recomposition can introduce new shared dependencies.

These axes should also be separated from the kind of evidence available:

1. A mathematical or engineering model specifies a candidate arrangement.
2. A correspondence proof establishes a stated property of that model.
3. A finite computation or simulation checks declared cases or numerics.
4. A physical implementation demonstrates a task in an apparatus.
5. A paired stateful handover demonstrates continuation from the particular source state after the named original support is removed.

The list distinguishes records, not stages guaranteed to follow one another. A correct proof can concern an unrealised model. A physical device can work without a complete model proof. A paired handover needs an export and activation protocol beyond two stand-alone implementations. None of these records by itself measures intelligence, consciousness or moral status.

Ordinary replicated services and familiar hardware redundancy are valuable positive controls. If a proposed vocabulary cannot recognise an already competent implementation with explicit assumptions and guarantees, the vocabulary needs correction. Its comparative value has to be tested against a strong conventional description supplied with the same information.

### 3.3 Exact models, numerical approximations and empirical claims

There are three different verdicts for a bound-based analysis: the bound certifies the chosen tolerance; observed or proved behaviour violates it; or the available bound is inconclusive. A loose upper bound outside tolerance yields the third verdict, not the second.

This distinction is especially important for large models. Parameter count is not, by itself, a lower bound on every implementation of one fixed function. A family of arbitrary programs, an updatable program and one fixed behaviour have different storage requirements. A useful weight quantisation result, such as GPTQ, does not establish bit-exact equivalence of every operation or a uniform output-law bound for all contexts [GPTQ]. Conversely, lack of such a bound is not a proof of physical impossibility.

Storage capacity, precision, bandwidth, execution time, memory traffic and input-output obligations must be assessed jointly. The present theory supplies tests and conditional constructions. It establishes no universal three-barrier impossibility theorem for large-model substitution and no general theorem that any desired substitute can be built.


## 4. From physical influence to a robust message

### 4.1 Conditional noninterference

Fix an experimental specification ℛ: the message distribution, receiver-side prior information S, measurable observations and their precision, accessible interventions and encoders, horizon T and resource budgets. Its operational finite-horizon information budget is

```math
\mathcal I_{\mathcal R}(T)
=\sup_{e\in\mathcal E_{\mathcal R}}
 I_e(M;Y^{0:T}\mid S),
```

where the supremum ranges over the admitted message encoders for that same specification. It is not automatically an asymptotic Shannon capacity or a rate per unit time; a coding theorem needs its own channel assumptions [SHAN]. The proposed reusable communication competence concerns specifying, validating and composing such authorised heterogeneous interfaces, rather than assuming a universal code shared by all matter.

Let M now be a fresh message, and let Y denote the complete receiver observation through the chosen horizon. If, for every admitted encoding procedure, the conditional law of Y given S is independent of M, then

```math
I(M;Y\mid S)=0.
```

Every admitted encoder therefore has zero information and so does the supremum defining the operational budget. Let R be additional decoder randomness independent of the joint pair (M,Y) conditional on S. Then I(M;Y,R given S) is zero: its chain-rule terms I(M;Y given S) and I(M;R given Y,S) both vanish. Any measurable decoder applied to Y, S and R therefore remains uninformative about M beyond S by conditional data processing. Independence from M alone is insufficient. With constant S, independent fair bits M and R, and Y = M xor R, both Y and R separately are independent of M while their pair recovers it exactly. Prior correlation can help predict an already correlated variable, but it is not transmission of a new independent message. Conversely, an observed failure to find a channel is not a proof of noninterference for all admitted controls.

This zero-information result has a useful role: it states what a genuine no-channel premise would mean. It does not substitute intuition about separation for a verified model of all permitted paths.

### 4.2 An exact binary threshold for a linear system

Consider a finite-dimensional linear system on a finite horizon T > 0:

```math
\dot x=Ax+Bu,\qquad x(0)=0,\qquad
z=Cx(T)+n,
\qquad
\int_0^T\|u(t)\|^2\,dt\le E,\quad \|n\|\le\delta.
```

Here E and δ are nonnegative, the entire closed Euclidean noise ball is admissible, and the control is an admitted square-integrable input. Define the input-output operator and its output Gramian by

```math
L_Tu=C\int_0^T e^{A(T-s)}Bu(s)\,ds,
\qquad
W_T=C\left(\int_0^T e^{As}BB^\top e^{A^\top s}\,ds\right)C^\top.
```

**Proposition 1.** Two messages can be distinguished with zero worst-case error under these assumptions if and only if

```math
E\,\lambda_{\max}(W_T)>\delta^2.
```

**Proof.** The operator identity LₜLₜ* = Wₜ gives squared operator norm λ = λmax(Wₜ). Every attainable nominal output has norm at most √(Eλ). Hence the distance between any two nominal outputs is at most 2√(Eλ). If √(Eλ) ≤ δ, their closed radius-δ observation balls intersect; an observation in the intersection cannot be decoded correctly for both messages.

If √(Eλ) > δ, then λ > 0. Choose a unit eigenvector v of Wₜ with eigenvalue λ and use

```math
u_\pm=\pm\sqrt{\frac E\lambda}\,L_T^*v.
```

Each input has squared norm E and produces nominal output ±√(Eλ)v. Their observation balls are disjoint, so nearest-centre decoding is correct for every admitted noise vector. ∎

Strict inequality is essential. At equality the balls touch, and the touching observation is ambiguous. Full-state controllability is unnecessary: one controllable and observable direction can suffice for a bit. Stability of A over infinite time is also unnecessary for this finite-horizon result. Energy, output dimension and the particular readout C remain part of the statement.

For the scalar system with decay rate α > 0, actuation coefficient b and readout coefficient c,

```math
\dot x=-\alpha x+bu,
\qquad
W_T=\frac{(bc)^2(1-e^{-2\alpha T})}{2\alpha}.
```

With α = c = T = 1 and δ = 0.15, b = 0.2 gives Wₜ ≈ 0.017293. An energy budget E = 1 produces radius about 0.131504 and fails the strict threshold; E = 4 produces about 0.263008 and passes. With b = 0 there is no message dependence; with b = 1 and E = 1 the radius is about 0.657520. These are model calculations, not measured channel rates or apparatus results.

### 4.3 Nonlinearity and common calibration

Suppose a finite-horizon input-output map has a controlled local remainder,

```math
F(u)=F(0)+Lu+R(u),
\qquad
\|R(u)\|\le\kappa\|u\|^2
\quad\text{for }\|u\|\le r.
```

Let v be an admissible unit direction with gain σ = ‖Lv‖ > 0. If both ±av are permitted, a ≤ min(r,√E), and additive observation noise has norm at most δ, then

```math
a\sigma-\kappa a^2>\delta
```

is sufficient for a robust binary code. Indeed, the nominal output separation is at least 2aσ − 2κa² by the reverse triangle inequality, so the two radius-δ noise sets are disjoint. This is a sufficient local certificate. A purely nonlinear channel can exist when the chosen derivative gain vanishes, and failure of the bound does not rule out a different code.

Model uncertainty introduces another quantifier. A decoder that works after learning each model's calibration is not necessarily one decoder that works before calibration:

```math
\forall\theta\ \exists d_\theta
\quad\not\Rightarrow\quad
\exists d\ \forall\theta.
```

For example, y = θu with unknown θ in {−1,1} has nonzero gain in either model. Under the sign code u = ±a, the pooled observations for the two message labels coincide. There is no common decoder for that code without further information. This does not exclude a differently designed code, such as one using a separately distinguishable amplitude; it exposes the missing calibration premise.

A uniform positive result uses one reference offset and one reference linear map. Suppose

```math
F_\theta(u)=b_\theta+L_\theta u+R_\theta(u),
\quad
\|b_\theta-\widehat b\|\le\beta,
\quad
\|L_\theta-\widehat L\|_{\mathrm{op}}\le\eta,
\quad
\|R_\theta(u)\|\le\kappa\|u\|^2.
```

For a unit v put σ̂ = ‖L̂v‖. Every observation produced by ±av lies in a ball about b̂ ± aL̂v of radius β + aη + κa² + δ. Consequently, a single decoder works for every admitted θ if

```math
a(\widehat\sigma-\eta)-\kappa a^2>\delta+\beta.
```

The same two reference centres define that decoder. Statistical confidence intervals can be used only with their stated coverage event and error accounting; they are not automatically deterministic bounds for all θ. Units and norms must be consistent across calibration, dynamics and readout.

**Corollary 1: selecting amplitude within the certificate.** Let A₀ = min(r,√E), g = σ̂ − η and d = δ + β. Assume both inputs ±av are admitted for every a in [0,A₀], with the same uniform remainder and uncertainty bounds throughout that interval. For nonnegative κ, d and A₀, the largest certifiable half-separation margin before subtracting d is

```math
\max_{0\le a\le A_0}(ga-\kappa a^2)=
\begin{cases}
0,&g\le0,\\
gA_0,&g>0,\ \kappa=0,\\
ga_*-\kappa a_*^2,&g>0,\ \kappa>0,
\end{cases}
\qquad
a_*=\min\!\left(A_0,\frac{g}{2\kappa}\right).
```

The formula follows by differentiating the concave quadratic, with the zero-amplitude endpoint included. A positive-amplitude certificate exists exactly when this displayed maximum exceeds d. This is an exact optimisation of this sufficient bound on the admitted interval, not a necessary condition for all physical codes. If the actuator admits only a subset of amplitudes, a certificate requires an amplitude in that actual subset; the displayed interval maximum alone is insufficient. For example, g = κ = A₀ = 1 gives its maximum 1/4 at a = 1/2, but an actuator admitting only a = 0 and a = 1 has margin zero at both choices. More available energy can cease to improve this certificate once nonlinear uncertainty dominates; increasing amplitude is not always the right response to a calibration problem.

For σ̂ = 0.8, η = 0.1, κ = 0.1, a = 0.4, β = 0.03 and δ = 0.05, the reference half-separation is 0.32 and the uncertainty radius is 0.136. The remaining half-margin is 0.184. These numerical assumptions exhibit a nonempty robust regime. Their physical truth would have to be measured or otherwise justified.

## 5. Fluid dynamics: a bounded bridge from a model to an output

### 5.1 What the Navier–Stokes context contributes

Existence, regularity, prediction and control are different questions. A theorem about a solution's regularity need not supply accessible inputs, a stable decoder or enough information throughput. A bounded channel can sometimes be certified without solving a global regularity problem. Conversely, a smooth flow can have poor controllability, poor observability or extreme sensitivity for the chosen experiment.

For a smooth incompressible Navier–Stokes flow with suitable boundary or decay conditions,

```math
\partial_tu+(u\cdot\nabla)u
  =\nu\Delta u-\nabla p+f,\qquad \nabla\cdot u=0,
```

the energy identity is

```math
\frac12\frac{d}{dt}\|u\|_2^2+\nu\|\nabla u\|_2^2
   =\langle f,u\rangle.
```

The advection term cancels in this balance; it can redistribute energy without becoming a source of unbounded total energy. A singularity in a continuum model does not itself furnish usable infinite energy, unbounded precision or an accessible communication protocol. The elliptic pressure equation in the incompressible formulation is also not an independently available instantaneous actuator.

The distinctions between equations matter. Fefferman's official statement separates the unforced global-existence alternatives A/B from the breakdown alternatives C/D, which permit a forcing term [FEF]. Tao's averaged equation preserves an energy-cancellation structure while modifying the nonlinear operator; its blowup result shows why that coarse structure alone does not decide the original equation [TAO]. Magnetohydrodynamics introduces a magnetic field and its own assumptions [LEI]. Turing-complete Euler flows on a Riemannian three-sphere, Euclidean Beltrami constructions with non-finite energy, and robust tape-bounded constructions on a torus have distinct geometries and resource conditions [EULER], [BEL]. None is a demonstration that an ordinary atmospheric flow supplies a programmable, robust replacement processor.

The Third Edition's dated discussion of the 2026 Navier–Stokes announcement must be read historically. The released report states a forced finite-time blowup result, including a solution starting from rest, compact spatial support in a fixed compact set, bounded kinetic energy and unbounded velocity supremum as the stated finite time is approached [NSR]. Its theorem and introductory claim are not independently proved here. The manuscript's 10 September reading of Clay's status page preceded Clay's 11 September response. On 26 October 2026 the problem page displays “Active”; the separate 11 September announcement acknowledges the apparent settlement announcement and explains that evaluation and credit proceed deliberately [CLAY], [CLAYNEWS]. Neither record is replaced by an inference of prize award or completed verification.

These developments can motivate new estimates, algorithms or experiments. They do not, by themselves, give a channel, a processor or a migration protocol. To obtain a usable consequence, one needs a bridge to the actual experimental output.

### 5.2 A residual estimate on a fixed finite horizon

A particularly concrete bridge is available for a smooth incompressible solution u and a smooth divergence-free approximation v on a fixed torus over [0,T]. Use the same viscosity ν > 0 and force f in both descriptions, and define the approximation's continuum residual

```math
r=\partial_tv+(v\cdot\nabla)v-\nu\Delta v+\nabla q-f.
```

Assume the required solution and approximation exist on this whole interval, that

```math
L(t)=\|\nabla v(t)\|_{L^\infty,\mathrm{op}}
\quad\text{and}\quad
\|r(t)\|_2
```

are integrable, and that the initial discrepancy is bounded. This is a conditional finite-horizon estimate; it neither establishes global existence nor obtains a continuum residual bound merely from a plotted mesh residual.

**Proposition 2.** With w = u − v,

```math
\|w(T)\|_2\le B(T)
:=
e^{\int_0^T L(t)\,dt}\|w(0)\|_2
+
\int_0^T
 e^{\int_s^T L(t)\,dt}\|r(s)\|_2\,ds.
```

**Proof.** Subtracting the equations gives

```math
\partial_tw+(u\cdot\nabla)w+(w\cdot\nabla)v
  =\nu\Delta w-\nabla(p-q)-r.
```

Take its L² inner product with w. Divergence-free periodic fields cancel the transport and pressure terms. The remaining terms satisfy

```math
\frac12\frac{d}{dt}\|w\|_2^2
+\nu\|\nabla w\|_2^2
\le L(t)\|w\|_2^2+\|r(t)\|_2\|w\|_2.
```

To avoid dividing by a possibly zero norm, apply the inequality to √(‖w‖²₂ + ε²). Its derivative is bounded above by L(t)√(‖w‖²₂ + ε²) + ‖r(t)‖₂. The integrating-factor inequality followed by ε decreasing to zero gives the result. ∎

Let C map L² boundedly into a finite-dimensional Euclidean observation space, with operator norm c. Then the output error is at most cB(T). Point evaluation is not a bounded functional on L² in general; an experimentally meaningful spatial average or a stronger justified norm may be needed.

For two admitted experiments j = 0,1, let their nominal outputs be ŷⱼ = Cvⱼ(T), their residual bounds be Bⱼ and their readout noise radius be δ. If

```math
\|\widehat y_1-\widehat y_0\|
  >c(B_0+B_1)+2\delta,
```

their admissible observation balls are disjoint, giving a robust bit. Each experiment must have its own matched exact and approximate force/initialisation model, and the two experiments must be selectable by the sender. This is the missing connection between an analytic error estimate and a communication claim.

For an illustrative constant envelope T = 1, L = 0.4, initial error 0.02 and residual norm 0.01, the formula gives B ≈ 0.0421321. With c = 1.2, equal bounds for the two experiments, nominal separation 0.4 and δ = 0.04, the separation slack is about 0.218883. This is an evaluation of a supplied error envelope, not a fluid simulation. A larger gradient bound can worsen the exponential factor even when the underlying flow carries more complicated structure.

### 5.3 The useful research question

A new PDE theorem would have an operational consequence here if it provided a demonstrably better bound on an accessible experiment, a more reliable actuator or readout, or a cheaper control computation at fixed assumptions. The comparison should hold the input family, observation, horizon and resources fixed. It should report which uncertainty term improves and how that improvement changes the robust separation or cost.

No such method-specific practical advantage is established by the residual proposition alone. It does, however, turn an open-ended claim about “computation in fluids” into a testable path: certify a finite-time approximation, bound the actual measurement functional, show separated observable sets, and account for the controls that select them.


### 5.4 What an eliminated variable can leave behind

A reduction can change the information needed to continue an experiment even when it preserves the present reported value. The issue is especially visible when an omitted variable influences a retained variable's later evolution. The continuation source gives two elementary calculations: eliminating a variable can leave an exact memory term, while averaging a nonlinear flow can leave a covariance term. They identify additional quantities a reduction must retain or control; they do not establish a physical processor or a new global PDE theorem. [CONT]

Consider the scalar system, with fixed real coefficients and $`\varepsilon>0`$,

```math
\dot x=-ax+bxy,\qquad
\varepsilon\dot y=-y+cx^2.
```

On any interval where its solution exists, multiply the second equation by $`e^{t/\varepsilon}`$ and integrate. The exact result is

```math
y(t)=e^{-t/\varepsilon}y(0)
     +\frac c\varepsilon\int_0^t
              e^{-(t-s)/\varepsilon}x(s)^2\,ds.
```

The initial value and the convolution are still present after substituting this expression into the equation for $`x`$. Thus removing the explicit coordinate $`y`$ can replace a state variable by a dependence on history; it does not remove that variable's effect. The dependency is already visible at the initial time: two states with the same $`x(0)`$ and different $`y(0)`$ have different initial $`x`$ velocities whenever $`bx(0)\ne0`$. A special model or a narrower output contract can remove that dependency, but its removal needs an argument.

The formal algebraic substitution $`\varepsilon=0`$ instead yields $`y=cx^2`$ and

```math
\dot x=-ax+bcx^3.
```

That is a singular-limit proposal, requiring its own approximation hypotheses and error analysis. Neither this formal substitution nor the exact convolution justifies simply deleting the coupling and keeping $`\dot x=-ax`$. Lower state dimension can accompany a higher effective polynomial degree. Those two quantities are also distinct from the tensor degree of an episode record. This calculation illustrates the memory issue studied by reduced-order methods; the elementary identity, rather than an imported approximation theorem, is the argument used here. [CONT, “Why eliminating a component can create a new obligation”][CONT]

A corresponding exact averaging identity holds for a finite family of smooth incompressible Navier–Stokes solutions $`u^s`$ on a common spatial domain and time interval, with the same viscosity $`\nu>0`$. Let $`\pi_s\geq0`$ be fixed weights summing to one, and average the pressures and forces with those same weights. Define

```math
\bar u=\sum_s\pi_su^s,
\qquad
R=\sum_s\pi_s(u^s-\bar u)\otimes(u^s-\bar u).
```

Expanding the products and using $`\sum_s\pi_s(u^s-\bar u)=0`$ gives

```math
\sum_s\pi_su^s\otimes u^s=\bar u\otimes\bar u+R.
```

For a divergence-free vector field $`v`$, componentwise differentiation gives $`\nabla\cdot(v\otimes v)=(v\cdot\nabla)v`$, with $`(\nabla\cdot R)_i=\sum_j\partial_jR_{ij}`$. Taking the fixed weighted average of the equations therefore yields

```math
\partial_t\bar u+(\bar u\cdot\nabla)\bar u
 =\nu\Delta\bar u-\nabla\bar p+\bar f-\nabla\cdot R.
```

The mean record alone need not determine this covariance. At one time, an ensemble concentrated on a single field and an ensemble with compensating fluctuations can have the same mean and different second moments. The displayed evolution therefore retains a term that must be determined, represented or bounded under any proposed mean-only closure. The identity is conditional on the smooth solutions and fixed averaging weights; it neither proves that such solutions exist globally nor supplies a closure approximation. It makes no use of a blowup claim. [CONT]

The methodological consequence is common to both calculations. A learned feature map or numerical discovery procedure may propose a useful reduction, while a separate argument establishes what that reduction preserves and with what error. The source's comparison with its supplied Euler draft separates numerical discovery, spline representation, interval certification and stability analysis; its outstanding certification conditions remain part of that historical comparison. The finite moment-error theorem in [Information and Inquiry, §2.5](information-and-predictive-states.md#25-quantifying-the-information-lost-by-a-moment-summary) provides one exact model-bound way to expose or bound a missing observable. It does not turn a finite model into a verified model of a fluid, an agent or a person. The finite-horizon residual estimate in §5.2 addresses a different question and retains its own hypotheses. [CONT]

### 5.5 Coupled estimates and a residual error floor

The finite-horizon estimate in §5.2 controls discrepancy using an accumulated growth bound. A different question is whether damping can keep a discrepancy inside a fixed admissible neighbourhood while the model remains valid. Two estimates may answer that question jointly even when neither controls all its coupling terms alone. The formalisation source isolates this mechanism, a strict residual barrier and the concentration estimate needed to absorb a local loss. The following arguments retain their conditional analytic scope. They require an actual dynamical model and valid estimates for its declared quantities; an order of preferred corrections does not itself supply a vector field or a gradient flow. [FORM, “A dynamical realisation is an extra declaration” and Theorems 10.1–10.2][FORM]

#### Combining two valid estimates

Let $`X(t),Y(t)\geq0`$ be differentiable on a common interval starting at zero. Suppose constants $`a,d>0`$ and $`b,c\geq0`$ give

```math
\frac12\dot X\leq-aX+bY,
\qquad
\frac12\dot Y\leq cX-dY.
```

**Weighted damping criterion.** A positive weight $`\lambda`$ makes both coefficients strictly dissipative in the combined estimate for $`V=X+\lambda Y`$ exactly when $`ad>bc`$. For any such weight,

```math
\gamma=\min\{a-\lambda c,\ d-b/\lambda\}>0,
\qquad
V(t)\leq e^{-2\gamma t}V(0).
```

**Proof.** Adding the first inequality to $`\lambda`$ times the second gives

```math
\frac12\dot V
\leq-(a-\lambda c)X-(\lambda d-b)Y.
```

The two coefficients are positive precisely when $`\lambda>b/d`$ and, if $`c>0`$, $`\lambda\lt{}a/c`$. For $`c>0`$ these conditions define a nonempty open interval exactly when $`ad>bc`$. For $`c=0`$, any $`\lambda>b/d`$ works, and $`ad>bc=0`$ already holds. This includes $`b=c=0`$, when any positive weight works. Dividing the second coefficient by $`\lambda`$ yields the displayed $`\gamma`$ and $`\dot V\leq-2\gamma V`$. Multiplication by $`e^{2\gamma t}`$ and integration proves the bound on the interval where the estimates hold. In particular, $`X\leq V`$ and $`Y\leq V/\lambda`$. ∎

The necessity statement concerns this combination with two positive coefficients. If $`ad\leq bc`$, sharper estimates or an additional relation between $`X`$ and $`Y`$ may still control the actual system. If an application independently requires $`\lambda\leq1`$, the feasible interval must also intersect $`(0,1]`$; $`ad>bc`$ alone does not ensure that additional restriction. [FORM, Theorem 10.1][FORM]

The product of gains matters even when one coupling is small. For the separate linear system

```math
\begin{pmatrix}\dot x\\\dot y\end{pmatrix}
=
\begin{pmatrix}-1&K\\\varepsilon&-1\end{pmatrix}
\begin{pmatrix}x\\y\end{pmatrix},
\qquad K,\varepsilon>0,
```

the characteristic equation is $`(\mu+1)^2-K\varepsilon=0`$. Its eigenvalues are $`-1\pm\sqrt{K\varepsilon}`$, so $`K\varepsilon>1`$ gives an exponentially growing mode. For any positive $`\varepsilon`$, however small, a sufficiently large $`K`$ has this effect. Thus a claim of weak feedback needs a bound on the interacting gains. This example does not identify its signal variables with the energy quantities above, physical frequency scales or stages of inquiry; any such interpretation needs its own model. [FORM, Counterexample 10.6][FORM]

#### A residual gives a range of admissible radii

Suppose $`E(t)\geq0`$ is continuous and $`E(t)^2`$ is differentiable. In a declared regime, including any first contact with the proposed boundary, assume

```math
\frac12\frac{d}{dt}E^2
\leq-aE^2+bE^3+rE,
\qquad a>0,\quad b,r\geq0.
```

Here the constants belong to this estimate; they need not equal the coefficients of the preceding two-level system.

**Strict residual barrier.** If an admissible radius $`\delta>0`$ satisfies

```math
b\delta+\frac r\delta\lt{}a,
\qquad E(0)\lt{}\delta,
```

then $`E(t)\lt{}\delta`$ for as long as the trajectory exists and the boundary-valid estimate applies.

**Proof.** If a first contact $`E(t_*)=\delta`$ occurred, continuity and the strict initial inequality would give $`E(t)\lt{}\delta`$ immediately before $`t_*`$. The left derivative of $`E^2`$ at contact would therefore be nonnegative. Differentiability and the assumed inequality instead give

```math
\frac12(E^2)'(t_*)
\leq-\delta^2\left(a-b\delta-\frac r\delta\right)
\lt{}0,
```

a contradiction. The proof never divides by $`E`$ and therefore also permits zero error away from the boundary. ∎

When $`b,r>0`$ and every positive radius is otherwise admissible, the coefficient inequality admits a radius exactly when $`a>2\sqrt{br}`$. Indeed,

```math
b\delta+\frac r\delta\geq2\sqrt{br},
```

with equality at $`\delta_{\mathrm{opt}}=\sqrt{r/b}`$. Equivalently, multiplying the strict inequality by $`\delta>0`$ gives $`b\delta^2-a\delta+r\lt{}0`$. Under $`a>2\sqrt{br}`$, its two positive roots and the admissible interval are

```math
\delta_\pm=\frac{a\pm\sqrt{a^2-4br}}{2b},
\qquad
\delta_-\lt{}\delta\lt{}\delta_+.
```

The radius $`\delta_{\mathrm{opt}}`$ minimises the left-hand side; it is not the smallest permitted radius. At $`a=2\sqrt{br}`$ the strict margin vanishes, so this argument supplies no strict barrier. That failure is not a proof that an actual trajectory escapes. Any further admissibility restriction must be intersected with the displayed open interval. A usable radius must also satisfy the initial condition $`E(0)\lt{}\delta`$. [FORM, Theorem 10.2 and Corollary 10.3][FORM]

The degenerate cases are also explicit. With $`r=0`$ and $`b>0`$, the allowed radii are $`0\lt{}\delta\lt{}a/b`$. With $`b=0`$ and $`r>0`$, they are $`\delta>r/a`$. With $`b=r=0`$, every positive admissible radius works. A persistent nonzero residual therefore prevents arbitrarily small radii from satisfying this certificate. For the source's abstract example $`a=3,b=r=1`$, the choice $`\delta=1`$ leaves strict margin $`1`$; with $`a=b=r=1`$ no positive radius works. These are illustrative constants, not estimates for a measured device or a fluid solution. [FORM, “Residuals impose a nonzero error scale”][FORM]

#### An exceptional region needs a concentration bound

Suppose a contribution to a low-order estimate obeys

```math
Q(f)\leq-aX+(a+b)M_B,
\qquad a>0,\quad b\geq0,
```

where $`X,Y,M_B\geq0`$ and $`M_B`$ measures the contribution concentrated in an exceptional region. An additional bound with $`m_0,m_1\geq0`$,

```math
M_B\leq m_0X+m_1Y,
```

immediately gives

```math
Q(f)\leq-\alpha X+\beta Y,
\qquad
\alpha=a-(a+b)m_0,
\quad \beta=(a+b)m_1.
```

This follows by substitution and collection of coefficients. The resulting low-order damping is positive only if $`a>(a+b)m_0`$. If $`\tfrac12\dot X\leq Q(f)`$ actually holds and there is also an estimate $`\tfrac12\dot Y\leq cX-dY`$ with $`c\geq0,d>0`$, the preceding weighted argument applies when $`\alpha>0`$ and

```math
\bigl[a-(a+b)m_0\bigr]d
>(a+b)m_1c.
```

This last condition is the direct composition of the source's local-loss substitution and two-level criterion. It exposes the quantitative dependency between concentration control and compensating damping; it does not infer either estimate from the label “exceptional.” [FORM, Theorem 10.1 and Proposition 10.4][FORM]

Region size alone cannot supply the needed bound in an unrestricted $`L^2`$ class. For any measurable region $`B`$ of positive finite Lebesgue measure,

```math
f=\frac{\mathbf1_B}{\sqrt{|B|}}
\quad\Longrightarrow\quad
\|f\|_2^2=\int_B|f|^2=1.
```

All the mass is concentrated in $`B`$, however small its measure. Additional regularity or a justified higher-norm estimate may restrict concentration, but that restriction must be supplied quantitatively. A small count of unresolved issues likewise does not establish a concentration law for an epistemic risk functional. [FORM, Proposition 10.4][FORM]

#### Retaining the trajectory, scale and clock

The strict barrier controls an existing trajectory. It does not itself extend the trajectory or identify the controlled error with the whole state. For a finite-dimensional autonomous equation $`\dot z=F(z)`$ with $`F`$ locally Lipschitz on an open domain $`U`$, remaining in one compact set $`K\subset U`$ supplies a separate continuation argument: if a maximal forward time were finite, boundedness of $`F`$ on $`K`$ would make the trajectory Cauchy as that time approached. Its limit would lie in $`K`$, and local existence there would extend the solution. An error bound around an unbounded reference, a bound near an excluded domain boundary, or an infinite-dimensional estimate need not provide these hypotheses. [FORM, “Continuation is separate from invariance”][FORM]

Even a constant normalised profile can conceal growth in the original state and clock. For

```math
\dot x=x^2,\qquad x(0)=x_0>0,
```

separation of variables gives

```math
x(t)=\frac{x_0}{1-x_0t},
\qquad 0\leq t\lt{}1/x_0.
```

Set $`s=-\log(1-x_0t)`$ and $`\widehat x=e^{-s}x/x_0`$. Direct substitution yields

```math
\widehat x(s)=1\quad(s\geq0),
\qquad
t(s)=\frac{1-e^{-s}}{x_0}\longrightarrow\frac1{x_0}.
```

The rescaled profile remains constant for every rescaled time, while the original variable becomes unbounded at finite original time. This does not contradict compact containment of the original state in its original dynamical domain: that containment is absent. A conclusion about the physical process must retain the reconstruction scale and clock as well as the normalised profile. [FORM, Counterexample 10.8][FORM]

For the communication problem of §5.2, a controlled energy or error radius becomes useful only through a justified bound on the measured output and a separation margin between selectable experiments. For a sequence of operations, invariance also leaves open whether a permitted successor exists and whether the target is eventually reached. These analytic arguments establish no physical implementation, numerical concentration law for inquiry, or permission to offset a violated hard constraint with a better value elsewhere. They provide conditional mechanisms for controlling a declared dynamical discrepancy. [FORM]

### 5.6 Transient amplification and transport of a stability claim

A component can be amplified for a time even when its background influence decays. A bound proved for one model also needs additional uniform premises before it controls a family of models. The formalisation source separates these questions from the strict damping and barrier results of §5.5. [FORM, §10][FORM]

#### An exact transient-amplification calculation

Consider the declared scalar system

```math
\dot b=-\lambda b,
\qquad
\dot f=(-d+\kappa b)f,
\qquad b(0)=B>0,
\quad \lambda,d,\kappa>0.
```

The first equation gives $`b(t)=Be^{-\lambda t}`$. Substitution into the second and integration give

```math
f(t)=f(0)\exp\!\left[-dt+
       \frac{\kappa B}{\lambda}(1-e^{-\lambda t})\right].
```

For $`f(0)\ne0`$, the logarithmic derivative of its magnitude is $`-d+\kappa Be^{-\lambda t}`$. If $`\kappa B>d`$, it is initially positive and changes sign once, at

```math
t_{\mathrm{peak}}=\frac1\lambda\log\frac{\kappa B}{d}.
```

The magnitude grows until that time and then decays to zero, since the positive term in the exponent remains bounded while $`-dt`$ tends to minus infinity. If $`\kappa B\leq d`$, the magnitude is nonincreasing from the start; if $`f(0)=0`$, it stays zero. This is finite transient amplification in an explicitly solved two-component model. It establishes neither an infinite cross-scale cascade nor finite-time blowup. Its variables, gains and timescale interpretation must be identified before it describes a physical or epistemic system; frequency, update time and inquiry level are not interchangeable labels. [FORM, “Fast/slow coupling and amplification”][FORM]

#### A common barrier for a model family

Let $`\theta\in[0,1]`$ index models whose errors satisfy the boundary-valid differential inequality of §5.5 with constants $`a_\theta>0`$ and $`b_\theta,r_\theta\geq0`$. Suppose one radius $`\delta>0`$ is admissible for every member, their initial errors are below that radius, and a common $`\gamma>0`$ satisfies

```math
a_\theta-b_\theta\delta-\frac{r_\theta}{\delta}
 \geq\gamma
\qquad(\theta\in[0,1]).
```

At a first contact with $`E_\theta=\delta`$, the same calculation gives $`\tfrac12(E_\theta^2)'\leq-\delta^2\gamma\lt{}0`$, contradicting first contact. The same radius therefore works for every family member while its trajectory and estimates exist. This is a uniform version of the existing barrier proof; it does not create a common existence time, a continuous branch of profiles, an invertible linearisation or convergence at an endpoint. [FORM, Proposition 10.9][FORM]

The elementary family

```math
\dot x=-(1-2\theta)x,
\qquad
x(t)=e^{(2\theta-1)t}x(0)
```

shows the missing premise. Nonzero solutions decay for $`\theta\lt{}1/2`$, remain constant at $`\theta=1/2`$ and grow for $`\theta>1/2`$. Solving or stabilising the first endpoint supplies no uniform positive damping margin for the family. Removing forcing, adding viscosity or changing an experimental regime likewise needs the relevant model-specific estimates; introducing a parameter alone does not transport the result.

#### The property certified by an approximation

The finite-horizon output bound of §5.2 is one instance of a general property-specific margin calculation. Let $`g:X\to\mathbb R`$ be $`K`$-Lipschitz on a metric space, with $`K\geq0`$. Suppose the actual target $`x`$ and an explicit surrogate $`s`$ satisfy $`d(x,s)\leq\varepsilon`$, and a certified evaluation gives $`g(s)\geq m-\eta`$, with $`\varepsilon,\eta\geq0`$. Then

```math
g(x)\geq g(s)-K\,d(x,s)
      \geq m-\eta-K\varepsilon.
```

In particular, $`g(x)>0`$ follows from $`m>\eta+K\varepsilon`$. The first inequality is the Lipschitz condition and the second substitutes the certified bounds. Small representation error alone does not preserve an arbitrary predicate: even the sign of a real coordinate can change across an arbitrarily small neighbourhood of zero when no positive margin is present. [FORM, Proposition 9.2][FORM]

The claim and its target determine which bridge is needed. As in §5.4, a search procedure may propose a candidate, a spline may become the explicit reference on which residuals and constants are certified, and a separate theorem may establish a true solution near that reference. Certification can bypass the original search object once the reference is fixed. A claim about that original object instead requires its own matched bound. A derivation conditional on hypotheses and certificates establishing those hypotheses for the actual target are both needed for the instantiated conclusion; checked component lemmas do not supply missing application premises. This preserves the source's distinction among numerical discovery, certified reference and target solution, without asserting that its cited Euler or Navier–Stokes programmes have completed their remaining proofs. [FORM, §9][FORM]

Finite flow/reset composition also retains its own scope. The induction in §7.1 applies once each continuous segment preserves its declared safe set and each enabled reset sends its safe guard into the successor safe set; §8.1 gives an explicit nonvacuous example. To cover every finite physical time, an execution must additionally exclude unhandled accumulation of infinitely many events or provide an admissible continuation there. The finite-degree history example in [Tensor Moments, §1.4](tensor-moments-and-realizability.md#14-representation-changes-and-future-relevant-reductions) exhibits that boundary. Stability and target correctness remain separate as well: the two attracting signs in §8.1 preserve different logical states, and an application must supply the target and readout that distinguish them. The truth-calibration argument in [Objective Normativity, §7](../foundations/README.md) makes the corresponding distinction for a correction score. [FORM, Propositions 10.9–10.10 and final stability control][FORM]

## 6. What must cross the boundary

### 6.1 A cut bounds fresh information

Let M be uniform on N ≥ 2 messages and independent of the receiver's prior information S. Let ZΣ be a complete record of all message-dependent influences crossing a declared cut by time T. Assume the conditional Markov relation M → ZΣ → Y given S, where Y includes everything used by the receiver, and suppose

```math
I(M;Z_\Sigma\mid S)\le B(T).
```

If the receiver estimates M with error probability p, then

```math
(1-p)\log_2N-h_2(p)\le B(T),
```

where h₂ is binary entropy.

**Proof.** Let J indicate an estimation error. Conditional on the estimate and J = 0, M is known; conditional on J = 1, at most N − 1 possibilities remain. Thus

```math
H(M\mid Y,S)\le h_2(p)+p\log_2(N-1)
 \le h_2(p)+p\log_2N.
```

Subtract from H(M|S) = log₂N and apply conditional data processing through the complete cut. ∎

If p ≤ ε ≤ 1/2, the weaker but convenient lower bound is obtained by substituting ε. For k fresh independent bits and a cut budget B(T) ≤ CT with C > 0,

```math
T\ge
\max\!\left(0,\frac{k(1-\varepsilon)-h_2(\varepsilon)}{C}\right).
```

For k = 64, ε = 0.01 and C = 2 bits per unit time, this is about 31.6396 time units. It is a necessary information bound, not a protocol or an attainable rate. It is also separate from the scalar control example: that example did not establish a two-bit-per-unit-time stochastic capacity.

Shared code, a retained checkpoint or previously correlated information can reduce the fresh information required. They must be represented in S, with current validity established. Omitting a second physical path from ZΣ invalidates the cut. Adding individual edge capacities without proving joint feasibility can invalidate B(T). A real protocol also needs framing, synchronisation, error handling and an activation procedure.

### 6.2 A one-bit export can lose a two-step state

Consider the delay kernel

```math
Q=\{0,1\}^2,\qquad
\Delta((b,c),a)=(c,a),\qquad
\Lambda(b,c)=b.
```

Suppose the source and destination are each exact realisations, and a perfect channel transmits E(b,c) = b. Both source states (0,0) and (0,1) produce the same export 0. Under the common next input 0, their required next outputs are respectively 0 and 1. A deterministic destination initialiser receiving only that export must start identically in the two cases, so it cannot continue both histories correctly.

The missing item is not channel reliability or the destination's ability to execute Δ. It is sufficient information about the particular current state. Transmitting both b and c removes this obstruction for the stated kernel. It does not, by itself, prove correct ordering, activation, deadlines or support independence.

**Proposition 3: the export obstruction.** Suppose two admitted source states yield the same complete export available to a deterministic initialiser, including its relevant retained side information. If a common admitted future input sequence requires different output traces, that initialiser cannot meet the continuation contract for both states.

**Proof.** The equal complete exports produce the same initial destination state. The same inputs then produce the same destination trace by determinism. This single trace cannot equal both different required traces. ∎

Calling a transfer “state preserving” therefore requires specifying what the export contains, what the receiver already knows and which distinctions affect future behaviour. Copying only current output is generally inadequate.

### 6.3 A minimum for a finite continuation contract

The obstruction has a positive converse at the level of a finite abstract interface. Assume a nonempty finite forward-closed set Qₐ of admitted logical states, a total deterministic kernel, and all finite future input words admitted. Define q ∼ q′ when their output traces agree for every such word, including the current output. Let s(q) be side information known to both the exporter and receiver. For each attained side-information value s, let nₛ be the number of ∼ classes intersecting its state fibre.

Assume the destination has an admissible initialisable representative of every required behavioural class. Ignore physical coding and initialisation costs temporarily, but count the fresh message alphabet.

**Proposition 4: minimum fresh export alphabet.** Exact behavioural continuation is possible with a fresh export alphabet of size

```math
M_*=\max_s n_s,
```

and no smaller alphabet suffices in the worst case. Hence a fixed-length binary export requires exactly ⌈log₂M*⌉ bits at this abstract interface.

**Proof.** If a side-information fibre contains more behavioural classes than available message symbols, two different classes receive the same symbol. With identical s, Proposition 3 excludes exact continuation. This proves the lower bound.

For the upper bound, choose distinct labels for the classes within each fibre using at most M* symbols. The encoder sends the symbol for the actual class. Knowing s, the receiver identifies that class and initialises its stipulated destination representative. By the definition of ∼, every future trace agrees. The symbol can be reused for a different class in a different fibre because s disambiguates it. ∎

This is the deterministic continuation specialisation of the task-relative finite partition principle in [Information and Inquiry](information-and-predictive-states.md), section 9.1. It is not a theorem that abstract bits can be transmitted or written for free. The encoders and class initialisers must subsequently satisfy the physical resource, access and deadline contract. Under restricted histories, a horizon or version-dependent admission rule, the state must include the relevant history summary, remaining time or version, or the equivalence must be redefined accordingly.

For the delay kernel, all four states are distinct under ∼. With no retained side information, two bits are necessary and abstractly sufficient. If the receiver already knows the correct current c, each side-information fibre has only two classes, so one fresh bit b suffices. A stale c does not meet that premise. For parity, only the accumulated parity bit, rather than the full input history, distinguishes future behaviour.

When the input alphabet is finite, the transition and output tables are effectively available, and output equality is decidable, the finite equivalence can be computed by partition refinement. Begin by separating states with different current outputs. Repeatedly split a block whenever some input sends two of its states into different current blocks. Finite termination yields a stable partition. Stability proves identical future traces by induction. Conversely, each split is justified by a finite distinguishing word: prepend the splitting input to a word distinguishing the successor blocks. The resulting partition is exactly ∼. This procedure uses common future inputs; it should not be confused with an input-insensitivity test that compares different inputs against one another. A larger input family needs its own effective decision procedure for the refinement conditions. Finite Q alone is insufficient: with natural-number inputs n, a transition can depend on whether a fixed program halts within n simulated steps. Deciding that two finite states agree for every input would then decide nonhalting. This algorithmic limit does not invalidate the abstract minimum-alphabet existence theorem.

### 6.4 Information and precision consequences of the quotient

Choose N behavioural classes within a single side-information fibre and sample one representative of each uniformly. If a transfer must initialise the correct class with error at most ε, and the receiving realisation has the declared class readout, the cut bound applies to that class variable. It gives a lower bound using log₂N, not the size of an unexamined parameter file. This experiment establishes a worst-case task requirement under the chosen challenge distribution. It does not replace an actual nonuniform workload distribution with a uniform one without saying so.

There is a corresponding finite-dimensional precision bound. Suppose N distinct required classes are represented by points in a radius-R ball in Euclidean dimension d ≥ 1. Suppose the same decoder must identify the class after every perturbation in a closed radius-ζ ball, where ζ > 0, with no uncounted side information. Distinct class centres must be more than 2ζ apart. Their radius-ζ balls are disjoint and lie in a radius-(R + ζ) ball. Comparing volumes gives

```math
N\le\left(1+\frac R\zeta\right)^d.
```

This proof also explains its scope. The representation region, norm, perturbation set, time of readout and external memory have been fixed. A sequential encoding, a different geometry, additional state or side information changes the premises. The bound is not a universal limit on matter or on all analogue computation.

Together, the quotient, cut and packing arguments identify three different questions: which distinctions the task actually requires; how much new information must arrive; and whether a specified noisy physical representation can retain those distinctions. A smaller sufficient quotient can improve both communication and storage demands, but it does not establish its own efficient computation or robust implementation.

### 6.5 Continuing source context without confusing source and carrier

A continuation can preserve proposition strings while losing the context that makes a selected occurrence an author's assertion, quotation, reported objection or hypothetical premise. The open-fragment construction addresses one precise decision: whether every selected output occurrence belongs to the original witnessed document's unquoted authorial argumentative voice. It does not decide the truth of those propositions or the present carrier's endorsement. An original authorial assertion can remain a quotation in its new carrier; copying it creates no new assertion or grant. [N250-161] [N250-163]

Let an original-context key include a source snapshot and a particular context occurrence. Equal text does not identify keys, whereas copies of one original context retain that key. A source-justified stack machine has operations enter(o), leave and emit(t), with the current context first and suspended parents afterward. An open fragment may begin or end inside a scope. Give its incoming frames symbolic references I₀,I₁,… and compile its effect into E=(h,P,k,M): the least admitted entry depth h, a finite literal prefix P, consumed incoming-frame count k, and selected emission references M. On an admitted entry stack s, the outgoing stack is P followed by s[k:]. Generated effects satisfy h≥k+1, so the original incoming tail never disappears through an invalid empty configuration. [N250-161] [N250-162]

Initially h=1, P is empty and k=0. Enter prepends its key. Leave removes a literal prefix key when present; otherwise it increments k and raises h to at least k+1. A selected emission records P's first key, or I_k when P is empty. Induction on the operations proves that substituting the actual incoming keys gives exactly the ordinary stack execution. It also proves that h is one minus the minimum prefix net height, counting the empty prefix. Net final height alone is insufficient: leave followed by enter consumes an incoming frame even though the net change is zero. [N250-162] [N250-168]

For f followed by g, put p_f=|P_f| and δ_f=p_f−k_f. Substitute each second-fragment reference I_j by P_f[j] when j<p_f and by I_(k_f+j−p_f) otherwise. The exact entry depth is max(h_f,h_g−δ_f). If k_g<p_f, the outgoing prefix is P_g followed by P_f[k_g:], with consumption k_f; otherwise the prefix is P_g and consumption is k_f+k_g−p_f. Concatenating the first emissions with the substituted second emissions gives the composed effect. These are the exact entry-domain and output formulas, so composition agrees with concatenation and is associative. Output occurrence identifiers must be fresh across fragments. Optional keyed exits add source-key equality constraints: a close marker from a different snapshot is not made valid by having the right depth. [N250-162] [N250-168]

The source-to-boundary identity map is a separate premise. A retained I₂ is not yet evidence identifying its original context. Once justified maps resolve the selected emissions, collapse only shared original keys. After removing roles already witnessed positive, the remaining decision is the conjunction of the unresolved original-role bits on a finite set L; any known negative terminates it immediately. A suspended frame matters only if this continuation actually emits after returning to it. Under independently live role assignments, omitting a key in L changes the decision on an admitted input, while unconsulted frames need not be retained for this particular task. Correlated source evidence or a valid task-specific verdict can reduce the demand. [N250-161] [N250-163]

### 6.6 Exact reacquisition cost depends on the surviving read service

Let W be a finite menu of genuinely permitted, adequate role-witness reads, with positive additive costs c(w) and justified origin coverage C(w). Assume a pinned-snapshot task, an admitted all-positive assignment, and, for every unresolved o∈L, an admitted alternative changing only that relevant bit to zero. Every read not covering o must have the same complete observable response in the two cases, up to permitted renaming of opaque handles. This includes contextual material, outside labels, metadata, status, length and observable timing. The policy’s initial holdings and public metadata must also agree across each star pair, up to that same renaming; no uncounted informative channel is available. Reads claiming to cover a key must actually determine its role. Locality and this sufficiency requirement are distinct: a constant response claiming all keys satisfies the locality condition vacuously but supplies no roles. [N250-161] [N250-163] [N250-170]

Under these premises, the minimum worst-case cost of a deterministic adaptive policy completing the conjunction is exactly the minimum cost of a read family covering L. Follow a correct policy on the all-positive assignment. If it stops before covering o, the corresponding one-negative source gives the same entire transcript but requires the opposite answer. Thus its positive path must be a cover. Conversely, read a minimum cover, returning false at a witnessed negative and true when all demanded roles have been acquired. Negative instances can be cheaper; sound abstention is not completion of the stipulated decision. No-cover means that this interface cannot complete the task, not that every possible source service fails. [N250-161]

The all-positive-star condition is stronger than independence of the target bits alone. An outside observed value equal to their conjunction can decide the task without reading those keys. Public names, a label-dependent retention choice or a content lookup can likewise disclose uncounted information. The synthetic realization uses sibling source contexts with equal-width role tokens, fixed scope shape and assignment-independent metadata; copies share their original roles. Its different assignments are different source bytes, not conflicting contents attributed to one immutable digest. The opaque-handle assumption restricts the mathematical API rather than proving a cryptographic implementation. [N250-163] [N250-165]

If adequate read coverage is convex in the original source order, first sort the distinct demanded positions ℓ₁<⋯<ℓ_m. Reordering or duplicating output occurrences cannot make an original-source interval skip an intermediate demanded position. With F(m+1)=0, the exact weighted recurrence is

```math
F(i)=\min_{w:\,\ell_i\in C(w)}\bigl(c(w)+F(1+r(w))\bigr),
```

where r(w) is the last demanded position covered by w; an empty choice has infinite cost. A window covers the whole demanded suffix segment from i through r(w). Conversely, choose the furthest-reaching window covering i in any optimal cover; the remaining windows cover the suffix after its endpoint. This proves the recurrence by suffix induction. After coverage endpoints are known, its table uses O(m|W|) candidate work and O(m) cost storage. Furthest-right greedy selection applies to unit costs, not arbitrary weights. Raw contiguous text is not automatically an adequate convex role-witness service: an omitted outer quotation opening may leave a gap in justified role coverage. [N250-161] [N250-163]

A genuinely different service offering only whole source-backed cards can realize arbitrary weighted set cover. A card contains adequate context-witness records for its listed origins; the read menu permits only the whole card and no surviving cheaper source route. One origin per universe element and one card per set give exactly the covering instance. The construction charges the source contexts, all transclusion records, identity dictionary and card boundaries. Unit request cost is not constant byte cost; equal-width padding gives a separate polynomial equal-response-length construction. Copying alone does not cause this change in complexity. The change is in the permitted access service, and an actually available whole-source read, singleton access or valid carried verdict must be counted. [N250-161] [N250-165]

The supplied checker implements the effect algebra, an exponential subset-cover solver capped at 20 keys, the interval recurrence, and an independent finite observation-tree optimizer capped at 256 worlds and 24 windows. Its locality and response-fibre sufficiency checks are separate. The source includes conventional-stack comparisons, finite exhaustive cases, explicit wrong-interface controls and source-linked analytical fixtures. Reading those programs is not a new execution of them, and their fixture checks do not establish natural-language interpretation, authentication or permission. The mathematical contribution is the bounded chain from open source context to a task's exact evidence demand and access geometry, using established parsing, query and covering methods. General novelty or superiority over an equally informed conventional implementation is not claimed. [N250-164] [N250-167] [N250-168] [N250-169] [N250-170] [N250-171] [N250-172] [N250-173]

#### Keyed-exit and acquisition contract details

The keyed-exit refinement retains a finite conjunction C of original-key equalities as well as the depth condition. Exiting a literal top a at key o requires a=o; an unequal pair makes the domain empty. Exiting an incoming reference I_j records I_j=o before the ordinary leave operation. Composition retains C_f together with the second constraint list after the same reference substitution used for the emissions. Contradictory literal equalities, or two unequal required keys for one incoming slot, make the composite domain empty. On nonempty domains the depth formula above is unchanged. In the suffix exit(f); exit(p); emit(z), these checks bind I₀=f and I₁=p while z still refers to I₂. They cannot manufacture the missing I₂-to-original-key map. The induction and composition are ordinary symbolic proofs over a source-justified scope skeleton, not an authentication protocol or an algorithm for interpreting arbitrary quotation boundaries. [N250-162]


Two occurrence maps must therefore remain distinct: output occurrence to original source occurrence, context and role; and output occurrence to its present carrier occurrence, context and force. A source author quoted inside an opponent's reported speech does not regain original-document authorial force merely because the local speaker's name matches the author. Conversely, an original authorial assertion may now occur only as a quotation. The source-stack calculation answers the first question; endorsement by the present carrier requires its own justified interpretation. The model recipient's neutral lookup keys also do not erase information that an actual reader already has: recognizable passages, informative locators, available full-source context and valid task-specific verdicts must be credited in that reader's observation contract. [N250-163]


If a fixed boundary-acquisition protocol costs c₀ and also reveals roles on K, a completing plan costs c₀ plus the minimum permitted cover of L minus K, unless a relevant acquired negative already terminates the decision. The cover optimum is exact for the second phase conditional on its actual holdings; their sum is not asserted optimal among all joint identity-and-role acquisition protocols. The source case's first observation supplies both I₂-to-a identity and a's role, so it is a combined observation rather than an instance of the label-only oracle. Constructing and preserving the lookup dictionary, role-bearing metadata and path witnesses remains charged work for both this method and an equally informed conventional comparison. The enter/leave/emit calculus does not reconstruct arbitrary reply-to-objection edges; a separate justified encoding would be needed for that task. [N250-163]


#### A bounded release decision separates care from capacity

For the synthetic original-key demand {a,b,c}, suppose the surviving permitted services reveal {a,b} or {b,c} at unit cost. With complete local observations, total exact decision of their conjunction takes two requests in the worst case. Carrying an independently fixed endpoint a or c reduces that cost to one; carrying the middle b does not. A retained relevant negative, a warranted fixed-query verdict or an agreed label-dependent selector encoding that verdict can reduce further reads to zero. Restoring the whole-source service gives one. This is a comparison of actual holdings and the remaining menu, not a universal transfer lower bound. Identity acquisition, construction, storage and verification costs are outside the displayed role-request count. Correlated outside holdings, rich responses or informative timing/metadata change the problem. [N250-174] [N250-175] [N250-182]

Now independently suppose an organiser owes proportionate care for a legitimate one-request undertaking, knows the exposure, can provide an adequate permitted alternative, and has no undefeated reason excusing omission. Selecting only the inadequate middle-witness arrangement while withholding every fitting precaution then violates that care requirement. The mathematical gap identifies which plans meet the fixed undertaking; it does not generate the duty or require one specific representation. Budget renegotiation, a usable live reader, a suitable verdict, informed refusal or fitting withdrawal may change the conclusion. Lucky success, high prior accuracy and bounded-error policies are not total zero-error completion; a fixed-query verdict also need not answer every individual role or future query. The historical independent review reports 48 explicit finite checks normally and under optimization, not execution of moral inference. Its checker and the separate stack/cover/mutation review sources remain reproducibility dependencies, not redundant prose. No new replay is claimed here. [N250-182] [N250-183] [N250-196] [N250-197] [N250-198] [N250-199]

The actual historical source fixture remains separate from that synthetic comparison. Its source-role annotations and exact original identity do not establish clause-level propositional fidelity or actual service retirement. The later print-collation addendum reports that the English negative reading matches the1920 print while the1888 Latin printing has a positive reading and records a negative variant; this locates the discrepancy before the website without establishing the translators' base or production responsibility. Its independent receipt supports that bounded reported inspection, not a critical edition or new primary-source access in this consolidation. [N250-180] [N250-205]

The public reproducibility route separates finite model replay from historical source replay. The full historical wrapper depends on two excluded primary captures and is not a self-contained public replay. Supplied source annotations and their checks cannot substitute for those missing inputs; no full historical replay is claimed. [N250-146]

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored Reference Definitions -->
[CONT]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/theory/lineages/h-continuation/continuation_complete_orthing.md
[FORM]: https://github.com/theislampill/orthemology/blob/28679eaed33ee48cf0c5d15ba6dc3b27aac9067b/theory/lineages/h-formalisation/orthing_formalisation_v1.md
[SEL197]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/3a43274f399b332eca32613feee11257364b862bda96c8c73f303490184e0bbc/SelectorCallDomains.lean
[SEL217]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/3ff2d9315ca3c70a9d3007a985b7d91c8cd2ed61dfd42b04bca0eb9df14b9c10/ReviewerSuppliedConsumer.lean
[SEL42]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/09ecb596817c6df3371f4570ddd7855c863e34863e07aab2ad130d4178cf38f9/CertifiedSelectorFamily.lean
[SEL8]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0292fcacef3e13fa618c20bc5eea58ed617d85cc43e7624f60f549a3d803c5cb/SCIENTIFIC_SCOPE.md
[SEL91]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/1d6960b44f149cafab4de9b53c35155fe4f29cad6b9f82137b60d011e2ebf11a/ReviewerTransportBoundaries.lean

<!-- Restored PR #40 owner-work reference definitions -->
[AL]: https://lamport.azurewebsites.net/pubs/abadi-existence.pdf
[BC]: https://research-explorer.ista.ac.at/record/5677
[BEL]: https://arxiv.org/abs/2111.03559
[BIO]: https://www.wisdom.weizmann.ac.il/~lbn/new_pages/Abstract.html
[BS]: https://arxiv.org/abs/1512.08464
[BUB]: https://cba.mit.edu/docs/papers/07.02.bubble.pdf
[CHAN]: https://arxiv.org/abs/1503.07919
[CLAY]: https://www.claymath.org/millennium/navier-stokes-equation/
[CLAYNEWS]: https://www.claymath.org/news/navier-stokes-announcement/
[DAMB]: https://biblio.ugent.be/publication/2972574
[ECK]: https://arxiv.org/abs/0812.1554
[EULER]: https://arxiv.org/abs/2012.12828
[FEF]: https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf
[GJP]: https://sites.ecse.rpi.edu/~agung/Research/DEDS.pdf
[GPTQ]: https://arxiv.org/abs/2210.17323v2
[LEI]: https://arxiv.org/abs/1212.5968
[LM]: physical-realisation-sources.md#source-manuscript
[N250-146]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/e203c1b497da4db352d8d26fb17d835d7c89104ca8b5382da7c2c70ade9053e4/REPRODUCIBILITY.md
[N250-161]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/221a50045570edb56a62012eff862df258f9af0ae51d74d116ff224e5c5498e7/ARTICLE.md
[N250-162]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b824c43b4f4fad672bb96e930241787b8d07d36a69d49f20ea9d85d2d51b43d2/EXACT_EFFECT_ALGEBRA.md
[N250-163]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a282ebf891d26ca2e55fc93bdb73fa3159f60a6388545b930076c17fd73c7571/ORACLE_AND_FORCE_PRECISIONS.md
[N250-164]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/66e0a9c2856b28ea2c701dba5c88350b4de6c513ff0922232863b17e2744f69d/PRIOR_ART_DISPOSITION.md
[N250-165]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6e3c5aee5d3c339d8a58a4087ea78ded5b75c616dc18ffa697732d44c16ccae6/REALISABILITY_AND_RESOURCE_ACCOUNT.md
[N250-167]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/08d2b29597f4ee32240d7c54ed0fa70b1aa6d1e35d6d16253fd3fde078ddb04d/README.md
[N250-168]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/0f65f172926e61ff7280ec2e13fd36b4ff287ea530ebbfa00c9dce831f3355fa/context_effects.py
[N250-169]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/7614ed0a2d9eca6c2e07c74ee0e02c902cff4956b07347ee9b1b47e70edd8ee2/exhaustive_validation.py
[N250-170]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/808a9297d27b903722b4fc04ad9a526d3cfc3e371b14e5047e1d33d1c6e3e79f/read_cover.py
[N250-171]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/090c48a908c2780f5eccce07c7b211e3970f0f24ea1188d3528a5195fafe8130/semantic_mutations.py
[N250-172]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/d286e1099431a64390a14c9533d96cdd7aebc673f68ea74953c9c4852e5e24db/source_and_release_validation.py
[N250-173]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/af8ae17bd3881ab703fc773bf91bffad9859a4fa8f9cb3559d39ed43b4696bf8/test_contract.py
[N250-174]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a25c4464f85c4b9a8f920b2e208e35164cf821ef69f352d341b4c86046b434a4/BOUNDED_RELEASE_DECISION.md
[N250-175]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/68d885c2cec1f9551dc9899bac224c17ddb3ebd0f9e2858b7989fea19c12c9dc/PREMISE_AND_ALTERNATIVE_LEDGER.md
[N250-180]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/cb9aa16dc764ad0aa193ca464e2335a8474b782084a573ab1ede1420eda228ff/COLLATION_ADDENDUM.md
[N250-182]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/61deeb33635687c7206fe0b70bf0160d4ed42ad72200f42ef7214bcc2ecb839c/INDEPENDENT_REVIEW_v1.md
[N250-183]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/ba4f0fa9ed04750b629b5a504c976de589c3899c9c753742dd34cbb0cdcd644c/check_observations.py
[N250-196]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/1dff5f73b342b3685837468887215898a1754786cf22127497587c99c3622fb5/INDEPENDENT_REVIEW_v1.md
[N250-197]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/cf9ac967668e35fc47c89214efbd9f84aa97a820ec255ffff4d48b41b1af1d3a/independent_models.py
[N250-198]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/b94b8df9b31c8b635743440afc3525fb6abff282336ef1ba9e2dd9a316f6fee4/run_independent_mutations.py
[N250-199]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/e1303f10bbe5da403553c2be7f2b7ff468f0567b501f63d854cfb3f908cabcf2/run_independent_review.py
[N250-205]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/05f00f5678a39cc0e608b3ded1184321a2a42112150b7c1841a9a345ad701fbf/REVIEW_RECEIPT.md
[N250C-114]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/e2fe376205e5690cd7928f19650e8ff02d96b661385a2f4100d38e10505a2c0d/README.md "Next-250 cohort index 114; SHA-256 e2fe376205e5690cd7928f19650e8ff02d96b661385a2f4100d38e10505a2c0d"
[N250C-115]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/7962950f50dcaedd6df77814cd65376783e7473e05e305472b98e5037d1c076e/A1_SOURCE_REVIEW.md "Next-250 cohort index 115; SHA-256 7962950f50dcaedd6df77814cd65376783e7473e05e305472b98e5037d1c076e"
[N250C-116]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/7faba8ad9cb427ecaf7ee478ad7fb70836896f22ae5bd34e15853181197e040a/A2_SOURCE_REVIEW.md "Next-250 cohort index 116; SHA-256 7faba8ad9cb427ecaf7ee478ad7fb70836896f22ae5bd34e15853181197e040a"
[N250C-117]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/dc7966ef933a7327571d50034f9db6c948fbe11cdf3edd321da900913294b271/A3_SOURCE_REVIEW.md "Next-250 cohort index 117; SHA-256 dc7966ef933a7327571d50034f9db6c948fbe11cdf3edd321da900913294b271"
[N250C-118]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/70f00b8ea97851e72057b89da66b6e1dea7f30c774ea75e5dabc4ebc3c89de0b/check_original_replay_guards.py "Next-250 cohort index 118; SHA-256 70f00b8ea97851e72057b89da66b6e1dea7f30c774ea75e5dabc4ebc3c89de0b"
[N250C-119]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/1ef7df66227a399d74d48aea827605846cd753f12c45cf3493c85b0c2a89b787/finite_controls.py "Next-250 cohort index 119; SHA-256 1ef7df66227a399d74d48aea827605846cd753f12c45cf3493c85b0c2a89b787"
[N250C-120]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/314fb0521f809e3c5ca471363341546f9bcb88737109f861dff14b78414f0dc1/A2_replay.py "Next-250 cohort index 120; SHA-256 314fb0521f809e3c5ca471363341546f9bcb88737109f861dff14b78414f0dc1"
[N250C-121]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/a02ac9ee8c6108bd247c64c8a5fdfd66741dfdc24370600b90fe1ae15c2c6946/replay.py "Next-250 cohort index 121; SHA-256 a02ac9ee8c6108bd247c64c8a5fdfd66741dfdc24370600b90fe1ae15c2c6946"
[N250C-122]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/6867f7a07652ed5f5f7982007ebe478e69e6b5502b4f7c41343be180a76ebc01/test_artifact.py "Next-250 cohort index 122; SHA-256 6867f7a07652ed5f5f7982007ebe478e69e6b5502b4f7c41343be180a76ebc01"
[N250C-123]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/4876c53cfb35f3b4df7f4a34c1d932107cede8b1d3a9682598d91d3dee36b74a/test_replay_guards.py "Next-250 cohort index 123; SHA-256 4876c53cfb35f3b4df7f4a34c1d932107cede8b1d3a9682598d91d3dee36b74a"
[N250C-124]: https://github.com/theislampill/orthemology/blob/542170635a2b01c57d02d1e01eb195c588509dc5/experiments/orthemology-v5-successors/source-store/667c870e8b04f8486008ee43bb4cf6a6486d88160941c667443c2d702f0a2fe4/verify_artifact.py "Next-250 cohort index 124; SHA-256 667c870e8b04f8486008ee43bb4cf6a6486d88160941c667443c2d702f0a2fe4"
[NIST]: https://csrc.nist.gov/glossary/term/air_gap
[NOAA]: https://www.spaceweather.gov/impacts/hf-radio-communications
[NSR]: https://cdn.openai.com/pdf/32d9f210-8b73-45e0-91bc-82a30aef8a9a/navier-stokes.pdf
[PDE]: https://arxiv.org/abs/1609.06401
[PFM]: https://arxiv.org/abs/2604.27911
[SHAN]: https://people.math.harvard.edu/~ctm/home/text/others/shannon/entropy/entropy.pdf
[SHEN]: https://arxiv.org/html/1610.02365v1
[SINDY]: https://arxiv.org/abs/1509.03580
[TAO]: https://arxiv.org/abs/1402.0290
[TEMPEST]: https://csrc.nist.gov/glossary/term/tempest
[WRIGHT]: https://arxiv.org/abs/2104.13386
