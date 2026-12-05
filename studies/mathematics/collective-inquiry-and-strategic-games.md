# Collective Inquiry and Strategic Coordination

> **Status:** Research-stage consolidated study (not peer reviewed; not empirically validated). Individual theorems, proofs, and philosophical arguments retain their stated assumptions and scope. See [ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for raw historical source packets.

[Studies Index](../README.md) · [Section Index](README.md) · Next: [Temporal Learning & Hidden Standards](temporal-learning-and-hidden-standards.md) →

*Part 1 of Collective Inquiry: distributed access, evidence profiles, finite strategic games, vector judgments, and growing-horizon coordination bounds.*

---

## 1. Shared inquiry and distributed access

### 1.1 One occurrence, several observations and objectives

Let *m* denote a concrete occurrence and $`\Omega_i(m)`$ the observation available to agent *i*. An occurrence includes the worldly facts needed for the inquiry: a game position can require the move history and the player to move, while a document assessment can require its actual edition. Different observations do not multiply the occurrence. In a card game, the actual deal is shared reality even though each player sees different cards. An information set describes what a player can distinguish; it is not an additional component of the world's identity. [1, §§1–3][r1]

An agent's analysis *A*<sub>*i*</sub> specifies a task, representation, boundary and assessment conditions. Its complete profile map $`O_i(m)`$ takes values in a profile space Π<sub>i</sub>. This actual profile is distinct from the agent's inferred judgment, which must be formed from its available observation $`\Omega_i(m)`$ under the declared analysis. A repeatable state type such as “White checkmates Black” is also distinct from the objective “maximize my utility”: the objective selects appropriate outcomes; it is not itself one of their state types. A task can select a target set $`G_i\subseteq\Pi_i`$. The target, the transition rules and the policy have separate roles: the target says what counts as an appropriate outcome; the rules determine lawful successors; the policy chooses among available actions. A procedure for validating evidence is another object. Competitors can share standards for whether a position is terminal, an assessment is stale or an analysis is sufficient while aiming at opposed outcomes. Those standards govern how judgments are made and validated, not whose target wins. A task indexed to a player supplies no psychological or ethical finding of selfishness. None of these categories becomes another merely because each governs some part of a game.

The profile-space definition also separates an actual complete profile from two different descriptions of uncertainty. Relative to the declared analysis A, a complete profile respects the factorized axes: at most one alternatives-marked value per axis, any admitted set of co-holding values, and the declared cross-axis consistency constraints. A candidate family is a set of such complete profiles. A partial profile instead records per-axis sets of still-admissible values; complete profiles embed into that representation by their fully specified choices. These objects must not be silently identified. For example, with two otherwise unconstrained binary axes, candidate families {00,11} and {01,10} have the same per-axis sets {0,1} but different joint possibilities. Retaining only those sets loses their correlation; belief weights are another optional object and are not supplied by either set representation. The later profile-space decision includes the cross-axis consistency and non-conflation clauses absent from the earlier optional gloss, while leaving the ground-truth indexing decision unchanged. [AFTER3634-THIRD25-75](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/docs/decisions/0007-profile-space-definition.md#L5-L17) [AFTER3634-THIRD25-63](https://github.com/theislampill/orthemology/blob/fc268be53bcadc98e0f2257ef5ea6d46d90cd5d4/archive/reconciliation/M1-PROFILE-SPACE-DEFINITION-OPTIONAL.md#L3-L13)

The revised manuscript makes that factorized description an optional representation, not the general definition of a complete profile. In the general form, Π_A is the declared set of admissible subsets of the active repertoire, including hierarchical or holistic constraints. When axes are used, a complete profile selects exactly one value on each applicable alternatives-marked axis; objective inapplicability instead has an explicit not-applicable value. An applicable co-holding axis can have an empty set where the analysis permits objective absence. Neither factual state is the same as an assessor leaving an axis unresolved, lacking evidence about it, or retaining several complete candidate profiles. Those last three concern the inferred profile, evidence and candidate family respectively, rather than the actual complete profile. An entirely empty complete profile is likewise permitted only where the analysis's constraints admit it. Thus the earlier at-most-one description cannot license treating an unfilled applicable alternative as complete or equating an unrecorded answer with objective inapplicability. These are declared representational distinctions, not evidence that any particular real case satisfies them or that the proposed schema is empirically useful. [After4134 source 93, lines 325–340](../../manuscript/orthemma-ortheme-systems-revised-draft.md#L325-L340)

Targets in different profile spaces cannot be compared by an untyped intersection. Pull them back to the same reachable-occurrence domain:

```math
\widetilde G_i(m)
=\{m'\in\mathrm{Reach}(m):O_i(m')\in G_i\}.
```

Two targets are jointly realizable precisely when $`\widetilde G_i(m)\cap\widetilde G_j(m)\ne\varnothing`$. The schema “win for the player in this role” can be invariant under a role exchange while the two instantiated win-targets are disjoint. Schema isomorphism is not target identity. Cooperation may use a shared analysis and target, or an explicit alignment between different profile spaces; partial joint realizability alone does not identify the objectives. Moreover, zero-sum payoffs allow a draw with payoffs (0,0); opposed win-targets need not exhaust the terminal states. Actor-relative objectives also do not make every judgment actor-relative: whether an observed checksum matches a specified value can be the same question for every participant. [1, §§2–3][r1]

#### A byte-bound occurrence is not a certified sense

An exact textual pilot gives a concrete instance of the occurrence/observation distinction. The occurrence `quran:61:5:4` is bound to a specified Fusha revision and one projection represented at four appearances. Those appearances are not four independent observations of the underlying source. The pilot separately distinguishes occurrence assertions, an entry certificate, candidate segmentation/function assignments, a candidate-entry relation and a root-family relation. A certified entry does not settle which candidate sense governs this occurrence; an unresolved governor is deliberately omitted from the rendered answer. Its five certified facts comprise four occurrence facts and one rootless entry fact, not five independent sources or a completed linguistic interpretation. The legacy `review_required` records and their certified v2 successors must likewise be distinguished rather than merged into an undated status. [Q250A-012]

The corresponding verifier's evidence is narrower and reproducible in principle: it requires exactly 70 locked files, rejects duplicate or unsafe relative paths, checks byte length, SHA-256 and Git blob identity, and performs twelve occurrence checks on the same already checked in-memory bytes. Its historical total of 82 assertions is 70 byte bindings plus twelve occurrence assertions. The separate sense-source verifier checks nine additional files' identities but parses no linguistic content and contributes zero occurrence or sense tests. Neither program fetches absent inputs. The historical runs, selected source-lock files and external pinned bytes remain dependencies; static inspection of the programs establishes no new successful run, whole-application verification, live deployment or truth of a candidate sense. This is positive byte-and-occurrence evidence precisely because its claim is kept narrower than those conclusions. [Q250A-013] [Q250A-014]

### 1.2 When component work forms one inquiry

A distributed investigation can be described as a directed graph of episode tokens. A handoff passes a scoped result or evidence item to a later episode; a revision changes an earlier assessment; a retry is a new attempt. Orient these edges from earlier tokens to later tokens. Repeated policies can cycle, but their successive episode tokens do not need backward edges.

The graph and an assessment of the collective are different levels of description. To represent the graph as one accountable inquiry episode, the public formal core requires compatible occurrence lineage and analysis, an identified collective boundary with rule precedence, and an explicit rule for combining profiles, evidential statuses and remaining obligations. Sharing a task label does not ensure compatible tolerances or representations. A fusion analysis is needed where the component analyses differ. [2, §5.2][r2]

Collective correctness is consequently not the conjunction of component correctness. A validator can catch a mistaken intermediate result and yield a correct collective output. Conversely, individually sound assessments can yield an unsound composite if a handoff drops a qualification or uses a result at a different edition. The final speaker's output is not automatically a complete account of what the collective established. These conditions define a proposed assessment model; they are not an empirical claim that every actual institution has such a boundary or fusion rule.

The reconciliation draft makes a useful further distinction between a result and the status of its assessment. Fix the governance-derived required verdict set R, recording a reason for every exclusion, and require each member of R to have one of the statuses pass, fail or undetermined. Define adequacy by all required verdicts passing, defectiveness by some required verdict failing, and an undetermined pathway by no failure but at least one undetermined verdict. These three cases are disjoint and exhaustive under that status contract; absence of a failure is not adequacy. An unassessed requirement remains undetermined. A required verdict labelled not-applicable violates the contract rather than creating a fourth valid case, and an empty R makes adequacy vacuous, so the substantive applicability rule cannot be replaced by an executor’s choice of an empty list. The draft separately locates incorrect case-specific binding, such as a wrong reference plane or expired calibration, between policy adequacy and faithful execution: executing a sound policy faithfully does not certify its supplied binding. These are declared assessment semantics, not an empirical reliability result. Excluding result correctness and factive token-level truth linkage from the pathway conjunction avoids building those verdicts into its definition, but omission alone does not prove logical independence from correctness; the remaining predicates and their reference classes still determine any implications. The referenced machine-checkable fixtures were not received or executed here. [AFTER2634-SEVENTH25-171](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/archive/reconciliation/CUMULATIVE-D1-M1-O2-DIFFS.patch#L244-L258) [AFTER2634-SEVENTH25-171](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/archive/reconciliation/CUMULATIVE-D1-M1-O2-DIFFS.patch#L283-L375)

### 1.3 A complete five-state evidence example

Distributed availability, individual knowledge and operative integration can be separated without uncertain measurements. Consider five states with the following probability law and truth values. State 0 is actual. [3][r3]

| State | Probability | *A* | *B* | *C* | *H* |
|---:|---:|:---:|:---:|:---:|:---:|
| 0 | 1/10 | true | true | true | true |
| 1 | 2/10 | true | true | false | false |
| 2 | 2/10 | true | false | true | false |
| 3 | 2/10 | false | true | true | false |
| 4 | 3/10 | false | false | false | true |

Member 1 observes the truth values of A,B; member 2 observes A,C; member 3 observes B,C. Their complete information partitions are respectively

```math
\{\{0,1\},\{2\},\{3\},\{4\}\},\qquad
\{\{0,2\},\{1\},\{3\},\{4\}\},\qquad
\{\{0,3\},\{1\},\{2\},\{4\}\}.
```

Use the idealized partition semantics: a member knows a proposition at a state when it holds throughout that member's information cell. At state 0, each of A,B,C is known by two members, but no member knows the missing indicator, their conjunction, or *H*. Nevertheless

```math
A\cap B\cap C=\{0\}\subsetneq H=\{0,4\},
\qquad \Pr(H\mid A\cap B\cap C)=1.
```

Thus a componentwise inventory accepting propositions known by a relevant majority can contain premises that jointly entail *H* while nobody has their joint information. The proper inclusion shows that *H* was not merely defined as the conjunction. Each actual private cell has probability 3/10 and contains *H*-mass 1/10, so every member's posterior is 1/3.

Even the description “the private evidence disconfirms *H*” depends on the baseline. Unconditionally $`\Pr(H)=2/5`$, so the posterior 1/3 is lower. If the common background first includes $`D=\{0,1,2,3\}`$, then $`\Pr(H\mid D)=1/7`$. The same private cells are contained in *D*, so their posterior remains 1/3 and now represents an increase. Joint entailment and private ignorance have not changed.

The model does not announce the actual inventory to its participants. Publicly announcing that all three indicators are true—or that each belongs to this factive majority-knowledge inventory—would change their information. The additional premise that no easy communication, memory or inferential route supplies the missing indicator is also substantive; ignorance alone does not establish it. Finally, posterior probability is not outright belief, and inventory membership is not group knowledge. Belief thresholds, integration processes and standards of access require their own interpretation. The example proves a separation among these relations rather than a finding about a real organization. [3][r3]

The model and probability law are shared background, not announcements of the actual state, private observations or actual inventory. The no-easy-route premise is assessed at state 0 on the relevant timescale, not asserted in every state; the displayed nonactual singleton cells remain. The partitions assume accurate observations, so noisy indicators require a different information and factivity model. Applying this control to an actual organisation requires evidence for its bearers, observations, access routes, probabilities and support standard. This is an ordinary written control, not a measured organisational model, an implementation or a Lean-certified theorem. [Q250A-005]

The source's prospective specialist questions preserve this model's relational distinctions: an available inventory, a warranted group judgment and an operative integration are different proposed review targets. The same review request asks for a positive bridge from target-directed cognition to the asserted same-bearer integrity, allowing a properly justified basic or abductive reason rather than requiring an endless certificate regress. These are specified questions for possible expert assessment, not an actual invitation, completed consultation or expert endorsement. The five-state calculation above is already the substantive retained counterexample. [Q250A-005] [Q250A-009]

### 1.4 Copying, synchronisation and the acquisition of evidence

Making evidence available to another participant can improve that participant's inquiry without creating another independent source. Synchronisation can also discard distinctions that the participants previously retained. Two complementary models make these effects exact: a lineage graph records which acquisitions an episode descends from, while a linear signature records which declared root directions remain visible. Neither model makes the authenticity, relevance or independence of its inputs true by definition. The following account incorporates the public lineage-root and synchronisation studies, including the latter's repair of a missing old-information term. [51–52]

#### Acquisitions and inherited roots

Let a finite directed acyclic graph represent episode tokens. Process its nodes in any order in which each predecessor occurs before its successor. Each node has a declared type and a set of authenticated root identifiers. An initial acquisition introduces a fresh root. More generally, if $`\mathrm{Pred}(v)`$ is the predecessor set, define

```math
H(v)=
\begin{cases}
\displaystyle\bigcup_{u\in\mathrm{Pred}(v)}H(u),
 &v\text{ is a copy, transformation or synchronisation};\\[4pt]
\displaystyle\left(\bigcup_{u\in\mathrm{Pred}(v)}H(u)\right)\cup\{r_v\},
 &v\text{ is an authenticated acquisition}.
\end{cases}
```

The identifier r<sub>v</sub> in the second line must be absent from the previously introduced root set. That is a condition of this model, to be justified when it is applied. A purported acquisition that merely supplies another name for an old source belongs to a different operation or needs alias resolution. A source-free transformation has an empty inherited set.

**Proposition (root accounting).** After any initial segment of the construction, the union of the root sets of all constructed nodes is exactly the set of authenticated roots introduced by acquisitions in that segment. Appending a copy, transformation or synchronisation leaves this global set unchanged. Appending an acquisition adds exactly its fresh root.

**Proof.** The empty construction has both sets empty. At a nonacquisition node, every inherited root already belongs to a predecessor and hence to the previous global set. Taking a union with the new node's set adds nothing. At an acquisition, the same reasoning applies to inherited roots and freshness adds exactly r<sub>v</sub>. Induction proves the claim. ∎

This global statement differs from availability at a particular recipient. If two predecessors have root sets $`\{a\}`$ and $`\{b\}`$, their synchronised successor has $`\{a,b\}`$, although neither predecessor had both. The global union remains $`\{a,b\}`$. If earlier nodes are subsequently discarded from the *accessible* collection, the accessible union can decrease; that pruning operation is not the append-only construction in the proposition. A transformation's inherited roots record its ancestry even when its output omits or cancels the information they once supplied.

One acquisition followed by one hundred copies gives 101 episode tokens and one root. Equal root sets do not make the tokens, carriers or paths identical: two copies can occupy distinct devices and follow different intermediate routes. Conversely, different authenticated acquisition events need not be probabilistically independent. Two measurements may both read the same hidden bit Z, so their outcomes agree surely even when the events and their lineages are distinct. A common upstream cause can remain absent from the declared root graph. Authentication of events and adequacy of the causal model are separate requirements. A transformation can also expose an already implied conclusion or make old evidence usable; that cognitive improvement need not introduce another acquisition root.

#### Linear signatures and information lost in synchronisation

Fix a field F and a finite-dimensional root space V. A warranted application must first say what its coordinates mean, how aliases have been identified, and which distinctions matter to the claim. One construction starts with the free vector space on authenticated root identifiers and takes a fixed quotient by declared alias and claim-irrelevance relations. The algebra below assumes that choice; it does not certify it.

Let the rows of a matrix A be the retained linear signatures in V. Write $`E=\mathrm{row}(A)`$. A linear synchronisation acts by left multiplication with a matrix B of compatible dimensions. Put

```math
S=\mathrm{row}(BA),\qquad
\rho_{\mathrm{before}}=\dim E,\qquad
\rho_{\mathrm{sync}}=\dim S,\qquad
\delta=\dim E-\dim S.
```

Every row of $`BA`$ is a linear combination of rows of A, so $`S\subseteq E`$. Consequently $`\delta\geq0`$, with equality exactly when $`S=E`$. Appending duplicate rows preserves the span. More generally, a copying matrix preserves the full span if its selected rows span E; copying only one selected row can discard the others. A nonempty collection of copies of a nonzero row has rank one, whereas any number of copies of the zero row has rank zero. The unqualified rank-one wording of the earlier examples requires this nonzero hypothesis. [51]

The lineage and linear models can coexist under an explicit compatibility condition. Suppose a node's raw signature is supported on the roots in $`H(v)`$, and the same fixed linear quotient sends every raw signature to V. For an accessible collection D of nodes,

```math
\dim\mathrm{span}\{a_v:v\in D\}
\leq
\dim q\!\left(\mathrm{span}\{e_r:r\in\bigcup_{v\in D}H(v)\}\right)
\leq\left|\bigcup_{v\in D}H(v)\right|.
```

Indeed, each a<sub>v</sub> belongs to the middle subspace, and a linear image cannot have larger dimension than its generating set. Equality is not required. Combining signatures e<sub>1</sub>,e<sub>2</sub> into the single row $`e_1+e_2`$ retains both lineage roots but only one visible direction. Cancellation can even produce a zero row while ancestry remains nonempty. The set-valued invariant therefore does not contradict a loss of linear rank.

#### Old recovery and fresh innovation

Let W be a separately authenticated finite-dimensional fresh-root space. Embed the synchronised span as $`S_0=S\oplus\{0\}\subseteq V\oplus W`$. Here an acquisition into the visible collection means a newly accessible signature; it need not be a root-introducing acquisition node in the lineage graph. Retrieving an earlier authenticated record can restore an old direction in V without introducing a new lineage root. Distinct authenticated events can also have signatures in the same old direction under the fixed alias or claim-relevance quotient. The application must declare that map: W records separately admitted fresh directions, not every newly available record or new event identifier. Later received signatures have row span

```math
Q=\mathrm{row}\,[C_{\mathrm{old}}\mid C_{\mathrm{fresh}}],
\qquad U=S_0+Q.
```

The block notation refers to fixed bases of V and W. Define

```math
\begin{aligned}
\rho_{\mathrm{after}}&=\dim U,\\
\gamma_{\mathrm{total}}&=\dim U-\dim S_0,\\
\gamma_{\mathrm{fresh}}&=\dim\pi_W(U)=\mathrm{rank}(C_{\mathrm{fresh}}),\\
\gamma_{\mathrm{old}}&=\dim\bigl(U\cap(V\oplus\{0\})\bigr)-\dim S_0.
\end{aligned}
```

Here π<sub>W</sub> is projection onto the fresh coordinates. The old term counts independently available *pure old-coordinate* directions beyond the synchronised span. It can include directions previously erased and old directions that were never present in E. A mixed acquisition need not reveal its old component separately.

**Proposition (exact synchronisation and acquisition balance).** There is a short exact sequence

```math
0\longrightarrow
\frac{U\cap(V\oplus\{0\})}{S_0}
\longrightarrow
\frac{U}{S_0}
\overset{\overline\pi_W}{\longrightarrow}
\pi_W(U)
\longrightarrow0.
```

Therefore

```math
\gamma_{\mathrm{total}}
=\gamma_{\mathrm{old}}+\gamma_{\mathrm{fresh}},
\qquad
\rho_{\mathrm{after}}
=\rho_{\mathrm{before}}-\delta
 +\gamma_{\mathrm{old}}+\gamma_{\mathrm{fresh}}.
```

**Proof.** Projection on U has kernel $`U\cap(V\oplus\{0\})`$ and image $`\pi_W(U)`$. Because S<sub>0</sub> lies in that kernel, $`\overline\pi_W(u+S_0)=\pi_W(u)`$ is well-defined. It is surjective, and its kernel is exactly the image of the first quotient under the inclusion map. That inclusion is injective. Rank-nullity on $`U/S_0`$ gives the first identity; substituting $`\dim S_0=\rho_{\mathrm{before}}-\delta`$ gives the second. ∎

These are finite-dimensional identities, not new general linear-algebra theorems. They show positively how a synchronisation deficit can be repaired. The final rank reaches or exceeds the original rank precisely when $`\gamma_{\mathrm{old}}+\gamma_{\mathrm{fresh}}\geq\delta`$. Fresh contribution alone is sufficient when it reaches δ, but it is not necessary: recovered old information can supply the difference.

There is a sharper distinction between restoring a dimension and restoring the old span. Let $`E_0=E\oplus\{0\}`$ and set

```math
\gamma_{\mathrm{recovered}}=\dim(U\cap E_0)-\dim S_0,
\qquad
\gamma_{\mathrm{previously\ absent}}
=\dim\bigl(U\cap(V\oplus\{0\})\bigr)-\dim(U\cap E_0).
```

Both are nonnegative, their sum is γ<sub>old</sub>, and $`0\leq\gamma_{\mathrm{recovered}}\leq\delta`$. Moreover,

```math
E_0\subseteq U
\quad\Longleftrightarrow\quad
\gamma_{\mathrm{recovered}}=\delta.
```

The proof is the chain $`S_0\subseteq U\cap E_0\subseteq E_0`$ and equality of finite-dimensional nested spaces at equal dimension. This is a composed consequence of the balance model, not an additional source of empirical warrant. If $`V=E`$, every pure old innovation is recovery and $`\gamma_{\mathrm{old}}\leq\delta`$. If E is a proper subspace of V, newly accessed old directions can increase γ<sub>old</sub> beyond the original deficit without recovering every lost direction.

#### Controls that distinguish the quantities

**Recovery with no fresh root.** Take A to have rows e<sub>1</sub>,e<sub>2</sub> and let synchronisation retain only e<sub>1</sub>. Retrieving the old e<sub>2</sub> record again gives $`\delta=1`$, $`\gamma_{\mathrm{old}}=1`$, $`\gamma_{\mathrm{fresh}}=0`$, and final rank two. A formula counting only fresh-root rank would wrongly predict one. This is the material repair of the predecessor's earlier formulation. [51]

**Mixed rows do not split automatically.** With the same old span and synchronised row, acquire only $`e_2+f_1`$, where $`f_1\in W`$ is nonzero. Then $`U=\mathrm{span}\{e_1,e_2+f_1\}`$, so the old innovation is zero and the fresh innovation is one. Adding the separate row f<sub>1</sub> permits subtraction and exposes e<sub>2</sub>: both innovations then equal one. In the first case, adding the separate ranks of the old and fresh blocks would count one mixed direction twice.

**Equal rank without restoration.** Instead acquire only f<sub>1</sub>. The final rank again equals two, but $`e_2\notin U`$ and $`\gamma_{\mathrm{recovered}}=0`$. A dimension certificate is weaker than preservation of the original subspace and, without a further model connecting signatures to a target, weaker still than restored diagnostic or corrective capacity.

**Aliases and relevance.** For a fixed linear root-identification map $`R:V\to V'`$, the transformed span is $`R(E)`$ and

```math
\mathrm{rank}(AR)=\dim R(E)\leq\dim E.
```

Two displayed basis rows can collapse to one when $`R(e_1)=R(e_2)`$. Conversely, a raw new coordinate can increase rank while being irrelevant to the claim and disappearing in its declared quotient. These examples explain why root authentication and relevance must precede the intended interpretation of rank. Changing the quotient during a comparison changes the question.

**Equal outputs from different roots.** The functional $`(x_1,x_2)\mapsto x_1+x_2`$ maps e<sub>1</sub> and e<sub>2</sub> to the same value although their root signatures span two dimensions. Equality of registered output is compatible with independent origins, just as many copies of one nonzero row are compatible with rank one. A synchronisation that makes every recipient retain only $`e_1+e_2`$ can increase widespread availability while lowering a previously visible rank-two collection to rank one.

These controls separate episode count, accessible ancestry, visible root span, output agreement and claim-relative support. They apply equally to replicated testimony, repeated artifacts and copied theorem expositions. A separately authenticated proof or acquisition may add a genuine direction; an additional presentation alone does not establish that it has done so. In probabilistic applications the actual conditional law decides how informative an acquisition is. The repeated-one-bit counterexample in §7.8 and the sample-count argument in [Information and Inquiry](information-and-predictive-states.md) make this distinction at the level of learnability and statistical evidence. Neither device count nor linear rank can be substituted for their independence hypotheses.

A fixed binary diagnostic codebook gives a separate robustness criterion once each coordinate has been justified as one fault unit. If its minimum Hamming distance is d, unique recovery from at most f arbitrary coordinate errors requires d≥2f+1, whereas recovery after at most f announced coordinate erasures requires d≥f+1. Error balls are disjoint exactly at the first threshold; erasing all differing coordinates gives the obstruction at the second. Thus the words 00 and 11 survive one erasure, but the received word 01 is one error from either; 000 and 111 instead permit correction of one error. Selecting a subset of root coordinates is correspondingly a pairwise multicover problem: each pair of target words must differ on at least the required threshold number of selected coordinates. The retained checker specifies direct Hamming-ball and erased-projection comparisons over three-word, four-coordinate codebooks. Its forty-messages-from-one-root and alias-contraction entries are assigned illustrative records, not computations authenticating those roots or their independence. The code-distance statements are standard finite coding facts under the stipulated fault model; no checker execution, source truth, actual fault budget or empirical diagnostic reliability is inferred. [AFTER2384-FIFTH25-120](https://github.com/theislampill/orthemology/commit/a7ff0e33d1a299db640041c46b1af81ca70851f6) (Git blob `52b58f35b549`) [AFTER2384-FIFTH25-120](https://github.com/theislampill/orthemology/commit/a7ff0e33d1a299db640041c46b1af81ca70851f6) (Git blob `52b58f35b549`)

The lineage predecessor reports a historical finite checker over 23,369 valid operation sequences of at most five nodes, 92,740 node checks, and seven rejected mutants. Its stated controls include invented roots under copying or synchronisation, root/carrier-count confusion, an inference from distinct roots to independence, an inference from equal root sets to numerical identity, and a collapse of capability, permission and warrant. Those are the source's execution declarations; no new run or independent receipt of its checker is asserted here. The induction and linear proofs above do not rely on the reported counts. They establish the stated accounting properties, while truth, competent testimony, warranted collective belief, common knowledge, personal identity and actual repair capacity require the appropriate additional premises. [51–52]


#### The rejected fresh-only balance and its finite evidence

The missing old-information term was a formal defect, not a change of terminology. The [primary record][receipt-au-06] reports 375 failures of the first version's fresh-only equation within 1,024 acquisition cases. A minimal mechanism has a zero visible old span and a later nonzero old-coordinate row, with no fresh coordinate at all: the visible rank increases while the proposed fresh term remains zero. The [cold audit][receipt-au-02] therefore required preserving the rejected formula and replacing it by the quotient/intersection decomposition. The [repair log][receipt-au-04] records that correction. Its other eight findings distinguish a linear root span from evidential independence, require an independently fixed relevance contract, restrict synchronization to a deterministic linear operation, separate algebraic loss from future repair capacity, require actual-root authentication before interpreting labels, type left aggregation and right root contraction separately, and retain the ancestry, novelty and identity limits.

The historical finite evidence has two different methods and domains. Over the declared binary field, the [primary record][receipt-au-06] reports 262,144 synchronization cases with 112,672 strict losses, 1,024 acquisition cases with no failure of the repaired decomposition or fresh-rank lower bound, 256 root-contraction cases and 1,536 duplicate-row cases. Its result is explicitly `PASS_WITH_V1_COUNTEREXAMPLE`; the 375 rejected-equation failures have not disappeared. The [distinct rereview][receipt-au-03] used direct span sets over the three-element field instead of binary Gaussian elimination. Its [result record][receipt-au-05] reports 20,000 sampled synchronization systems with 6,380 strict losses; 15,000 old-plus-fresh acquisition systems; 15,000 contractions; 5,000 duplicate-row cases; and 10,000 relevance projections. All six frozen files matched, and each corresponding failure count was zero. These are separate recorded populations, not newly executed checks or an exhaustive assertion about arbitrary fields and dimensions.

Both records preserve the diagnostic controls: many copies of one nonzero direction can have rank one; synchronization can reduce two directions to one; an old direction can be recovered without a fresh component; two displayed labels can contract to one actual root; and different root directions can produce the same observed output. The work's more explicit distinctions remain necessary. A zero row does not acquire rank one through copying. A mixed old/fresh row need not expose its old part separately. The old innovation term can include previously inaccessible directions as well as recovered ones; recovering the numerical rank does not by itself recover the original span. The historical counts establish none of these premises for an actual acquisition system merely by being attached to it.

The [scoped admission][receipt-au-01] records finite-dimensional linear balance and rank monotonicity, while leaving root authentication, claim relevance, testimonial and causal independence, truth, tawātur warrant, common knowledge and authorization to their own evidence. Rank does not decide numerical, carrier, episode or lineage identity, and it does not restore the earlier TAC/SAC terminology or establish operational future repair capacity. Nonlinear, stochastic and adaptive synchronization require a further model. The mathematical ancestry is standard linear algebra; the earlier synchronization, provenance and authenticated-access studies are related sources or interfaces, not recovered historical theorem identities. External review remains open and owner adoption pending. The algebraic component can inform those wider inquiries without completing them.


### 1.5 Finite mutual knowledge and common knowledge

The evidence-accounting results above leave a different question open: how many levels of mutual knowledge are needed for common knowledge in a declared finite model? Fix a nonempty finite set of worlds *W*, two agents *A* and *B*, equivalence accessibility relations $`R_A,R_B`$, and a fixed proposition valuation. Write $`K_i\psi(w)`$ when $`\psi`$ holds at every world accessible to agent *i* from *w*, and put $`E\psi=K_A\psi\land K_B\psi`$. Define $`E^0\varphi=\varphi`$ and $`E^{k+1}\varphi=E(E^k\varphi)`$. Common knowledge $`C\varphi`$ at *w* means that $`\varphi`$ holds throughout the reflexive-transitive closure of $`R_A\cup R_B`$ from *w*. These are model-relative information conditions, not conclusions about an actual communication channel. [Finite common-knowledge radius, frozen model][specialist-a-radius]

Let $`d(w)`$ be the greatest shortest-path distance from *w* to a world in its union-accessibility component. Then

```math
C\varphi(w)\quad\Longleftrightarrow\quad E^{d(w)}\varphi(w),
\qquad d(w)\leq |W|-1.
```

**Proof.** Induction on *k* identifies $`E^k\varphi(w)`$ with truth of $`\varphi`$ at every endpoint of a length-*k* path whose edges each belong to one of the two relations. Reflexivity lets a shorter path be padded by repeated visits to its last world. Thus the same condition says that $`\varphi`$ holds at every world at distance at most *k*. At $`k=d(w)`$ this set is the entire reachable component, which is exactly the definition of common knowledge. Each shortest path can be chosen without repeated vertices, giving the stated bound. For an isolated world, $`d(w)=0`$ and the convention $`E^0\varphi=\varphi`$ covers the same result. A particular valuation may settle earlier; the radius guarantees closure throughout the component. ∎ [Finite common-knowledge radius, result][specialist-a-radius]

The distinction from one round is already visible in three worlds. Let *A*'s information partition be $`\{0,1\}\mid\{2\}`$ and *B*'s be $`\{0\}\mid\{1,2\}`$. Let $`\varphi`$ be true at 0 and 1 and false at 2. At world 0, both agents individually know $`\varphi`$, so $`E\varphi(0)`$ holds. But the alternating path $`0\mathrel{R_A}1\mathrel{R_B}2`$ reaches a false world. In particular *A* cannot know that everybody knows: at its accessible world 1, *B* considers world 2 possible. Hence $`E^2\varphi(0)`$ and $`C\varphi(0)`$ both fail, and $`d(0)=2`$. [Finite common-knowledge radius, countermodel][specialist-a-radius]

The radius is a depth in this fixed accessibility structure, not a count of messages, acknowledgements or successful actions. The theorem does not establish that messages were delivered, that acknowledgements are reliable, that agents share clocks, that the stipulated valuation is actually true, or that a source is warranted or independent. A communication process that changes the model must justify its own update rules. Copying and synchronization can be assessed by §1.4's ancestry and rank results while these further epistemic conditions remain unestablished; the finite theorem identifies the additional condition rather than supplying it by analogy. [Finite common-knowledge radius, conclusion ceiling][specialist-a-radius]

## 2. Evidence profiles and locally possible responses

### 2.1 What scalarization does and does not lose

A profile $`e\in E\subseteq\mathbb R^k`$ can record provenance, semantic coverage, resistance to defeat or other inquiry-specific dimensions. Their names do not make them raw measurements. Choosing a coordinate, its orientation, its units and the assessment that assigns its value can already involve evaluative assumptions. A tuple keeps these commitments visible; it does not certify them. The original epistemic-profile manuscript proposes functionally differentiated operations—perception, memory, source monitoring, defeater recognition and action guidance—whose responses can condition one another. This is an architectural proposal, not a demonstrated partition of a human mind. [4, §§1–4][r4]

For a partially ordered profile space $`(E,\preceq)`$, a real score $`f:E\to\mathbb R`$ can have four different properties:

| Property | Meaning |
|---|---|
| Injectivity | Different profiles have different scores. |
| Monotonicity | $`x\preceq y`$ implies $`f(x)\le f(y)`$. |
| Order reflection | $`f(x)\le f(y)`$ implies $`x\preceq y`$. |
| Sufficiency for $`g:E\to T`$ | There is a readout $`\widehat g:f(E)\to T`$ with $`g=\widehat g\circ f`$. |

**Proposition 1 — Order and target preservation.** A finite nonempty partially ordered set admits a monotone, order-reflecting real score exactly when it is a chain. A score is sufficient for a particular target exactly when that target is constant on every score fibre. [5, §1][r5]

**Proof.** Real numbers are totally ordered. Comparing the scores of any two profiles and reflecting that comparison makes the profiles comparable. Conversely, increasing integer ranks embed a finite chain. For target sufficiency, a readout must give the same answer at equal scores. If the target is constant on each fibre, define the readout at an attained score to be that common value. This defines it on $`f(E)`$; extending it to unattained scores needs an available default target value. ∎

For profiles $`(1,0),(0,1)`$ with coordinatewise order, the sum score collapses their identities but exactly preserves their sum. The score $`x_1+2x_2`$ is injective and monotone on that set, yet manufactures a numerical ordering between incomparable profiles. By contrast, the first coordinate faithfully orders $`(0,0),(1,1),(2,2)`$. An injective encoding of a finite set into the reals preserves every set-theoretic target; its numerical comparisons need not have an epistemic interpretation. Hence neither universal scalar information loss nor universal scalar adequacy follows from dimensionality alone.

A different measure of retained information also cannot replace the target test. For example, an observation with finite range and its finite scalar coarsening both carry their entire probability mass in atoms. That complete atomic-mass property does not distinguish a score that merges opposite target judgments from a sufficient one. An observation-law or measure-theoretic certificate must retain its own property rather than being relabelled as target preservation. [5, §1][r5]

**Proposition 2 — When positive weights reverse a ranking.** For $`x,y\in\mathbb R^k`$, freely variable normalized weights with every coordinate positive can give both strict rankings exactly when $`x-y`$ has at least one positive and one negative coordinate.

**Proof.** A sign-uniform difference cannot reverse under positive weights. When both signs occur, place almost all weight on a positive coordinate to obtain one sign and almost all on a negative coordinate to obtain the other, keeping sufficiently small positive weights elsewhere. ∎

The freely variable weight class matters. With two criteria, write $`d=x-y`$ and restrict $`\alpha\in[\ell,u]\subset(0,1)`$. The score difference is

```math
f(\alpha)=d_2+\alpha(d_1-d_2).
```

Its extrema occur at the endpoints. Opposite strict rankings occur precisely when $`\min(f(\ell),f(u))<0<\max(f(\ell),f(u))`$. Variation in the truth of “*x* strictly outranks *y*” needs only $`\min\le0<\max`$: a tie and a strict preference already disagree about that target. For $`d=(1,-1)`$ and $`\alpha\in[3/4,7/8]`$, the ranking never reverses despite the crossing coordinates. These statements disclose dependence on an evaluation rule; they do not establish that every mathematically permitted weighting has normative authority. [5, §1][r5] [6, §§1–3][r6]

There are useful scalar positive cases. In a fixed binary-hypothesis model with positive likelihoods, a supplied prior π gives

```math
\Pr(H_1\mid x)=
\frac{\pi\Lambda(x)}{\pi\Lambda(x)+1-\pi},
\qquad
\Lambda(x)=\frac{\Pr(x\mid H_1)}{\Pr(x\mid H_0)}.
```

The likelihood ratio is sufficient for every decision determined by that posterior, supplied losses and a supplied tie rule. It need not embed the order of an evidence-quality tuple. Its sufficiency is conditional on the observation model: one independent report of reliability $`.9`$ for a hypothesis and one against it have likelihood ratio $`9(1/9)=1`$; copying the first does not create a third independent report. Treating the copy as independent would falsely change the ratio to 9. Known copying is a model error, not an alternative normative weighting. [6, §3][r6]

### 2.2 Common admission is not a common ranking or permission

A common inquiry can admit records only when schema, units, version and applicability match. Compatibility can preserve recorded source dependence without pretending that admitted records are independent. Two admitted profiles $`(1,0),(0,1)`$ can remain incomparable. They can also be available for analysis when the recipient has no permission to act, or support different repairs with no common safe action. Common admission therefore supplies neither a preferred ordering nor controllability. The bridges among those predicates need to be stated and justified. [5, §2][r5]

A small workflow model separates local possibility, evidence binding and permission. Let q range over {α,β}, let each evidence register e₁,e₂ range over {⊥,α,β}, let b∈{0,1} mark an interruption, and let c∈{open,complete}. Declare readiness R(q,e₁,e₂,b) precisely when b=0 and e₁=e₂=q; an admissible boundary record satisfies c=complete ⇒ R. Of the 72 possible records, all 36 open records and exactly two complete records are admissible. Every singleton coordinate projection is nevertheless unchanged: open records realize all q,e₁,e₂,b values, and the two ready records realize complete. Thus preserving each local possibility does not preserve the joint completion condition. In particular (β,α,α,0,complete) is rejected although each of its coordinate values occurs in an admissible record. These counts follow directly from the displayed finite definition, rather than from running its assertions. [AFTER2134-F25-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/839e21ae7e9bfb3c6accf14335c1a9cb2af65b18c2fc6c9434538e4034c40144/verify_v4.py#L7-L42)

The coarse observation (b,e₁≠⊥,e₂≠⊥) assigns the same value to (β,α,α,0) and (β,β,β,0), whose readiness differs. Adding a constant “connected” acknowledgement cannot separate that fibre. Access to the full four-coordinate record can decide readiness while leaving the underlying candidate and evidence unchanged; changing the candidate from β to α instead changes the target situation. Even complete observation does not recover a separate permission bit η when the admitted-action predicate is R∧η. Finally, publication into distinct fixed registers commutes, but an interruption between a readiness check and unguarded completion invalidates the boundary record. These are stipulated finite observation and update contracts, not a general concurrency guarantee, empirical reliability claim or proof that the application supplies the missing access or permission. [AFTER2134-F25-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/839e21ae7e9bfb3c6accf14335c1a9cb2af65b18c2fc6c9434538e4034c40144/verify_v4.py#L44-L106) [AFTER2134-F25-001](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/839e21ae7e9bfb3c6accf14335c1a9cb2af65b18c2fc6c9434538e4034c40144/verify_v4.py#L119-L130)

### 2.3 Local information determines implementability

Let *Z* be global configurations, $`o_i:Z\to O_i`$ a local observation, *S*<sub>*i*</sub> a nonempty response set, and $`\pi_i:Z\to S_i`$ a prescribed response.

**Proposition 3 — Local implementability.** There is a local response function $`a_i:O_i\to S_i`$ realizing $`\pi_i=a_i\circ o_i`$ on all global configurations exactly when π<sub>i</sub> is constant on every fibre of *o*<sub>*i*</sub>. The same statement holds for local histories and history-dependent responses. [5, §3][r5]

**Proof.** A function of a local view cannot distinguish two identical views. Conversely fibre constancy assigns a well-defined response to every attained view. Choose any fixed response for unattained views; nonemptiness of *S*<sub>*i*</sub> permits that extension. ∎

**One policy for an initial belief.** The same factorization becomes a joint control requirement in a finite deterministic system with common actions $`A=\{0,1\}`$, fixed observation $`o:S\to O`$, transition law and nonempty initial belief $`B\subseteq S`$. Restrict attention to stationary strategies and a co-Büchi condition: eventually the trajectory stays in a declared good set. In a finite deterministic system under a stationary policy, this is equivalent to requiring that the eventual cycle be entirely good.

An observation policy $`\tau:O\to A`$ wins from every state in $`B`$ exactly when there is **one** state policy $`\sigma:S\to A`$, constant on every observation fibre, that wins from every state in $`B`$. Forward, use $`\sigma=\tau\circ o`$. Backward, fibre constancy defines $`\tau`$ on attained observations; choose action zero on unattained observations. The two policies then induce the same trajectory from every initial state. The quantifier is one shared witness for all states, not a separate winning witness for each. [specialist-a-uniform]

The distinction has an explicit four-state counterexample. Let $`s_0,s_1`$ have the same observation, with a good absorbing sink $`g`$ and a bad absorbing sink $`b`$. At $`s_0`$, actions zero and one lead to $`g`$ and $`b`$ respectively; at $`s_1`$ reverse them. Each initial state is individually perfect-information winning, and a nonuniform state policy can win from both. No observation-based stationary policy wins from belief $`\{s_0,s_1\}`$: its common first action sends one possible initial state to the permanently bad sink.

This is a specialization of local implementability, not a new fixed-point method. The source separately reports **204,504** two/three-state enumeration cases, **8,234** statewise-false-sufficiency countermodels and six mutant rejections. The displayed four-state proof is not asserted to belong to that enumerated population. Those counts remain historical reports, and the reported source-only Lean factorization draft is not a verified project-level co-Büchi result. No randomized, adversarial-nondeterministic, history-dependent, infinite-state, asynchronous-protocol or metaphysical conclusion is imported. [specialist-a-uniform]

A source-monitoring component may know a bit *b* while an action component sees the same signal at $`b=0`$ and $`b=1`$. If the safe action must be $`\mathrm{repair}_b`$, no local action rule can always succeed. A licensed channel that communicates *b* makes it possible. A centralized description that simply lets the chooser inspect *b* has changed the information architecture.

This does not prove that distributed cognition is formally irreducible. A finite architecture can be represented by a product-state transition system retaining every local state, channel, shared cause and local-policy restriction. Such a flattening preserves its traces. The error is to discard those restrictions or add an oracle. Multiple copies of the same bit also do not become independent evidence merely because they occupy different components. [5, §3][r5]

### 2.4 Exact comparison across a continuum of evaluation weights

The endpoint test in §2.1 decides how one affine score comparison varies over an interval. A compound question can require more. One alternative may have to outrank a second while remaining below a third; a decision may depend on a tie or a disjunction of several comparisons. Such a Boolean target can be false at both endpoints and true between them. The following treatment gives the full finite procedure and its proof, then separates the resulting determination from the justification of the evaluation rule. [6, §§1–8][r6]

#### What a declared class determines

Let a base structure D interpret a language of alternatives, criteria, measurements, provenance and feasible consequences. An enriched structure N additionally interprets the evaluation and comparison symbols needed by a target sentence φ. A specified admissibility condition B determines the class

```math
\mathcal E_B(D)=\{N:\mathrm{red}(N)=D\text{ and }B(D,N)\}.
```

Here equality of reducts means the same carriers and interpretations of all base symbols. An alternative formulation using isomorphic bases must transport the relevant alternatives and target. D alone does not interpret a sentence containing the added symbols. The well-typed relative claim is

```math
D\models_B\varphi
\quad\Longleftrightarrow\quad
N\models\varphi\text{ for every }N\in\mathcal E_B(D).
```

If two admissible expansions give opposite truth values to φ, one refutes each of the two universal claims for φ and its negation. Conversely, in classical bivalent semantics, failure of both universal claims supplies those two witnesses. This converse concerns truth throughout the specified class. Failure to find a proof, or agreement in an incomplete sample, does not establish it. [6, §2][r6]

| Admissible expansions over the same base | What is determined |
|---|---|
| None | Both universal statements are vacuous; the substantive finding is that this regime admits no extension over D. It is not a verdict that both opposite judgments hold in the actual case. |
| Exactly one | Every closed target has a fixed truth value within that class. Stipulating one extension supplies no independent authority for it. |
| Several, agreeing on φ | The target is determined although the whole enrichment need not be unique. |
| Several, disagreeing on φ | Neither φ nor its negation follows throughout the class; the opposing expansions witness the dependence. |

A stronger independently warranted condition can restrict the class. If B′ implies B, its extensions form a subset of the old extensions. Every conclusion holding throughout the old class therefore holds throughout the new one. The new class must still be checked for nonemptiness, and previous disagreement can disappear. There is no inference that all restrictions are arbitrary or that a well-supported theory could never determine the evaluation. [6, §2][r6]

The interpretation of the base also matters. A citation count may be recorded descriptively, while interpreting it as provenance quality or justificatory strength requires calibration. Selecting criteria, choosing their orientation and classifying defeaters can already involve evaluation. Such disclosed mixed assumptions can legitimately support a relative comparison; they cannot simultaneously be treated as evidence that purely descriptive premises have failed to determine a normative conclusion. A declaration that a column is descriptive does not settle its meaning. [6, §1][r6]

#### A positive trade-off class and its strategic effect

Fix rational two-coordinate profiles e(a) for the alternatives used by a finite target formula, orientations o₁ and o₂ each equal to 1 or −1, and rational bounds with $`0\lt{}\ell\le u\lt{}1`$. For this comparison the admissible weights are **every real α in the entire closed interval** $`I=[\ell,u]`$, with no additional unexpressed restriction. Define

```math
s_\alpha(a)=\alpha o_1e_1(a)+(1-\alpha)o_2e_2(a).
```

Each score induces a complete weak order and its strict part. Because both weights are strictly positive, a weak improvement in both oriented coordinates with a strict improvement in at least one gives a strictly higher score: the score difference is a sum of two nonnegative weighted differences with at least one positive term. Thus the class imposes a substantive comparison restriction; it is not a collection of completely unconstrained truth assignments. Its linearity, orientation and particular priority bounds nevertheless require their own justification. Nonlinear evaluation, lexicographic priority or a more tightly justified bridge defines a different class. [6, §1][r6]

The effect can reach an equilibrium without any change of physical consequences. Take two players choosing 0 or 1. A player's own action 0 yields the profile (1,0), and action 1 yields (0,1), regardless of the opponent. Both maximize the same positively oriented α score. If α exceeds 1/2, action 0 is each player's unique best response against every opponent mixture, so (0,0) is the unique equilibrium. Below 1/2, (1,1) is uniquely selected. At 1/2 both actions have equal payoff against every opponent, so every mixed profile is Nash. The game skeleton is unchanged; the evaluation differs. This proves dependence in the specified example, not that evaluation is arbitrary, nonnatural or incapable of independent warrant. [6, §4][r6]

An exclusion from the feasible set is a different operation from a low payoff for a feasible move. Likewise, a transition's stability is different from its maximizing an independently supplied evaluation. Section 7.2 supplies the positive finite-ascent result, its entry bound and the separate closure and pointwise-fixation requirements; a fixed-point label alone supplies none of those premises.

#### The complete finite calculation

The target grammar consists of Boolean constants, negation, finite conjunction and finite disjunction, applied to strict or weak comparisons of the scores. After subtracting scores, each atomic occurrence has the form $`a_j\alpha+b_j>0`$ or $`a_j\alpha+b_j\ge0`$, with rational coefficients. For example, with the orientations absorbed into a profile difference d, its comparison function is $`d_2+\alpha(d_1-d_2)`$. Let k be the number of atomic occurrences; repeated atoms may be counted again. [6, §6][r6]

Collect the endpoints and all in-range roots of the nonconstant affine expressions:

```math
R=\{\ell,u\}\cup
\left\{-\frac{b_j}{a_j}:
a_j\ne0,\quad
\ell\le-\frac{b_j}{a_j}\le u\right\}.
```

Deduplicate and order these rational points as $`r_1\lt{}\cdots\lt{}r_m`$. Let S contain every point in R and the rational midpoint of every adjacent open interval $`(r_i,r_{i+1})`$. If the original interval is a singleton, R and S each consist of that one point.

**Theorem 3A — Exact sign-cell comparison.** For every target in the stated grammar, its truth values on S are exactly its truth values over the full real interval I. There are at most $`2k+3`$ representatives. Consequently the procedure decides whether the target is always true, always false, or takes both truth values in this declared class. In the last case it supplies rational witnesses for both values. [6, §6][r6]

**Proof.** Consider an open interval between adjacent points of R. Every nonconstant affine expression has no root in this interval. Its strict sign is constant there: a change between positive and negative, or between zero and nonzero, would require its unique root in the interval. A constant expression also has constant truth value; in particular, the identically zero expression makes a strict comparison false and a weak comparison true. Thus every atomic comparison is constant on the open interval.

Boolean constants are constant as well. Negation preserves constancy, and conjunction and disjunction of formulas constant on that same interval remain constant. Structural induction on the finite target formula therefore proves that its value throughout each open interval equals its value at the chosen midpoint. Evaluating every point of R separately retains the distinction between equality and strict preference, including roots at the original endpoints.

Every point of I lies either in R or in one of these open intervals. Hence every realized truth value is observed at a representative. Conversely every representative belongs to I, so the procedure introduces no unrealized value. All roots included in R and all chosen midpoints are rational. Each nonconstant atomic occurrence contributes at most one root, so $`m\le k+2`$. There are m point representatives and $`m-1`$ open-interval representatives, giving $`2m-1\le2k+3`$. For a singleton interval m is one and the same count gives one representative. ∎

This proof covers zero slopes, repeated roots, roots equal to either endpoint, strict and weak atoms, constant targets and degenerate intervals. It assumes exact rational input arithmetic and the specified grammar. It does not assume that a sufficiently dense grid eventually becomes a proof, and its representative bound is not a claim about optimal query complexity or unrestricted implementation running time. The nonempty interval is a theorem hypothesis; the empty-extension case above is a separate question about the regime being used.

#### Why endpoints and open intervals alone are insufficient

One realization of the source's narrow-interior control uses three actual profiles with both orientations positive:

```math
e(x)=(1,0),\qquad
e(a)=(49/100,49/100),\qquad
e(b)=(51/100,51/100).
```

On $`I=[1/4,3/4]`$, the target “x strictly outranks a and b strictly outranks x” holds exactly when $`49/100\lt{}\alpha\lt{}51/100`$. It is false at both original endpoints and true at α = 1/2. The two roots produce four distinct cut points and seven representatives, including the middle interval. Endpoint-only inspection would give the wrong invariance verdict. The three-profile realization makes explicit how this Boolean target belongs to the score-comparison grammar; it is an expository construction of the source's control, not a reported empirical example. [6, §6][r6]

Root points have an independent role. For profiles (1,0) and (0,1), the target that neither strictly outranks the other holds exactly at α = 1/2. In the same interval it is false on both open cells and true at the separating root. Checking only open-interval representatives would miss it. At a root, replacing a weak comparison with a strict one can therefore change the entire target. The proof's separate treatment of points is necessary for this grammar.

The procedure's positive conclusion is exact at its declared scope. If every representative makes the target true, the proof extends that value to every admitted real weight; it is not merely an estimate of frequent agreement. If two representatives disagree, their explicit parameter values exhibit the failure of determination. Neither outcome establishes that the chosen class exhausts every substantively admissible evaluation.

#### Canonical choice is a separate question

A unique expansion, a unique truth value for one target, a choice respecting the base's symmetries, and explicit definability in the base language are different requirements. Multiple weights can give the same dominance verdict without fixing the weights themselves. A singleton bridge can fix every target while leaving the bridge's substantive justification open. Parameter-free definability requires invariance under the base's automorphisms, but that necessary condition is not asserted to be sufficient in arbitrary structures. [6, §5][r6]

For a concrete symmetry control, take alternatives a and b and two otherwise indistinguishable criteria with profiles (1,0) and (0,1). In this example a, b, 1 and 2 are metalanguage labels, not distinguished constants that the base's automorphisms must fix. Simultaneously swapping the alternatives and criteria preserves the base, and the interval [1/4,3/4] is closed under the corresponding weight change $`\alpha\mapsto1-\alpha`$. A covariant rule choosing a single alternative at this base would have to choose a point fixed by that swap. Neither alternative is fixed. Such a single-winner rule is impossible under those premises.

The failure does not extend to every canonical output. Equal weights are fixed by the swap, produce a weak ordering with a tie, and permit the invariant chosen set {a,b}. Naming a preferred alternative or adding an independently warranted priority changes the relevant structure or admissibility condition. A target formula that explicitly asks about one named alternative is also a different object from an unnamed canonical selection rule. The general fixed-point account of natural selectors is given in [Objective Normativity, §8.10](../foundations/README.md); the present example specifies its distinct selection target.

There is also a positive uniqueness result. For a positive integer q, a normalized weight vector fixed by every permutation of q indistinguishable criteria must give all coordinates the same weight: the transposition of any two coordinates forces their equality. Since the weights sum to one, each equals $`1/q`$. This proves uniqueness under the symmetry condition. It does not establish that the criteria are actually exchangeable or that equal importance is substantively correct. [6, §5][r6]

The source's comparison with Beth definability concerns a first-order theory across its models, where the relevant implicit determination supports explicit definability. A unique enrichment over one selected D, or a unique target in this finite application, does not by itself satisfy that global hypothesis. The cited Buss discussion's standard-versus-nonstandard-model warning belongs to that inherited comparison. Neither an arbitrary-structure converse from automorphism invariance nor a new proof of a definability theorem is claimed here. [6, §5][r6]

#### What the result establishes about an application

The target-factorization criterion in Proposition 1 has a positive general use: equal recorded profiles need agree only on the target to be recovered, not on every omitted feature. A readout is defined first on attained profiles; extending it to an unattained input requires a permissible default target value. The present theorem supplies an effective decision for a restricted family because its syntax and arithmetic allow the complete finite partition. Set-theoretic determination in an arbitrary family does not by itself supply such a procedure. [6, §7][r6]

The relevant family must be specified separately for each application. The interval ranking problem and the constructed game above give exact instances of dependence on evaluation. Prediction under a model family or threshold is a conditional instance whose admissible models need their own rationale; its uncertainty need not be moral uncertainty. Hidden-provenance inference likewise needs a fixed observation map and genuinely admissible acquisition histories. Once copying is known, the false independent-source model is excluded rather than retained as a rival normative judgment. The likelihood-ratio positive case in §2.1 instead supplies a sufficient statistic for a fixed model, prior, loss and tie rule. None of these cases gives a complete class of morally possible worlds or a theory of original intentional sourcehood. [6, §7][r6]

Syntactically permitted expansions, epistemically live models and metaphysically possible structures are not interchangeable. A pair of formally different predicate assignments is a counterexample within a class that admits them. It is not thereby a metaphysically adequate impersonal rival to a richer source argument. Conversely, an independently justified naturalist account may constrain evaluative interpretation more strongly than this interval class does. Showing disagreement in the weaker class does not refute that stronger account; its additional premises must be assessed at their own scope.

The source's philosophical comparisons retain those distinctions. Its Hume discussion concerns making a transition to an ought-relation explicit, not deriving an unrestricted new-word prohibition. In classical logic p entails $`p\lor O`$, whatever ethical vocabulary occurs in O, and $`O\lor\neg O`$ is true in every bivalent interpretation. These simple controls defeat a purely syntactic test while leaving substantive questions about justified moral inference open. Moore's question about the analysis of goodness is different from variation of α in this model; the latter proves no indefinability of good. Jackson and Pettit's moral functionalism is a positive example of a proposal for stronger determining constraints, cited in the source through a publication record and authored abstract rather than a complete adjudication. No global anti-naturalist or non-supervenience conclusion follows. These are attributed comparisons from the public study, not fresh full readings of the primary works. [6, §8][r6]

Finally, a reported research implementation is evidence at its own scope. The public source describes exact-fraction evaluation, a restricted syntax, recomputation and a sequence of finite checks, including a later repair of Boolean/integer certificate equality. Those historical observations are not rerun here and are not kernel or empirical validation of the philosophical application. Binding input content by a digest does not authenticate its author or justify its normative interpretation. The ordinary sign-cell proof establishes the continuous-domain claim under its hypotheses. A higher-dimensional polytope procedure, an unrestricted input parser, global metaphysical supervenience and machine-certified normative authority remain outside it. [6, §§6–9][r6]

A separate bounded prototype extends the calculation to three normalized weights, each at least a supplied positive rational ε, with rational linear restrictions and at most three affine atoms. For each ternary sign pattern it adjoins a margin t∈[0,1]: a zero sign imposes equality, while a nonzero sign s imposes s(a·w+b)≥t. That cell is realized exactly when such a point has t>0. Its verifier does not rerun vertex or certificate search. It checks either an exact positive-margin point, a nonnegative combination of the inequalities yielding t≤0, or a Farkas combination yielding 0<0. Requiring every one of the 3ᵏ sign patterns exactly once then permits the Boolean target's realized values to distinguish invariant truth, invariant falsity, disagreement and no admissible extension. This is a soundness explanation for accepted certificates in the declared bounded grammar, not a claim that every external input is supported or that a certificate search was run successfully here. The search is deliberately exhaustive, and input identity and the explicit “supplied, not certified” authority label do not justify the evaluation regime. Thus this separate interface does not enlarge the preceding interval theorem or supply unrestricted normative authority. [AFTER1384-S3-026](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/265ea033f08eaa489f592715b37741640057baf535624edbfdbd31022b8d4926/polytope_disclosure.py#L13-L114) [AFTER1384-S3-026](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/265ea033f08eaa489f592715b37741640057baf535624edbfdbd31022b8d4926/polytope_disclosure.py#L141-L236)

The full successor report supplies an ordinary completeness argument beyond that bounded checker’s soundness account. Let P be any bounded rational polyhedron, possibly empty or lower-dimensional, and let a Boolean target use finitely many rational affine strict or weak comparisons. For each ternary sign pattern, form the preceding compact slack polytope Q and write its constraints as Cz≤d, with z=(w,t). If Q is empty, rational Fourier–Motzkin elimination supplies λ≥0 with Cᵀλ=0 and dᵀλ<0. If Q is nonempty, its maximum slack is attained at a rational vertex, including in the lower-dimensional case: a full-rank set of active rational equations determines that vertex. A positive maximum gives a rational strict-cell witness; otherwise t≥0 forces maximum zero, and rational linear-programming duality supplies λ≥0 with Cᵀλ=e_t and dᵀλ=0. Thus every sign pattern has a positive witness or an exact refutation; feasibility of Q alone is insufficient, and no fixed positive numerical tolerance replaces t>0. Complete sign coverage then decides the target’s realized truth values. These are vertices of each augmented sign-cell polytope, not merely vertices of P: for three normalized weights at least 1/10, the conjunction w_i>1/5 for all i fails at all three original vertices but holds at the center. The proof uses classical finite linear alternatives and duality, not a new decomposition theorem or renewed reading of the cited external works. Exhaustive search is deliberately combinatorial; the general rational theorem does not enlarge the prototype’s dimension, parser or numeric-resource bounds. Nor does it certify the supplied weights’ authority, practical scalability, or a new execution. [After4134 eighth25 source 198, lines 7–47](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4acffc94e0c53e7513996ed166c04f6c9dcc484b1fc8c2d763826c1dbeec790f/research.md#L7-L47) [After4134 eighth25 source 198, lines 49–63](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4acffc94e0c53e7513996ed166c04f6c9dcc484b1fc8c2d763826c1dbeec790f/research.md#L49-L63) [After4134 eighth25 source 198, lines 67–95](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/4acffc94e0c53e7513996ed166c04f6c9dcc484b1fc8c2d763826c1dbeec790f/research.md#L67-L95)


<a id="receipt68-correct-view-agreement"></a>

### 2.5 One-step agreement when correct membership can vary

The fibre criterion in §2.3 asks whether a prescribed response can be implemented from a local view. A related synthesis problem permits several valid outputs and allows the set of correct participants to differ between scenarios. The output must be chosen by the actual local rules, rather than by a central chooser who knows which scenario occurred. The finite equality-constraint form of this problem has an exact component criterion. [R68-S020]

Let $`\Sigma`$ be a finite scenario family, $`K`$ a finite nonempty set of complete output objects, and $`A_s\subseteq K`$ the objects admitted in scenario $`s`$. Each scenario has a nonempty correct-participant set $`C_s`$ and supplies a complete local view $`v_i(s)`$ to each $`i\in C_s`$. A deterministic one-step protocol chooses an output through a function $`a_i`$ of participant $`i`$'s view. Success requires the correct participants in $`s`$ to agree on an element of $`A_s`$. Faulty participants' outputs are not required to agree; any fault-generated observations relevant to correct behavior must already be represented in the correct participants' views.

Construct a graph whose vertices are the appearing **participant-view tokens** $`(i,v_i(s))`$ with $`i\in C_s`$. For every scenario, join all its correct tokens into a clique. A single-token scenario contributes an isolated vertex unless that token occurs elsewhere. Token identity includes participant identity: two different participants seeing the same symbol do not thereby share one local response function. Since $`C_s`$ is nonempty, all the tokens of $`s`$ belong to one well-defined component, denoted $`\gamma(s)`$.

**Component criterion.** A successful deterministic protocol exists exactly when

```math
\bigcap_{s:\,\gamma(s)=D} A_s\ne\varnothing
\qquad\text{for every graph component }D.
```

**Proof.** Agreement in one scenario makes the protocol output equal along every edge of its clique. Repeated occurrence of the same participant-view token reuses the same function value. Equality therefore propagates along paths, making the output constant on each connected component. That constant must be admitted by every scenario assigned to the component, proving necessity. Conversely, choose one object $`k_D`$ from each displayed intersection and assign it to every token in $`D`$. The assignment defines consistent local functions on all appearing correct views. Extend those functions to unused views using any fixed object of the nonempty set $`K`$. Each scenario's correct tokens then return $`k_{\gamma(s)}\in A_s`$, proving sufficiency. The empty scenario family imposes no conditions. [R68-S020] [R68-S021]

This is stronger than checking whether each scenario separately admits a common choice. Consider two scenarios with correct sets $`\{1,2\}`$ and $`\{2,3\}`$. Let participant two have the same view in both, while the required outputs are respectively the distinct singletons $`\{a\}`$ and $`\{b\}`$. Each scenario alone is solvable. Together, the repeated token of participant two joins their cliques, and the component's required intersection is empty. A central observer could select the scenario's output; the local protocol cannot give two values to that unchanged token. This is an information obstruction, not a shortage of candidate actions.

A truthful public bit distinguishing the two scenarios can repair the example if it is incorporated into every correct participant's protocol view, is commonly available at the relevant step, and has the required source, version and admissibility conditions. It splits the formerly repeated token. A private bit available only elsewhere, an untrusted message, or a bit omitted from the actual decision state does not supply the same repair. Refining views changes the information contract. By contrast, adding more scenarios while keeping the old views and requirements fixed cannot make an infeasible family feasible: any protocol for the larger family would restrict to one for the original family. [R68-S020]

The output type matters equally. Suppose two incompatible action-certificate objects project to the same visible action. Agreement after that projection does not make their full admissible-object intersection nonempty. The certificates may differ in reason, root, source version, authority or applicability even though the actuator receives the same instruction. The component theorem is applied to the complete declared objects; it does not infer that their supplied admissibility sets are truthful or independently warranted. This is the relation-selection distinction developed in Information Retained by Inquiry §9.4, now with equality obligations generated by changing correct membership. [R68-S021] [R68-S022]

The historical primary check reports **3,155** one-, two- and sampled three-scenario families and **4,632** supersets of infeasible pairs. The distinct review replaced the sampled three-scenario part with all **76,076** families in its stated small class: three participants, two views per participant, nonempty correct sets and nonempty subsets of two typed outputs. Its result file records no criterion mismatch and explicitly retains the action-only projection control. These are different historical finite populations, not new executions or a pooled experiment. [R68-S020] [R68-S021] [R68-S022]

The mathematics is an equality-constraint specialization of local factorization. It is not a general Byzantine-agreement or asynchronous-liveness theorem. Repeated interaction, randomized protocols, changing information states, causal restoration and stable reach-and-stay need additional arguments. The scenario family must contain every fault, message, membership, source and snapshot pattern claimed by the application. Nor does operational agreement on a root or source label establish one metaphysical bearer, source truth or recipient authority. The criterion identifies exactly which one-step common choices the stipulated local information permits.

## 3. The finite strategic model and its limits

### 3.1 A game is additional structure

A strategic model specifies a nonempty finite set of players, nonempty finite strategy sets *S*<sub>*i*</sub>, a full product $`S=\prod_iS_i`$ of jointly admissible profiles, and real payoffs $`u_i:S\to\mathbb R`$. The players can represent persons or functionally differentiated loci, but the assignment of strategies and preferences must be defensible. An evidence item or obligation is not a player merely because it appears in a representation. [4, §§4–8][r4] [7, §8][r7]

In a finite extensive-form situation, strategies can be complete contingent plans compatible with each player's information. That compilation must preserve the information structure; replacing contingent plans by bare action labels can give an agent information it does not have. Finite primitive action alphabets also do not make an unlimited temporal policy space finite. Coupled action constraints require separate treatment.

A finite selection control makes the information-structure distinction quantitative. Fix a faulty set C of three elements of {0,…,7}, independently of a uniformly sampled two-element set T. A selector knows C. If it also observes T before choosing a member, loss is unavoidable exactly when T⊆C, of probability 3/28 for every C. Instead sort T=(T₀,T₁) and require the selector to choose only a position m before observing the draw. The two root marginals are P(T₀=i)=(7−i)/28 and P(T₁=i)=i/28. Writing s=Σᵢ∈C i, the best such choice has loss min(s,21−s)/28. Since s is integral, its maximum is 10/28=5/14, attained at C={0,3,7}; this exceeds 3/28 by 1/4. Randomly ordering the same uniform pair before forgetting the draw changes both position marginals to the uniform law, so each position has faulty probability 3/8 and the best choice still has loss 3/8. A separate two-row design, uniform respectively on {0,1,2,3} and {4,5,6,7}, instead has worst best-row loss 1/4: a three-element C splits as 0+3 or 1+2 between the halves, and the smaller occupancy is at most one, with equality attainable. This partition value and the earlier risk increase happen to equal the same number but concern different quantities. All comparisons keep C fixed before sampling; revealing a draw to the adversary would be another experiment. The calculations compare these specified information and row-design contracts, not the optimality of every private codebook, authentication of actual roots, or an opaque-restoration theorem. They follow by finite counting, without executing the source’s controls or reopening its unreceived dependencies. [AFTER2634-SEVENTH25-173](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/dee7ce1d453fcf00998ae136d8237e5d18ffb4d04fd961c4628491ed3dac2329/independent_check.py#L177-L198)

A mixed strategy $`p_i\in\Delta(S_i)`$ is a probability distribution on *S*<sub>*i*</sub>. Under independent mixing,

```math
U_i(p)=\sum_{s\in S}u_i(s)\prod_jp_j(s_j).
```

Pure profiles form a Cartesian product. Once strategy bases are chosen, their embedding $`s\mapsto[s_1]\otimes\cdots\otimes[s_n]`$ and the probability tensor $`p_1\otimes\cdots\otimes p_n`$ express the multilinearity of expectation. A general joint law need not factor this way. Tensor notation does not itself supply a game, independence or a theory of cognition.

The interpretation of a probability vector must also be explicit. Repeated random choice, graded endorsement, unresolved competition and frequencies across episodes are different interpretations. The expectation formula and the sampling theorems below concern the declared probabilistic interpretation, not every use of a convex combination. [4, §5][r4]

### 3.2 Existence is conditional stability

**Theorem 4 — Finite mixed equilibrium.** Every game just specified has a nonempty compact set of mixed Nash equilibria. [5, §4][r5] [7, Theorem 8.3][r7] [13][nash] [14][kakutani]

**Proof.** The product $`P=\prod_i\Delta(S_i)`$ is nonempty, compact and convex. For fixed opponents, *U*<sub>*i*</sub> is affine in the player's mixture, so its maximizers form a nonempty compact convex set. Define the product best-response correspondence $`BR:P\rightrightarrows P`$. Its graph is closed: if opponent profiles and maximizing responses converge, continuity passes every maximizing inequality to the limit. Compactness of the codomain supplies upper hemicontinuity. Kakutani's fixed-point theorem gives $`p\in BR(p)`$, precisely the Nash inequalities. The fixed-point set is closed in compact *P*, hence compact. ∎

This is the classical Nash–Kakutani argument, not a new existence theorem. Empty values, nonconvex domains, lack of compactness or a discontinuous best-response graph can invalidate its premises. For example, $`F(x)=x/2`$ has no fixed point on (0,1); the flip has none on $`\{0,1\}`$; and $`F(0)=1,F(x)=0`$ for $`x>0`$ has none on $`[0,1]`$. A correspondence equal to $`\{1\}`$ below 1/2, $`\{0\}`$ above it and $`\{0,1\}`$ at it has closed graph and nonempty compact values but no fixed point: its value at the midpoint is not convex. [5, §4][r5]

The all-safe-law counterexample isolates a failure of compactness even when the update is continuous and affine. On the circle let the admitted probabilities have nonatomic mass at most ε with 0≤ε<1, and let the update be pushforward by an irrational rotation. It preserves that domain and has singleton nonempty compact convex values with relatively closed graph. An invariant law cannot have an atom of mass c>0: its infinite rotation orbit would contain N distinct atoms of that same mass for every N, forcing Nc≤1 and hence c=0. Every invariant law therefore has nonatomic mass one and lies outside the admitted domain. Finite grid laws converge weakly to arc-length measure, showing why the admitted domain is not weakly closed or compact despite its compact carrier. On the countable carrier ℕ, the shift k↦k+1 gives another failure: invariance forces mass zero successively at every integer, while all probability laws there are purely atomic. Thus finite or countable atomicity alone does not justify a safe fixed point. These are ordinary counterexamples to an unconditional domain extension, not a refutation of the finite simplex theorem or of the separately solved singleton case. [After4634 third25 source 57, lines 13–21](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/63758a99be47ad2604b6583bee401608f4410362c47a98ecef2bd07c491563a9/source-03#L13-L21)

Existence does not give a selection rule, uniqueness, an effective solver or convergence of play. The map $`F(x)=1-x`$ has a fixed point but its iterates from 0 alternate forever. A one-player payoff can even reward a false answer more highly than a true one. The unique equilibrium would then be false under the independently supplied truth predicate.

The stage-three specifications pose a separate stationarity-versus-equilibrium test. For the common cost table C=((0,2),(2,1)), they require an imported equal-sensitivity logit transition to preserve the joint law π=(1/2,1/8,1/8,1/4), in row-major order, and satisfy detailed balance. Those transition requirements were not run and the imported implementation was not read. The numerical distinction does not depend on accepting them: both marginals are p=(5/8,3/8), and p⊗p differs from π. Under independent play (p,p), the expected common cost is 69/64, while either player’s best pure response, action 0, costs 3/4; each regret is therefore 21/64. Thus these marginals are not a mixed Nash equilibrium. Even a verified stationary joint-law property would not justify replacing that law by an independent equilibrium of its marginals or establish convergence of every play path. The regret calculation is an ordinary consequence of the displayed finite table, not a newly observed logit test or a general equilibrium algorithm. [AFTER2384-FOURTH25-92](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/b0622e8ece7d3d70b42f667b816a7b8033437e5a4aeb199ddeaf641b0e970b6c/test_finite_trajectory_checks_v3.py#L99-L123)

A separate stationary-row construction uses less than a general best-response fixed-point theorem. A continuous linear map preserving a nonempty compact convex subset of a real normed space has Cesàro orbit averages in that set; telescoping bounds their fixed-point residual by2M/(n+1). A convergent subsequence therefore yields a fixed point, without asserting convergence of the original orbit. For a nonempty finite state set, choosing one probability row from each fixed nonempty allowed row set gives such a stationary law. These row sets are indexed by state, not by the candidate probability vector. In the rational finite linear-constraint formulation, a stationary law and rows give balanced flow f(i,j)=p(i)r(i,j). Conversely positive-mass rows are recovered by division, while zero-mass rows require the independently supplied nonempty allowed-row sets. The retained unexecuted source proves these conditional constructions, not rational-vertex enumeration, effective selection, uniqueness or a general nonlinear/Kakutani result. [F109C-029](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/262dbaf5d6ad39cce576ce7ef7aa247612d0b1ef9222459c8d3a3b719ded4770.lean) [F109C-031](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/3dc9af004d538724b19288fcb169c4e65b62d12e251c29ae0b154ad14e4d5c85.lean) [F109C-032](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/a78f6f3705b95c704edf0721f493a8c6ee8ddcf6ff8e76ce8bc1b122e7401915.lean)

The separate rational solver supplies a terminating construction for this fixed-row case. For finitely many rational inequalities A_i r_i≤b_i in each probability simplex, it first finds a rational vertex of every allowed row set and refuses any empty one, even if a proposed stationary law could assign that state zero mass. It then searches nonnegative flow variables f_ij with total mass one, equal incoming and outgoing mass at each state, and the linearized constraints A_i f_i≤b_i Σ_j f_ij. This feasible set is bounded. A nonempty bounded rational polyhedron has a vertex determined by its independent equalities and enough active inequalities; enumerating those finite subsets and solving by exact elimination therefore finds one. The source implements that exponential search, not an efficient general-purpose optimization guarantee. Recover p_i=Σ_j f_ij and divide f_i by p_i when p_i>0; at zero mass use the separately found allowed-row witness. Its verifier rechecks probability rows, constraints, flow factorization and stationarity. Without separately supplied expected_rows it checks only the constraints stored in the result, whereas that optional argument also binds the requested row data. This extends the preceding existence discussion to a specified finite rational input interface; it does not handle a correspondence depending on p, prove a general Kakutani solver, supply uniqueness or convergence of iterates, or certify a Python execution. Floats and booleans are deliberately outside the source's exact-number interface. [AFTER1384-S12-227](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/41278054bd626e2c0b50a6ff887b63ac27311415eeabb3a7e40f60958205502b/flow_solver.py#L12-L48) [AFTER1384-S12-227](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/41278054bd626e2c0b50a6ff887b63ac27311415eeabb3a7e40f60958205502b/flow_solver.py#L55-L84) [AFTER1384-S12-227](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/41278054bd626e2c0b50a6ff887b63ac27311415eeabb3a7e40f60958205502b/flow_solver.py#L86-L124)

A countable envelope repairs that missing compactness with an explicit uniform tail. Let c_j≥0 be summable with C=Σ_jc_j≥1 and put K_c={p∈ℓ¹:p_j≥0,Σ_jp_j=1,p_j≤c_j}. The vector c/C proves nonemptiness; K_c is closed and convex, and its uniform tail bound Σ_{j>N}p_j≤Σ_{j>N}c_j→0 makes it totally bounded, hence compact in ℓ¹. Choose fixed nonempty closed row sets R_i⊆K_c and define F(p)={Σ_i p_i r_i:r_i∈R_i}. Every such sum stays in K_c. Selecting one row per state yields an ℓ¹-contractive linear Markov operator; its Cesàro averages have residual at most 2/N and a convergent subsequence in K_c, giving a stationary law and hence a fixed point of F. For the full correspondence, a diagonal subsequence of row tuples converges rowwise; the remaining weighted-row tail is bounded by 2Σ_{i>N}p_i. This proves compact values, and the contraction estimate handles varying p to prove closed graph. Convex row sets additionally give convex values, but the selected-operator existence proof does not require that extra premise. This countable compact-envelope argument is distinct from the sharper cap contraction and universal-uniqueness criterion: it promises neither unique selection, convergence of raw iterates nor computable row choices. [After4634 third25 source 57, lines 48–62](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/63758a99be47ad2604b6583bee401608f4410362c47a98ecef2bd07c491563a9/source-03#L48-L62)

### 3.3 Changing inquiry can change incentives

Inquiry affects strategic possibilities as well as conclusions. Suppose a fixed analysis offers researchers two actions: independent pre-disclosure discovery *D* and stopping *S*. Before public disclosure, both are available and *D* pays 1 while *S* pays 0. The unique equilibrium is (D,D). Correct publication changes the public state and makes *D* unavailable by its declared meaning; (S,S) becomes the unique equilibrium. The analysis and feasibility rule remain fixed; the state to which they apply changed. If strategy or player sets change, compare equilibria through explicit transport maps or a common tagged space rather than subtracting differently typed sets. [7, Proposition 8.6][r7]

A different example separates correctness from inquiry value. Two researchers choose rapid disclosure *F* or mechanism-rich exposition *E*:

| Player 1 / Player 2 | *F* | *E* |
|---|---|---|
| *F* | (2,2) | (5,0) |
| *E* | (0,5) | (4,4) |

The action *F* strictly dominates *E*, so (F,F) is the unique equilibrium, although (E,E) benefits both more. Every outcome may disclose the same correct theorem while the fuller exposition supports more future inquiry. These are constructed payoffs, not measurements of researchers' motives. Truth, private incentives and prospective scientific value are different evaluations. [7, §8][r7]

## 4. Vector judgments, teams and representation changes

### 4.1 Two distinct improvement relations

Suppose player *i* has a vector payoff $`V_i(s)\in\mathbb R^{k_i}`$, extended by coordinatewise expectation. Define two sets of equilibrium profiles:

```math
\begin{aligned}
E_{\mathrm{nd}}&=\{p:\text{no unilateral gain lies in }
\mathbb R_{\ge0}^{k_i}\setminus\{0\}\text{ for any }i\},\\
E_{\mathrm{all}}&=\{p:\text{no unilateral gain lies in }
\mathbb R_{>0}^{k_i}\text{ for any }i\}.
\end{aligned}
```

The first excludes improvement in some coordinate without deterioration in any; the second excludes improvement strictly in every coordinate. Thus $`E_{\mathrm{nd}}\subseteq E_{\mathrm{all}}`$. With one player choosing (0,0) or (1,0), every mixture belongs to the second set, while only the second pure outcome belongs to the first. The original manuscript used a nonzero nonnegative cone in one statement and every-coordinate-strict prose in another. The later analysis correctly separates them; neither interpretation should silently replace the other. [4, §7][r4] [5, §5][r5]

### 4.2 Exact positive-weight characterization

**Theorem 5 — Finite vector equilibria.** For a finite vector-payoff game with independently mixed strategies,

```math
E_{\mathrm{nd}}
=\bigcup_{w_i\in\mathbb R_{>0}^{k_i}}
\mathrm{NE}(w_1\cdot V_1,\ldots,w_n\cdot V_n).
```

In particular E<sub>nd</sub> is nonempty. A scalar equilibrium with nonnegative nonzero weights guarantees membership in E<sub>all</sub>, but not generally in E<sub>nd</sub>. [5, Propositions on positive scalarization][r5]

**Proof.** A nonzero nonnegative vector has positive dot product with every strictly positive weight vector. Such a profitable vector deviation would contradict scalar equilibrium. Likewise every strictly positive gain has positive dot product with a nonnegative nonzero vector. Choosing strictly positive weights and applying Theorem 4 proves nonemptiness.

For the converse, fix $`p\in E_{\mathrm{nd}}`$ and one player. Against the fixed opponents, let *d*<sub>*j*</sub> be the expected vector gain of pure response *j* relative to the current mixture. Let *D* be the cone generated by these finitely many gains. If $`z=\sum_j a_jd_j`$ were nonzero and nonnegative with $`a_j\ge0`$, then $`A=\sum_j a_j>0`$ and the mixture with weights $`a_j/A`$ would realize gain $`z/A`$, contradicting efficiency. Hence *D* is disjoint from the nonnegative simplex $`K=\{z\ge0:\sum z_j=1\}`$.

The finitely generated cone *D* is closed and convex; *K* is compact and convex. Strict separation provides *w* with $`w\cdot d\le0`$ for all $`d\in D`$ and $`w\cdot z>0`$ on *K*. The first bound follows from conicity and $`0\in D`$; evaluating the second on the coordinate vectors shows every coordinate of *w* is positive. Thus every pure deviation, and therefore every mixed deviation, has nonpositive scalar gain. Choose such weights separately for each player. The selected profile is scalar Nash. ∎

The weights can depend on both player and equilibrium. They are existence witnesses, not canonical epistemic trade-offs. The distinction between Pareto and weak Pareto criteria also appears in the weighted-game literature. Robust models that supply a set of possible weights solve a different optimization problem; their broader hypotheses do not replace this finite-polyhedral converse. [16][weighted] The zero-weight distinction is sharp: weights (0,1) make both outcomes $`(0,0),(1,0)`$ optimal while the first is dominated.

Finite convexification matters. Among just the three pure outcomes $`(3,0),(1,1),(0,3)`$, the middle is Pareto efficient but maximizes no positive weighted sum. Once mixtures are allowed, the half-mixture of the extremes gives (1.5,1.5) and dominates it. Even compact convex infinite payoff sets need not have the strictly positive support property. In

```math
C=\{(x,y):0\le y\le1,\ -1\le x\le-y^2\},
```

(0,0) is efficient, but for any $`w_1,w_2>0`$, a sufficiently small $`t>0`$ gives $`w\cdot(-t^2,t)>0`$. Only a boundary weight such as (1,0) supports the origin. The finite-polyhedral hypothesis cannot be replaced by compactness and convexity alone. [5, §5][r5]

### 4.3 Team optimality and a restrictive concavity condition

When all players share a scalar payoff *W*, every global maximizer is Nash. The converse fails: if $`W(0,0)=2`$, $`W(1,1)=1`$ and the off-diagonal values are zero, both diagonal profiles are Nash. If a coupled constraint permits only these two profiles, each can also be stable because no unilateral feasible move exists. A constrained game is not the ordinary product-simplex problem.

**Theorem 6 — Joint concavity eliminates finite payoff interaction.** For the independent mixed extension of a finite common-payoff table on the full product of simplices, joint concavity, joint convexity, joint affinity and additive separability of the pure payoff table are equivalent. [5, team-concavity proposition][r5]

**Proof.** Fix two players, two responses each, and pure responses of all others. Write the four payoffs as a,b,c,d in rectangular order. The midpoint obtained by mixing each player equally has value $`(a+b+c+d)/4`$. Concavity along each of the two diagonals implies both $`b+c\ge a+d`$ and $`a+d\ge b+c`$. Hence every conditional two-player mixed difference is zero. Relative to a fixed baseline *r*, the increment from changing one player's response is independent of the others' responses. Telescoping therefore gives

```math
w(s)=w(r)+\sum_i\bigl[w(r_{-i},s_i)-w(r)\bigr].
```

Its mixed extension is jointly affine, hence convex and concave. Convexity gives the same diagonal equality with the inequalities reversed, proving all implications. ∎

Affineness in a player's own mixture is automatic in finite games and is much weaker. Joint concavity is not a harmless way to preserve genuine team-payoff interaction while obtaining global optimality. The full-product hypothesis is essential: $`W(p,q)=1-p-q+3pq`$ restricted to $`p+q=1`$ becomes the concave function $`3p(1-p)`$. A joint-law simplex is another geometry, on which expected payoff is linear in the joint law. Without marginal or other restrictions, that change cannot improve the maximum common payoff: a maximizing pure joint profile was already available. Correlation becomes valuable when implementation constraints exclude that simple solution. [5, §5][r5]

A sequential pipeline can instead consist of transformations and a terminal criterion without any preferences or profitable deviations. Giving its components game-theoretic names adds no result unless the strategic interpretation is warranted.

### 4.4 Which re-encodings preserve which conclusions?

Coordinate permutations and coordinatewise strictly increasing bijections preserve deterministic coordinatewise order. Transporting schemas, units, admission rules and target readouts preserves their corresponding judgments. But applying a nonlinear transformation to pure payoffs before averaging need not preserve mixed equilibria. [5, §6][r5]

For example, give player 1 payoff matrix $`\left(\begin{smallmatrix}0&2\\1&0\end{smallmatrix}\right)`$ and player 2 payoff matrix $`\left(\begin{smallmatrix}1&0\\0&1\end{smallmatrix}\right)`$. At the unique fully mixed equilibrium, row-0 probability is 1/2 and column-0 probability is 2/3: player 2 is indifferent at equal row probabilities, and player 1 satisfies $`2(1-q)=q`$. Squaring player 1's nonnegative pure payoffs preserves their order but changes its equation to $`4(1-q)=q`$, hence $`q=4/5`$.

By contrast, strategy relabellings and positive affine scalar payoff changes preserve Nash equilibria: they biject unilateral deviations and multiply each gain by a positive constant. For vector games, an invertible affine change $`V_i'=A_iV_i+b_i`$ preserves either specified improvement relation when the cone is transported to $`A_iC_i`$. A change of units $`e'=De`$ preserves a scalar score only if its weights change to $`w'=D^{-T}w`$. Retaining old weights after changing units changes the comparison rule. [5, §6][r5] [7, Proposition 8.4][r7]

## 5. Strategically sufficient information and hard coordination

### 5.1 Retaining incentives rather than every payoff level

Suppose payoffs depend on a reference state *x*. For a pure profile *s* and unilateral response *b*<sub>*i*</sub>, define the gain observable

```math
g_{i,b_i,s}(x)=u_i(x,b_i,s_{-i})-u_i(x,s).
```

These differences, together with the relevant information branches and feasible strategies, determine the incentive comparisons. An offset depending only on the opponents' actions changes payoff levels without changing player *i*'s unilateral gains. A representation intended only to preserve Nash incentives can therefore need less information than one recovering every payoff. [8, Proposition 7][r8]

Define regret by

```math
\mathrm{Reg}_i^U(p)
=\max_{b_i\in S_i}U_i(b_i,p_{-i})-U_i(p).
```

It is nonnegative, and all regrets vanish exactly at Nash equilibria. Mixed deviations cannot exceed the best pure deviation because their payoffs are convex combinations.

**Proposition 7 — Incentive-error transport.** If a genuinely specified approximate game estimates every pure unilateral expected gain within η<sub>i</sub>, then

```math
\mathrm{Reg}_i^{\mathrm{reference}}(p)
\le\mathrm{Reg}_i^{\mathrm{approximate}}(p)+\eta_i.
```

**Proof.** The mixed gain for each pure deviation is a probability-weighted average of its pure-profile gains. Its error is therefore at most η<sub>i</sub>. Taking the maximum preserves that bound. ∎

If instead each payoff entry is known within ε<sub>i</sub>, subtracting two entries gives $`\eta_i=2\varepsilon_i`$ and the familiar bound $`\delta_i+2\varepsilon_i`$ for a δ<sub>i</sub>-equilibrium of the approximation. Direct gain estimation can be more focused, but independently fitted gains need not come from a consistent payoff table. The existence theorem still needs an actual game. Likewise $`\lambda(x)\prod_i p_i(s_i)`$ requires independence between reference uncertainty and strategic randomization; state-dependent action belongs in contingent strategies or an explicit observation model. [7, Proposition 8.5][r7] [8, §6][r8]

Profile approximation has a different error account from payoff approximation. Fix one finite game with jointly admissible strategy product and costs |J_i(s)|≤M_i, an exact independent mixed Nash profile p, and another product profile q. Put η_j=‖p_j−q_j‖₁. Telescoping the product laws bounds their ℓ¹ difference by Σ_jη_j; applying that estimate to the incumbent cost and separately to each fixed deviation gives Reg_i(q)≤M_iη_i+2M_iΣ_{j≠i}η_j. Largest-remainder rounding of player j's m_j probabilities to denominator K preserves normalization, introduces no actions outside the original support, and has η_j≤m_j/K. Hence some grid profile has regret at most M_i[m_i+2Σ_{j≠i}m_j]/K for every player. This is a conservative sufficient bound for positive approximation tolerance, not a finite rational-grid theorem for exact equilibria, an efficient equilibrium search, or a repair of undeclared joint constraints. The finite checks reported by the source were not rerun. [AFTER3384-FIRST25-015](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/05ebe7d87e3a2f760dfc401259109a234555138b92d52bd8f008cf1df7ebab6e/candidate1_REPORT.md#L126-L172)

A common cost also leaves the update protocol decisive. On a finite product of action sets, each strict unilateral cost decrease terminates because it cannot revisit a profile; its terminal point is only a coordinatewise minimum. Simultaneous best responses need not decrease the same cost: for C(0,0)=C(1,1)=2 and C(0,1)=C(1,0)=0, they cycle (0,0)→(1,1)→(0,0). A different rule chooses one coordinate uniformly and resamples it with conditional weights b^(−C), b>1. For two profiles differing only in that coordinate, the product of normalized weight π(s)∝b^(−C(s)) and transition probability is symmetric in the two profiles, proving detailed balance; positivity and coordinate updates make the finite chain irreducible with self-loops. At b=2 in the displayed game its stationary law is (1/10,2/5,2/5,1/10). Each marginal is uniform, but the probability of equal actions is 1/5, versus 1/2 for the product of those marginals. Thus common incentives, terminating unilateral improvement, parallel response and a correlated stationary coordination law are distinct claims. These are ordinary finite-state deductions from the specified mechanism, not execution of the source’s enumeration or an empirical learning/convergence guarantee. [AFTER1634-S8-182](https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/research/t20-v6-20261012/sources/5abc201818125fea83b2cac2078b781b8e0085f435aec8aa488018dc387c4410/verify_synthesis.py#L127-L160)

The partial equilibrium synthesis separates a bound on accepted improvements from a reason to reach Nash. In a fixed finite game with an ordinal improvement potential, suppose every accepted change is a certified strictly profitable unilateral move. The potential then strictly decreases after every accepted change, so at most |S|−1 changes can be accepted. A controller may nevertheless stop while a profitable deviation remains. To conclude that its final retained profile is pure Nash, add the progress premise that whenever such a deviation remains, some strictly improving move is eventually evaluated correctly and admitted. Otherwise that supposed final profile would force another move. Fair repeated examination with valid uncertainty intervals that eventually resolve every positive gain is one sufficient mechanism, not a consequence of random experimentation alone. The result counts accepted changes rather than elapsed time and supplies neither a finite zero-gain stopping certificate nor convergence to a nondegenerate mixed equilibrium. The report expressly retains its incomplete corpus-review status and uninstantiated physical-to-agent bridge; its finite checks do not discharge these premises. [After4384 source 36, lines 277–289](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/518e4acd6eb55f169cf7700b8f5b09f428143f8305e25386fd91891d3be3ecca/orthemology_consolidation_stage1_report.md#L277-L289) [After4384 source 36, lines 432–454](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/518e4acd6eb55f169cf7700b8f5b09f428143f8305e25386fd91891d3be3ecca/orthemology_consolidation_stage1_report.md#L432-L454)

For the stated random-scan logit model, the same synthesis gives a quantitative stationary concentration bound. Assume a finite full strategy product, a fixed positive state-independent probability of selecting each player, and exact unilateral payoff differences equal to negative differences of one common cost C. Resampling that player with weights exp(−βC), β>0, has stationary law π_β(s)∝exp(−βC(s)) by the existing detailed-balance argument. If there are N profiles, m global minimizers and at least one nonminimizer, let Δ be the smallest positive cost gap and r_β=((N−m)/m)exp(−βΔ). Comparing total nonminimal weight with the m maximal weights gives π_β(outside the minimizers)≤r_β/(1+r_β). Every global minimizer is pure Nash, but the converse need not hold. If every profile minimizes C the outside probability is zero without defining Δ. This bounds a stationary distribution for each fixed temperature; it proves neither permanent settlement at finite β nor convergence under an arbitrary cooling schedule. The law is over joint visited states and generally is not the product of its marginals or an independent mixed Nash profile. Exact cardinal alignment and the actual update mechanism remain supplied, not derived from cooperative intentions or physical least action. [After4384 source 36, lines 291–328](https://github.com/theislampill/orthemology/blob/412087c4f1382e6284d41127f82186d7f3a54fd5/research/t20-v6-20261012/sources/518e4acd6eb55f169cf7700b8f5b09f428143f8305e25386fd91891d3be3ecca/orthemology_consolidation_stage1_report.md#L291-L328)

The same Gibbs argument needs cardinal alignment when the costs are weighted rather than literally common. If J_i(s)=a_iΦ(s)+b_i(s_−i), a_i>0, and player i resamples with weights exp(−β_iJ_i), its opponent-only offset cancels and its conditional weights become exp(−β_i a_iΦ). Thus β_i a_i=λ for every updating player is a sufficient common-temperature condition for the Gibbs law proportional to exp(−λΦ) under state-independent random scan. An ordinal potential alone supplies no such equality. For the common cost table ((0,2),(2,1)), logit bases2 and4 give forward/reverse transition-product ratio8 around 00→10→11→01→00; detailed balance would force ratio1. This excludes reversibility in that particular heterogeneous model, not existence of a stationary law or every special Gibbs representation with unequal parameters. Neither calculation derives a learning law from physical stationary action, and no transition program was executed here. [AFTER3384-FIRST25-015](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/05ebe7d87e3a2f760dfc401259109a234555138b92d52bd8f008cf1df7ebab6e/candidate1_REPORT.md#L323-L347) [AFTER3384-FIRST25-015](https://github.com/theislampill/orthemology/blob/3d8d6f6386d676bd14343940edb158a3489169e1/research/t20-v6-20261012/sources/05ebe7d87e3a2f760dfc401259109a234555138b92d52bd8f008cf1df7ebab6e/candidate1_REPORT.md#L377-L389)

### 5.2 A hidden interaction changes the equilibrium

Let $`x\in\{-1,1\}^n`$, $`n\ge2`$, and let λ<sub>+</sub>,λ<sub>−</sub> be uniform on the two opposite parity classes. Every proper-subset marginal is the same: fixing fewer than all coordinates leaves an unobserved coordinate whose sign flip bijects the two parity classes. Permit the pairwise updates $`x_1\leftarrow x_1x_j`$ for $`j=2,\ldots,n`$. After these $`n-1`$ updates, *x*<sub>1</sub> equals the original full parity. Thus the binary target

```math
B=\frac{1-x_1^{\mathrm{final}}}{2}
```

is certainly 0 under λ<sub>+</sub> and certainly 1 under λ<sub>−</sub>. Pairwise operations have made a previously hidden higher-order relation decisive for a unary question. [8, §4][r8]

The retained finite parity sources distinguish three proof surfaces. The three-bit rational tables give equal profiles for every proper mask but opposite parity targets; mixing half the even law with a point mass at000 retains the even target while changing every pairwise00 probability from1/4 to5/8. For general ordered fixed/free masks, recursive enumeration is proved duplicate-free and characterized by mask satisfaction and parity. With at least one free coordinate, each parity class has2^(free−1) compatible words and normalized marginal2^(−fixed). The denominator argument requires positive length. This list-based probability bridge does not turn the separately defined coordinate-cube properMarginalTarget proposition into a theorem. A genuine convex mixture also needs its coefficient between0 and1; the more general mixture identities are algebraic, not a claim of uniformity on the union of supports. These remain unexecuted source declarations. [F109C-025](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/db49f44c8e562db1034304ac770bdac6fd884fb45e596b254f7e8f21d6400fa6.lean) [F109C-026](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/527e11239cdf880b52993f1737560c5dbfb7f3fb1424a9302e8f4cd2acc50ba7.lean) [F109C-027](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/6fc53381792db1d718fffb1e207db3e469d88147ddbaa8d0037614939441b11f.lean) [F109C-030](https://github.com/theislampill/orthemology/blob/ffca0abdf25079ef7639fe19776a21db60272fc4/experiments/orthemology-v5-continuations/source-store/34518db955169af9a1bb9756ad41e10370b0560130b9f537e7b7e0749f044dd1.lean)

Give two players actions 0 and 1 and payoffs

```math
u_i(x,s)=\mathbf1\{s_i=B(x)\}
+c\mathbf1\{s_1=s_2\},\qquad 0\lt{}c<1.
```

**Proposition 8 — Hidden reference games.** The reference games have unique equilibria (0,0) and (1,1). For any fixed independent mixed recommendation, each player has regret at least $`(1-c)/2`$ in at least one of the two games. [8, Proposition 6][r8]

**Proof.** The correct action gains at least $`1-c>0`$ against either opponent action, so it is strictly dominant. If player *i* chooses 1 with probability *p*<sub>*i*</sub>, its wrong-action probabilities in the two games are *p*<sub>*i*</sub> and $`1-p_i`$. Deviation to the correct action gains at least $`1-c`$ times that probability. Their maximum is at least $`(1-c)/2`$. ∎

A rule seeing only the shared proper-subset summary cannot distinguish the two games and identify both reference equilibria. The game witnessing the regret bound can differ by player. The conclusion does not exclude further observation or later conditioning; it identifies exactly what the retained representation failed to determine.

### 5.3 Independent feasibility is a support property

**Proposition 9 — Hard joint constraints.** For finite nonempty action sets, feasible set $`F\subseteq\prod_iS_i`$ and independent mixtures,

```math
\Pr_p(s\in F)=1
\quad\Longleftrightarrow\quad
\prod_i\mathrm{supp}(p_i)\subseteq F.
```

**Proof.** Every tuple in the product of the supports has positive probability. A forbidden such tuple produces positive violation probability; conversely no unsupported tuple can be sampled. ∎

Two actors who can each use an exclusive resource have locally admissible actions $`\{0,1\}`$ but joint feasible set $`\{(0,0),(1,0),(0,1)\}`$. Positive independent use probabilities violate the constraint. An allocator or a restricted product of strategies can repair this, but a finite penalty does not make the forbidden outcome impossible. [7, Counterexample 8.2][r7] [8, §7][r8]

For $`n\ge2`$, let $`u_i(s)=cs_i-M\prod_j s_j`$ with $`M>c>0`$, and forbid the all-one tuple. The pure equilibria are exactly profiles with $`n-1`$ active players: fewer allow an inactive player to gain *c*; all active makes deactivation profitable; at $`n-1`$, neither an active nor inactive player gains by switching. Yet the symmetric mixed equilibrium

```math
p_i=(c/M)^{1/(n-1)}
```

makes every player indifferent because its activation gain is $`c-M\prod_{j\ne i}p_j=0`$. Its violation probability is $`(c/M)^{n/(n-1)}>0`$. This refutes a guarantee that every finite-penalty equilibrium respects a hard constraint; it does not say that every penalized game is unsafe. [8, §7][r8]

### 5.4 The information needed for coordinated diversity

Let feasible sign outputs have even parity,

```math
F_+=\{z\in\{-1,1\}^n:\prod_i z_i=1\},\qquad n\ge2.
```

Under independent mixing with $`p_i=\Pr(z_i=-1)`$,

```math
\Pr(z\notin F_+)
=\frac{1-\prod_i(1-2p_i)}2.
```

Indeed the expectation of the product sign is both $`\prod_i(1-2p_i)`$ and the difference between even- and odd-parity probabilities. If $`p_i\in[\eta,1-\eta]`$, $`0<\eta\le1/2`$, then

```math
\Pr(z\notin F_+)\ge\frac{1-(1-2\eta)^n}{2},
```

with equality when all $`p_i=\eta`$. Unbiased independent marginals give failure probability 1/2, while the uniform law on F<sub>+</sub> has the same unary marginals and never fails. [8, §7][r8]

**Proposition 10 — Exact shared-variable requirement.** If a finite shared variable *Z* generates the uniform law on F<sub>+</sub> through outputs conditionally independent given *Z*, then

```math
|\mathrm{supp}(Z)|\ge2^{n-1},
\qquad H(Z)\ge n-1\text{ bits}.
```

**Proof.** Every nonempty Cartesian rectangle contained in F<sub>+</sub> is a singleton: varying any one coordinate while fixing the others flips parity. A positive mixture component cannot assign mass outside F<sub>+</sub>, since nonnegative components cannot cancel forbidden mass. Each conditional product component therefore has singleton support. Every feasible tuple needs a positive component, and the output tuple is a deterministic function of *Z*. Its entropy is $`n-1`$ bits, so both bounds follow. Taking *Z* itself uniformly distributed on the feasible tuples attains them. ∎

The bound concerns this shared-latent implementation. It is not a count of minds, persons or independent evidential sources. Interactive communication changes the resource model. Its practical content is that independent local diversity and a nonrectangular hard joint condition need a coordinating or restricting mechanism; an equilibrium certificate alone supplies none. [8, §7][r8]

## 6. Complete coordination records across a growing horizon

The finite parity example concerns one joint output law. A different coordination problem asks how much information a complete mediating record must carry as a horizon grows. Its probability and mediation hypotheses must be supplied independently; the following Gaussian results are not universal statements about memory, brains or physical resources. [9][r9]

### 6.1 Bounded capture forces information growth

For each positive integer *n*, let *P*<sub>*n*</sub> be a countably additive Borel law of real variables (Y<sub>n</sub>,S<sub>n</sub>), with $`S_n\sim N(0,n)`$. Suppose $`X_0=Y_n+S_n`$ has the same terminal distribution at every horizon considered. Let *Q*<sub>*n*</sub> be the product of the two marginals. For an interval *I* of length $`L>0`$, put

```math
p=P_n(Y_n+S_n\in I),
\qquad q_n=Q_n(Y_n+S_n\in I).
```

Here *p* is independent of the horizon because the terminal law is fixed. The maximum probability that a centered normal of variance *n* assigns to a length-*L* interval is

```math
a_n(L)=2\Phi\!\left(\frac{L}{2\sqrt n}\right)-1
\le\frac{L}{\sqrt{2\pi n}}.
```

The centered interval is maximal because the normal density decreases away from zero; shifting an interval toward zero replaces lower-density mass by higher-density mass. Integrating this bound over the independent *Y*<sub>*n*</sub> marginal gives $`0<q_n\le a_n(L)<1`$.

Use natural logarithms and information in nats. Define mutual information by relative entropy,

```math
I(Y_n;S_n)=D(P_n\Vert Q_n)\in[0,\infty].
```

The value is infinite if *P*<sub>*n*</sub> is not absolutely continuous with respect to *Q*<sub>*n*</sub>. Otherwise it is the integral of $`f\log f`$, $`f=dP_n/dQ_n`$, with $`0\log0=0`$. This definition needs no joint Lebesgue density or finite differential entropy.

**Theorem 11 — Gaussian coordination information.** Write $`h(p)=-p\log p-(1-p)\log(1-p)`$, with the usual zero conventions. Then

```math
I(Y_n;S_n)
\ge\frac p2\log n
-p\log\!\left(\frac L{\sqrt{2\pi}}\right)-h(p).
```

If the fixed terminal law is any Borel probability on the real line, then

```math
\liminf_{n\to\infty}\frac{I(Y_n;S_n)}{\log n}\ge\frac12.
```

**Proof.** For the sum event *E*, convexity of $`f\log f`$ applied separately on *E* and its complement gives binary data processing:

```math
D(P_n\Vert Q_n)
\ge p\log\frac p{q_n}
+(1-p)\log\frac{1-p}{1-q_n}
\ge p\log\frac1{q_n}-h(p).
```

If absolute continuity fails, the infinite left side makes the inequality immediate. Insert the Gaussian bound for *q*<sub>*n*</sub> to obtain the first result. Every Borel probability on $`\mathbb R`$ is tight. For each $`\varepsilon>0`$, choose one bounded interval with terminal probability at least $`1-\varepsilon`$, before allowing *n* to grow. Dividing the first bound by $`\log n`$ gives lower limit at least $`(1-\varepsilon)/2`$. Let $`\varepsilon\downarrow0`$. ∎

The finite-horizon right side can be negative, in which case nonnegativity supplies a better lower bound. Tightness alone gives no uniform additive constant or convergence rate. If a singleton terminal event has positive mass, its product-marginal benchmark probability is zero, so mutual information is infinite at that horizon; one must not substitute $`L=0`$ in the logarithmic expression. If *S*<sub>*n*</sub> is the measurable sum of a larger future block *B*<sub>*n*</sub>, data processing also gives $`I(Y_n;B_n)\ge I(Y_n;S_n)`$. [9, §§1–2][r9]

### 6.2 A consistent sharp example

Let $`A\sim N(0,\tau^2)`$, $`0<\tau^2<\infty`$, independent of a two-sided sequence of ordinary independent standard normal increments. Define positions by finite forward and backward sums from $`X_0=A`$. At horizon *n*, set $`Y_n=A-S_n`$. This is one consistent anchored recurrence, with

```math
\mathrm{Var}(Y_n)=\tau^2+n,
\quad \mathrm{Var}(S_n)=n,
\quad \mathrm{Cov}(Y_n,S_n)=-n,
\quad \mathrm{Var}(Y_n\mid S_n)=\tau^2.
```

The log density ratio of $`Y_n\mid S_n`$ to *Y*<sub>*n*</sub> has expected value

```math
I(Y_n;S_n)
=\frac12\log\frac{\tau^2+n}{\tau^2}
=\frac12\log(1+n/\tau^2).
```

To see the cancellation, write the two normal log densities: their expected standardized quadratic terms are both one, leaving half the logarithm of the variance ratio. The asymptotic coefficient is exactly 1/2. When $`\tau=0`$, the joint law lies on $`y=-s`$ and the product law gives that line zero mass, so information is infinite instead.

This anchored construction does not make the state independent of future increments. Even conditional on *A*, the relation $`Y_n=A-S_n`$ remains. A finite description of that formula is not a finite information channel mediating its dependence. Nor is this example a fresh forward-innovation law. [9, §3][r9]

### 6.3 The mediator must include every operative route

Suppose a discrete record *R*<sub>*n*</sub> mediates all dependence in the exact sense

```math
Y_n\perp S_n\mid R_n.
```

For standard Borel variables, the information chain rule gives

```math
I(Y_n;S_n)
\le I(Y_n,R_n;S_n)
=I(R_n;S_n)
\le H(R_n).
```

The first inequality follows by adding conditional mutual information, and conditional independence supplies the equality. Thus a uniformly bounded complete-record entropy cannot support fixed positive bounded capture at all horizons. If $`H(R_n)\le C`$, a necessary finite-horizon condition is

```math
n\le\frac{L^2}{2\pi}
\exp\!\left(\frac{2(C+h(p))}{p}\right),\qquad p>0.
```

This is necessary, not sufficient. It also applies to countably infinite records with bounded entropy. A bound on $`I(R_n;S_n)`$ can replace entropy even for a nondiscrete record; differential entropy is not itself a channel-capacity bound. [9, §4][r9]

With side information *U*<sub>*n*</sub>, complete mediation instead requires conditional independence given (R<sub>n</sub>,U<sub>n</sub>), and the corresponding bound is

```math
I(Y_n;S_n)
\le I(U_n;S_n)+H(R_n\mid U_n).
```

The record alone is insufficient when a prior resource carries uncontrolled dependence. A controller with finitely many instantaneous states can use an accumulating transcript, a clock or an external correlated resource. A quantized readout of a real state does not bound the information of the state itself. Program length, a law's description length and a complete mediating record are different quantities. The theorem applies only after the actual cut is established. [9, §4][r9]

### 6.4 Exact finite-alphabet capacity

**Theorem 12 — Sharp fixed-horizon capture.** Fix $`n>0`$, an interval *I* of finite length $`L\ge0`$, and an integer $`N\ge1`$. Among countably additive joint laws with $`S\sim N(0,n)`$ admitting a mediator *M* of at most *N* values with $`Y\perp S\mid M`$,

```math
\Pr(Y+S\in I)
\le 2\Phi\!\left(\frac{NL}{2\sqrt n}\right)-1.
```

For $`L>0`$, optimizing the state marginal and encoder at this one horizon attains the bound. [9, §5][r9]

**Proof.** Discard zero-probability labels. For each remaining label let ν<sub>m</sub> be the conditional law of *Y*, and let $`\lambda_m(B)=\Pr(M=m,S\in B)`$. These finite measures sum to the Gaussian law γ<sub>n</sub> and each is dominated by it, hence nonatomic. Conditional independence gives

```math
\Pr(Y+S\in I)
=\sum_m\int\lambda_m(I-y)\,d\nu_m(y)
\le\sum_m\sup_y\lambda_m(I-y).
```

For $`\varepsilon>0`$, choose for each label an interval translate *J*<sub>*m*</sub> within $`\varepsilon/N`$ of its supremum. Then

```math
\sum_m\lambda_m(J_m)
\le\sum_m\lambda_m\!\left(\bigcup_jJ_j\right)
=\gamma_n\!\left(\bigcup_jJ_j\right).
```

The union has length at most $`NL`$. A centered interval of that length maximizes Gaussian mass among Borel sets with that measure: density outside the interval is at most its boundary density, density on a missing interior portion is at least that value, and the exterior portion has no more measure than the missing portion. Therefore the last quantity is at most $`a_n(NL)`$. Let $`\varepsilon\downarrow0`$. No maximizing translate was presumed. For $`L=0`$, every translated singleton is null under each λ<sub>m</sub>, giving zero directly.

For attainment when $`L>0`$, partition a centered interval *J* of length $`NL`$ into *N* adjacent length-*L* cells *J*<sub>*m*</sub>. Draw *S* normally; assign it label *m* in *J*<sub>*m*</sub> and label 1 outside *J*. Choose constants *y*<sub>*m*</sub> with $`I-y_m=J_m`$, and set $`Y=y_M`$. Conditional independence is automatic because *Y* is constant given *M*. Capture occurs exactly on *J* up to null endpoints; exterior points assigned label 1 add no capture. ∎

Thus capture probability at least $`0<p<1`$ with $`L>0`$ requires

```math
N\ge\left\lceil\frac{2\sqrt n}{L}
\Phi^{-1}\!\left(\frac{1+p}{2}\right)\right\rceil.
```

Probability-one bounded capture is impossible for finite N,L. This square-root growth is sharper than the alphabet bound obtained by combining Theorem 11 with $`H(M)\le\log N`$. The extremizer is a retrospective, single-horizon construction. It does not preserve an independently specified state marginal, fixed terminal law or one common history at every horizon, and it is not a forward-causal physical implementation.

The retained information bounds in §§6.1–6.4 have the exact scope of the bounded-coordination supplement: countably additive joint laws, a complete mediator rather than a selected message, side information charged separately, and retrospective one-horizon quantizer attainability rather than an online controller for every horizon. Tightness of a fixed terminal law supplies the $`\liminf I/\log n\ge1/2`$ rate; zero-width capture is a separate case. The supplement credits the complete-cut, measure-guard and action-disclosure sources for those interfaces. [Q250A-001]

### 6.5 A sharp approximation-error budget

The later correction separates an approximate law from the countably additive reference to which the Gaussian theorem applies. Let *Q* meet Theorem 12 and put $`a=a_n(NL)`$. On the same event algebra let *P* be a probability law, possibly only finitely additive, with

```math
\sup_A|P(A)-Q(A)|\le\eta,\qquad0\le\eta\le1.
```

**Theorem 13 — Robust finite mediation.** For $`E=\{Y+S\in I\}`$,

```math
P(E)\le\min(1,a+\eta).
```

The one-event inequality $`|P(E)-Q(E)|\le\eta`$ already suffices. For every nonempty target interval, the bound is sharp at one horizon, even when *P* retains the same Gaussian *S* marginal. [10][r10]

**Proof.** The upper bound follows from $`P(E)\le Q(E)+\eta\le a+\eta`$ and $`P(E)\le1`$. No entropy or conditional probability under *P* is used.

For $`L>0`$, take the extremizing *Q* above and let $`\delta=\min(\eta,1-a)`$. The Gaussian law is nonatomic, so choose a Borel set $`C\subseteq\mathbb R\setminus J`$ of mass δ. Keep *S* unchanged. On *C*, replace the state by $`Y'=c-S`$ for a fixed $`c\in I`$; elsewhere leave it alone. The new law *P* has capture $`a+\delta`$. This coupling changes the pair only on a set of probability δ, so event total variation is at most δ. The capture event's probability changes by exactly δ, proving equality and sharpness. For a nonempty singleton target, the same alteration on a Gaussian set of mass η gives capture η while every finite-mediator reference has capture zero. An empty target always has capture zero. ∎

The modified law generally loses the reference's finite complete mediator; that is what the error allowance permits. If $`P(E)\ge p`$, $`L>0`$ and $`0<p-\eta<1`$, then

```math
N\ge\left\lceil\frac{2\sqrt n}{L}
\Phi^{-1}\!\left(\frac{1+p-\eta}{2}\right)\right\rceil.
```

When $`p\le\eta`$ there is no positive alphabet-size conclusion; when $`L=0`$ one only obtains $`p\le\eta`$; and $`p-\eta=1`$ is impossible for finite N,L. The Gaussian marginal and complete-mediation assumptions belong to *Q*. Allowing finite additivity in the event-transport step does not transport Gaussian entropy or conditional independence to *P*. All attainment claims retain their fixed-horizon and retrospective scope. [10][r10]

### 6.6 Finite-additive concentration and the weakest capture contradiction

The earlier information lower bound has stronger probability assumptions than are needed for a concentration obstruction. Let P be an ordinary real-valued, nonnegative, normalized, finitely additive probability. Require measurability of the interval, tail, rectangle and sum events used. Suppose Y and Z have interval-rectangle independence and Z has the interval and tail probabilities of an ordinary centered Gaussian with variance v>0. Mutual independence among noise increments is insufficient: an earlier state may encode its future increments. [N250A-246]

For a bounded interval I of length L contained in [−R,R], fix δ>0 and M>R. Partition [−M,M] into finitely many interval cells C_j of length at most δ, treating endpoints so they form a disjoint finite partition. On Y∈C_j and Y+Z∈I, Z lies in an interval of length at most L+δ. Since the Gaussian density is bounded by c_v=1/√(2πv), independence and positivity give

P(Y∈C_j, Y+Z∈I) ≤ P(Y∈C_j)c_v(L+δ).

Finite summation bounds the contribution with |Y|≤M by c_v(L+δ). On the remaining part of the sum event, |Z|>M−R. Therefore

P(Y+Z∈I) ≤ c_v(L+δ)+P(|Z|>M−R).

The Gaussian marginal's tight tail makes the second term arbitrarily small, and δ can then be arbitrarily small. Ordinary real-order comparison yields

P(Y+Z∈I) ≤ L/√(2πv).

No countable sum under P, countable additivity of the joint law or tightness of Y is used. The tail of Z controls large compensating Y on the particular sum event. [N250A-246]

Now fix one terminal law and suppose X₀=X₋ₙ+Z_n for every positive integer n, with Z_n∼N(0,n) independent of X₋ₙ in the stated sense. For every bounded I,

P(X₀∈I) ≤ |I|/√(2πn) for all n,

so P(X₀∈I)=0. A single independently warranted capture P(X₀∈I)>0 contradicts this package. Full terminal tightness and countable additivity of the terminal marginal are convenient stronger sufficient premises, not the weakest ones. All horizons must concern the same terminal law. A realized finite value or one successful reading does not itself warrant positive prospective capture; conditioning on a terminal observation can also destroy historical independence. Innovation, capture and interpretation must remain in the same probability and information state. [N250A-246] [N250A-249]

The supplied review checks the concentration argument at its actual finite-additive boundary: finite partitions and a tail estimate replace a countable interchange, full noise-law hypotheses cannot be obtained merely by invoking a countably additive extension theorem, and the sharp real-valued inequality must not be exported unchanged to a non-Archimedean probability. There an arbitrarily small standard error may leave an infinitesimal remainder; a strict-slack positive-width estimate survives where the exact singleton conclusion need not. These are scope qualifications on the retained proof, not a new review of its underlying primary sources or of every later reporting protocol. [Q250A-003]

### 6.7 Quantitative separation from independence

Let P_n be an actual pair law with the block recurrence, Gaussian block marginal and the same terminal law at every horizon. Let Q_n be a lawful independent benchmark on the same measurable pair-event domain. Define event total variation by

d_TV(P_n,Q_n)=sup_E |P_n(E)−Q_n(E)|,

whose maximum for probability laws is one, including under finite additivity. For E_I={(y,z):y+z∈I}, write p_I=P(X₀∈I). Concentration under Q_n gives

d_TV(P_n,Q_n) ≥ max(0,p_I−|I|/√(2πn)).

This is a separating-event proof, not an invocation of coupling or Radon–Nikodym characterizations. One fixed capture p_I>0 gives liminf d_TV≥p_I. If the one terminal law is tight, choose I_ε with mass at least 1−ε first, hold that interval fixed as n increases, then let ε decrease. The result is d_TV(P_n,Q_n)→1. Tightness alone gives no rate uniform over all terminal laws. None of this says the noise increments cease to be mutually iid; the dependence measured is between state and future block. [N250A-246] [N250A-249]

Benchmark existence must not be hidden in notation. For a countably additive state marginal ν_n, its usual product with γ_n=N(0,n) is canonical. For a real-valued finitely additive ν_n on the full Borel σ-algebra of R, at least one benchmark on B(R²) is

Q_n(E)=∫_fa γ_n({z:(y,z)∈E}) dν_n(y).

The inner section probability is bounded Borel. Uniform approximation by Borel simple functions defines the outer positive normalized integral; pointwise addition of disjoint sections proves finite additivity. Rectangles have value ν_n(A)γ_n(B), giving both marginals and independence. The construction fixes an integration order. It neither proves uniqueness among all finitely additive extensions nor lets rectangle values determine every Borel value by countably additive uniqueness. On a smaller event algebra, retain benchmark existence as a premise unless the required domain and integration hypotheses have been established. [N250A-249]

### 6.8 A coherent diffuse history and positive controls

The missing bounded-capture premise is real, not a technical omission that pointwise finiteness repairs. On Ω=R×R^Z, give the noise coordinates their ordinary countably additive iid Gaussian law Q, put X₀=x, and define every X_t by the finite signed innovation sum from zero. All positions are finite and every recurrence holds pointwise. For positive integers R, let P_R make x uniform on [−R,R] independently of the noise. A fixed nonprincipal-ultrafilter limit of P_R on every Borel event defines one ordinary real-valued normalized finitely additive μ with the same entire noise marginal Q. [N250A-246]

To obtain full past/future independence, fix t and compare P_R with the law reanchored uniformly at X_t. The event-total-variation difference is bounded by

E_Q[min(1,|S_t|/(2R))]→0,

using the distance between translated uniform intervals and ordinary dominated convergence under Q. Under the reanchored law, past states and noise depend on X_t and earlier noise and are independent of future noise. The error bound is uniform over all Borel events, so factorization passes to μ for the full past state/noise and future-innovation σ-fields at every fixed t. Reanchoring also gives stationarity and translation-invariant position marginals. Every bounded position interval has μ-probability zero although every position is finite. The position law is not countably additive; the noise law remains so. No countable intersection is used to obtain the pointwise recurrences, and no effective sampler follows from the nonconstructive ultrafilter. This constructs one coherent zero-capture law, not all non-tight entrance laws or a concrete metaphysical realization. [N250A-246]

The anchored notation is not a barrier to finite forward interventions. Replacing ξ_j by a with δ=a−ξ_j while shifting x by δ for j<0 and by zero otherwise leaves X_t unchanged for t≤j and adds δ for t>j. For finite replacement set J, the anchor shift is Σ_{j∈J,j<0}(a_j−ξ_j), and the state shift at t is Σ_{j∈J,j<t}(a_j−ξ_j). Distinct replacements commute. These are Borel pushforwards, not conditioning on null Gaussian events. Unchanged innovations retain their joint Gaussian law, and past/future factorization survives because transformed past and future use their corresponding original information. This supplies abstract finite-intervention semantics; it does not establish physical manipulability, and divergent infinite anchor shifts block an automatic extension to arbitrary infinite recombination. [N250A-246]

The finite-intervention algebra also distinguishes commuting replacements from overwriting one coordinate. Replacing the same coordinate twice by the same value is idempotent; two different values obey last-write-wins. Two finite replacement maps commute exactly when they agree on their overlap. Their pushforwards retain spatial translation invariance, hence null probability for every bounded state interval, while intervention at selected times may destroy time stationarity. Thus preservation of the unmodified innovation law and the past/future factorization is not preservation of every symmetry of the original process. These claims concern finite, fixed interventions, not adaptive state-dependent choices or an infinite past whose anchor correction may fail to converge. [Q250A-002]

Three controls prevent overgeneralization. First, ordinary iid Gaussian increments anchored at X₀=0 obey every recurrence but make X₋ₙ depend on its future block. Equations and mutually iid noise do not supply freshness. Second, for 0<|a|<1 the two-sided Gaussian autoregression

X_t=Σ_{j≥0}a^j ξ_{t−1−j}

converges in L² and almost surely, and countable additivity supplies one common probability-one set for every integer t. It has tight stationary variance 1/(1−a²), fresh future innovations and infinitely many nonzero coefficients. Its n-block innovation variance (1−a^{2n})/(1−a²) stays bounded, so it fails the accumulating-variance premise rather than refuting concentration. Nonzero coefficients are not automatically concrete productive contributions. Third, X_t=t with deterministic innovation one is a nonstationary countably additive bi-infinite entrance law for translation even though Z admits no countably additive invariant probability. It fails the spreading-noise premise; absence of a stationary law alone is insufficient. [N250A-246] [N250A-249]

Searching successively for |X₀|≤m terminates at a finite stage on every sample, but μ(success by m)=0 for every fixed m. The eventual-termination event has probability one. The difference is the absent continuity-from-below principle, not a contradiction, an implemented search algorithm or a finite-expected-runtime result. [N250A-246] [N250A-249]

### 6.9 Operational capture and a law-specific diachronic test

#### Positive capture from an actual access contract

A same-law operational premise can supply precisely the capture that M1 requires. If a valid capture C has prospective chance at least s>0 and C⊆{X₀∈I} for a bounded operating range, then P(X₀∈I)≥s. This requires a warranted chance of delivery, not merely conditional soundness of delivered reports, a direction to try, or one actual successful episode. [N250A-247]

The budget need not be fixed in advance. Let T≥0 be resource use and require a finite b(m) for each finite m such that

C∩{T≤m}⊆{|X₀|≤b(m)}.

Finite subadditivity gives

P(C)≤P(|X₀|≤b(m))+P(T>m).

If P(C)≥s>0, one tail bound P(T>m)<s already implies positive bounded mass. A tight T marginal suffices; independence between T and X₀ is unnecessary. Under the diffuse μ, any such magnitude-sensitive acquisition with tight resource marginal therefore has zero success probability. Randomizing the budget with a countably additive finite-valued law does not restore the guarantee. This rejects μ as a model of that justified task, not as a possible law under every task. [N250A-247]

The actual correction does not yet identify this magnitude-sensitive task. A sign query has just two faithful outputs and a positive-half-line probability of 1/2 under μ, while both output inverse images are unbounded. Finite semantic output therefore need not be bounded magnitude capture. A bounded encoding of the corrected sentence does not automatically retain Gaussian additive dynamics. Actual target/evidence/subject fidelity, conditional safety, positive opportunity, prior chance and posterior knowledge must remain distinct. If μ is an objective history law rather than the agent's operative previsions, the bridge to those previsions is also a substantive premise. [N250A-247]

#### Positive-mass reports with zero conditional chance in every cell

The diffuse law itself supports a concrete nonconglomerability test. Put N=1+floor(|X₀|), so each {N=n} is μ-null, and A={ξ₀≥0}, with μ(A)=1/2. From independent Gaussian coordinate ξ₁ construct an integer K with q_n=2^(−n), independent of A in the ordinary noise marginal. Report R=N on A and R=K on Aᶜ. The Borel cells H_n={R=n} form a countable exhaustive partition, with

μ(H_n)=q_n/2>0,  μ(A∩H_n)=0,  μ(A|H_n)=0 for all n.

These are ordinary positive-denominator ratios, not arbitrary choices on null reports. No independence between N and A is needed. The sum of the cell masses is 1/2 even though their union is the full space, a permitted failure of countable additivity. [N250A-247]

Suppose μ supplies the agent's operative valuations, R is eventually disclosed without extra information about A, an A-ticket remains transferable until that disclosure and can later settle, small stakes have additive state-independent value, costs and delay do not alter the comparison, and the agent accepts each contemporaneously favorable offer or precommits to that policy. For 0<ε<1/4, buy the unit A-ticket for 1/2−ε and sell after any exact report for ε. Each transaction has expected gain ε at its own information state. Their combined payoff is the fixed loss −1/2+2ε<0. There are two bounded transactions on each history, not an infinite portfolio. The second trade has negative prior expectation; the example does not contradict static finite-bet coherence. [N250A-247]

The action opportunities matter. The report may require arbitrarily long but pointwise finite acquisition; formula measurability is not an algorithm, and exact floor identification from approximate real names has a boundary problem. Memory, counterparty, transferability and settlement must persist across that duration. Timing or other revealed information can change the posterior. A defender may reject this access contract, reject compulsory acceptance of every local favorable offer, or choose a dynamically sophisticated policy that rejects the dominated composite. Those responses restrict the operational policy without making μ's static event probabilities inconsistent. [N250A-247]

#### A total integer reporter separates computation from maintained resources

The integer analogue removes a specific computational objection without supplying a sampler for the finitely additive law. Its anchor $`X_0`$ is an actual finite integer in every sample, while every finite set of anchor values has probability zero. Supply its sign privately and its magnitude on a finite unary tape $`1^{|X_0|}0`$; put $`N=1+|X_0|`$. The input is supplied, not sampled by the reporter. Let $`A=\{\xi_0=+1\}`$ and let $`K_\infty`$ be the first head in the later fair-bit tape. Each round reads one magnitude-tape cell and one later bit in the same padded phase. Set $`K^*=\min(K_\infty,N)`$, with the cap also applying to an all-tails tape, and emit the pulse at $`R=N`$ on $`A`$ and at $`R=K^*`$ otherwise. The controller finishes on every finite supplied input and every bit tape, not merely almost surely: $`R\le N`$. A finite-state controller is sufficient for this pulse protocol. [Q250A-000]

Although $`K^*`$ uses the anchor cap and therefore is not causally a noise-only variable, its entire marginal is the ordinary geometric law $`q_n=2^{-n}`$. For fixed $`n`$, its difference from the first-head event is confined to the null event $`\{N\le n\}`$. The same observation gives the joint probabilities with $`A`$; the geometric tail bound supplies tightness rather than an illicit countable sum under the ambient finitely additive law. With $`H_n=\{R=n\}`$, this gives $`\mu(H_n)=q_n/2>0`$, $`\mu(A\cap H_n)=0`$ and $`\mu(A\mid H_n)=0`$, whereas $`\mu(A)=1/2`$. The cap repairs exceptional-tape termination without changing the exact-report calculation. [Q250A-000]

The information contract matters as much as the program. The trader sees only a common start, the round clock, prior silence and the pulse, not the branch bit, input sign, input length, private cells or state-dependent loading time. A transaction before the branch bit is read and one in the designated post-pulse phase, before the branch is revealed, can implement the two prices $`1/2-\varepsilon`$ and $`\varepsilon`$. Each trade has conditional expected gain $`\varepsilon`$ at its information state; their combined payoff is identically $`-1/2+2\varepsilon`$ for $`0<\varepsilon<1/4`$. Selling the retained ticket or cancelling it with its issuer locks that loss at the reporting time; an additional later executed settlement is not required, although the ticket's warranted retained value remains part of the contract. Following these conditional-price recommendations is a further normative premise, not a consequence of computational termination. [Q250A-000] [Q250A-004]

The full anchor input length misses every fixed finite bound with probability one, but the report runtime does not. Writing $`Q_m=1-2^{-m}`$, one has $`\mu(R\le m)=Q_m/2`$ and $`\mu(R>m)=1-Q_m/2\to1/2`$. Thus runtime is pointwise finite and non-tight, while its bounded-runtime events have positive probability. On $`A`$, runtime equals $`N`$ and misses each fixed deadline with conditional probability one. The silence posterior remains $`1/(2-Q_m)`$, exactly the residual branch used below. The protocol needs an unbounded repertoire of supplied finite inputs, indefinitely maintained service and opportunities, and an unbounded timestamp repertoire if exact timestamps are stored; it does not need infinite working memory during a run merely to emit a pulse. This is a total abstract integer protocol, not an exact-real Gaussian acquisition algorithm, a physical sampler, or an actual realization of the complete support contract. [Q250A-000]

#### Finite deadlines restore the omitted residual branch

Schedule report R at stage R. At deadline m put Q_m=Σ_{n≤m}q_n=1−2^(−m) and D_m={R>m}. Then

μ(R≤m)=Q_m/2,  μ(D_m)=1−Q_m/2,

μ(A∩D_m)=1/2,  μ(A|D_m)=1/(2−Q_m)>1/2.

Ordinary finite-partition averaging holds. Trading only on reports received by m no longer produces uniform loss: retaining the ticket is profitable when A holds on D_m. Trading also on D_m requires its higher correct valuation, not ε. Eventual arrival itself is the whole space and leaves μ(A|eventual arrival)=1/2, despite all exact-report conditionals being zero. The issue is admissibility of the completed non-tight information schedule, not the number of transactions. [N250A-247]

For a purely forecasting version, quadratic loss is L(p,A)=(p−1_A)². Retaining p=1/2 loses 1/4 everywhere. Updating to each exact-report posterior gives p=0 and prior expected loss μ(A)=1/2, although every report assigns the update conditional expected loss zero rather than 1/4. Thus this completed update policy loses the usual prior averaging justification for value of information. Ignoring the report remains an option; no universal scoring-based epistemology is assumed. At finite deadline the conditional forecasts are zero on H₁,…,H_m and 1/(2−Q_m) on D_m, with prior expected loss

(1−Q_m)/[2(2−Q_m)]≤1/4.

These finite-stage forecasts converge pointwise to zero and their expected losses tend to zero, while the limiting forecast's expected loss is 1/2. This is failure of bounded convergence under μ, pinpointing the extra continuity or operational warrant required to pass to the completed protocol. [N250A-247]

Two weaker proposals should not be conflated with this argument. Positivity and finite linearity exclude uniform sure loss from a static finite set of bounded bets at μ-fair prices. But g=1/(N+1) is positive at every sample and has expectation zero because g≤1_{N≤m}+1/(m+1); selling it for zero gives everywhere-strict loss with no uniform positive lower bound. Rejecting that trade uses a stronger strict-dominance norm and may require arbitrarily fine physical payoff precision. Likewise, “my value is finite” has μ-probability one but does not select a positive-mass bounded cell. Comparative or reflection principles across all cells require their own warrant; any finite check leaves an unbounded residual. [N250A-247]

Null actual capture does not admit ratio conditioning under μ alone, though a separately assessed full conditional model or revision could specify an update. If a rival task law Q gives capture C positive probability and a two-model mixture gives both laws positive prior weights, observing C sets the μ-component's posterior weight to zero by ordinary mixture conditioning. This is a valid bounded calculation, not metaphysical impossibility. When Q gives positive probability to every bounded reporting cell, the same elimination at every exact report reproduces nonconglomerability at the model-label level; it does not independently validate the whole acquisition/update policy. A tight posterior also cannot be combined silently with an unconditional freshness law. [N250A-247]

These weaker-additivity concentration and access results do not extend the entropy or finite-mediator theorems of §§6.1–6.4 beyond their countably additive hypotheses. The source research assessment and its quantitative review retain distinct historical scopes; no new execution, primary inspection, general priority or kernel validation is claimed. Effective witness search and budget refusal remain separately treated in [Measure, computability and finite warrant](measure-computability-and-finite-warrant.md#51-the-effective-search-and-its-premises). [N250A-246] [N250A-247] [N250A-249]

## Post-R-0002 Addendum: Repair-Resistant Transversals, Partial-Inventory Transport, and Deployment-Law Sensitivity

1. **Repair-Resistant Transversals (`REPAIR_RESISTANT_TRANSVERSALS` — Exact Resilience Theorem):** Over a finite root set $R$ with blocker hypergraph $H_p$ on path $p$ and lawful monotone positive Horn repair rules $(E, r)$, call a blocker transversal $D \subseteq R$ **repair-resistant** if every repair rule $(E, r)$ with head $r \in D$ has at least one prerequisite in $D$ ($E \cap D \neq \varnothing$). Let $\rho_p$ be the minimum cardinality of a repair-resistant blocker transversal (and $\rho = \min_p \rho_p$). Then **restoration succeeds after every initial compromise $C$ with $|C| \le f$ if and only if $\rho > f$**; more precisely, a fixed $C$ fails on path $p$ iff $C$ contains a repair-resistant blocker transversal $D$ (proof: if saturation leaves valid set $V^*$ unblocked, $D := R \setminus V^* \subseteq C$ hits every blocker and is repair-resistant; conversely, no element of a resistant $D \subseteq C$ can ever be the first to be repaired under *any* legal scheduler). When there are no repair rules, every transversal is resistant and $\rho_p = \tau(H_p)$, recovering the static transversal theorem. Safe repairs, exhaustive lawful scheduling, and persistent service remain explicit premises.
2. **Partial-Inventory Source Transport:** Under partial inventory, restriction fibres retain full unused-key marginals, yielding an arbitrary-family finite LP, an unrestricted completion-flow lift, an exact one-unused-key capacity formula, and a future-law optimization discriminator (without conferring source authentication or posterior truth; see also [same-rank-composition-and-modular-interference.md](same-rank-composition-and-modular-interference.md) §4).
3. **Silent Random-Time Sensing Boundary:** Silent exact random-time sensing supports hybrid expected-Nash service under all-profile noninterference, but **neither finite-grid probes nor immediate disclosure inherit this guarantee**.
4. **Deployment-Law Sensitivity & Owner-Local Reduction:** In finite vector games, correlated joint laws (or mixtures of product laws) with identical per-actor marginals can have opposite restoration properties (whereas independent product laws are uniquely determined by their marginals), and joint concavity of an independently mixed team payoff eliminates genuine payoff interactions ([n-person-noetic-field-games-and-topology.md](n-person-noetic-field-games-and-topology.md) §1). For finite-kernel owner-local complete-deviation reduction preserving mixed Nash equilibria, see [finite-kernel-calibration-and-institutional-handoffs.md](finite-kernel-calibration-and-institutional-handoffs.md) §4.
5. **Intrinsic Distributed Representation, SCC Provenance, & Fair-Attractor Synthesis (`EM-05`):** *Controlling final source lineage: `R_SAC_EMERGENCE_MODEL.md` (`f14f7c85...`), `S_TACHIKOMA_COLLECTIVE_MODEL.md` (`775c2c7a...`), and `F_COLLECTIVE_PROOF_APPENDIX.md` (`ffad6ca1...`) from the final collective archive (superseding the standalone `R (1)` draft; ordinary proofs and source-reported finite witnesses only, explicitly withholding Lean-kernel verification; all-pairs population-protocol semilinear equivalence credited to Angluin et al. 2004/2006/2007 and Angluin–Aspnes–Eisenstat 2006).*
   - *Intrinsic distributed representation (`SAC-T1`, `SAC-T2`, Def. R.3.1):* Strictly separates stability, consensus, behavioral correctness, and apprehension (`SAC-T1` exhibits unanimous behaviorally correct runs in opposite-truth worlds with no intrinsic decoder). For world encoding $e: W \to G$, internally available typed readout $r: G \to Y$, and independent truth map $\tau: W \to \{0,1\}$, a faithful decoder $d: Y \to \{0,1\}$ ($d \circ r \circ e = \tau$) exists iff $\tau$ is constant on every fiber of $r \circ e$ (`SAC-T2`). To block panrepresentation, a representation is **system-borne** only when the readout/decoder is internally implemented or causally used by an authorized transition, checker, or output with target/version lineage, and **strictly distributed** when global fiber invariance holds while every member-local readout has an opposite-truth collision.
   - *Component-original vs. token-original provenance (`SAC-T3`):* In the condensation DAG $D = \operatorname{Cond}(P)$ of a finite typed influence graph $P$ with pattern-bearing vertices $B_q$ and complete-token predicate $\operatorname{Comp}_q$, let $U_q = \{C \in D : \exists v \in C\ \operatorname{Comp}_q(v) \land C \text{ reaches every component meeting } B_q\}$. A unique **component-original** exists iff $|\operatorname{Min}(U_q)| = 1$, whereas a unique **token-original** exists iff $\operatorname{Min}(U_q) = \{C\}$ and $C$ contains exactly one complete token (`SAC-CM-09` separates component vs. token uniqueness; $U_q = \varnothing$ captures endogenous fixed-point genesis without a complete transmitted token).
   - *Three compulsory controlling final SAC repairs:* (i) **`SAC-T4` (mechanism identifiability):** Extensional identifiability from complete counterfactual $E$-signatures is constancy on $\sim_E$-classes, but cross-label pairwise static separation yields a finite lookup classifier **only** when tests are truthful, accessible, stable, non-destructive, and jointly executable; under destructive or history-dependent interventions, exact finite identification requires a locally implementable lawful strategy with label-homogeneous terminal cells (`CM-17` destructive XOR counterexample has pairwise static separators but no winning order; for a **fixed strategy** on a finite stochastic mechanism class, zero-error finite-stopping identification is equivalent to disjoint measurable decision regions—equivalently pairwise mutual singularity of **terminal-transcript laws of differently labelled mechanisms**, distinct from infinite-path singularity or asymptotic/bounded-error identification). (ii) **`SAC-T6` (attractor truth-link):** Sound truth-linkage of an intrinsic attractor decoder $D$ requires **total fair convergence**—every admissible fair execution from $\iota(w)$ reaches or converges to at least one state in the **nonempty** fair-limit set $A_F(\iota(w))$—together with $\forall w \in W\,\forall g \in A_F(\iota(w)),\ D(g) = q(w)$ and R.3.1's internal-use/lineage clauses (preventing vacuous satisfaction on empty limit sets, `CC-CM-38`). (iii) **`SAC-T7` (behavioral non-identifiability & overlapping mechanism predicates):** Four canonical finite witnesses (common-source coordination, horizontal imitation without evidential transfer, independent convergence, and endogenous fixed-point formation) share identical visible behavior yet have distinct typed provenance/transition invariants; critically, the four mechanism predicates **may overlap** in richer systems (no universal disjoint-taxonomy claim).
6. **Policy Homogenization Destroys Future Collective Discrimination (`EM-07`, `F_COLLECTIVE_PROOF_APPENDIX.md` `CC-I10`):** Take two agents with future policy repertoires $\{a\}$ and $\{b\}$ and a next-instance XOR/complementary-test claim requiring both observations. A synchronization operation that unions current evidence while compulsorily replacing both policies by $\{a\}$ weakly increases current information yet aliases future worlds differing only on $b$, whereas pre-sync joint execution separates them—refuting unrestricted synchronization monotonicity (distinct from already-public no-new-origin-from-copying). *Positive strategy-simulation repair:* Future collective reachability is preserved monotonically when synchronization supplies a strategy simulation (`CC-A7` / `CC-I10`) preserving every pre-sync joint strategy, including actual local views (with well-defined source-view decoders), available strategies, permissions, resource costs, and adversarial successor matching.
7. **External-Operator Lattice Scope Control (`EM-11`, `AR8R-T160`):** On the two-state contrast lattice $L = \{0 < 1\}$, an externally specified constant operator $F(0) = 1, F(1) = 1$ formally transitions from undifferentiated $0$ to structured $1$. This refutes purely algebraic no-emergence (`PURELY_ALGEBRAIC_NO_EMERGENCE: REFUTED`) while leaving the qualified public transcendental/no-bootstrap theorems intact (`TRACK_T_THEORY_ADEQUACY_NO_GO: NOT_REFUTED`), because an externally supplied operator already carries the determinacy excluded by internalized-generator dependence.
8. **Non-Duplication Source Joins & Conceptual Emergence Lineage (`EM-01`–`EM-04`, `EM-06`, `CONCEPT-GROK`, `CONCEPT-NOV10` / `EM-12`):**
   - *Apoautosis / Last Moat source joins:* Finite future-request service, resource countermodels, continuation levels, organisational-bearer limits, and Grok-originated comparative frames are already adequately represented in [information-geometry-and-bregman-dynamics.md](information-geometry-and-bregman-dynamics.md) §§3.4, 4.2–4.3 and [codebook-bounds-and-continuation-viability.md](codebook-bounds-and-continuation-viability.md); recovered exact archives improve attribution without duplicating proofs. Earlier dated records of TAC/SAC source unavailability remain preserved as dated historical provenance, now joined to the recovered final R/S/F bodies without equating every reused theorem label across historical drafts.
   - *Conceptual / prospective research directions (`CONCEPT-NOV10` / `EM-12`, September & 10 November 2026):* Inter-holonic and extra-holonic emergence, self-standing organisation across integrated engineering holarchies, recursive self-restructuring / meta-restructuring (where anti-overengineering is framed as a prospective downstream selection pressure), and general Generation are preserved strictly as **attributable conceptual/prospective research directions**, with **no** completed general Generation theorem, no proved autonomous emergence theorem, and no claim of unbounded recursive self-improvement.
9. **Standing Inaccessible Historical Originals & Audit Boundaries (`EM-08`, `LIMIT-LANE-E`, `LIMIT-V4`, `LIMIT-HISTORICAL-TERMS`, `LIMIT-ART`, `LIMIT-QUALIFICATION`):** Four bounded historical originals remain unrecovered and are recorded explicitly without fabricating contents: (i) `PROOFS/LANE_E_SYNCHRONIZATION_DIVERSITY_OPTIMIZATION.md` (`LIMIT-LANE-E`: recovered summary claim alone does not supply its Maximum Coverage proof); (ii) `Orthemology_v4_Interrupted_Checkpoint.zip` (`LIMIT-V4`: September 19 retrieval lead, distinct from the already-received V4 Research Addendum); (iii) older original TAC/SAC terminology/theorem bodies (`LIMIT-HISTORICAL-TERMS`, `EM-08`); and (iv) the September 23 ART biological-analogy conversation/primary locator (`LIMIT-ART`). Across all continuation records, written proof, scoped historical `PASS`, implementation evidence, external originality, and empirical validation remain strictly separated (`LIMIT-QUALIFICATION`).

---

## Archival Provenance

Raw tranche packets, dated review logs, and hash-addressed source bundles underlying this consolidated study are preserved permanently in Git history at commit [`a7ff0e33d1a2`](https://github.com/theislampill/orthemology/tree/a7ff0e33d1a299db640041c46b1af81ca70851f6). See [docs/ARCHIVE-PROVENANCE.md](../../docs/ARCHIVE-PROVENANCE.md) for retrieval instructions.

<!-- Restored Reference Definitions -->
[kakutani]: https://doi.org/10.1215/S0012-7094-41-00838-4
[nash]: https://www.pnas.org/doi/10.1073/pnas.36.1.48
[r1]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/theory/orthemic-multi-actor-conflict-note.md
[r10]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/research-v6/type_collective/ROBUST_FINITE_MEDIATOR_BOUND.md
[r2]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/theory/orthemic-core-formalization.md
[r3]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/experiments/orthemology-v5-successors/source-store/a73f2cac6cb027d65c46ce6923e80bfed72a3591789779b57cc5578cdb359f84/FIVE_STATE_MODEL.md
[r4]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/a81201d5cb53b8c6d3d5eaf47abc704286f879cf78579421d6db6e0800fc5255/Epistemic_Tuples_and_Intra_Agential_Equilibrium.txt
[r5]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/c67c2fa0a538875a2bbbc0df51ad7877a6a701d11cb1567af4f250ff7c2724ad/research.md
[r6]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/research/t20-v6-20261012/sources/f23c356f01dda091aa6195b15ff87b6c906dea579ec6a7283e4dd0dda1879147/research.md
[r7]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/theory/lineages/h-formalisation/orthing_formalisation_v1.md
[r8]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/theory/lineages/h-continuation/continuation_complete_orthing.md
[r9]: https://github.com/theislampill/orthemology/blob/44734e836f9d74905cfdab745ef7d1d6abe30a38/experiments/orthemology-v5-successors/source-store/c77bb25b5b3072294a16fb8678441c30a62ec917cad59957193350af80973ff7/BOUNDED_COORDINATION_INFORMATION_v1.md
[receipt-au-01]: https://api.github.com/repos/theislampill/orthemology/git/blobs/7fa57eb705afaf25c29a8b456e82c90087bda2c4
[receipt-au-02]: https://api.github.com/repos/theislampill/orthemology/git/blobs/19d46308364406bb113e41cd16ea35c0a149ffd7
[receipt-au-03]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5e0b7da712a47faf4587e227412d82188bf64ed9
[receipt-au-04]: https://api.github.com/repos/theislampill/orthemology/git/blobs/e4d29b87361df7ec26d69bf1f998d0202b6c2db8
[receipt-au-05]: https://api.github.com/repos/theislampill/orthemology/git/blobs/9e5ee0ff8395babb51c6c0865f9989072a35f986
[receipt-au-06]: https://api.github.com/repos/theislampill/orthemology/git/blobs/b3c087138f108241406cb6e8c7092607fd8247eb
[specialist-a-radius]: https://github.com/theislampill/orthemology/commit/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce "Git blob ff46ad65fd7efe8bd15f34511c6cb0e5da9c28b6"
[weighted]: https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0138970

<!-- Restored PR #40 owner-work reference definitions -->
[N250A-246]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/09e145f0f1420b81f7852416f4849673126ea60faf249e575d33d4377ecbcbab/FRESH_HISTORIES_BOUNDED_OBSERVATION_AND_ORIGINAL_SUPPORT_v4.md
[N250A-247]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/c24a896b6aa4119bdbbbee92efbbe55c0765745c9b901221f716a06f6e230942/BOUNDED_ACCESS_AND_DIACHRONIC_COHERENCE_v3.md
[N250A-249]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6130a832114b87dcdefbdf60841fe8785f62549ee175adf7dbf25670f880430d/QUANTITATIVE_AND_CAPTURE_PUBLIC_v1.md
[Q250A-000]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/6d83bd91e8b85803150c18da26068d4cd56c6da0fadc453ce268ef0008670b48/INTEGER_TOTAL_REPORT_PROTOCOL_v3.md
[Q250A-001]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/c77bb25b5b3072294a16fb8678441c30a62ec917cad59957193350af80973ff7/BOUNDED_COORDINATION_INFORMATION_v1.md
[Q250A-002]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/438b0f2f0ce979da7293c22f87e16782cfb24a65cc6bbe55222454b3ccaa8b3a/FINITE_FORWARD_INTERVENTIONS_v1.md
[Q250A-003]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/73bdb7a528a145fc409cf7cc6925b6210eda17808ba8e6c918ffd892f61953b8/INDEPENDENT_REVIEW_PUBLIC_v1.md
[Q250A-004]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/32bb7071666b4582b5547d484cafe9d5973dc0aaca7f099380fe6eda613f3c68/OBSERVATION_ROUTE_CLARIFICATION_v1.md
[Q250A-005]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a73f2cac6cb027d65c46ce6923e80bfed72a3591789779b57cc5578cdb359f84/FIVE_STATE_MODEL.md
[Q250A-009]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/804583a332db2f52e53c6d112efeda6ee456c94b73ca5131fc7694f09a1e65f6/SPECIALIST_REVIEW_QUESTIONS.md
[Q250A-012]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/15e4d26373bded96f77aeafd0b92f1a7435d46d8811deafc1f4b5d92a57e420b/README.md
[Q250A-013]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/a61800a28a1a7be9415072a949407dfe91085620ddf10d01df0c77219b7a9615/verify_occurrence.py
[Q250A-014]: https://github.com/theislampill/orthemology/blob/a7ff0e33d1a299db640041c46b1af81ca70851f6/experiments/orthemology-v5-successors/source-store/5727a43f5207ec7e93aed9b9d6c4a26f83ce3af61bc4041122621bc101d2216d/verify_sense_sources.py
[R68-S020]: https://api.github.com/repos/theislampill/orthemology/git/blobs/332fa5722e23ca135a90799ad6b97e3b9ea8be67
[R68-S021]: https://api.github.com/repos/theislampill/orthemology/git/blobs/5010c98adf35b5876d31b66f2afb3813dd15743b
[R68-S022]: https://api.github.com/repos/theislampill/orthemology/git/blobs/42fea34a366d8e4a8b1ce3afdfbb1bfa696282ed
[specialist-a-uniform]: https://github.com/theislampill/orthemology/commit/c47eeb419ea3cdcfbbc0191ded6ddd7223b353ce "Git blob 71e3acd37f424d9ac9fd69bc1987fde64e59da98"
