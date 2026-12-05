# Literature and gaps: one table of prior art per gap (2026-12-05)

Issue qou#12166, PR 12175 lineage. Scope (a) throughout: a verdict says what a paper does for a gap, never that an ingredient is excluded. Nothing here is wired and no model number changed. This table only consolidates the audits listed under "Sources"; it has read no paper that those audits did not read, and it inherits their read depth (each audit states what it could and could not read). The binding review and its four run tests (PR 12177, merged) are included below.

Verdicts: **requirement** (gives a target the model must hit), **partial** (a route that covers part of the gap), **context**, **comparator** (empirical data for the comparison boundary only), **used** (already in the corpus), **negative** (a preregistered test of the paper's idea failed, scope a), **none**.

## Headline

No held paper closes any gap. The result is the same in all seven reviews (beta, mass, Coulomb, binding, three upload slices). Where a paper gave a testable statement it was preregistered; the outcomes so far are in the last column.

## Table

| Gap | Papers that bear on it | What each gives | Verdict | Status of tests |
|---|---|---|---|---|
| **Free-neutron Q_β, factor 2.236** | Borsányi 2015, Gasser–Leutwyler–Rusetsky 2020/21, Walker-Loud 2019, Romiti 2022, QCDSF 2025 | split of m_n − m_p into a QCD part and an electromagnetic part | requirement (the model's QED part must match) | T1 run: same weighting family, different functional, scored QED part is zero (beta review addendum) |
| **N=1 phase (qou-pdix), ladder constant, E₀ form** | none found | none | none | internal to the model |
| **Weak vertex placement, N30 weak braid parameter** | Wu 1957, Lee–Yang 1956, Jackson–Treiman–Wyld 1957, Klein-Kreisler–Ruiz-Altaba 1996, uploads part 1 T4 | maximal parity violation; q-deformed isospin SU(2)_q; explicit unequal-parameter B₂ weights | requirement (parity), context (SU(2)_q) | T3 stated precisely, not run. Uploads T4: mixed channels degenerate iff weak parameter = colour parameter; at 1:3 they separate by x⁸. The choice is the owner's |
| **g_A, V_ud, flavour** | Gresnigt 2016, Crivellin–Hoferichter 2022, Scherer, Epelbaum et al., Hammer–König–van Kolck, Dashen–Jenkins–Manohar 1994 (bibliography, not in library), Seng 2018, Cirigliano 2022, Marciano–Sirlin 2006, Hardy–Towner 2020 | g_A is a chiral low-energy constant (input, not output); radiative-correction literature for Δ_R^V; Gresnigt's Cabibbo angle is a root-of-unity fit | negative (Gresnigt, scope a), context, requirement (RC values) | no test; light-ingest bibliography entries added in 12175, mostly UNVERIFIED |
| **√5 flag in the needed multiplier** | Kauffman–Lomonaco 2016, Freedman 2003, Kitaev 2006 | Fibonacci category, d = φ at q = e^{iπ/5}; √5 is the Galois discriminant | context | T2 flagged in the beta review |
| **m_e origin** | Koide 2005/2018, Sumino 2009, Foot 1994, Rodejohann 2011 | Q = 2/3 ratio shape only; absolute scale free | none (ratios at best) | existing electron-mass audit stands |
| **Baryon octet masses** | Gavrilik hep-ph/0103325, Gresnigt 1607.01632 | q-deformed relation (17), q fitted in the source | negative (fitting) | mass-gap T1 run: q₀ residual −54.04 MeV, worse than q = 1; cube-root point post hoc, fails preregistration |
| **Yukawa / Higgs** | Chamseddine–Connes–Marcolli hep-th/0610241 | spectral action; Yukawas free | none | T2 (trace relation) flagged, needs a corpus statement first |
| **m_μ (211 ppb), mass tower value carrier** | Neumann–Zagier, Thurston, Kashaev, volume-conjecture cluster (18 papers), Garoufalidis–Zagier 2018 | arithmetic and asymptotics of Vol(4₁); no mass content | none (cannot carry or close the gap) | uploads part 2 T5 (c_k growth vs Nahm sums) low power |
| **m_s/m̂** | Gasser–Leutwyler, FLAG, Leutwyler | comparison values only | comparator | none |
| **Dirac mass terms** | Dirac operators on SU_q(2) (upload), Kostant cubic Dirac | q-Dirac spectrum | unassessed | read fully if the owner wants it |
| **Coulomb mirror displacement, A = 3 outlier** | Pieper–Varga–Wiringa nucl-th/0103005 (Table 5), Nolen–Schiffer 1969 (bibliography) | pp-Coulomb is about 85 % of the 3H/3He splitting; the rest is CSB and magnetic terms | partial | run: 3H/3He error −22.2 % → −9.2 %; both preregistered predictions failed (A = 3 not within ±5 %, 7Li/7Be over-corrected to +7.1 %) |
| **Heavy Coulomb drift, site sums** | Conway–Sloane 1997 (`Me220`), Conway–Sloane 1991 (`structure`, scan), FCC lattice Green function (Mamedov 1205.1359, Asad 1210.4725; bibliography) | closed form for FCC shell sizes 10n²+2 and ball sizes; cell structure of A₃ | partial (closed form for the PR 11819 sums) | uploads slice 3 P1 verified identity; not a closure |
| **Bond length d and c(A)** | Bezdek–Reid 1210.5756, Cook 1101.4251 / 1310.3338, Conway–Torquato 2006, uploads part 1 T1 | contact-number bound for clusters, not balls; empirical spacing 2.0262 fm = 1.4332 λ_π | comparator (Cook), partial (Bezdek–Reid) | Bezdek–Reid probe: P1, P3 failed as preregistered, P2 held. Cook spacing lies inside the smeared-charge window [1.37, 1.45] λ_π, 4.5 % below the ruled 3/2; comparison only |
| **Edge share, bond share** | García-Redondo et al. 2511.10749, Duval–Kook–Lee–Martin (simplicial resistance), Hudoba de Badyn–Summers 2026, Kenyon 1203.1256, Charles–Livine 1501.00855, Bonzom 1402.2323 | simplicial effective resistance, Foster and matrix-tree theorems in higher degree | partial | slice 3: graph effective resistance as uniform share fails at large A by Foster's theorem (scope a); triangle-level resistance also fails the preregistered window. Part 2 T1 not run in the table above (see that audit) |
| **Contact budget (6.11 %)** | Epelbaum et al. 0811.1338, Machleidt–Entem 1105.2919 | only one independent 3N contact survives antisymmetrisation | partial (counting) | binding binding tests-results T2 run: 1 independent 3N contact per site (counts 2, 1, 1, 0, 0 for k = 2..6), matching the prediction; a fourth free weight or a k = 5 term is not independent. Lean class `SiteContactCount` not yet written |
| **Light nuclei, 2H −48.8 %, 3H −29.8 %** | Pieper–Wiringa 2001 tables, Platter 2005, Chen 2022, Efimov 1970 (bibliography) | a two-body-only force leaves 3H about 10 % short; 2H has no 3N force | context (the 2H miss is a model defect, not a missing term) | A-T1, A-T6 not run |
| **Pairing, size × 29.7** | Qi 2016, Yang 2019, Sambataro–Sandulescu 2015, Sandulescu | observable and scale-free ordering; pair-only methods miss 6 to 20 % of N = Z correlation | partial (shape only) | tests-results T1 run: q-Casimir of Young shapes, R = D_q/D_1 ≥ 1 and nondecreasing in A (1.004 at A = 8, 1.38 at A = 40): a direction, not a size; conditional on the Schur–Weyl identification, class `UqSU4CasimirOfYoungShape` has no instance. A-T7 (Spearman) not run |
| **Asymmetry (n–p)** | Xu–Zhao 2606.17728, Wigner SU(4) / U_q(su₄) lead | double and triple pn differences; supermultiplet Casimirs | partial | uploads part 2 T2 and binding B-T1; the T1 direction above applies, but the needed factor (about 2 in the light band) is far above R < 1.05 there |
| **Isospin split scale and sign** | CD-Bonn, Pieper–Wiringa Table 5 | np most attractive; non-Coulomb share of the isovector coefficient 7 to 14 % | partial (sign, ratio data) | A-T2, A-T3 not run |
| **Shell gaps, spin-orbit 1/2** | Pieper–Wiringa Table 3, Schunck–Dudek and Tagami–Shimizu–Dudek 2014 (tetrahedral magic numbers), Moshinsky–Szczepaniak 1989, Thomas 1926/27, Walecka / Serot–Walecka, Vautherin–Brink 1972 (last four bibliography only) | two-body force gives 0.50, 0.38, 0.34, 1.06 of the splitting, so a universal 1/2 is not what the literature shows | context (premise of N43 is doubtful) | uploads part 1 T2 (Td orbit closures) fails: 3 of 9, null mean 1.4, so not distinguishable from chance. binding tests-results T3 run: from recorded fractions 0.50, 0.38, 0.34, max/min = 1.47 and mean 0.41, so H0 (universal 1/2) is not supported and H1 (state-dependent) holds; model side not evaluable (the model exposes no 5He, 6Li or 7Li splittings) |
| **Surface term** | Pasquier–Saleur 1990, Hamer–Quispel–Batchelor 1987 (not held) | open TL = XXZ with U_q(sl₂) boundary, exact bulk plus surface energy | partial, with caveat: q₀ > 1 is the gapped regime, so the conformal 1/N term does not apply | tests-results T4 run: exact diagonalisation of the open TL chain at q₀ shows the gapped, geometric finite-size convergence and surface energy about 0.81, with no binding content; next step needs a theorem linking the Jones–Markov trace to the chain ground energy; `pasquier-saleur1990` has a bibliography entry but is cited nowhere in `folio/` |
| **Hyperbolic knots, S5 / Bring, generation symmetry** | Niu–Kamien 2026, Rolfsen, Hatcher, Gromada 2020, Charles–Livine | Laves network on S³ from 24-cells; knot tables lack volumes | background | uploads part 2 T4 (five 24-cells as cosets of 2T in 2I) was run in that audit's results |
| **Mass tower trace formula** | Connes 1999, Connes–Consani 2020, Connes–Consani–Moscovici 2023, Suzuki 2026 | adelic trace formula, Weil positivity | used / background | answered no for the adelic mass tower in PR 12083 |

## Papers cited in audits that are still not held

Only the light-ingest bibliography entry exists (no library text): Dashen–Jenkins–Manohar 1994, Seng 2018, Cirigliano 2022, Marciano–Sirlin 2006, Hardy–Towner 2020, Hayen 2018, Tetali 1991, Colin de Verdière 1994, the Regge/DEC sources, and the 65 arXiv papers of the inventory. Not found anywhere: nucl-th/0703068 (pairing with q-deformed sp(4)), Hamer–Quispel–Batchelor 1987, Bender–Heenen–Reinhard 2003, Elhatisari 2016, Franzini–Radicati, Foot 1994 and Rodejohann 2011 as text. See the binding review §4 for the recommended light ingests; the four-reviewer bibliography list in the inventory has verification status in the PR 12175 body.

## What this table does not do

It does not run any flagged test, and its verdicts are only as deep as each source audit's reading (several are abstract or brief level; the audits say which). It does not verify any UNVERIFIED bibliography field.

## Sources

`2026-12-05-beta-decay-literature-review.md`, `2026-12-05-mass-gap-literature-review.md`, `2026-12-05-coulomb-bond-literature-review.md`, `2026-12-05-uploads-review-part1.md`, `2026-12-05-uploads-review-slice-3.md`, `2026-12-05-qou-private-pdf-review-part2.md`, `2026-12-05-binding-literature-review.md` with parts A to C and `2026-12-05-binding-literature-tests-results.md`; the prior-art side is `2026-12-05-prior-art-coverage-audit.md`.

## Library re-review addendum (2026-12-05, PR 12197)

All 918 ingested library documents were re-reviewed for closure applicability (204 tag-matched in two passes, 714 untagged by structure). **No document gives a derivation rule that closes a gap.** Additions to the rows above; per-document tables and read depth in [`2026-12-05-library-rereview-for-gap-closure.md`](2026-12-05-library-rereview-for-gap-closure.md).

| Gap | Library documents added | What each gives | Verdict | Status of tests |
|---|---|---|---|---|
| **Contact budget** | Bezdek–Reid `arxiv-1210.5756v1`, Cohn–Elkies `arxiv-math-0110009v3`, Kamei `9-81` | pure-math ceilings on contacts; edge-weight feasibility LP | requirement (checks only) | Bezdek–Reid run: model edge counts are 0.28 to 0.79 of the ceiling at A = 4 to 208, passes, not binding (model valence 3A/2 is tighter). Others not run |
| **Heavy Coulomb site sums** | `arxiv-1004.1435v1`, `arxiv-1108.2164v2`, `arxiv-1504.00792` (FCC lattice Green functions) | lattice kernel G; G(0) − G(nn) = 1 | tool (inference; no Coulomb content) | scratch float64 run: lattice kernel and 1/r agree within about 4 % at shell 1 to 2, grid precision beyond; no Coulomb column used |
| **Q_β QED part** | `lattice2021-543`, `s10052-020-08615-2`, Cottingham papers | scheme-dependent QED/QCD split of m_n − m_p (QED part about −0.58 to −1.16 MeV, comparison only); charge-factor structure (q_u² − q_d²) | requirement / comparator | linear-in-(q_u² − q_d²) check stated, not run; √5 coincidence carries no information at the stated error |
| **N30 weak parameter, trace convention** | Markov-trace families `arxiv-1105.0091v1`, `arxiv-1202.5547v1`, `arxiv-1403.4021v2`, `generalised-markov-traces`, `arxiv-2507.19896v1` | one-parameter Markov-trace families | partial (membership test of z_D) | stated, not run: normalisation conversion is the open step |
| **Q_β ladder / c_k** | Masbaum `0306345v1`, Habiro `arxiv-math-0209324v1` | exact Habiro coefficients for twist knots | partial (cross-check) | stated, not run; applies only if the ladder lies in Habiro's ring |
| **Weak vertex width** | `jensen-nenciu2006b` | golden-rule width form | requirement | form only |
| **Octet, m_s/m̂** | `arxiv-hep-ph-0103325v4`, `arxiv-1607.01632v2`, `arxiv-hep-ph-9511320v1` | q-deformed sum rules (q fitted in source) | comparator | covered by mass-gap T1 |
| **Bond length d** | Möbius energy `arxiv-math-9301212v1`; cusp areas `arxiv-0808.2716v4` | energy is scale-invariant; area inequalities only | context | none fixes a scale |

## Ten-paper upload addendum (2026-12-05, issue 12224)

Per-paper table, read depth and the half-twist probe in [`2026-12-05-uploads-ten-papers-review.md`](2026-12-05-uploads-ten-papers-review.md). Three of the ten were already held (Borsányi 2015, Orellana 1998, Aiston–Morton 1997). No paper closes a gap.

| Gap | Papers added | What each gives | Verdict | Status of tests |
|---|---|---|---|---|
| **Binding, SU(4) structure, contact budget** | Lu et al. 1812.10928 | SU(4)-invariant pionless lattice interaction, one three-body contact, four fitted parameters | comparator / context (a fit) | none |
| **Alpha-cluster binding, edge share** | Elhatisari et al. 1602.04539 | alpha-like energies as integer multiples of E(4He) for a nonlocal interaction; experiment gives 2.000, 3.257, 4.510, 5.677 | comparator | alpha-multiple differences run: FAIL. Model Δ_2 = B(8Be) − 2B(4He) = +4.39 MeV against −0.092 (strong part, not Coulomb); 4He itself −28.7 % |
| **Electron word, half-twist** | Snyder–Tingley 0810.0084 | half-ribbon element, pivotal sign choice, Z/4 twist for sl4 | context | half-twist probe on H_3(q): 5 of 5 pass, electron (2,1) character 0 for all q (already recorded) |
| **Hecke closures, cables** | Morton–Manchón 0707.2851 | Schur functions and Turaev basis of the Homfly skein | background | none |
| **Torus-knot invariants** | Brini–Eynard–Mariño 1105.2012 | B-model curve for torus knots | background | none |
| **R-matrix convention audits** | Terekli 2610.07867 | exact residual-matrix checks of YBE and coproduct | tool | not run |
| **Web categories, Schur–Weyl** | Wu 2024 thesis | web and clasp reviews; no U_q(su4) Casimir statement found | background | none |
