# Part B: uploads review for the QOU binding gaps

Reviewer: literature agent, 2026-12-05. Scope: `/home/user/qou-private/uploads/` (135 files). No repo was written to; nothing deleted; no PDF text copied (only short facts and formulas quoted, all from arXiv open-access papers or standard bibliographic data). Read in full with `pdftotext -layout`: the 12 assigned papers plus 1405.5633 and 1511.07584 (found in the folder, same family). For the rest, first page (title/abstract) was read, and a few targeted greps.

Binding gaps: (1) contact-budget 6.11 %; (2) light nuclei under-bound (2H -48.8 %, 3H -29.8 %); (3) edge share rule; (4) pairing size x29.7; (5) asymmetry term; (6) isospin split g and sign; (7) shell gaps N=50,82,126, spin-orbit 1/2; (8) surface; (9) heavy Coulomb drift.

## 0. Bottom line

No paper in the set CLOSES a gap. None derives a binding energy from a braid/Hecke/Jones-trace structure, and none gives a number for 2H or 3H. What they offer is:

1. One fit-free, mass-based comparison observable that is new to the corpus (Xu-Zhao 2026: double and triple pn binding differences, with specific numbers at 80Zr). Useful for gaps 6, 7 and 2.
2. A published geometric dictionary between the FCC lattice and the shell-model quantum numbers, with a bond-type classification (first/second/third neighbour, like/unlike isospin, singlet/triplet). It bears on gaps 3 and 6 as a counting framework (Cook 2011, 2013). Cook's regression coefficients are fits and must not enter.
3. Tetrahedral-symmetry nuclei literature (Dudek school): a published list of "tetrahedral magic numbers" and the group-theory reason (4-fold degeneracy from Td double group). Target list for the corpus's tetrahedral-folding thread (gap 7). The experimental case is still weak (acknowledged in Xu-Zhao).
4. Quartet (alpha-like, four-body) literature: benchmark that pair-only treatments of N=Z isovector pairing miss 6-20 % of the correlation energy and a quartet condensate misses under 1 %. Context for gap 4 and for why a four-body tetrahedron cell is plausible. Not a pairing size.
5. Alpha-decay/preformation papers (Roepke, Xu, Yang, Qi): context for alpha clusters and shell effects at 50, 82, 126; they do not concern ground-state binding.
6. Outside the nuclear set: Conway-Sloane coordination sequences (FCC: S(n) = 10n^2 + 2) and the Conway-Sloane cell-structure chapter give closed-form shell/surface site counts and the octahedron/tetrahedron cell decomposition of FCC. Relevant to gaps 3, 8, 9 as pure combinatorics.

All 14 nuclear papers already have bibliography entries (`folio/references/*.json`) and the backlog audit `docs/audits/2026-12-04-library-backlog-review.md` (lines ~221-225) files them as "comparison literature only, never in a proof". None is cited in a derivation, audit result or Lean file. So "prior art" status is: registered in the bibliography, scoped as context, never used.

## 1. Table A: assigned set (plus two family members found in the folder)

Corpus-use column: all greps were of `/home/user/qou/docs`, `/folio`, `/computations` for arXiv id, surname and title words. "bib only" = only `folio/references/<key>.json` (and the registry `folio/schema/references.ts`) plus the backlog-review listing.

| file | title / authors / year | what it gives (section/page) | gap(s) | verdict | what it would take to use it | already used? |
|---|---|---|---|---|---|---|
| 0310033v1.pdf | *Nuclear tetrahedral symmetry*, N. Schunck, J. Dudek, IJMPE 2003 (4 pp.) | Tetrahedral shape = non-axial octupole alpha_32 (lowest multipole lambda=3, others >= 7) (p.2). Predicted tetrahedral magic numbers N = 16,20,32,40,56,70,90,112,136; Z = 16,20,32,40,56,70,90,112,126 (p.2). Mechanism: 4-fold degenerate levels of Td give large gaps. Zr example, alpha_32 about 0.15, tetrahedral minimum 1-2 MeV above g.s. in most cases (Fig. 1 p.3, SLy4 table p.4). | 7 | PARTIAL (target list for the tetrahedral-fold shell structure; not a derivation, and N=50,82,126 are not in the list) | Compare the corpus's tetra-fold closures (docs/audits/2026-12-04-tetra-fold-magic-shell.md) to this list; a Lean statement of Td double-group irreps (dims 1,1,2,3,3 / 2,2,4) bounding degeneracy at 4. Gap magnitudes are dynamical, not group theory. | bib only (`schunck2003-tetrahedral`); "Tetrahedral" folding in corpus is the FCC-cell notion, not this literature. |
| 1101.4251v1.pdf | *The Inherent Geometry of the Nuclear Hamiltonian*, N. D. Cook, 2011 (arXiv only) | Exact map between shell-model quantum numbers (n, j, m, s, i, parity) and FCC site coordinates: Eqs. (2)-(10), p.3 (n = (|x|+|y|+|z|-3)/2, j = (|x|+|y|-1)/2, m = s|x|, parity = sign(xyz), x,y,z odd integers). Shell closures 4, 16, 40 are tetrahedron-plus-layers; 40Ca = 10 alphas = octahedron of 6 around tetrahedron of 4 (Fig. 3, p.6). Spin layering along x, isospin layering along z (Fig. 2 p.5), so nearest-neighbour like-isospin pairs are spin-antiparallel. | 3, 6, 2 (structure only) | PARTIAL (geometry, no energies) | Formalise Eqs. (2)-(10) as a finite Lean class (bijection between filled FCC sites and (n,j,m,s,i)); then use it to count bond classes. Claims about physical interpretation (standing-wave lattice, refutation of random-matrix theory) are not needed and not to be used. | bib only (`cook2011`). Note: `docs/audits/2026-12-05-strong-volume-deficit-map.md` line 15 cites "Cook, arXiv 1101.4478"; the uploaded Cook paper is 1101.4251 (1101.4478 is listed elsewhere as Garai 2011). Likely a wrong id, flag to owner. |
| 1310.3338v2.pdf | *Quantum Nucleodynamics*, N. D. Cook, 2013 | FCC lattice nucleus: 12 first, 6 second, 24 third neighbours (p.9); nearest-neighbour distance 2.026 fm reproduces rho = 0.170 fm^-3 (p.5; check: FCC rho = sqrt(2)/d^3 gives d = 2.026, consistent). Multiple regression on 273 stable nuclei (A=16-209), structures chosen with max nearest-neighbour bonds, min Coulomb, and Jpi match: Table 3 (1 factor, p.8): 2.733 MeV per first-neighbour bond, per-nucleus values 2.779 (40Ca), 2.790 (104Pd), 2.693 (170Yb), 2.676 (209Bi), std dev 15.1 MeV. Table 4: first/second/third = +2.697 / -1.172 / +0.592 MeV. Table 5 (8 factors): PP1 2.596, PP2 -0.867, PP3 1.363, NN1 1.762, NN2 -0.380, NN3 -0.605, PN1 2.681, PN3 0.796. Table 6 splits singlet/triplet. In the antiferromagnetic isospin-layered lattice: like-isospin first and third neighbours are singlets, second neighbours triplets, and there are NO unlike (PN) pairs at second-neighbour distance (p.8-9). | 1, 3, 5, 6 | PARTIAL (framework and benchmark; every coefficient is a fit and is inadmissible as input) | Use only the geometric facts (neighbour shell sizes, which pair classes exist at each distance) as a Lean-checked finite classification; use the Table 3 per-nucleus spread (2.68-2.79 MeV, about 4 %) as an external benchmark for "one constant times first-neighbour bonds", with the caveats that Coulomb was added back to experimental B and the structures were chosen using Jpi and (partly) B, i.e. selection against the target. | bib only (`cook2013-quantum-nucleodynamics`); `cook-dallacasa1987` FCC model is already cited as background in several 2026-12 audits. |
| 1203.0779v1.pdf | *Alpha-like quartet condensation and isovector pairing correlations in N=Z nuclei*, Sandulescu, Negrea, Dukelsky, Johnson, 2012 | Quartet operator A+ = 2 G1+ G-1+ - (G0+)^2 (Eq. 5), condensate (A+)^nq|0>, expands as sum_k (-1)^(nq-k) C(nq,k) 2^k (G1+G-1+)^k (G0+)^(2(nq-k)) (Eq. 6, p.4). Correlation energies vs exact shell model, sd/fp/gds valence spaces: quartet errors 0.03-1.0 %, pair-only PBCS1 5.8-8.9 %, PBCS0 12-20 % (Table I p.7, e.g. 24Mg exact 14.460 MeV, QCM 14.436, PBCS1 13.250). Isospin-symmetric exact SO(5) for equal-strength pairing. | 4 | CONTEXT-ONLY | Would need a QOU valence-space Hamiltonian; the paper gives correlation energies of a pairing force in a truncated valence space above 16O/40Ca/100Sn, not binding energies. | bib only (`sandulescu-negrea-dukelsky-johnson2012`). |
| 1301.3278v1.pdf | *Efficient method for quantum-number projection and its application to tetrahedral nuclear states*, Tagami, Shimizu, Dudek, 2013 (6 pp.) | Projection algorithm for general HFB states; spectra of 108,110Zr tetrahedral rotor; large rotational spectra for alpha_32 >= 0.25, transitional for 0.1-0.2; characteristic 0+, 3-, 4+, 6+- sequence (Fig. 3). | 7 (context) | CONTEXT-ONLY | Spectroscopy method; no binding numbers. | bib only (`tagami-shimizu-dudek2013`). |
| 1410.6540v1.pdf | *Tetrahedral symmetry in Zr nuclei: low-energy excitations with Gogny interaction*, Tagami, Shimizu, Dudek, 2014 | 80Zr(Z=N=40), 96Zr(N=56), 110Zr(N=70) as doubly tetrahedral-magic; angular-momentum projection lowers tetrahedral/octupole minima by about 10 MeV or more; large single-particle gaps at Z=N=40 (p.~9), smaller at N=56, large at N=70; Td irreps give degeneracies 4 or 2 regardless of Q32. | 7 (context) | CONTEXT-ONLY | Same as above. Useful caveat: the projection correlation energy (about 10 MeV) is of the same order as binding differences one would want to test, so mean-field-only tetrahedral gaps are not a reliable magnitude. | bib only (`tagami-shimizu2014-zr`). |
| 2606.17728v1.pdf | *Mass Probe of Tetrahedral Symmetry in Atomic Nuclei*, F. F. Xu, P. W. Zhao, Jun 2026 | Defines double and triple pn binding differences from total energies E (negative): dVpn(Z,N) = -1/4 [E(Z,N) - E(Z,N-2) - E(Z-2,N) + E(Z-2,N-2)] (Eq. 5); dVpn^(3)(Z,N) = dVpn(Z,N) - dVpn(Z,N+2) (Eq. 6). AME2020 values for even-even 80-90Zr: dV^(3) = 0.99 MeV at N=40, -0.19 at N=42, about 0.05 at N=44, 0.01-0.05 for N=44-50 (p.6). Relativistic DFT on a 3D lattice, PC-PK1, no adjustable parameters, reproduces this only if tetrahedral deformation alpha_32 is allowed (minimum a32 = 0.14, energy gain 0.84 MeV, 76Sr prolate beta=0.49 with gain 2.84 MeV; Figs. 1-2). With quadrupole-only or spherical shapes the peak vanishes. Notes that 78Zr needs the unmeasured 76Zr mass. | 6, 7, 2 | PARTIAL (a fit-free comparison observable and a concrete shell/pn-binding target) | Needs the model B_pred on Z=36-40, N=36-46 (Sr, Zr, Kr region). Observable is a pure finite difference (generic additive group; Lean lemma easy). Mechanism claim (tetrahedral minimum) is DFT, not usable in proofs. | bib only (`xu-zhao2026-tetrahedral-mass`). dVpn itself not in the corpus (grep `delta V_pn` / `dV_pn`: 0 hits); the corpus uses the three-point odd-even filter instead. |
| 1407.0510v1.pdf | *Bound clusters on top of doubly magic nuclei*, Roepke, Schuck, Zhou, Funaki, Horiuchi, Ren, Tohsaki, Xu, Yamada, 2014 | Effective alpha equation for alpha on a 208Pb core (212Po); alpha dissolves by Pauli blocking at baryon density about n0/5 (n0 about 0.15 fm^-3), unlike pairing which survives above n0; preformation amplitude about 30 % (intro p.3); THSR-type wave function. | 4 (context) | CONTEXT-ONLY | Decay physics; no ground-state binding. | bib only (`ropke-et-al2014-bound-clusters`). |
| 1912.01151v1.pdf | *Alpha decay to doubly magic core in quartetting wave function approach*, Yang et al., 2019 | Preformation probabilities P_alpha: 104Te 0.7235, 102Te 0.3718, 102Sn 0.0551, 210Pb 0.0176, 210Po 0.0137, 212Po 0.1045 (Table II, p.13); sudden jump across N=126; "striking shell effects at 50, 82, 126" using the same NN interaction. Critical density rho_c = 0.2917 fm^-3 used as alpha-dissolution criterion (p.3; compare Roepke's n0/5, inconsistent statements, I did not resolve which is baryon vs nucleon density). | 7 (context) | CONTEXT-ONLY | Shell effect on alpha formation, not on B. | bib only (`yang-et-al2019-alpha-doubly-magic`). |
| 1605.08916v1.pdf | *Alpha decay as a probe for the structure of neutron-deficient nuclei*, C. Qi, review 2016 | Pairing-gap definition from binding energies: Delta_n(Z,N) = 1/2 [B(Z,N) + B(Z,N-2) - 2B(Z,N-1)] (Eq. 7, p.6); alpha formation amplitude proportional to the product of proton and neutron pairing gaps; formation probability tracks Delta_n and drops to its minimum at N=126, jumps after it (Fig. 2). | 4, 7 (context) | CONTEXT-ONLY | The data-side observable (Delta_n) is already used in the corpus (3-point filter, `docs/audits/2026-12-05-light-band-oes-smooth-curvature.md`, which shows it is contaminated by smooth curvature, so a pairing size cannot be read off from it). | bib only (`qi2016-alpha-probe`). |
| 2003.00859v1.pdf | *The single-particle unit for alpha decay*, Qi, Liotta, Wyss, 2020 | Weisskopf-like unit for alpha formation amplitude (Eqs. 1-7, constant radial function inside radius R, C = 1/sqrt(R)); compares to extracted amplitudes. | none | IRRELEVANT to binding (decay amplitude definition) | n/a | bib + backlog listing only (`qi-liotta-wyss2020-single-particle-unit`). |
| 1501.04017v1.pdf | *Four-body correlations in nuclei*, Sambataro, Sandulescu, 2015 | Low-lying spectra of A=24 chain and 92Pd from quartets with isospin T=0,1,2 built from 20Ne/20F/20O; 24Mg, 28Si g.s. dominated by T=0 J=0 quartets. | 4 (context) | CONTEXT-ONLY | Spectroscopy in sd shell; no binding energies. | bib only (`sambataro-sandulescu2015-four-body`). |
| 1405.5633v1.pdf (extra) | *On the validity of the Geiger-Nuttall alpha-decay law and its microscopic basis*, Qi et al., 2014 | GN law is broken when log alpha-formation probability is not linear in N; 186Po off by about an order of magnitude. | none | IRRELEVANT | n/a | bib; `observations/alpha-decay-gamow-tunneling.md` cites Geiger-Nuttall (not this paper). |
| 1511.07584v1.pdf (extra) | *Alpha decay width of 212Po from a quartetting wave function approach*, Xu et al., 2015 | Preformation and width of 212Po using measured 208Pb density. | none | IRRELEVANT | n/a | bib only (`xu-et-al2015-po212`). |

Two further nuclear items in the folder are the family above; no other uploaded file is nuclear, atomic or particle physics proper (see Table B for edge cases).

## 2. Preregistered test proposals (NOT RUN; thresholds to be frozen by the owner before any run)

All are diagnostic only; AME2020 enters as the comparison column and never inside a proof. Nothing is fitted; any failure is reported, not tuned away. Wiring into production would need the compiled Lean classes named below.

### T1 (from 2606.17728; gaps 6, 7, 2): triple pn binding difference at Z=N=40

* Observable: with B positive, dVpn(Z,N) = (1/4)[B(Z,N) - B(Z,N-2) - B(Z-2,N) + B(Z-2,N-2)] (the paper's Eq. 5 with E = -B); dVpn^(3)(Z,N) = dVpn(Z,N) - dVpn(Z,N+2). Even-even Zr (Z=40), N = 40, 42, 44, ..., 50, from the production B_pred (strong plus Coulomb) and from AME2020.
* Prediction (stated from the model, before computing): the model's tetrahedral-fold staircase yields dVpn^(3)(40,40) > 0.5 MeV and dVpn^(3)(40,42) < 0, and |dVpn^(3)(40,N)| < 0.15 MeV for N = 44..50.
* Pass: all three conditions hold, and |model - AME| <= 0.3 MeV at N=40. Reference values from the paper (to be recomputed from AME2020 before freezing): +0.99, -0.19, about +0.05 MeV.
* Fail: any condition violated means the model has no N=Z=40 pn enhancement of this kind; record as scope-(a) negative (this construction alone). A pass does not claim tetrahedral deformation, only reproduction of the mass anomaly.
* Lean class needed to wire anything: `PnDoubleDifference` (second-difference identities over an additive commutative group; sorry-free generic lemma), plus a class carrying the model's B on the Z,N grid as hypothesis. Diagnostic run needs no class.

### T2 (from Cook 2011 and Conway-Sloane; gaps 1, 3): bond counts on the n-shell closures

* Observable: integer count E1(A) of first-neighbour pairs among the A sites occupied in (a) Cook's IPM-ordered FCC fill (Eqs. 14-16 of 1310.3338, 2-10 of 1101.4251) and (b) the production model's lattice structure, for A = 4, 16, 40 (N=Z closed n-shells, where Cook's structure is unique; Cook states the closures at 4, 16, 40 on p.6 of 1101.4251).
* Prediction: E1 agrees exactly (tolerance 0) for A = 4 (6, the tetrahedron), 16 and 40.
* Pass: equal at all three. Fail: report which A differs and by how much (the difference locates where the model's structure departs from an IPM-compatible filling).
* Lean class: finite decidable count of unit-distance pairs among a `Finset` of FCC points (`decide`/`native_decide` is NOT to be used; use `norm_num`/`simp` on explicit finite sets or a `Fintype` counting lemma). No measured value appears. A class `FccShellFill` (bijection with (n,j,m,s,i)) is needed before the count is allowed to enter any block.

### T3 (from Cook 2013; gaps 3, 6): which bond classes exist at each neighbour distance

* Observable: for the model's own lattice structures for A <= 40, tabulate counts of (like-isospin first neighbour, unlike first neighbour, like second neighbour, unlike second neighbour).
* Prediction taken from Cook's geometry (p.8-9): in the isospin-layered FCC arrangement, unlike (PN) pairs at second-neighbour distance number exactly 0 and like pairs at first-neighbour distance (PP1, NN1) are spin singlets.
* Pass: unlike second-neighbour count = 0 in every structure of the arrangement the model claims to use; Fail: any nonzero count means the model's isospin assignment is not the layered one and the isospin-bond-class audit (`2026-12-05-isospin-bond-classes.md`) must state which arrangement it uses. No energy involved; no coefficient from Table 5 or 6 may be used.

### T4 (from Qi 2016 and Sandulescu 2012; gap 4): NOT proposed

The papers give shell-model correlation energies in truncated valence spaces and pairing gaps from data. No preregistrable QOU observable follows without first deriving a pairing scale (gap 4 is a size problem, x29.7). The corpus's own audit shows Delta3 mixes pairing with curvature, so a naive Delta_n comparison is not a test of pairing.

## 3. Table B: other non-pure-math items in uploads (skimmed first page; all are context for geometry, networks or neighbouring physics)

| file | title / authors / year | one-line relevance to binding | verdict |
|---|---|---|---|
| Me220.pdf | Conway, Sloane, *Low-dimensional lattices VII: Coordination sequences*, Proc. R. Soc. A 1997 | FCC (A3) coordination sequence S(n) = 10n^2 + 2 (n>0), crystal-ball counts G(n); FCC has the smallest coordination sequence of all Barlow packings; clusters of sites within n bonds are polytopal (same shape as contact polytope). Closed-form site counts per neighbour shell: input for surface (gap 8) and heavy-nucleus site counts (gap 9), and for any shell-by-shell contact budget. | PARTIAL (pure combinatorics, derivable; check formula in the paper before use) |
| structure.pdf | Conway, Sloane, *The cell structures of certain lattices* (19 pp., scanned image only, no text layer) | Voronoi/Delaunay cells of A_n, D_n, E_n; for A3 the FCC cell decomposition into tetrahedra and octahedra. Relevant to the corpus's "octahedral cavities / tetrahedra" threads (gaps 1, 3). I read only the first page image. | CONTEXT-ONLY (not read beyond the title page) |
| conway-torquato-2006-packing-tiling-and-covering-with-tetrahedra.pdf | Conway, Torquato, PNAS 2006 | Tetrahedra cannot tile space; best known packings; conjecture that regular tetrahedron may pack less densely than spheres. Context for tetrahedral folding; no energies. | CONTEXT-ONLY |
| 0809.1775v3.pdf | van Meel, Frenkel, Charbonneau, *Geometrical frustration: 4d hard spheres*, 2008 | Frustration of polytetrahedral order; tetrahedron-based local order cannot tile 3D. Context for why the tetrahedral fold must "rebound". | CONTEXT-ONLY |
| 1001.0586v3.pdf | Chen, Engel, Glotzer, *Dense crystalline dimer packings of regular tetrahedra*, 2010 | Densest known tetrahedra packings (about 85.6 %). | CONTEXT-ONLY |
| 2604.12971v1.pdf | Niu, Kamien, *Variations on the three-sphere: Laves' labyrinth lopped*, 2026 | Labyrinth/cell structure on S3. | IRRELEVANT to binding |
| 1703.05793v2.pdf | Riane, David, *Laplacian on the Sierpinski tetrahedron*, 2017 | Fractal tetrahedral gasket. | IRRELEVANT |
| 1004.1435v1.pdf, 1108.2164v2.pdf | Guttmann, *Lattice Green functions in all dimensions*, 2010; Koutschan, *Lattice Green's functions of higher-dimensional FCC lattices*, 2013 | Walk generating functions on FCC; possible bearing on Coulomb site sums only if a lattice-Green-function form of the Coulomb term is wanted. | CONTEXT-ONLY |
| SER.pdf, 2511.10749v2.pdf, 2602.03763v1.pdf, 1103.3475v3.pdf, 1203.1256v1.pdf | Simplicial effective resistance (Duval et al.; Garcia-Redondo et al. 2025; Hudoba de Badyn-Summers 2026); Lam-Pylyavskyy electrical networks; Kenyon planar Laplacian | Already assigned in the backlog audit to the Coulomb c(A) electrical-network thread (gap 9 context). | CONTEXT-ONLY |
| 1301.1844v2.pdf, 1704.05621v2.pdf, 2505.22900v2.pdf, ccd.pdf | Chapoton q-Ehrhart; Kim-Song; Beck-Kunze; Beck-Robins | q-weighted lattice-point counts of polytopes: possible shell/surface point-count technology (gap 8) but no link shown to binding. | CONTEXT-ONLY |
| 0404617v2.pdf | Levin, Wen, *String-net condensation* | Topological phases from fusion categories; no binding. | IRRELEVANT |
| 0712.2456v4.pdf, 1101.2451v2.pdf, 1508.01166v2.pdf | Fluid/gravity; Navier-Stokes to Einstein; DEC Navier-Stokes | Fluid dynamics. | IRRELEVANT |
| 1503.06237v2.pdf | Holographic quantum error-correcting codes | none | IRRELEVANT |
| 1601.08181v3.pdf | Bloch, Kerr, Vanhove, sunset Feynman integral | QFT integral; no binding. | IRRELEVANT |
| 2010.12819v2.pdf | Grans-Samuelsson, Jacobsen, Saleur, Virasoro in spin chains | Temperley-Lieb spin chains; no nuclear link. | IRRELEVANT |
| 009117905000000341.pdf, Download (1).pdf, 1606.00639v2.pdf, 1703.10007v5.pdf, 2305.16769v3.pdf | Exclusion processes / interacting particle systems (Bramson, Liggett, Mountford, Balazs, Swart, Adams) | Probability. | IRRELEVANT |
| WHO_SMART_Guidelines_brochure_A4.pdf | WHO SMART Guidelines brochure | Unrelated to physics. | IRRELEVANT |
| ws18-s3-backup.patch | git patch, not a PDF (diff touching `docs/audits/transcendental-boundary-baseline.json`) | Not literature. Looks like a stray work-in-progress patch; flag to owner. I did not apply it. | IRRELEVANT / housekeeping |

## 4. Table C: pure-math uploads (compact; relevance to binding "none" unless stated)

| file | title (short) | relevance |
|---|---|---|
| 0006227v3 | Beliakova-Blanchet, modular categories of types B,C,D | none |
| 0101270v1, fulltext (5), pfmw-coh130826, 1404.6718v1, caf-with-corr, 1111.0931v2 | Lewis-Zagier / Bruggeman et al. Maass period functions, cohomology, cotangent sums | none |
| 0105047v2, pltop, zeemanpl, gtm-1999-02-016p, Cairns1951_193, S0002-9939-1951-0046635-9, S0002-9904-1960-10400-4, hales3, tverberg, 3M, 0207158v1, rolfsen | PL topology, Schoenflies/Jordan, 3-manifolds, knot tables (Rolfsen), triangulations | none (rolfsen: knot tables, only for the knot-identification side) |
| 0206171v2, 0503120v2, 9804099v3, 1812.07690v1 | q-zeta values, q-analogues of zeta, Nahm sums | none |
| 0208154v2 | Lusztig, Hecke algebras with unequal parameters | none (Hecke tools for the trace side) |
| 0209324v1, 10.2977-prims-1145475444 | Habiro, cyclotomic completions of polynomial rings | none |
| 0305113v3, 0611399v4 | 6j symbols for Uq(sl2), volume conjecture | none |
| 0311245v7, 1102.4148v4, 1107.5588v2 | Cluster ensembles/dilogarithm, quantum dilogarithm identities, dimers and cluster integrable systems | none |
| 0503226v3, 1201.6593v2, 1006.3501v5, turaev5 (Turaev, Quantum invariants of knots and 3-manifolds, 605 pp.), dis (Gromada), 2111.10911v2, 1912.09457v3 | Modular tensor categories, TQFT, compact matrix quantum groups, subproduct systems, negligible morphisms | none |
| 0509252v2, weylweb, 0509530v2, 1409.0902v1, 2208.04296v1, 1504.05069v3, 9803114v1 | q-Schur/Cherednik, Weyl reciprocity, module categories, affine Hecke cocenters, partial Temperley-Lieb, web categories, Hecke modular categories | none |
| 0602199v1, 0608694v1, 0806.0901v3 | q-tetrahedron algebra | none |
| 0704.1313v1 | Mutant knots and intersection graphs | none |
| 0801.0129v3, 0911.3693v1, 9709006v1, 9801015v1, 1208.1586v4, 1302.6298v3, 1411.7824v1, 1606.01978v2, 2103.01105v2, 2211.10702v2, 2310.14493v1, 2512.22004v1 | Tetrahedron / 3D reflection equation, PBW bases, quantized coordinate rings | none |
| 0809.1564v2 | Manin, cyclotomy and analytic geometry over F1 | none |
| 0809.5123v1 | Root polytopes and growth series of root lattices | none direct; shell counts of root lattices (A3 = FCC) overlap with Me220 |
| 1206.6004v2 | Bring's curve period matrix | none |
| 1402.2323v1, 1403.7482v1, 1501.00855v1 | Hyperbolic/deformed loop gravity, closure constraints for hyperbolic tetrahedra | none |
| 1404.1354v2 | Kenyon-Pemantle principal minors, rhombus tilings | none |
| 1912.01151 etc. (see Table A) | | |
| 2002.00635v2 | Generalized Fishburn numbers and torus knots | none |
| 2006.13771v1, 2310.18423v2, 9811068v1, 2606.09096v4 | Connes (-Consani-Moscovici), Suzuki: trace formula, Weil positivity, prolate operators | none |
| 2111.06645v3, 2304.09377v2, 2412.04241v2, 2510.04782v2 | Garoufalidis-Zagier knots and q-series; Habiro ring of a number field; q-Hodge over Habiro ring | none |
| 2302.02540v3 | LP bounds for hyperbolic surfaces | none |
| 1301.1844v2 etc. | see Table B | |
| UtBook, fulltext (2), (3), (4), Download (2), znsl2505 (x3), SEDP_1973-1974____A21_0, sm_3354_refs_eng, S... | Zagier modular forms and quantum modular forms; Lawrence-Zagier; Mayer, Selberg zeta; Lax-Phillips; Faddeev-Pavlov; Manin parabolic forms | none |
| CoxLittleSchenckJan2010 | Toric varieties | none |

## 5. What could not be read, caveats

* `structure.pdf` is scanned images only (19 pages, no text layer); I viewed the first page image (Conway-Sloane "The Cell Structures of Certain Lattices") and did not OCR further. Its tetrahedron/octahedron decomposition of A3 is claimed from the abstract and title, not verified in the text.
* `turaev5.pdf` (605 pp.) was identified from the copyright page only.
* The Me220 formula S(n) = 10n^2 + 2 was read in the text extraction (line context "S'(n) = G'(n) - G'(n-1) = 10n^2 + 2 = S(n)", in the discussion of three-dimensional Barlow packings), but I did not verify page number or hypotheses; check before citing.
* Cook 2013 Table 2 (the IPM fill order of subshells) did not extract as readable text; T2 therefore uses only the n-shell closure sizes 4, 16, 40 given in running text, not the full fill order.
* I did not access arxiv.org or any web source; every statement above is from the uploaded PDFs and the repo. The uploaded Xu-Zhao paper is dated 16 Jun 2026; I take its numbers as stated and did not check AME2020.
* I did not run any computation, any test, or any Lean.
* The Roepke density (n0/5, n0 about 0.15 fm^-3) and the Yang et al. critical density (0.2917 fm^-3) differ in what appears to be density type or definition; I did not resolve this and neither is suggested for use.

## 6. Notes for the owner (corpus hygiene)

1. `docs/audits/2026-12-05-strong-volume-deficit-map.md` line 15 cites "Cook, arXiv 1101.4478"; the Cook paper in uploads and bibliography is 1101.4251 (and `docs/external/2026-12-04-qehrhart-crystals-tetrahedra-intake.md` lists 1101.4478 as Garai 2011, wanted but not uploaded). Probable citation id slip.
2. Per owner ruling 2026-12-04 (light ingest, no full text for non-open-licensed material): the arXiv papers here are in `uploads/` and have bibliography entries noting "library/<id> text withheld"; I copied nothing.
3. Existing prior art relevant to each gap before using any of the above: `2026-12-04-tetra-fold-magic-shell.md` (tetrahedral folding), `2026-12-05-isospin-bond-classes.md`, `2026-12-05-light-band-oes-smooth-curvature.md` (pairing filter caveat), `2026-12-04-pauli-ladder-asymmetry-and-odd-even.md`.
4. Anti-fit reminder: Cook's regression numbers (2.733, 2.697, -1.172, 0.592, Tables 5-6) are fitted to the data and chosen structures partly used B; do not quote them as predictions or wire them.
