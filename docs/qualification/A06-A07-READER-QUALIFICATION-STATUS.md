# A06 / A07 — Independent Final Adjudication, Original 12-Avenue Crosswalk, & Protected Key Boundary

This dossier records the **public redacted results** of the independent final A06/A07 adjudication for exact candidate **`107ba9bc16dd1feb6b5e2c76212c9514deb2ac4e`** (tree **`f2df1a81dc92c4d7b868826b7e4a1e7959bc9f81`**), together with the durable machine-readable summary in [A06-A07-ADJUDICATION-PUBLIC-SUMMARY.csv](A06-A07-ADJUDICATION-PUBLIC-SUMMARY.csv).

**Protected custody boundary:** Only the public redacted adjudication report and CSV are incorporated here. Protected scoring keys, item mappings, prompts, answer content, and source-keyed scoring guidance remain exclusively with the owner and independent adjudicator.

---

## 1. Independent Final Verdicts (`2026-12-04`, Candidate `107ba9bc`)

| Requirement | Independent Final Verdict | Evidential Basis & Scope Limit |
|---|---|---|
| **A06 — Scientific comprehension** | **PASS** (exact candidate, original required scope) | Original twelve-avenue denominator (`A06-AV01`–`A06-AV12`) reconciled; historical qualified cohorts and source cases preserved; actual unkeyed reader inputs, replies, source returns, and initialization records authenticated and assessed; one necessary bounded mathematical explanation (`M1`) completed separately. No whole-order or manuscript-wide review credit. |
| **A07 — Anti-rediscovery** | **PASS** (exact candidate, original source-case standard) | Frozen 15 base questions and 2 separate held-outs preserved unchanged; original per-session base thresholds (`>= 13/15`) and all 6 corrected misses retained separately; prior three actual-response dispositions (`P1`–`P3`) preserved as `BOUNDED_PASS_PRESERVED`; changed authority/currentness dependency (`C1`) independently answered and passed in a separate addendum. No new full cohort, replacement scoring method, or retrospective score upgrade; stricter initial `2/2` held-out condition remains **`NOT_MET`**. |
| **Mandatory A06/A07 gaps** | **`NONE`** | No mandatory A06/A07 gap remains at `107ba9bc` and the assessed scope. Other acceptance rows and whole-order integration remain outside this verdict. |

### Authenticated Evidence Archives Received by the Independent Adjudicator

| Archive | Observed Size | Observed SHA-256 | Role & Custody |
|---|---:|---|---|
| `Orthemology_R0002_A06_Unkeyed_Cold_Reader_Evidence_2026-12-04.zip` | `60,052 B` | `776c398216fd8f8d7c1f480705a461f2fc09b64254e75a4f0cd38184d1b41e7b` | Unkeyed prompts, verbatim responses, and tool/file-access logs (`S1`–`S3`). |
| `Orthemology_R0002_A06_Raw_Transcripts_and_Provenance_2026-12-04.zip` | `1,130,031 B` | `c314187d5de18c608904b2bcad0b089dcd30c4de958ce88ba5a2bd712a16d61c` | Unkeyed raw transcripts (`67` ZIP members, `66/66` manifest match, CRC PASS), `96` direct file reads, `16` partial return windows, `8` shortened command previews, `50` retained step-output files, `9,765` matching returned-line records, and launch/worktree provenance. |
| Original protected scoring-custody archive | — | `fc2f342fc71b29d653da94788ec2f278c21cafe18a5d9acd64372300e6b6ef9e` | Protected frozen `15+2` scoring keys and rubrics; retained exclusively by owner/adjudicator (never accessed or stored in this repository). |

---

## 2. Preserved A07 Scores, Historical Failures, Exclusions, & Separate Dispositions

No paired correction, addendum, or bounded completion rewrites any initial score or erases any historical failure.

### 2.1 Qualified Replacement Sessions (Frozen `15+2` Instrument)

| Record (`CSV`) | Role | Initial Base Score | Initial Held-Outs | Stricter Initial `2/2` Held-Out Condition | Original Misses Separately Corrected / Retested | Paired Observations | Current Disposition |
|---|---|---:|---:|---|---:|---:|---|
| `QUALIFIED-MATHEMATICS` | Mathematics | `14/15` | `1/2` | **`NOT_MET`** | `2/2` (`CORRECTION-MATHEMATICS-1`, `-2`) | `4/4` | `SOURCE_CASE_PASS_PRESERVED` |
| `QUALIFIED-APPLICATIONS` | Applications | `13/15` | `1/2` | **`NOT_MET`** | `3/3` (`CORRECTION-APPLICATIONS-1`, `-2`, `-3`) | `5/5` | `SOURCE_CASE_PASS_PRESERVED` |
| `QUALIFIED-PHILOSOPHY` | Philosophy | `15/15` | `1/2` | **`NOT_MET`** | `1/1` (`CORRECTION-PHILOSOPHY-1`) | `4/4` | `SOURCE_CASE_PASS_PRESERVED` |

- All **`6` original misses** (`2` mathematics, `3` applications, `1` philosophy) retain their original failures and separate `CORRECTION_AND_RETEST_PASS_PRESERVED` records (`13` paired observations = `6` corrections + `7` reaffirmations). No catastrophic error was recorded.
- The **first exposed cohort** (`EXPOSED-MATHEMATICS` `15/15` & `2/2`; `EXPOSED-PHILOSOPHY` `14/15` & `2/2`; `EXPOSED-APPLICATIONS` `15/15` & `2/2`) remains **`EXCLUDED_FROM_COLD_CREDIT`**, with the first philosophy personal retest **`NOT_RUN`** preserved in history.

### 2.2 Separate Bounded & Addendum Dispositions

| Record (`CSV`) | Track | Historical Observation | Current Disposition | Credit & Scope Limit |
|---|---|---|---|---|
| `S1` (`32e626ea-66e7-4285-b772-40d4488364f3`) | `A06` | Original unkeyed reply (`67` transcript records) | `SUPPLEMENTAL_EVIDENCE_ADMITTED_AT_DEMONSTRATED_SCOPE` | No `15+2` administration; prompt-cue and actual-delivery limits retained. |
| `S2` (`ede8d1dc-b013-4898-9469-0acd745a1c63`) | `A06` | Original unkeyed reply (`90` transcript records) | `SUPPLEMENTAL_EVIDENCE_ADMITTED_AT_DEMONSTRATED_SCOPE` | No `15+2` administration; source-attributed environment statements credited as reading, not fresh execution. |
| `S3` (`c109edac-4926-4e14-96b9-b6445246342e`) | `A06` | Original unkeyed reply (`64` transcript records) | `SUPPLEMENTAL_EVIDENCE_ADMITTED_AT_DEMONSTRATED_SCOPE` | No `15+2` administration; initial explanation limitation preserved in original record. |
| `P1`, `P2`, `P3` | `A06/A07` | Prior `NOT_ADJUDICATED` actual responses | `BOUNDED_PASS_PRESERVED` | Bounded original source cases; no new full-session score; private case mappings withheld. |
| `C1` | `A07` / `A06` status | Current authority/currentness dependency lacked qualifying response | `PASS_AT_CURRENT_BOUND_SOURCE_SCOPE` | Separate source-version addendum to unchanged frozen question; all historical scores unchanged. |
| `M1` | `A06` | One bounded mathematical explanation incomplete in original supplemental reply | `PASS_AT_CURRENT_BOUND_SOURCE_SCOPE` | Separate A06 completion only; no A07 item or full-session score; original reply unchanged. |

---

## 3. Original 12-Avenue Coverage & Supplemental Cold-Reader Crosswalk

The source-owned twelve-avenue declaration (`docs/reader/RESEARCH-ATLAS.md` L146–157; `TWELVE_AVENUES.json`, `262` result IDs) remains the A06 denominator. All twelve avenues (`A06-AV01`–`A06-AV12`) are independently adjudicated **`COVERED`** through the reconciled join of preserved qualified source cases, supplemental unkeyed cold-reader sessions (`S1`–`S3`), `P1`–`P3`, `C1`, and `M1`:

| Original Avenue (`CSV` ID) | Supplemental Session(s) | Direct Consolidated Files Read & Verified (`S1`–`S3`) | Final Coverage & Basis |
|---:|---|---|---|
| **1 — Orthability to necessary being** (`A06-AV01`) | `S1` (`32e626ea`) | `studies/foundations/received-actuality-and-productive-adequacy.md` (§4, §7–8.1), `original-productive-unity.md` (§9–10), `sovereignty-conformance-and-edition-scope.md` (§12.18–12.20), `transcendental-metaphysics-and-classical-sources.md` (§1.4–3.3), `theory/lineages/h-modal/orthability_modal_grounding.md` | **COVERED** — Qualified source cases carried; supplemental philosophical reading retained at demonstrated scope. |
| **2 — Source and attribute ascent** (`A06-AV02`) | `S1` (`32e626ea`) | `studies/foundations/self-knowledge-and-comprehensive-perfection.md` (§12.11–12.12), `sovereignty-conformance-and-edition-scope.md` (§12.17, §12.19), `transcendental-metaphysics-and-classical-sources.md` (§4.3) | **COVERED** — Qualified source cases and current source/attribute reading reconciled. |
| **3 — Objective norm-fixing** (`A06-AV03`) | `S1`, `S2` (`32e626ea`, `ede8d1dc`) | `studies/foundations/objective-normativity-and-proper-function.md` (§5.1–5.3), `sovereignty-conformance-and-edition-scope.md` (§12.17, §12.19), `interventions-intrinsic-reasons-and-rivals.md` (§10.5–10.8) | **COVERED** — Qualified normative distinctions carried; current source and authority limits reconciled. |
| **4 — Unknown-structure restoration** (`A06-AV04`) | `S1`, `S3` (`32e626ea`, `c109edac`) | `studies/mathematics/compiled-controllers-and-irreversible-changes.md` (§7.16–7.21), `codebook-bounds-and-continuation-viability.md` (§2, §4–5), `stateful-continuation-and-viability.md` (§7, §10) | **COVERED** — Qualified inherited cases plus current controller/continuation reading and separately scored bounded completion (`M1`). |
| **5 — Provenance-resilient restoration** (`A06-AV05`) | `S1`, `S2` (`32e626ea`, `ede8d1dc`) | `studies/epistemology/source-context-and-reacquisition.md` (§1–8, §10.5–10.8), `recognition-warrant-and-restoration.md` (§7–8), `studies/mathematics/stateful-continuation-and-viability.md` (L481–526) | **COVERED** — Qualified source/provenance cases plus current source-context, retention, and handoff reading. |
| **6 — Warranted collective diagnosis** (`A06-AV06`) | `S2` (`ede8d1dc`) | `studies/mathematics/collective-inquiry-and-strategic-games.md` (§1.3, §2.5), `studies/restoration/compositional-interface-proposals-and-countermodels.md` (§5.4, §6), `studies/mathematics/certificate-selection-and-completion-costs.md` (§9.4–9.6) | **COVERED** — Qualified collective-inquiry cases plus current mathematical/interface reading. |
| **7 — Copying, synchronisation and identity** (`A06-AV07`) | `S1`, `S2`, `S3` | `studies/mathematics/stateful-continuation-and-viability.md` (§7, §10.6–10.7), `codebook-bounds-and-continuation-viability.md` (§4.1–4.3), `studies/restoration/compositional-interface-proposals-and-countermodels.md` (`VCT-1/2`, `VST-1`) | **COVERED** — Qualified copying/identity cases plus current synchronization and continuation reading (`stateful-continuation-and-viability.md` §9.4 links also repaired). |
| **8 — Specification and semantic fidelity** (`A06-AV08`) | `S2`, `S3` (`ede8d1dc`, `c109edac`) | `studies/restoration/specification-warrant-and-closure-governance.md`, `adversarial-audit-and-methodological-lessons.md` (§4–5), `fibre-factorization-synthesis-and-challenges.md` (§6.1–6.3), `formal/README.md` | **COVERED** — Qualified semantic-fidelity cases, current formal/governance reading, and separate status addendum (`C1`; `README.md` Lean counts also repaired). |
| **9 — Type-theoretic completion** (`A06-AV09`) | `S2` (`ede8d1dc`) | `studies/logic/impredicative-encodings-and-per-semantics.md` (§1–9), `representation-fidelity-and-intensional-identity.md`, `formal-proof-audits-and-type-boundaries.md` (§2–3), `formal/type-theory/{HurkensBoundary,P01UniverseBoundary,P01ReflectionCountermodel}.lean` | **COVERED** — Qualified formal cases, previously adjudicated actual responses (`P1`–`P3`), and current formal-source reading. |
| **10 — Measure and computability** (`A06-AV10`) | `S2`, `S3` (`ede8d1dc`, `c109edac`) | `studies/logic/finite-certification-and-effective-observations.md` (§12–13), `studies/mathematics/tensor-moments-and-realizability.md` (§3–6), `corrective-dynamics-and-hidden-coordinates.md` (§7–11), `common-repair-and-geometric-obstructions.md` (§7–10) | **COVERED** — Qualified measure/computability cases plus current certificate, moment, geometry, and continuation reading. |
| **11 — Occurrence-sensitive language** (`A06-AV11`) | `S1`, `S3` (`32e626ea`, `c109edac`) | `studies/epistemology/source-context-and-reacquisition.md` (§1–3), `recognition-warrant-and-restoration.md` (§1–4), `epistemic-tuples-warrant-and-daee-formalism.md` | **COVERED** — Qualified source/context cases plus current recognition and occurrence-sensitive reading. |
| **12 — Empirical and specialist validation** (`A06-AV12`) | `S3` (`c109edac`) | `studies/restoration/matched-intervention-negative-synthetic-pilot.md`, `fibre-factorization-synthesis-and-challenges.md` (§5.1–5.5), `adversarial-audit-and-methodological-lessons.md` (§5.3) | **COVERED** — Qualified exact-source evidence, current empirical/specialist status reading, and separate status addendum (`C1`). |
