# Beta-decay and weak-sector literature review (2026-12-05)

Diagnostic review; nothing wired, no number changed. Thread "Review literature for beta decay gaps". Literature first, then a
preregistered test only where a paper gives one. No empirical value enters a formal proof.

## How this was done, and what I could not read

* Scanned: `library/INDEX.md` (899 briefs), a keyword count over every `library/*/sections` and `ocr` file (244 documents match
  beta/weak/g_A/V_ud/radiative terms), `folio/references/` (1770 entries, filtered by title and author), the qou-private
  `uploads/` PDFs (134 first pages read) and `docs/audits/` prior verdicts.
* **Read:** the abstract and opening section of each paper marked "read" below, plus targeted passages (g_A, V_ud, Cabibbo,
  radiative-correction passages). **Not read in full:** every paper. The library holds no full-text of the core beta-decay
  literature (see section 3), so for those I could only check that the paper exists and what the corpus already says about it.
* **qou-private uploads:** none is a beta-decay paper. They are knot, Hecke, tetrahedron-equation, lattice, alpha-clustering and
  tetrahedral-nuclei papers. The only nuclear-decay items are five alpha-decay and clustering papers (Qi, Xu, Yang, Röpke);
  these bear on alpha Q-values, not beta.
* The container blocks arxiv.org, Crossref and Inspire. I confirmed arXiv numbers and titles for six outside papers by web
  search result titles only; those are marked "title seen". Numerical values quoted from outside papers are carried from corpus
  audits and marked "carried", not re-checked.

## 1. Headline

1. **No paper in the library or uploads closes a beta-decay gap.** Four give a usable external target or a requirement; the rest
   are context, already used, or off topic.
2. **Prior art is thin where it matters.** The standard beta-decay inputs the corpus's own audits rely on (Czarnecki–Marciano–Sirlin,
   Seng et al., Marciano–Sirlin 2006, Hayen et al., Cirigliano et al., Dashen–Jenkins–Manohar, Hardy–Towner, Ivanov et al.) are
   cited in audit prose but have **no `folio/references` entry and no library or access-status record**. Only `sirlin1980`,
   `wilkinson1982`, `behrens-buhring1982`, `jackson1957`, `wu1957parity`, `lee-yang-1956`, `pdg2024`, `flag2024`, `codata2022` exist.
   Section 3 lists them for a light-ingest PR (owner rule: bib plus access status, snapshot only a cited result).
3. **One concrete requirement from literature** (test T1): the free-neutron Q_β is a small difference of three larger terms.
   The model's QCD part is already benchmarked; what the 12-05 gap statements need is the electromagnetic part and the m_e subtraction.

## 2. Review table

Verdicts: **requirement** (gives a target the model must hit), **context**, **used** (already in corpus), **negative**, **none**.
"Gap" names the gap from the thread brief.

| Paper (id) | Gap | Verdict | What it gives / next step |
|---|---|---|---|
| Borsányi et al. 2015 (`arxiv-1406.4088v2`); Gasser–Leutwyler–Rusetsky 2020/21 (`arxiv-2008.05806v2`, `arxiv-2003.13612v3`); Walker-Loud 2019 (`arxiv-1907.05459v1`); Romiti 2022 (`arxiv-2202.01613v1`); Gasser et al. polarizabilities (`arxiv-1506.06747v3`); QCDSF 2025 (`arxiv-2501.08619v2`) | free-n Q_β ×2.236 | **requirement** (used for the μ–p audit, not for the 12-05 Q_β gap) | Split m_n−m_p = QCD (+2.52(17)(24) BMW, +1.87(16) GLR) + QED (−1.00(7)(14) BMW, −0.58(16) GLR, −1.30(47) WLCM), carried from `2026-11-18-two-term-qed-downstream-and-211ppb-audit.md`. Run T1. |
| Wu 1957 (`wu-1957-physrev-105-1413`); Lee–Yang 1956 (`lee-yang-1956-physrev-104-254`); Jackson–Treiman–Wyld 1957 (`jackson1957`, bib only) | weak vertex placement, N30 | **requirement** | Maximal parity violation in β decay (V−A, correlation coefficients). Run T3. Cited only in `nuclear-stability-decay-intro.md`. |
| Klein-Kreisler & Ruiz-Altaba 1996 (`arxiv-hep-ph-9612303v1`) | N30 weak braid parameter | **context, read intro** | q-deformed strong isospin (SU(2)_q) with q a flavour parameter. Says nothing about a weak braid parameter or the Markov weights. Already used (13 corpus files). No test. |
| Gresnigt 2016 (`arxiv-1607.01632v2`) | g_A, V_ud, flavour | **negative (scope a)** | Cabibbo angle written θ_C = π/14 = −iJ^P ln q with q = e^{iθ} a root of unity, fitted to baryon masses. The substrate q₀ = 1.11 is real, so this is a different regime, and the identification is a fit. Already recorded in `2026-12-04-gg-gap-flavour-c1.md`. |
| Crivellin–Hoferichter 2022 (`arxiv-2204.12175v1`) | V_ud, shared G | **context** | States the Cabibbo angle anomaly: Σ_i|V_ui|² = 0.9985(5) and Σ_i|V_id|² = 0.9970(18), whose significance depends on the beta-decay radiative corrections. Useful as the statement of why Δ_R^V matters. No test. |
| Scherer 2009 (`arxiv-0908.3425v1`); Epelbaum et al. (`arxiv-1105.2919v1`); Hammer–König–van Kolck (`arxiv-1906.12122v2`); Ecker (`arxiv-hep-ph-9502366v1`) | g_A | **context** | g_A is a low-energy constant of the chiral Lagrangian, input not output. No derivation of g_A. Shows the model's g_A cannot be tested against EFT, only against lattice/experiment. |
| Portolés 2007 (`arxiv-hep-ph-0702179v1`); Pich (`arxiv-0710.4405v1`) | g_A, 1/N_c band | **context** | Large-N_c estimates of meson-sector LECs. The nucleon-sector band cited in the ledger (Dashen–Jenkins–Manohar, hep-ph/9405431) is **not in the library**. |
| Herrero–Ruiz Morales 1993 (`arxiv-hep-ph-9308276v1`) | weak vertex | **context** | Electroweak chiral Lagrangian, SU(2)_L×U(1)_Y operators. No nuclear or neutron content. |
| Czakon–Gluza–Hejczyk 2003 (`arxiv-hep-ph-0210230v2`); Grimus left-right lectures (`9305356`) | shared G, RC | **none** | Muon-decay one-loop corrections in the left-right model. A definition of G_F, not a neutron correction. |
| Pati 2017 (`arxiv-1706.09531v1`) | weak vertex | **none** | SU(4)-colour, lepton number as fourth colour; proton decay and baryogenesis. Not beta decay. |
| Kauffman–Lomonaco 2016 (`arxiv-1603.07827v1`); Freedman 2003 (`freedman2003`); Kitaev 2006 (`kitaev2006`); Rowell–Stong–Wang (title seen, arXiv 0712.1377, **not in library**) | √5 flag | **context** | The Fibonacci category has d = φ at q = e^{iπ/5}; √5 = φ − (−1/φ) is the Galois discriminant (φ and its Yang–Lee conjugate). Everything is at a root of unity. See T2. |
| Minkov et al. 1996 (`arxiv-nucl-th-9605013v1`) | none | **none** | "Beta bands" are collective rotational bands, not beta decay. |
| AME 2020 (`huang-2021-chinese-phys-c-45-030002`); CODATA 2022 (`revmodphys97025002pdf`); PDG 2024 (`pdg2024`) | all | **used** (comparison side) | Data. |
| Norfolk magnetic moments (`arxiv-2407.04744v2`) | g_A (shared G with μ_p/μ_n) | **context** | Nuclear current operators at A ≤ 10, includes meson-exchange currents. Possible check for the μ side of the shared-G ledger; the g_A side is in the ledger already. Not read past the abstract. |
| Skyrme–Faddeev papers (`arxiv-0705.1468v1`, `arxiv-1012.4090v1`, `arxiv-1304.4737v1`, `arxiv-1707.06608v1`, `arxiv-2602.15276v1`) | g_A (Skyrme route) | **none for g_A** | Soliton constructions; none computes nucleon axial coupling. The classical Skyrme-model g_A literature (Adkins–Nappi–Witten) is not in the library. |
| Alpha-decay and clustering uploads (Qi, Xu, Yang, Röpke; `uploads/1405.5633`, `1511.07584`, `1912.01151`, `2003.00859`, `1605.08916`, `1407.0510`) | none (alpha, not beta) | **none** | Alpha Q-values and quartetting. Relevant to the composite alpha-Q row only. |
| Cook 2011/2013 (`uploads/1101.4251`, `1310.3338`) | composite β⁻ Q | **context** | FCC nuclear geometry. Bears on the binding side that dominates the composite Q error (99 % binding difference, PR 12144). Not a beta paper. |

No paper in the table addresses: the N=1 phase −0.596 rad (qou-pdix), the ladder constant discrepancy (8.025 vs 11.677 MeV), or
the E₀ form needing 0.8957. Those are internal to the model. I found nothing in the library that constrains them.

## 3. Prior art cited in audits but absent from the bibliography

Light ingest per the owner rule: bibliography entry plus an ACCESS line, no full text. "Title seen" means a web-search result
title matched the arXiv number; DOIs are not verified.

| Work | Used by | State |
|---|---|---|
| Czarnecki, Marciano, Sirlin, arXiv:1802.01804 (neutron lifetime–axial coupling connection) | `neutron-phase-space-factor`, `tau-n-rc-ga-matrix` | arXiv number from corpus; **title not independently seen** |
| Czarnecki, Marciano, Sirlin, arXiv:1907.06737, *Radiative corrections to neutron and nuclear beta decays revisited* | corpus cites the 2018 paper; this later one is the full RC treatment | title seen |
| Czarnecki, Marciano, Sirlin, hep-ph/0406324, *Precision measurements and CKM unitarity* | none yet | title seen |
| Seng, Gorchtein, Patel, Ramsey-Musolf, arXiv:1807.10197, *Reduced hadronic uncertainty in the determination of V_ud* | `tau-n-rc-ga-matrix` | title seen |
| Seng, Gorchtein, Ramsey-Musolf, arXiv:1812.03352, *Dispersive evaluation of the inner radiative correction* | none yet | title seen |
| Cirigliano et al., arXiv:2202.10439, *Pion-induced radiative corrections to neutron beta decay* | `tau-n-rc-ga-matrix` | title seen |
| Hardy–Towner, PRC 102, 045501 (2020), superallowed 0⁺→0⁺ survey | cited in 4 audits | title seen (APS/OSTI record) |
| Hayen et al., RMP 90, 015008 (arXiv:1709.07530) | `neutron-phase-space-factor` | arXiv number from corpus, not seen |
| Ivanov et al., arXiv:2104.11080 | `neutron-phase-space-factor` | arXiv number from corpus, not seen |
| Marciano–Sirlin 2006 PRL 96, 032002 | `tau-n-rc-ga-matrix` | bibliographic data from memory, not seen |
| Dashen–Jenkins–Manohar, hep-ph/9405431 | `shared-coupling-ledger`, `tau-n-rc-ga-matrix` | not seen |
| Rowell–Stong–Wang, arXiv:0712.1377, *On classification of modular tensor categories* | `fibonacci-in-associator` context | title seen |

Not on the list and worth adding for g_A: PERKEO III (Märkisch et al. 2019), the CalLat and PNDME g_A lattice papers, and the
UCNτ bottle result. The corpus already has `flag2024` for the lattice average. I did not verify those references and do not
list them as findings.

## 4. Preregistered tests (flagged, not run)

Written before any number is computed. Each test names its comparison, pass rule and what it would not show.

**T1. Free-neutron Q_β from the literature decomposition.**
Q_β = Δm_QCD + Δm_QED − m_e. With the corpus's carried QCD part 1.762459 MeV (Nov-18 audit,
`E₀·Δtr_QCD(e₍₂,₁₎V³)`, inside GLR +1.87(16)) and CODATA m_n−m_p−m_e = 0.782335 MeV, the QED part the model needs is
**−0.469 MeV** (arithmetic: 0.782335 + 0.510999 − 1.762459). Against the literature values: GLR −0.58(16) is 0.7σ away, BMW
−1.00(0.16) 3.4σ, WLCM −1.30(0.47) 1.8σ. This is a requirement table, nothing is fitted.
* *Test:* derive the model's Δm_QED for the neutron from the corpus's two-term QED object (the Nov-18 connected Borromean trace
  gives −0.33 to −0.37 keV, three orders too small, so it is not the right object) **before** comparing to −0.469.
* *Pass:* derived value inside the GLR band, with the derivation fixed in advance. *Fail:* outside, recorded as scope (a).
* *Not shown:* that the 12-05 per-state "Markov base" is the same object as the Nov-18 QCD trace. **That identification is the
  open question this test depends on.** If the Markov base is the whole Q_β, the ×2.236 needed is a statement about a
  difference of terms of size 1.76, −0.47 and −0.51, and a ×2.236 on a 0.35 MeV base is not a small correction.
* Caveat: 1.762459 is carried, not re-run here (the container lacks `python-flint`).

**T2. Whether √5 can come from the real-q weight trace.** Literature: √5 is the Galois discriminant of the Fibonacci / Yang–Lee
pair at q = e^{iπ/5}. The needed multiplier is 2.23601 at real q₀ = 1.11. Test, preregistered: enumerate the q-integer grammar
the corpus already uses ([n]_q ratios, q-power shifts) at q₀, with the grammar and its size fixed before looking at 2.23601,
and count chance matches. Pass only if a *derived* normalisation (not a scan hit) reduces to √5 at a stated point.
The existing flag (look-elsewhere count 0.0035) already says this is selection against the target. **No paper makes √5 a
real-q object; this stays a flag.**

**T3. Parity-odd weak vertex (Wu, Lee–Yang).** Wu/Lee–Yang require a maximally parity-violating left-handed coupling.
The chirality audit (PR 12165, `chirality-audit-beta-binding-mass`) finds V³ mirror-even, the electron odd, and the odd terms
vanishing at the order tested. Test: the weak-vertex amplitude for β⁻ must have a nonzero mirror-odd part, carried by the electron
word, that gives a definite helicity. Pass: nonzero odd term with sign fixed by the electron's chirality. Fail: odd terms vanish
identically (then the model reproduces a vector-only decay, in tension with Wu). Needs the chirality thread.

**T4. Outer radiative correction is derivable.** The model-only outer RC (1.5035 %, `tau-n-rc-ga-matrix`) is pure QED in the
Sirlin/CMS treatment (functions of the endpoint energy and α). Test: reproduce the literature outer correction from the
model's own endpoint and α, and record whether 1.5035 % matches it. This checks the model-side RC arm, not the inner Δ_R^V,
which stays open (needs Y = 1/3, PR 12139). The literature value for comparison must be taken from the primary paper once it
is ingested (section 3); I did not verify a number.

## 5. What this review does not close

* Free-n Q_β ×2.236, E₀ +11.6 %, N=1 phase, ladder constant discrepancy, N30, g_A form choice, Δ_R^V: no ingested paper derives
  or fixes any of them. T1 and T3 are the two with an external anchor.
* The composite β Q median 129.5 % error is a binding-difference gap (99 %). The beta literature does not touch it.
* Full text of the core RC papers is not in the library. Without it, T4 and the g_A/RC comparisons rest on numbers carried in
  corpus audits.

## 6. Next steps (for the owner thread)

1. Light-ingest PR for section 3 (bib entries with ACCESS lines). Needs the owner's OK under the light-ingest rule.
2. Decide whether T1 or the Markov-base identification goes to the Q_β thread first.
3. Run T3 once the chirality thread posts a mirror-odd amplitude.

## Addendum: T1 and T3 (coordinator follow-up, scope a, nothing wired)

### T1 result: same weighting family, different functional, and the scored QED part is zero
Preregistration (written before computing): the needed QED part is `Δm_QED = Q_β + m_e − Δm_QCD`, compared with GLR −0.58(16), BMW −1.00(7)(14) (σ ≈ 0.157) and WLCM −1.30(47). Pass would be agreement within 1σ with a literature value that was not chosen after seeing the number.

1. Same object? The Nov-18 witness (`computations/q-beta-predicted.witness.json`, block `two_term_borromean_diagnostics`) records its weighting as `Tr(K^{⊗3}·)/[2]_q³`, which is the Markov normalisation. So it shares the 12-05 family. But it is not the same functional. The 12-05 Q_β row is `E₀·|ε_flavour(V³)|` (a T³ weight split of the z_D trace; Markov value 0.35 MeV, per-state ×[2]³/3 gives 0.948 MeV). The Nov-18 QCD part is `E₀(q−q⁻¹)·tr(e_(2,1)V³)` = 1.762459 MeV, with the e_(2,1) projector. Different projector and prefactor, so they are not the same number or the same trace. I did not re-run either (the container has no mpmath or python-flint); both figures are the recorded witness values.
2. Result with the recorded numbers (exact decimal arithmetic): needed Δm_QED = 0.782335 + 0.510999 − 1.762459 = **−0.4691 MeV**. Distance: 0.69σ from GLR, 3.38σ from BMW, 1.77σ from WLCM.
3. The caveat that matters: the same witness records `scored_insertion: covariant all-pairs, M_p and Δm_QED are 0 on V³`. The scored QED part is therefore 0, not −0.47. With it, Q = 1.762459 − 0.510999 = 1.2515 MeV, which is **+60.0 %** against 0.782333. The −0.83 MeV QED value of the Nov-18 audit comes from a different insertion (adjacent), which the witness lists as non-scored.
4. Verdict: no closure. The GLR match at 0.69σ is a requirement, not a result: it shows that a QED part of about −0.47 would complete the picture, but the model's scored QED is zero and its adjacent-insertion QED (−0.83) is 2.2σ from the needed value on the GLR error. Choosing the insertion that lands nearest GLR would be selection against the target. Next step: derive which insertion is the electromagnetic one before any comparison.

### T3: the parity tension, stated precisely
- Required by experiment: Wu et al. 1957 and Lee–Yang 1956 show the weak interaction violates parity maximally, so the β-decay amplitude contains a pseudoscalar (parity-odd) interference term (electron asymmetry A ≠ 0, g_A/g_V ≠ 0 in the V−A structure; Jackson–Treiman–Wyld 1957). Any model of the decay must contain an observable that is odd under mirror reflection.
- Found by the chirality audit (PR 12165): with mirror = all σ_i → σ_i⁻¹ in the same algebra and trace, (i) the nucleon word V³ is mirror-even, so its Markov trace cannot see chirality at any q; (ii) every mirror-odd term is odd in h = q − q⁻¹ and vanishes at q = 1; (iii) the Q_β row is bar-odd times bar-even and no one-sided vertex is placed, with placement giving −83 % to +273 %.
- The tension, as a statement: the scored Q_β is a parity-even energy, so Wu/Lee–Yang do not contradict it. But the model has no parity-odd observable for the decay (A, g_A as a J-inserted trace), and the structure it would be built from vanishes in the classical limit q = 1, where g_A ≈ 1.27 is a classical number. So either the J-inserted weak vertex carries an even part that survives at q = 1 (not shown anywhere in the corpus), or g_A is not produced by the odd sector at all. Which is true depends on the vertex placement, which is underived; deriving it is the single open item, and no numerical test is available before it.
