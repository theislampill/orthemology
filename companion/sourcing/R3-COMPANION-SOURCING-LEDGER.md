# R3 companion sourcing ledger

**Date:** 2026-07-20 · supersedes the statuses of `COMPANION-SOURCING-LEDGER.md` (retained as history). Status hierarchy: `PRIMARY-TEXT-VERIFIED` > `OFFICIAL-PUBLISHER-VERIFIED` > `SECONDARY-VERIFIED` > `VIA-COMPILATION` > `UNVERIFIED-NONLOADBEARING`. Inference-boundary legend for research rows: [direct-source] / [secondary-reconstruction] / [synthesis] / [orthemological extension] (see `CONCRETE-AND-SOUND-REASON.md` §1).

## Scriptural layer

| Claim locus | Source | R3 status | Notes |
|---|---|---|---|
| Every Qurʾānic citation in the Atharī paper (26 registry entries / 31 āyāt; earlier "29 āyāt" summary reconciled to `references/quran-loci.yaml` and `references/source-status.yaml`) | `references/quran-loci.yaml` | **PRIMARY-TEXT-VERIFIED** | verified against the Uthmānī text; **the R2 bare "20:11" was wrong — corrected to 20:11–12 corpus-wide**; 2:120/3:61/55:1–3 marked `inference` (school-internal reading), the rest `direct`; validator in CI |
| Muslim 2708 (refuge in the perfect words) | hadeethenc.com hadith 5932; dorar.net sharḥ | **PRIMARY-TEXT-VERIFIED** | exact wording confirmed ("أعوذ بكلمات الله التامات من شر ما خلق"); sunnah.com blocks automated access |

## Classical layer (all works exist; no phantom source found)

| Work | R3 status | Notes |
|---|---|---|
| al-Bukhārī, *Khalq Afʿāl al-ʿIbād* | **PRIMARY-TEXT-VERIFIED** (existence, attribution, theme) | shamela.ws/book/9697; the servants'-acts-created / Qurʾān-uncreated division confirmed in text |
| Ibn Taymiyyah, *Majmūʿ al-Fatāwā* vol 12: "الكلام كلام الباري والصوت صوت القارئ" | **PRIMARY-TEXT-VERIFIED** (formula verbatim in vol 12) | Islamweb vol-12 rendering, digital pp. 98 and 409; printed-edition pagination remains edition-dependent |
| ad-Dārimī, *ar-Radd ʿalā al-Jahmiyyah* | **PRIMARY-TEXT-VERIFIED** (existence/attribution) | shamela.ws/book/13023 (ed. al-Badr 1416/1995) |
| al-Ājurrī, *ash-Sharīʿah* | existence **PRIMARY-TEXT-VERIFIED**; Sufyān 7:54 locus **SECONDARY-VERIFIED** | shamela.ws/book/13035; dorar.net compilation confirms the khalq/amr report; p. 80 edition-dependent |
| Ḥanbal ibn Isḥāq, *al-Miḥnah* | **OFFICIAL-PUBLISHER-VERIFIED** (scan + editions) | archive.org scan; attribution to Aḥmad's cousin confirmed |
| Ibn ʿUthaymīn, *Sharḥ Lumʿat al-Iʿtiqād* | existence **OFFICIAL-PUBLISHER-VERIFIED**; "letters and sound befitting Him" content **SECONDARY-VERIFIED** | islamqa.info 228435 quotes "بحرف وصوت يليق بجلاله"; p. 73 edition-dependent |
| *Fatāwā al-Lajnah ad-Dāʾimah* vol 3 | **OFFICIAL-PUBLISHER-VERIFIED** | ketabonline vol 3; 3/21 page-level edition-dependent |
| Ibn Abī Yaʿlā, *Ṭabaqāt al-Ḥanābilah* | existence **OFFICIAL-PUBLISHER-VERIFIED**; courtroom narrative **source-critically downgraded** | hagiographic shaping per Cooperson 2000 / Melchert 2006; Madelung-line: "uncreated and eternal" formula hardened post-miḥna; the paper now cites it only as later-school doctrinal usage, never as verified history |

## Comparative-school layer (R2 limitation lifted to SECONDARY-VERIFIED)

| Claim | Sources | R3 status |
|---|---|---|
| Ashʿarī kalām nafsī (eternal, no letters/sound/succession; recited Qurʾān a created ʿibārah) | al-Bājūrī *Tuḥfat al-Murīd*; al-Bāqillānī formulations (tradition-internal survey) | **SECONDARY-VERIFIED** (tradition-internal anchors identified and read) |
| Māturīdī position + differences (kalām nafsī not itself heard; Mūsā heard a created sound indicating it; difference-list genre) | al-Nasafī *ʿAqāʾid* with al-Taftāzānī *Sharḥ al-ʿAqāʾid al-Nasafiyyah* (Ashʿarī-leaning commentator on a Māturīdī matn — caveat stated in the paper) | **SECONDARY-VERIFIED** |
| ʿibārah = al-Ashʿarī's term; ḥikāyah = Kullābī | tradition-internal surveys | **SECONDARY-VERIFIED**; an *early-Māturīdī* critique of "ḥikāyah" specifically was NOT confirmed — the paper attributes the wording split to Ashʿarī-vs-Kullābī only |

## Taymiyyan-epistemology research inputs (Decision 0009 lane)

| Item | R3 status | Notes |
|---|---|---|
| El-Tobgui 2020 Brill monograph (open access) + 2013 McGill dissertation | **OFFICIAL-PUBLISHER-VERIFIED** (monograph, Brill/OAPEN) / SECONDARY (dissertation record) | monograph is the mature form of the dissertation project |
| Turner 2022, *Religious Studies* 58(3):583–597, doi:10.1017/S0034412521000159 | **OFFICIAL-PUBLISHER-VERIFIED** (identity) | engages Evans's natural-signs framework |
| Evans 2010, *Natural Signs and Knowledge of God* (OUP) | book **OFFICIAL-PUBLISHER-VERIFIED**; the exact "concrete/ideal reason" phrase pair **UNVERIFIED** in accessible text | companion prose softened accordingly; **open verification item** |
| *Darʾ* primary loci for ʿaql ṣarīḥ / fiṭrah / tawātur / mental-universals doctrines (1:376; 5:242–243; 5:62; 7:37; 7:43; 3:309; 6:286–287; etc.) | **VIA-COMPILATION / verification queue** | carried as candidate loci from secondary scholarship; every companion attribution is labeled secondary reconstruction; no load-bearing claim rests on an unverified locus |

## Load-bearing rule check

No **load-bearing current claim** in either companion rests solely on VIA-COMPILATION or UNVERIFIED material after this pass: the Atharī paper's creed claims rest on PRIMARY-verified āyāt + PRIMARY/OFFICIAL-verified classical works (page numbers being citation conveniences, not truth-makers, and flagged edition-dependent); the kalām nafsī paragraph is SECONDARY-VERIFIED with its limitation stated; the school-neutral companion's Taymiyyan material is explicitly non-load-bearing comparative reportage under the secondary-reconstruction label; the courtroom narrative no longer does argumentative work. Remaining owner-relevant residue: none of these requires purchase — the open items (exact paginations; Evans phrase pair; Darʾ loci) are ordinary future research, itemized in `docs/project-closure/r3/R3-SOURCING-AUDIT.md`.
