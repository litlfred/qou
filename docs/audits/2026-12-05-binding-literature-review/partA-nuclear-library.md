# Part A: nuclear-structure library items vs the nine binding gaps

Reviewer: Part A agent, 2026-12-05. Scope: the 27 doc-ids assigned, plus 2 add-ons from the catalogue.
Nothing was run. No file in /home/user/qou or /home/user/qou-private was written. Text read from
`library/<id>/sections|blocks`. The five "referenced" sources (text withheld from the library) were read
once from `qou-private/uploads/*.pdf` with `pdftotext` into /tmp, used only to take notes here, and the
extracts are deleted afterwards. Nothing non-open was copied anywhere; the notes below are my own
summaries plus short figures/numbers.

Gap key: (1) contact-budget 6.11 % mean error; (2) light nuclei under-bound (2H -48.8 %, 3H -29.8 %);
(3) edge share rule; (4) pairing size x29.7; (5) asymmetry term; (6) isospin split scale g and sign;
(7) shell gaps N=50,82,126 and spin-orbit 1/2; (8) surface term; (9) heavy Coulomb drift.

How much I actually read. FULL = read the relevant sections end to end. SKIM = targeted reading of the
passages that bear on the gaps (grep + surrounding text). ABS = abstract / outline only.

Headline: no paper CLOSES any gap. The strongest leads are (a) Pieper-Wiringa 2001 (numbers for what a
3-body term does to A=3..8 binding, to isospin splitting and to spin-orbit splitting), (b) a purely
representation-theoretic contact count suggested by the chiral-EFT literature (Epelbaum et al. via
arxiv-0811.1338; Machleidt-Entem), which bears on gap 3, (c) CD-Bonn's charge-dependence numbers for
gap 6, (d) Cook 2013 as the only held FCC-lattice comparison, and (e) Qi 2016 / Yang 2019 for a
scale-free pairing test (gap 4).

## Table

| doc-id | title / authors / year | what it gives (section) | gaps | verdict | what it would take to use it | already used in corpus? |
|---|---|---|---|---|---|---|
| arxiv-nucl-th-0006014v1 | The high-precision, charge-dependent Bonn NN potential (CD-Bonn). Machleidt 2001. (SKIM) | 1S0 scattering lengths, nuclear parts: a_pp^N = -17.3(4) fm, a_nn^N = -18.9(4), a_np = -23.740(20) (sec 3). CSB = a_pp - a_nn = 1.6(6) fm; CIB = a_pp - a_np = 6.44(40) fm, so CIB/CSB about 4 (sec 3.1, 3.2). Two-boson exchange explains the CSB entirely from nucleon mass splitting. B_d = 2.224575 MeV fitted; D-state 4.85 % (local potentials about 5.7 %). Triton in 34-channel Faddeev: CD-Bonn 8.00, local potentials 7.62, exp 8.48 MeV, i.e. nonlocality supplies about half the gap (sec 5/6). | 6 (sign and relative scale of np/nn/pp), 2 (benchmark for how much of 3H under-binding is two-body) | PARTIAL | Define the model's 1S0-like pair strength in the np, nn, pp channels and compare ordering and CIB/CSB ratio (test T2). Needs a Lean class for the three-channel strength ordering; no measured value inside the class. | Name appears in `docs/audits/2026-08-16-two-nucleon-sector-scope-five-closed-routes.md`, `2026-12-04-nuclear-binding-conjecture-tests.md` (as context). No bib key `machleidt2001` citation in a content block found; `folio/references/machleidt2001.json` exists. The CIB/CSB numbers not found. |
| arxiv-nucl-th-0103005v2 | Quantum Monte Carlo calculations of light nuclei. Pieper & Wiringa 2001 (Ann. Rev.). (FULL on tables 1-5, SKIM rest) | Table 1/2: AV18 only: 3H 7.61, 4He 24.07, 6Li 26.9, 8Be 45.6; AV18/UIX: 8.46, 28.33, 31.1, 54.4; AV18/IL2: 8.43, 28.37, 32.3, 56.6; exp 8.48, 28.30, 31.99, 56.50 MeV. 3N force: up to 50 % of net binding as expectation value, at most 30 % as net effect; for A=8 IL2 adds more than 10 MeV; AV18/UIX rms error 2.3 MeV, IL2 0.36 MeV. Table 3 spin-orbit splittings (AV18, UIX, IL2, exp, MeV): 5He 1/2- - 3/2- 0.6, 1.1, 1.3, 1.20; 6Li 2+ - 3+ 0.8, 0.9, 2.2, 2.12; 7Li 5/2- - 7/2- 0.7, 0.8, 2.2, 2.05; 7Li 1/2- - 3/2- 0.5, 0.3, 0.6, 0.47. Neutron drops: 7n spin-orbit doubles with IL2 vs UIX. Table 5: isovector/isotensor coefficients, e.g. a1(3,1/2) = 757 keV (exp 764): pp Coulomb 649, K^CSB 14, other EM 29, nuclear CSB+CD 64; a1(8,1) 1810 (pp Coulomb 1686, nuclear 76). Pion-exchange is 70-80 % of v_ij. | 2, 6, 7, partly 4 (six-neutron drops for pairing, no number given) | PARTIAL | Needs the model to expose a split of B(A) into 2-body (edge), 3-body (triangle) and 4-body (tetra) parts so the literature split can be compared (T1); an isospin-breaking decomposition (T3); a state-resolved spin-orbit comparison (T4). Lean: decomposition classes only, numbers stay out of proofs. | `folio/references/pieper-wiringa2001.json` and `docs/audits/2026-11-28-freedman-he-laurence-stredulinsky-jl8h-intake.md` only list it as "QMC for light p-shell nuclei". Table values not found in docs, folio or computations. |
| arxiv-nucl-th-0409040v2 | On the correlation between the binding energies of the triton and the alpha-particle. Platter 2005. (FULL, 7 pp) | Pionless LO with two-body scattering lengths and one 3-body parameter L3 renormalises 4N with no 4N force; B_alpha = 29.5 MeV (26.9 if B_d replaces a_t) vs Coulomb-corrected 29.0(1); expected LO accuracy 30 %; Tjon line = variation of L3. | 2 | CONTEXT-ONLY | Already used. Only new angle: "LO accuracy about 30 %" is a stated a-priori error band that QOU's 2H (-48.8 %) exceeds. | YES: `folio/quantum-observable-universe/mass-theory/tjon-universality-external.md`, `lean/QOU/MassTheory/TjonSimplexForm.lean`, `folio/references/platter2005tjon.json`, `docs/audits/2026-12-03-c9-lambda-transmutation-two-temperature-preregistration.md`. |
| arxiv-nucl-th-0507033v2 | Cluster formation and the virial equation of state of low-density nuclear matter. Horowitz & Schwenk 2006. (SKIM) | Virial expansion in n, p and alpha fugacities; second virial coefficients b_n, b_pn from phase shifts (Beth-Uhlenbeck), deuteron term e^{E_d/T}, alpha (E_alpha = 28.3 MeV) put in explicitly because it would otherwise appear only at 4th order; symmetry energy at low density from virial EOS. | 5 (only low-density symmetry energy), conceptual link to the Mayer/Ursell cluster programme | CONTEXT-ONLY | Nothing needed for the nine gaps. Useful only as precedent that a bound cluster must be promoted to a degree of freedom before the cluster expansion converges. | `docs/audits/2026-11-28-freedman-he-laurence-stredulinsky-jl8h-intake.md`, `computations/.../canonical-isotope-witness-Z36` mention (grep noise); no analytic use found. |
| arxiv-nucl-th-0507064v2 | The virial equation of state of low-density neutron matter. Horowitz & Schwenk 2006. (ABS + outline) | Neutron-matter virial coefficients and EOS; pressure, entropy. | 5 (neutron matter limit) | CONTEXT-ONLY | none | `folio/references/horowitz-schwenk2006b.json`, freedman intake list. |
| arxiv-nucl-th-0610105v2 | Universal properties of the four-body system with large scattering length. Hammer & Platter 2007. (SKIM) | Four-boson Yakubovsky; two four-body states per three-body state; B4/B3 correlation roughly linear away from threshold, about factor 5 for the deepest states (sec Universal Correlations); no four-body parameter needed at LO. | 2 | CONTEXT-ONLY | Already used in `tjon-universality-external`. | YES: `tjon-universality-external.md`, `folio/references/hammer2007fourbody.json`, `computations/deltalambda/tjon-external-cross-check.witness.json`. |
| klein-few-body-systems-in-lattice-effective-field-theory-the | Few-body systems in lattice EFT (thesis). Klein. (SKIM: chapters 1-2, 4-5 intro) | Lattice EFT with contact interactions on cubic lattice: 4He is strongly overbound on coarse lattices because configurations with four nucleons on one site act as implicit multi-nucleon forces; Gaussian smearing of contacts removes this "clustering instability" (ch. 4). Tjon band reproduced when spacing is small and the effective 4NF is not needed (ch. 5). Lattice spacing must stay in 1-2 fm. | 1, 3 (precedent on what a site-based contact count silently includes), 2 | CONTEXT-ONLY | A literature warning, not a formula: a lattice contact count with multiple occupancy contains implicit 3- and 4-body terms, so edge, triangle and tetra weights are not independent. Check whether QOU's edge count already includes what its face/tetra terms add. | `docs/sm-eightfold-derivation-cheat-sheet.md` matches "Klein" in a different sense (Felix Klein); `folio/references/klein-fewbody.json` exists. No substantive use found. |
| arxiv-0811.1338v1 | Modern theory of nuclear forces. Epelbaum, Hammer, Meissner 2009 (RMP). (SKIM) | Chiral hierarchy 2N > 3N > 4N; at N2LO the 3N force has two LECs; **only one independent linear combination of the 3N contact terms survives antisymmetrization** (Sec 2, "redundant contact interactions", citing Epelbaum et al. 2002); no new 4N parameters at the orders shown. | 1, 3 | PARTIAL | Turn the "how many independent n-body contacts exist per site" count into a Lean statement (T5). | `docs/audits/2026-11-20-mk-mpi-derivation-status.md`, `2026-12-04-m1-centre-chart-fusion-loss.md` cite it for other matters; the contact-count point not found. |
| arxiv-0905.1873v2 | Evolution of nuclear many-body forces with the SRG. Jurgenson, Navratil, Furnstahl 2009. (FULL, 4 pp) | NCSM with N3LO NN + N2LO NNN: 3H -8.473(4), 4He -28.50(2) vs exp -8.482, -28.296 MeV; induced 4N force of order tens of keV; 4He vs 3H trajectory forms Tjon-like line for NN-only evolution, small band with NNN. | 2 | CONTEXT-ONLY | Already used for "4N small, not absent". | YES: cited in `tjon-universality-external.md` (as `jurgenson2009srg`). |
| arxiv-1105.2919v1 | Chiral effective field theory and nuclear forces. Machleidt & Entem 2011. (SKIM) | NN contact counts by order: LO 2, NLO 7 (including a spin-orbit contact), N2LO 0, N3LO 15; total 24 NN contacts at N3LO, comparable to the parameter count of CD-Bonn / PWA93 for S and P waves (Table 4); 3NF at N2LO has contacts c_D, c_E. | 1, 3 (counting), 7 (a 2N spin-orbit contact exists at NLO) | PARTIAL | Same use as 0811.1338 (T5); contact-count table can serve as a literature check of any "contact budget" definition. | `folio/references/machleidt-entem2011.json`, `docs/audits/2026-08-16-interface-graded-by-t3-but-the-physics-is-graded-by-t.md` (context); counts not found. |
| arxiv-1906.12122v2 | Nuclear effective field theory: status and perspectives. Hammer, Koenig, van Kolck 2020 (RMP). (SKIM, sections on pionless EFT) | LO pionless: 4He good, 6Li ground state at 70 % of experiment (consistent with a-priori LO uncertainty), no bound A=5, 16O vs 4 alpha about 15 % of its binding needs higher order. Wigner SU(4): binding energies of A<=4 satisfy inequalities from SU(4) symmetry (Chen 2004); at unitarity with SU(4) and one 3-body parameter bosons saturate per a liquid-drop formula (Carlson 2017). Open question whether total or per-nucleon binding sets the EFT scale. | 1, 2, 3 | PARTIAL | Provides the right comparator for a contact-counting model: pionless LO error band about 30 %. Compare model errors for A=2,3,4,6 to that band (T6). | `folio/references/hammer2019.json`; `folio/quantum-observable-universe/observations/feynman-qou-comparison.md`; `docs/audits/2026-08-02-t3-writhe-vs-delta-lambda-sign.md`, `2026-12-04-m1-centre-chart-fusion-loss.md`. The 6Li 70 % and SU(4) inequality statements not found. |
| arxiv-2207.07246v2 | Path integral QMC method for light nuclei. R. Chen 2022 (thesis). (SKIM, results table) | AV6' (central + spin-isospin + tensor, no spin-orbit, no 3N): 2H -2.24(4), 3H -7.953(5), 3He -7.336(6), 4He -26.162(4) MeV; local N2LO chiral: 2H -2.203, 3H -7.74, 3He -7.11, 4He -25.00; exp -2.22, -8.48, -7.72, -28.30. | 2 | CONTEXT-ONLY (benchmark) | Gives a "simple 6-operator interaction, no 3N" reference: 3H 6.2 % under, 4He 7.6 % under. QOU's 3H is -29.8 %, so the QOU miss is much larger than what a missing 3N force alone explains. | Freedman intake list entry only. Numbers not found. |
| arxiv-2308.16266v1 | Distilling the essential elements of nuclear binding via NQS. Gnech, Fore, Lovato 2023. (FULL main text) | LO pionless Hamiltonian "o" (np scattering lengths, SU(4)-like, repulsive 3-body force, Coulomb): binding energies of nuclei to A=20 within a few percent; 12C, 15O under-bound by 0.6 MeV/nucleon; 6He, 8Li, 8B, 9C, 17F come out unstable; magnetic moments show shell structure self-emerging. Credited success: peripheral two-body scattering plus a 3-body force that "prevents nucleons from packing too closely". | 1 (few-percent benchmark for a spin-isospin-independent contact model), 3 (3-body repulsion as a packing cap), 7 (shell structure emerges without being coded) | CONTEXT-ONLY | Benchmark that a contact+packing-cap model can reach a few percent. Its reference [25] (an SU(4) "essential elements" paper) is not held; see recommendations. | `folio/references/gnech-fore-lovato2023.json`, freedman intake. Nothing analytic. |
| arxiv-2407.04744v2 | Magnetic structure of A<=10 nuclei, Norfolk models + QMC. Pastore et al. 2024. (ABS + outline) | Magnetic moments and form factors. | none | IRRELEVANT | - | `folio/references/chambers-wall-et-al2024.json` only. |
| arxiv-2212.04436v1 | Dilute neutron star matter from NQS. Fore et al. 2022. (FULL) | LO pionless neutron-matter EOS within 0.30 MeV/particle of AV18+UIX; 3-body repulsion at most 0.25 MeV/neutron; singlet 1S0 pair distribution enhanced at short distance, strongest at rho = 0.01 fm^-3, absent in the triplet channel (emergent pairing; no gap value). | 4 (qualitative), 5 (neutron-matter reference) | CONTEXT-ONLY | Supports "pairing lives in the S=0, T=1 channel", nothing quantitative. | Only in inventory TSVs. |
| arxiv-1011.1343v1 | Chiral symmetry, nuclear forces and all that. Meissner 2010 (essay). (ABS) | Historical review; mentions lattice EFT. | none | IRRELEVANT | - | `folio/references/meissner2010.json`. |
| s00601-022-01745-1 | Celebrating 30 years of Weinberg's nuclear forces paper (editorial). Kievsky & Girlanda 2022. (ABS, 3 pp) | Intro to a special issue. | none | IRRELEVANT | - | `folio/references/kievsky-girlanda2022.json`. |
| kondev-2021-chinese-phys-c-45-030001 | NUBASE2020 evaluation of nuclear properties. Kondev et al. 2021. (SKIM: structure, definitions) | Data evaluation: ground/isomer states, J-pi, half-lives, decay modes, TNN systematics. | 4, 7 (data: ground-state J-pi for odd-A and odd-odd pairing sets, isomers near magic numbers), 9 (half-lives only) | CONTEXT-ONLY (data) | Used at the comparison boundary only. | YES: `docs/audits/2026-12-04-coulomb-alpha-one-radius-and-quasispin-preformation.md`, `2026-12-05-one-radius-law-two-moments.md` ("comparison boundary only"), `folio/references/nubase2020.json`. |
| ame-2020 | AME2020 mass tables (data only). | Binding energy per A, mass excess, uncertainties per nuclide in `values.json`/`tabular.jsonld`. Licence status unknown, per `licence.json`. | all (data) | CONTEXT-ONLY (data) | Use for shell-gap and pairing observables: S2n, Delta_n three-point (Qi eq. 7 below). | YES, widely (`tjon-universality-external.md` cites `ame2020`; `2026-06-22-registry-reads-ame2020-json-write-once.md`). |
| yang-et-al2019-alpha-doubly-magic | Alpha decay to doubly magic core in the quartetting wave function approach. Yang et al. 2019. (SKIM from PDF `1912.01151`; text withheld from library) | Alpha preformation probabilities P_alpha: 104Te 0.7235, 102Te 0.3718, 212Po 0.1045, 102Sn 0.0551, 210Pb 0.0176, 210Po 0.0137; "striking shell effects" at 50, 82, 126; critical (Mott) density of the quartet about 0.029 fm^-3 for the cluster to exist. Half-lives within about a factor of 2 (210Pb 1.8e16 vs 3.7e16 s). | 7 (magic numbers 50, 82, 126), 4 (alpha clusters are pairs of pairs) | CONTEXT-ONLY | Only as a rank-order target (T7). Values are theory outputs, not data. | `folio/references/yang-et-al2019-alpha-doubly-magic.json`; `docs/audits/2026-12-04-library-backlog-review.md` ("comparison literature only"). |
| ropke-et-al2014-bound-clusters | Bound clusters on top of doubly magic nuclei. Roepke et al. 2014. (ABS) | Effective alpha equation on a doubly-magic core (212Po on 208Pb), the bound state dissolves at a critical density into an unbound four-nucleon shell state. | 7 (conceptual) | CONTEXT-ONLY | - | `folio/references/ropke-et-al2014-bound-clusters.json`; library-backlog-review. |
| qi2016-alpha-probe | Alpha decay as a probe for the structure of neutron-deficient nuclei. Qi 2016 (review). (SKIM sec. 3) | Pairing gap definition from binding energies, Delta_n(Z,N) = [B(Z,N) + B(Z,N-2) - 2B(Z,N-1)]/2 (eq. 7); BCS: Delta = G sum_k u_k v_k; the alpha formation amplitude is proportional to the product of proton and neutron pairing gaps; Pb isotopes: formation probability and Delta_n both flat for N <= 114, drop sharply as low-j orbits (2p3/2, 1f7/2, 2p1/2) fill, minimum at N=126. | 4 (observable and a size-independent correlation), 7 (shell effects at Z=82, N=126) | PARTIAL | Gives a scale-free check of the pairing "shape" claim: rank correlation of the model's Delta_p*Delta_n with alpha-formation (T7). | `folio/references/qi2016-alpha-probe.json`; library-backlog-review. |
| sun-yagi2022-cluster-tetrahedron | Cluster transformations, the tetrahedron equation and 3D gauge theories. Sun & Yagi 2022. (ABS) | Quiver mutations realise S_n braid relations; eight braid moves on the longest element of S4 give trivial cluster transformations; unitary operator solves the tetrahedron equation. | none for binding (relevant to the 3D R-matrix thread) | IRRELEVANT for binding | - | `folio/references/sun-yagi2022-cluster-tetrahedron.json`; library-backlog-review (tetrahedron-equation thread). |
| cook2013-quantum-nucleodynamics | Quantum nucleodynamics. N. Cook 2013. (FULL intro and regression sections; PDF `1310.3338`) | FCC lattice nucleus (Wigner 1937): regression of 273 stable isotopes. One factor: 2.733 MeV per nearest-neighbour bond (40Ca 2.779, 104Pd 2.790, 170Yb 2.693, 209Bi 2.676). Three factors: 1st +2.697, 2nd -1.172, 3rd +0.592 MeV, std dev 10.68 MeV. Eight factors (Tab 5): PP1 2.596, PP2 -0.867, PP3 1.363, NN1 1.762, NN2 -0.380, NN3 -0.605, PN1 2.681, PN3 0.796, std dev 7.49 MeV. Lattice combinatorics (not fits): FCC has 12 / 6 / 24 neighbours at shells 1/2/3; with alternating isospin layers like-isospin 1st and 3rd neighbours are singlet pairs, 2nd are triplet, and no PN pair exists at 2nd neighbour. | 1, 3, 5, 6, 8 (bond saturation per nearest neighbour, shell structure of a lattice cluster) | PARTIAL (comparison only) | The coefficients are fitted, so they may never be inputs. Usable: (i) the pair-type multiplicity rules, which are lattice combinatorics, (ii) a sign pattern for neighbour-shell contributions as a comparison (T8). | The FCC idea is cited as Cook-Dallacasa 1987 / Cook 2011 in `docs/audits/2026-12-05-strong-volume-deficit-map.md`, `2026-12-04-tetra-fold-magic-shell-PREREGISTRATION.md`, `2026-12-04-library-backlog-review.md`; `folio/references/cook2013-quantum-nucleodynamics.json`. The 2.7 MeV bond, shell sign pattern and isospin-layer pair rules from this paper not found. |
| arxiv-2007.15570v1 | QMC-based intranuclear cascades. Isaacson et al. 2020. (ABS) | Uses QMC configurations in an event generator. | none | IRRELEVANT | - | inventory TSVs only. |
| arxiv-1303.6444v3 | Virial expansion bounds. Tate 2013. (ABS + usage check) | Lebowitz-Penrose / Ruelle bounds on virial coefficients sharpened with Lambert W; radius-of-convergence bounds for positive hard-core potentials. | 9 (A-uniform bound on a cluster expansion; no nuclear content) | CONTEXT-ONLY | Already used to frame A-uniform bounds. | YES: `docs/audits/2026-12-04-receiver-unit-all-a-bound.md`, `folio/references/tate2013.json`. |
| s10955-022-02992-6 | Cluster expansions: necessary and sufficient convergence conditions. Jansen & Kolesnikov 2022. (ABS + Thm 2.1, Cor. 2.2) | Activity expansion converges iff a sign-flipped Kirkwood-Salsburg operator condition holds, for non-negative pair potentials; recovers Kotecky-Preiss, improves Fernandez-Procacci. | 9, and the Mayer/Ursell b3 programme | CONTEXT-ONLY | Already used. For a finite A (at most 238) the expansion is a finite sum, so convergence matters only for an A-uniform per-nucleon statement. | YES: `docs/audits/2026-12-04-mayer-b3-penrose-and-alpha-loop-tail.md`, `2026-09-12-ursell-partition-function-for-b3.md`, `2026-12-04-receiver-unit-all-a-bound.md`, `folio/references/jansen2022cluster.json`. |
| (add-on) arxiv-1406.4088v2 | Ab initio neutron-proton mass difference. Borsanyi et al. 2015. (ABS) | Lattice QCD+QED m_n - m_p, QED/QCD separation. | 6 (fundamental scale of the splitting) | CONTEXT-ONLY | Not nuclear structure; belongs to the isospin-split units thread. | `docs/audits/2026-11-27-nucleon-split-scale-ratio.md`, `2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature.md`. |
| (add-on) arxiv-nucl-th-9605013v1 | Beta- and gamma-bands in the SU_q(2) rotator model. Minkov et al. 1996. (ABS) | q-deformed rotor for collective bands of rare-earth/actinide even-even nuclei. | 7, 8 (deformation) only as context | CONTEXT-ONLY | - | `folio/references/minkov1996.json`; `docs/audits/2026-07-06-q-deformed-ho-spin-orbit-magic-numbers-assessment.md`. |

## Per-gap summary (what the set can and cannot do)

| gap | best item(s) | statement |
|---|---|---|
| 1 contact budget | 0811.1338, 1105.2919 (contact counts), 2308.16266 (few-percent benchmark), Cook | Counting structure and benchmarks, no closure. |
| 2 light nuclei | 0103005 (tables), 2207.07246, 0006014, 1906.12122 | The literature says a two-body-only force leaves 3H 10 % and 4He 15 % under-bound, and a simple AV6' leaves 6 % / 8 %. QOU's 3H at -29.8 % and 2H at -48.8 % are larger than a missing 3N force can explain (2H has no 3N force at all). Deuteron binding is an input in every cited approach, so a derived 2H miss of 48.8 % is a model defect, not a literature-known effect. |
| 3 edge share | 0811.1338 / 1105.2919 (independent contact counts per site), Klein (implicit multi-site terms) | A group-theory count of independent contact structures: see T5. |
| 4 pairing | Qi 2016, Yang 2019, Fore 2022 | Observable definition and a scale-free correlation; no size information. |
| 5 asymmetry | none directly | Virial and neutron-matter papers are low-density context only. |
| 6 isospin split | CD-Bonn, Pieper-Wiringa Table 5 | Sign and ratio data: CIB/CSB about 4, nuclear (non-Coulomb) share of a1 about 14 % at A=3 and 7-9 % at A=6-8. |
| 7 shell gaps, spin-orbit | Pieper-Wiringa Table 3, Yang 2019, Qi 2016 | Two-body-only forces give about half the 5He spin-orbit splitting (0.6 of 1.20 MeV) but a state-dependent fraction elsewhere (6Li 38 %, 7Li 5/2- 34 %, 7Li 1/2- 106 %), so "factor 1/2" is not universal in the literature. |
| 8 surface | Cook (bond count/shell geometry) | Nothing quantitative. |
| 9 heavy Coulomb drift | none | Only the A-uniform cluster-bound papers, already used. |

## Preregistered tests (not run; no values were computed; all thresholds fixed here)

General rule for every test below: the literature numbers are the comparison; none is an input to the
model; the Lean class contains only generic-ring structure, no measured value. A test passes or fails by
the stated threshold and the result is reported either way. If the model cannot expose the quantity
named, the test is "not evaluable" and says so.

**T1 (Pieper-Wiringa 2001; gaps 2, 3). Many-body share of light-nuclei binding.**
Observable: dB3(A) = B_model(A) - B_model(A; edge terms only) for A = 3 and 4, where "edge terms only"
means the model with its face (triangle) and tetra weights set to zero, if the model's binding splits
that way (the budget audit describes edge, face and tetra terms). Literature: dB3(3H) = 8.46 - 7.61 = 0.85
MeV, dB3(4He) = 28.33 - 24.07 = 4.26 MeV (GFMC, AV18 vs AV18/UIX), ratio 5.0. Prediction: the ratio
dB3(4He)/dB3(3H) from the model lies in [3.5, 7.0]. Fail otherwise, or if dB3 changes sign. Note the
combinatorial coincidence 5 = 4 triangles + 1 tetrahedron in K4 against 1 triangle in K3, and the same
"5" in the universal zero-range ratio B4/B3 of Hammer-Platter; this is not evidence (the 3N force here
is not a clean triple count), so the threshold is symmetric and wide. Lean class needed:
`BindingDecomposition` over a generic ordered ring with fields edge, face, tetra and additivity; the
statement dB3 = face + tetra is a theorem about the class, not a number.

**T2 (CD-Bonn; gap 6). Ordering and ratio of the 1S0-type channel strengths.**
Observable: the model's effective attraction in the (S=0, T=1) pair channel for np, nn, pp (nuclear part,
Coulomb removed), written s_np, s_nn, s_pp. Literature: |a_np| 23.74 > |a_nn| 18.9 > |a_pp^N| 17.3 fm,
i.e. np most attractive, pp least; CIB = 6.44(40) fm, CSB = 1.6(6) fm, ratio 4.0 with 1-sigma range
[2.4, 6.4] from the quoted errors. Prediction: ordering s_np > s_nn > s_pp, and (s_np - s_pp)/(s_nn - s_pp)
mapped through the same monotone scattering-length relation lies in [2.4, 6.4]. Fail on wrong ordering
(sign of g) or ratio outside the range. Lean class: `ChannelOrdering` (three real strengths, strict
inequalities); nothing numeric inside.

**T3 (Pieper-Wiringa Table 5; gap 6). Non-Coulomb share of the isovector coefficient.**
Observable: s(A) = (a1_model - a1_Coulomb-pp,model) / a1_model for A = 3, 6, 7, 8 with the model's own pp
Coulomb. Literature (AV18/IL2): 14.3 %, 6.9 %, 11.2-8.9 % (7: 141/1588 = 8.9 %, 118/1420 = 8.3 %), 6.9 %.
Prediction: sign positive and s(A) in [4 %, 20 %] for each A. Fail otherwise. Lean class:
`IsospinBreakingSplit` (isovector coefficient = Coulomb part + remainder, remainder sign convention).

**T4 (Pieper-Wiringa Table 3; gap 7). Is the spin-orbit shortfall a constant factor 1/2?**
Observable: r(state) = model splitting / experimental splitting for 5He (1/2- - 3/2-, 1.20 MeV), 6Li
(2+ - 3+, 2.12), 7Li (5/2- - 7/2-, 2.05), 7Li (1/2- - 3/2-, 0.47). Literature fraction supplied by the
two-body force alone (AV18): 0.50, 0.38, 0.34, 1.06. H0 (constant factor 1/2): r equal across the first
three states within 15 % (max/min <= 1.15) with mean in [0.45, 0.55]. H1 (state-dependent missing
piece): max/min > 1.33. Report which holds; the literature favours H1 (0.50 vs 0.34 is a factor 1.47).
Lean class: `SpinOrbitScaling` (a single scale s with splitting = s * base), so H0 is a stated
hypothesis class, never an axiom wired into a result.

**T5 (Epelbaum et al. via 0811.1338, Machleidt-Entem; gaps 1, 3). Independent contact structures per site.**
This is a pure counting statement, derived by me from the representation theory that the literature
cites for k = 3 only; the k = 2 and k = 4 values and the k = 5 vanishing are my own calculation and are
unverified in print. Observable: for k nucleons on one lattice site (4 spin-isospin states, space
symmetric), the number of independent rotation- and isospin-invariant contact operators equals the sum
over irreps of the squared multiplicity in the exterior power Lambda^k(C^2 tensor C^2). Prediction:
k = 2 gives 2 (matches the two LO NN contacts), k = 3 gives 1 (matches the single independent 3N contact
of Epelbaum et al.), k = 4 gives 1, k >= 5 gives 0. Pass if the count equals (2, 1, 1, 0). Fail
otherwise, which would mean the argument is wrong. If it passes, it fixes that a model with separate
free weights for edges, triangles and tetrahedra has at most 2, 1, 1 independent contact parameters, a
constraint on gap 3 (edge share rule) and on gap 1 (budget). Lean class: `SiteContactCount`, a theorem
on finite-dimensional representations, no empirical number.

**T6 (Hammer 2019 / Platter 2005; gaps 1, 2). Is the model a LO-contact theory by its errors?**
Observable: relative binding errors of the model for 2H, 3H, 4He, 6Li. Literature band: a-priori LO
pionless uncertainty about 30 % (Platter), with 6Li at 70 % of experiment as the realised case.
Prediction: all four lie within +-30 %. Currently known: 2H -48.8 % fails, 3H -29.8 % marginal; so the
test is a before/after criterion for any proposed repair, not a new result. Lean class: none (a
numerical comparison outside the proof layer).

**T7 (Qi 2016 + Yang 2019; gap 4). Scale-free pairing check.**
Observable: the model's pairing gap Delta_n(Z,N) from the Qi eq. 7 three-point formula applied to the
model's own B(Z,N), and likewise Delta_p; define pi = Delta_p * Delta_n for the six nuclei 104Te, 102Te,
212Po, 102Sn, 210Pb, 210Po. Literature ordering of P_alpha (QWFA theory, Yang Table II): 104Te 0.7235 >
102Te 0.3718 > 212Po 0.1045 > 102Sn 0.0551 > 210Pb 0.0176 > 210Po 0.0137. Prediction: Spearman rank
correlation between pi and P_alpha is at least 0.8; fail below 0.5; between is inconclusive. Rank
correlation ignores the overall x29.7 size error, so it tests the claimed "shape right" separately from
size. Caveat: P_alpha is a theory output, not a measurement; the experimental side is only three
half-lives. Lean class: `PairingGapDef` (the finite-difference definition and its additive
properties); no number inside.

**T8 (Cook 2013; gaps 1, 3, 6). Shell-sign pattern and pair-type multiplicities on the FCC lattice.**
(a) Combinatorial, no data: for the model's own clusters of A = 4, 12, 16, 40 count pairs by
(neighbour shell, like/unlike isospin) using the FCC rule with alternating isospin layers (like pairs at
shells 1 and 3 are singlet, shell 2 triplet, no unlike pair at shell 2). Prediction: no unlike-isospin
pair at shell 2 in any cluster; fail if one occurs. (b) Comparison only: the signs of the model's derived
per-shell contributions at shells 1, 2, 3 are (+, -, +), and |c2/c1| lies in [0.2, 0.8] and |c3/c1| in
[0.05, 0.5] (Cook's regression gives 0.43 and 0.22; the wide window reflects that those coefficients are
fits to 273 stable isotopes with std dev 10.7 MeV). Fail on a sign mismatch. Lean class:
`LatticeShellCount` (counts on a finite FCC cluster, decidable), with no energies inside.

## Items not read or only partly read (be explicit)

- Not read word for word, only the passages that bear on the gaps: arxiv-0811.1338 (Epelbaum et al.),
  arxiv-1105.2919 (Machleidt-Entem), arxiv-1906.12122 (Hammer RMP), the Klein thesis, the Chen thesis,
  NUBASE2020 (Kondev), CD-Bonn, Horowitz-Schwenk 0507033, Pieper-Wiringa outside the cited tables,
  Cook outside sections cited above.
- Abstract/outline only: arxiv-nucl-th-0507064, arxiv-2407.04744 (Pastore), arxiv-1011.1343 (Meissner),
  s00601-022-01745-1, arxiv-2007.15570 (Isaacson), Roepke 2014, Sun-Yagi 2022 (first page), Tate and
  Jansen beyond their main theorem statements.
- AME2020: data only; I did not recompute any value.
- External sources (arxiv.org, journals) were not consulted; the quoted "Chen 2004 SU(4) inequalities",
  "Carlson 2017 liquid-drop saturation" and "Epelbaum 2002" are second-hand citations as reported inside
  the held reviews, not read at source.

## Recommended additions to the library (suggestions only; not ingested)

1. The "essential elements for nuclear binding" SU(4)-symmetric nuclear-lattice paper cited as [25] by
   Gnech et al. (Lu et al., recalled as arXiv:1812.10928; identifier from memory, unverified). It is the
   closest literature match to a spin-isospin-independent contact model with a 3-body packing cap
   (gaps 1, 3).
2. Epelbaum, Hammer, Meissner, Nogga: 3N contact counting (the "[123]" reference inside 0811.1338), to
   verify T5's k = 3 statement at source.
3. Chen, Vanasse, van Kolck et al. 2004 (SU(4) inequalities for A <= 4), to supply exact constraints
   among B(2H), B(3H), B(3He), B(4He) (gap 2).

## Corpus-grep notes

- Held, used in the corpus: Platter 2005, Hammer-Platter 2007, Jurgenson 2009 (all in
  `tjon-universality-external.md`), Jansen 2022, Tate 2013, NUBASE2020, AME2020.
- Held, listed but only as bibliography/inventory entries: Pieper-Wiringa 2001, Horowitz-Schwenk (two),
  Chen 2022, Gnech 2023, Chambers-Wall/Pastore 2024, Machleidt-Entem 2011, Epelbaum 2009, CD-Bonn,
  Meissner 2010, Hammer 2019 (cited in `feynman-qou-comparison.md`).
- Held as "referenced" with text withheld in the library (PDFs only in qou-private/uploads): Yang 2019,
  Roepke 2014, Qi 2016, Sun-Yagi 2022, Cook 2013. Their numerical content is therefore invisible to any
  grep of `library/`, which is how it escaped earlier reviews; this report is the first record of
  their numbers in the corpus.
