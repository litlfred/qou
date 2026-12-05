# Library re-review for gap closure (2026-12-05)

Issue litlfred/qou#12194. Extends [`2026-12-05-literature-and-gaps-table.md`](2026-12-05-literature-and-gaps-table.md) (PR 12188) to documents already in `library/`.

## Scope and depth (read this first)

- Population: 204 of the 918 ingested documents whose title/abstract keywords match binding, beta, mass or Coulomb (inventory CSV `gap_tags_keyword`) and which no earlier 2026-12-05 audit names. The other 714 are untagged or math-only and were **not** reviewed here; 28 tag-matched ones were read by earlier audits.
- Method: 8 disjoint slices (25 or 26 documents), one reader each, ranked for closure value: does the paper state a **derivation rule, not a fit**, for a missing quantity.
- **Depth is partial for nearly every document.** The slices are 2 to 7 MB of text each. Readers read abstracts, introductions, section lists and keyword-targeted passages; only about ten documents were read in full (named below). "None" therefore means "does not give, at the depth read", never "excluded" (scope a). Deep-read misses are possible, especially in the long documents.
- Nothing was run except where a row says so; no model number changed. Any empirical value cited is comparison only. No Coulomb number is used here; where a source's Coulomb term would be used, name its column (corpus `coulomb_energy_mev` vs lattice `coul_beta_MeV`).

## Result

**No library document in the reviewed set states a derivation rule that closes an open gap.** Candidates by role:

| Role | Documents | Bears on |
|---|---|---|
| requirement (pure-math ceiling, preregistered arithmetic check) | `arxiv-1210.5756v1` Bezdek–Reid contact graphs (read in full; touching pairs < 6n − 0.926 n^(2/3), triplets ≤ 25n/3, quadruples ≤ 11n/4); `9-81` Kamei edge-weight feasibility LP; `arxiv-math-0110009v3` Cohn–Elkies bounds | contact budget, edge share |
| requirement (scale) | `arxiv-math-9301212v1` Möbius energy: scale-invariant, so cannot fix bond length d without an external scale | bond length d |
| requirement (weak vertex form) | `jensen-nenciu2006b` golden-rule rate form | beta, weak vertex |
| tool (inference only; paper never mentions Coulomb) | `arxiv-1004.1435v1` fcc lattice Green functions | heavy Coulomb site sums |
| comparator (empirical, comparison boundary only) | `lattice2021-543` (M_n−M_p = 1.73(69) MeV; QED −1.16(25), QCD 3.10(59)), `arxiv-1508.06401v2`, `cd2018-045` / `s10052-020-08615-2` (Cottingham QED part), `arxiv-1206.3156v2`, `np-b250-1985-465`, `arxiv-nucl-th-0006014v1`, `arxiv-nucl-th-0103005v2`, `arxiv-2207.07246v2`, `kondev-2021`, `arxiv-hep-ph-9511320v1`, `klein-…lattice-effective-field-theory` | beta Q_β QED part, binding, Coulomb |

The Q_β factor 2.236, m_e, m_s/m̂, pairing, shell gaps and surface term: nothing new beyond the 12188 table. Extraction defects: `arxiv-math-0005296v1` has front matter and references only; `s10052-023-11923-y-a` duplicates `arxiv-2306.13098v2`.

Preregistered checks (stated before any run, none run): see the per-slice tables. Two of substance, both pure arithmetic on model counts: (1) every nucleus's model contact count stays under the Bezdek–Reid ceilings above; (2) Möbius energy is dilation-invariant, hence any d derived from it needs a named scale.

## Per-document tables (one row per document; read depth in each row)

### Slice 0

# Slice s0 review (26 documents)

Read-depth caveat: ~2.2 MB of text in the slice. I read section lists, introductions/abstracts/conclusions and keyword-targeted passages (mass, charge, beta, Coulomb, binding, shell, contact/kissing) for every document; I did NOT read every section in full. "partial" below says what was read.

## Closure-candidates

None. No document in this slice states a derivation rule (as opposed to a fit, empirical formula or numerical result) for a missing quantity (edge share, pairing, shell gaps, bond length d, contact budget, surface term, Q_beta factor 2.236, weak-vertex placement, electron mass origin, m_s/m_hat, m_mu, baryon octet, mirror displacement, heavy Coulomb site sums) that I could find. Weakest leads (context only, not candidates): arxiv-1910.09966v1 s5 (charge spectrum) and 1803.02202v2 / furey-2018 (braid/division-algebra state counting); both give charge/generation structure, not mass or binding.

## Table

| doc_id | title (short) | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| arxiv-1910.09966v1 | Braids, 3-manifolds, elementary particles | partial: intro, sec 4-5 headings, charge spectrum, conclusions | mass, beta | Charge as Dehn twist of knot-complement boundary; conclusion states it does not give masses ("What is mass?" left open). Does not give a mass or beta rule. | context | none |
| arxiv-1803.02202v2 | Braids, normed division algebras, SM symmetries | partial: intro, sec 2, 4-6 headings, discussion | mass, beta | Braid-group representations on minimal left ideals; does not give mass or Q_beta rule. | context | none |
| arxiv-q-alg-9601025v2 | Hyperbolic volume from quantum dilogarithm | partial: intro, summary, 4_1 section | mass (Vol(4_1)) | Kashaev-invariant volume limit for 4_1; already the corpus's Vol(4_1) source. Does not give a new quantity. | context | none |
| arxiv-0709.3157v1 | Chiral Lagrangians with tensor sources | partial: intro, conclusions | mass | Chiral EFT building blocks; does not give m_s/m_hat or beta factor. | none | none |
| arxiv-0911.3693v1 | Quantum geometry of 3D lattices | partial: intro, tetrahedron-equation sections | Coulomb (lattice sums) | Circular-lattice quantisation, tetrahedron equation; does not give lattice Coulomb site sums. | context | none |
| arxiv-1211.1812v5 | Presheaves of superselection structures | partial: intro, conclusions | none | Gauge-bundle/superselection formalism; does not bear on listed gaps. | none | none |
| arxiv-1704.06561v2 | Isospin-breaking corrections, twisted-mass | partial: intro, EM/strong IB sections headings | mass (m_d-m_u), Coulomb | Lattice values for EM and strong IB splittings; numerical results only. | comparator (meson mass splittings; not a nuclear Coulomb column) | none |
| arxiv-2311.02632v2 | Laplacian on Fricke-Macbeath surface | partial: intro, headings | none | Spectral geometry of a Hurwitz surface; does not bear. | none | none |
| arxiv-math-0006057v2 | Finite quantum groupoids | partial: definitions, Temperley-Lieb examples, headings | beta (weak vertex structure, algebraic) | Weak Hopf algebra / TL examples; algebraic context for a vertex placement statement, but gives no rule locating the weak vertex. | context | none |
| arxiv-nucl-th-0103005v2 | GFMC light p-shell nuclei (Pieper-Wiringa) | partial: intro, s-shell table, energy results | binding, light nuclei, shell/spin-orbit | AV18/UIX GFMC binding energies A<=10 and the need for a 3N term; numerical results, no derivation rule. | comparator (binding light nuclei, comparison only) | none |
| s10052-023-11923-y-a | Three generations from sedenions (duplicate of arxiv-2306.13098v2) | partial: abstract, intro, sec 5 headings | mass (generations), baryon octet | Algebraic generation counting with S3; does not give masses. | context | none |
| 9-81 | Singular Euclidean structures, weighted edges (Kamei) | partial: abstract, intro, theorem statements | contact budget / edge share (LP on edge weights) | Rivin-type LP condition: edge weights admit angle assignment (face angle sum = pi). A mathematical feasibility criterion on weighted edges; does not give the weights. | requirement (possible tool for an edge-weight feasibility statement; not a closure) | If a QOU edge-weight assignment on a 2-complex is stated, then Kamei's feasibility inequalities must hold for it; criterion: LP feasible iff every facet's angle sum = pi admits a solution. Not run. |
| arxiv-0811.1338v1 | Modern theory of nuclear forces | partial: front pages, table of contents, keyword grep (320 kB, page-split) | binding, shell, spin-orbit | EFT review of NN/3N forces; empirical/EFT, not a derivation rule within the QOU model. | comparator | none |
| arxiv-1011.1343v1 | Chiral symmetry, nuclear forces and all that | partial: headings, intro | binding | Retrospective; none. | none | none |
| arxiv-1202.0461v1 | Double-degenerate mergers, magnetic white dwarfs | partial: intro, summary | beta | Astrophysics; does not bear. | none | none |
| arxiv-1211.7094v2 | Spin coherence time ~1 s | partial: page 1 | mass | Does not bear. | none | none |
| arxiv-1602.04574v2 | Multispecies TAZRP II: tetrahedron eq. | partial: intro, 3D R-operator headings | Coulomb (lattice) | Stochastic process / 3D R-operator; does not bear on Coulomb sums. | none | none |
| arxiv-2007.15570v1 | QMC-based intranuclear cascades | partial: intro, headings | binding | Cascade MC; uses GFMC nuclear configurations; does not give binding rules. | none | none |
| arxiv-2212.04436v1 | Neutron star matter, neural-network states | partial: first pages | beta | Dilute neutron matter energies; numerical, not beta-factor. | none | none |
| arxiv-2604.05244v1 | Edge universality in Floquet sidebands | partial: intro, headings | beta (keyword false-hit) | Floquet RMT edge kernels; does not bear. | none | none |
| arxiv-hep-ph-0702263v1 | Chiral low-energy constants | partial: intro, headings | beta, mass | Review of LEC values incl. electromagnetic and weak sector; empirical constants. | comparator | none |
| arxiv-math-0110009v3 | Sphere packing LP bounds (Cohn-Elkies) | partial: abstract, intro, kissing mentions | contact budget, bond length d | Linear-programming upper bounds on sphere-packing density / kissing numbers. A mathematical bound on contact counts, not a rule determining the QOU contact budget. | requirement (mathematical bound a contact-budget statement can be checked against) | If QOU states a contact count k per site in dimension n, then k must not exceed the known kissing-number bound for n (criterion written before checking). Not run. |
| arxiv-math-9805116v3 | Weak Hopf algebras I | partial: headings, integral theory intro | beta (weak vertex, algebraic) | Integral theory and C*-structure of weak Hopf algebras; no rule placing a weak vertex. | context | none |
| arxiv-nucl-th-0409040v2 | Triton-alpha binding correlation (Tjon line) | partial: abstract, body intro, results | binding, light nuclei | Effective-field-theory correlation of B(3H) and B(4He) with a 3N-parameter; empirical fit-based. | comparator | none |
| furey-2018-epjc-78-375 | SU(3)xSU(2)xU(1) from division-algebraic ladder operators | partial: abstract, SU(5) summary, headings | mass (generations) | One generation of states from ladder operators; does not give mass. | context | none |
| physrevd111094513 | Lattice QCD Compton amplitude subtraction function | partial: abstract, headings | Coulomb (keyword), mass | Lattice QCD nucleon structure; does not bear on nuclear Coulomb columns. | none | none |

### Slice 1

# Slice s1 review

## Closure-candidates

None found. No document read states a derivation rule for an open-gap quantity in an implementable form.

**Read depth caveat:** about 2.9 MB over 26 documents; only s00601 was read in full. Others were read by brief, section lists and targeted keyword greps (partial). 'none' means 'does not give' on the parts read, not an exclusion.

| doc_id | title | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| symmetry-04-00039-v3 | Knots on a Torus (Hecke-free knot particle model) | partial: intro, beta-decay examples (7.3), mass passages by grep | beta, mass | Qualitative neutron-decay diagrams (Figs 38-39) and octet matrix; no equation giving a mass value or Q_beta factor | context | - |
| arxiv-2010.12819v2 | Virasoro action in spin chains I | partial: briefs/grep | - | Does not give a nuclear or mass quantity; Temperley-Lieb/Hecke-type lattice algebra only | none | - |
| s10052-020-08615-2 | Compton sum rule, p-n mass difference (Cottingham) | partial: intro, section list, summary of method | beta (QED part), mass | Cottingham-type sum rule fixing the subtraction function from cross-section data; the elastic/inelastic split is data-driven. Does not give a derivation rule implementable in the Hecke model | comparator (QED part of n-p mass difference; comparison only) | If used: record published elastic and subtraction values as comparison columns only; no model claim made. |
| arxiv-0801.0129v3 | Quantum geometry of 3D lattices | partial: brief, grep | Coulomb (lattice sums) | Does not give a Coulomb/Madelung sum rule; angle consistency relations on quadrilateral lattices | none | - |
| arxiv-1001.2933v4 | Analytic continuation of Chern-Simons | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-1304.2934v4 | Mod-phi convergence I | partial: brief, grep | - | Does not give a quantity for the open gaps | none | - |
| arxiv-1808.08110v1 | Exceptional quantum geometry and particle physics II | partial: brief, grep | mass (generations) | Jordan-algebra J3(O) particle-content proposal; does not give a derivation rule for m_e or m_mu that was identified in the parts read | context | - |
| arxiv-2506.10206v2 | Analytic dilogarithm identities | partial: brief, grep | math support (volume/Bloch) | Beta-integral proofs of dilogarithm identities; usable as a citation for dilog relations, does not touch a physical gap | context | - |
| arxiv-math-0008027v1 | math/0008027 (GT) | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-q-alg-9504015v2 | Witten invariants of rational homology spheres | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| 0110001v3 | Geometric interpretation of Milnor triple linking | partial: brief | - | Linking-number geometry; does not give a binding-budget rule | none | - |
| 90-1-219 | Quaternions and non-commutative geometry | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-0901.1612v1 | Triple linking numbers, Hopf invariants | partial: brief | - | Integral formulas for triple linking; does not give a binding rule | none | - |
| arxiv-1012.4941v2 | Algorithms for symmetric LP/IP | partial: brief | - | Symmetric-LP algorithms; tooling only for the LP/SDP selection | context | - |
| arxiv-1202.4698v3 | 6j symbols, modular double | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-1307.6697v2 | Representations of pi_1 of 3-manifolds | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-1606.01832v3 | Flatness and completion revisited | partial: brief | - | Algebra only; does not touch the gaps | none | - |
| arxiv-2008.09788v2 | Nonstandard analysis, deformation quantization | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-2302.02540v3 | LP bounds for hyperbolic surfaces | partial: brief | - | LP-bound technique; context for LP duals only | context | - |
| arxiv-2605.15740v1 | Bailey pairs, Eichler integrals, WRT | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-hep-ph-9302246v1 | Massive spin-1 chiral Lagrangian from extended NJL | partial: setup, parameter list | mass (baryon/meson) | Couplings as functions of g_A, M_Q, Lambda_chi (fitted inputs); does not give a derivation rule for m_s/m_hat | comparator | - |
| arxiv-math-0209324v1 | math/0209324 (AC) | partial: brief | - | Does not give a quantity for the open gaps | none | - |
| arxiv-math-9808030v1 | Plancherel measure on E_q(2) | partial: brief | - | Plancherel measure for a q-group; relation to the model's Plancherel weights not examined | context | - |
| arxiv-nucl-th-0507033v2 | Virial EOS of low-density nuclear matter | partial: intro, b_nuc, conclusion | binding (light nuclei, alpha) | Second virial coefficient from binding energies and phase shifts (bound-state term e^{E_d/T}); uses experimental E_d, E_alpha as inputs | comparator | - |
| helicity03mmj | Geometry of higher helicities | partial: brief | - | Helicity/Hopf-Novikov via Brownian ergodic theorem; relevant only to linking-integral context | context | - |
| s00601-022-01745-1 | Weinberg 30 years intro | full (2 pages) | binding | Editorial overview of chiral EFT nuclear forces; no equation | context | - |

### Slice 2

# Slice 2 review (26 documents)

Depth statement: the slice is about 2.3 MB of text. Full reading was not feasible. Each row says what was read. "Partial" = opening/abstract sections plus keyword-targeted passages (Hecke, shell, spin-orbit, Coulomb, mirror, muon, neutron mass). Verdicts use scope-(a) wording: "does not give" means not found in the parts read.

## Closure-candidates
None. No document in this slice states a derivation rule, implementable as a mathematical statement, for any missing quantity (edge share, pairing, shell gaps, bond length d, contact budget, surface term, Q_beta factor 2.236, weak-vertex placement, electron mass origin, m_s/m_hat, m_mu, octet, mirror displacement, heavy Coulomb sums).

Nearest to a requirement (not closure): cd2018-045 (Cottingham formula, eq. 1.1). It is the standard decomposition of the n-p mass splitting into a QED part and a quark-mass part. It could serve as a comparator column when the Coulomb/electromagnetic part of the n-p splitting is quoted. It is not a derivation from the Hecke model, needs a modelled subtraction function, and depends on empirical form factors.

## Table

| doc_id | title (short) | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| symmetry-11-01298 | Braids, 3-manifolds, elementary particles | partial: intro, charge-spectrum sec 016, conclusions sec 021 | mass (electron/muon), beta | Charge spectrum {0, +-e/3, +-2e/3, +-e} from framing/signature (eq. 22), one generation; conclusions say mass is an open point. Does not give an electron or muon mass rule. | context | none |
| arxiv-2101.10016v16 | Unitary coboundary weak quasi-Hopf algebras in KLF theorem | partial: Hecke-algebra passages (H_n(q_C) from g_i relations, twist/categorical left inverse) | none direct | Hecke-algebra representations from a sl_N,l category at root of unity q_C; categorical background for the Hecke model. Does not give a binding/mass quantity. | context | none |
| 0306345v1 | Skein-theoretical derivation of Habiro formulas (Masbaum) | partial: intro, skein formulas for omega_+/- | beta/Coulomb tags spurious | Skein proofs of Habiro's formulas for the twist element omega; relevant to Habiro-element machinery, not to a missing physical quantity. | context | none |
| arxiv-0805.1447v2 | Braid ordering and geometry of closed braids | partial: intro | none | Dehornoy ordering and braid moves; does not give anything on a gap quantity. | none | none |
| arxiv-1002.0126v1 | Introduction to the Volume Conjecture | partial: intro | none | Survey of the volume conjecture (colored Jones and hyperbolic volume); background to the Vol(4_1)-based m_mu/m_e relation. Does not give a rule for m_mu itself. | context | none |
| arxiv-1305.7175v4 | Nonlinear traces (Ben-Zvi, Nadler) | partial: intro, summary theorem | none | Trace/character formulas in derived geometry; Hecke mention only as example. | none | none |
| arxiv-1901.01312v1 | Braided fermions from Hurwitz algebras | partial: intro, Hurwitz algebras, helon model headings | mass, beta tags | Structural match between 3-strand ribbon braids and C(x)O minimal ideals; charge structure (sec 6.1) and three generations (6.3). Does not give a mass or weak-vertex rule. | context | none |
| arxiv-2510.21576v1 | Relativistic corrections, lepton-nucleus scattering (STA) | partial: abstract, intro, keyword hits (spin-orbit, shell) | binding, beta tags | Lepton scattering on 3He/4He with ab-initio currents; comparator data for nucleon response only. Does not give binding rules. | none | none |
| arxiv-math-0305423v3 | Stein's method and Plancherel measure of S_n | partial: intro | mass tag (Plancherel weights) | Normal approximation for Plancherel measure; relevant only to classical weight w_lambda(1) asymptotics. | context | none |
| cd2018-045 | Cottingham formula and EM part of p-n mass splitting (Walker-Loud) | full-ish: pages 1-3 read closely, rest skimmed | beta (neutron mass), mass | Eq. (1.1): QED shift of M_n - M_p from forward Compton amplitude with form factors G_E, G_M, structure functions and a subtraction function T_1(0,Q^2); Regge and interpolation models. Empirical inputs. Does not give a model-internal derivation. | comparator | none (empirical). If used as comparator: state beforehand that it is comparison only and not a proof input; EM share is quoted with its modelling uncertainty. |
| 0406276v1 | Gauss linking integral on S^3 and H^3 | partial: Theorem 1 | Coulomb tag (linking kernel) | Linking integrals with kernels (pi-alpha)cot alpha (S^3), csch alpha (H^3); Green-function kernel for linking number. Candidate for a mathematical Coulomb-like kernel on a hyperbolic complement; not a derived site sum and no heavy-nucleus statement. | context | none |
| 978-3-98547-562-9-volume-4-chapter-5483 | Floer cohomology, singularities, birational geometry | partial: intro | none | None for the gaps. | none | none |
| arxiv-0902.0350v1 | Revision of the proof of the Kepler conjecture | partial: intro | none | Sphere-packing proof; no bearing found. | none | none |
| arxiv-1101.2451v2 | From Navier-Stokes to Einstein | partial: intro | none | Fluid/gravity correspondence; no bearing found. | none | none |
| arxiv-1203.6041v2 | S and D-wave phase shifts, isospin-2 pi pi, lattice QCD | partial: abstract/intro | Coulomb tag spurious | Lattice phase shifts; comparator for hadron scattering only. | none | none |
| arxiv-1309.3313v1 | Hadron structure in ChPT | partial: intro | mass tag | Polarizabilities from relativistic ChPT; does not give octet mass rules. | none | none |
| arxiv-1704.01735v4 | Modular curves, invariant theory and E8 | partial: intro | none | None for the gaps. | none | none |
| arxiv-2102.00255v1 | Rigidity, residues and duality overview | partial: intro | none | None for the gaps. | none | none |
| arxiv-2308.16266v1 | Essential elements of nuclear binding via neural-network QMC (Gnech, Fore, Lovato) | partial: abstract, intro, methods (LO pionless EFT H, Coulomb between finite-size protons, R3 = 1.1 fm), shell/spin-orbit passages | binding (shell structure, light nuclei, spin-orbit) | Reports shell structure emerging from a Hamiltonian with no one-body spin-orbit term, binding up to A = 20 (A <= 40 for the SU(4) Hamiltonian cited). Fitted EFT with a tuned three-body regulator; comparator only. Its Coulomb is point-proton-with-finite-size, not a lattice coul_beta_MeV. | comparator | none |
| arxiv-2608.15898v1 | Hadronization effects in DIS event shapes | partial: sec with fig. 2 and eq. 8 | none | None for the gaps. | none | none |
| arxiv-hep-th-0001202v2 | Cohomology of renormalization: bigrading the Connes-Kreimer Hopf algebra | partial: intro | none | None for the gaps. | none | none |
| arxiv-math-0312084v1 | Noncommutative hypergeometry | partial: intro | none | Hecke mention only as context; no bearing found. | none | none |
| arxiv-math-9906120v3 | Discrete orthogonal polynomial ensembles and Plancherel measure | partial: abstract | mass tag | Plancherel measure as a limit of Meixner/Charlier ensembles; classical probability facts on partitions. | context | none |
| arxiv-nucl-th-0507064v2 | Virial equation of state of low-density neutron matter | partial: intro | beta tag spurious | Virial expansion with empirical phase shifts; comparator for neutron matter. | comparator | none |
| jensen-nenciu2006a | Fermi golden rule at thresholds, odd dimensions | partial: intro | beta tag (golden rule) | Golden-rule form for Schrodinger operators with threshold eigenvalue/resonance; background for decay rates, not for a Q_beta factor. | none | none |
| s40687-023-00400-3 | Twisted Neumann-Zagier matrices | partial: intro | Coulomb tag spurious | Neumann-Zagier data and twisted torsion for ideal triangulations; relevant to hyperbolic-volume machinery only. | context | none |

### Slice 3

# Slice s3 review (26 documents)

Read depth caveat: 3.0 MB of text. Every document was keyword-scanned in full (binding, beta, Coulomb, nucleon, muon, mass, Hecke, quantum group, generation, golden rule) and its introduction/abstract read. Full section-by-section reading was done only for 0806.3105 (Knots and Preons) and 0905.1873 (SRG), and partly for nucl-th/0610105. The rest are "partial" and the table says what was read.

## Closure-candidates

None. No document in this slice states a derivation rule, in implementable form, for edge share, pairing, shell gaps, bond length d, contact budget, surface term, the Q_beta factor 2.236 or its QED part, weak vertex placement, electron mass origin, m_s/m_hat, m_mu, the baryon octet, mirror displacement or heavy site sums. This is scope-(a): the slice "does not give" such a rule at the depth read.

Nearest to a gap (requirement/context only, not closure):
- arxiv-0806.3105v3 (Knots and Preons), Sec. 2 Eq. (2.7) with Table 1 and Eqs. (2.14)-(2.15): a charge/hypercharge assignment to trefoil SL_q(2) matrix elements D^{3/2}. It gives charge labels (Q = e(t3+t0)), not masses, Q_beta or binding. Comparator for the charge assignment only.
- arxiv-nucl-th-0610105v2 (four-body, large scattering length): universal correlation between three- and four-body binding energies (the Tjon-line type). Empirical/EFT comparator for light-nucleus binding; it is not a derivation from braid/Hecke data.

## Table

| doc_id | title (short) | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| arxiv-0904.1247v3 | Character theory of a complex group (Ben-Zvi, Nadler) | partial: intro + keyword scan (Hecke category) | none | Hecke category as 2-dualizable Calabi-Yau monoidal category; center/trace are Lusztig character sheaves. No nuclear/mass content. | context | none |
| arxiv-2607.03827v1 | Affine cellular algebras and asymptotic algebras | partial: intro + keyword scan | none (tagged beta/mass by keyword only; "weak" is "weakly") | Structure of affine Hecke / affine TL cellular algebras. Cellular background for the Hecke tower; no physical quantity. | context | none |
| 04procbryden | Some computations of Ohtsuki series | partial: whole text keyword-scanned, intro read | none | Ohtsuki series computations for knots. Not tied to a gap. | none | none |
| arxiv-0806.3105v3 | Knots and preons (Finkelstein) | full (all 6 sections, first 3 read in text, rest scanned) | mass (generations), charge | Eq. (2.7) assigns j=N/2, m=w/2, m'=(r+1)/2 to a trefoil; Table 1 reproduces Q_e = e(t3+t0) iff k=e/3. Gives charges and a preon table (a,b,c,d). Says nothing on mass origin, m_mu or the octet. A single constant k is fixed by matching charge. | comparator | none |
| arxiv-1010.4386v5 | Homology of completion and torsion | partial: scan (the 95 "weak" hits are "weakly") | none | Algebra (completion/torsion for modules). | none | none |
| arxiv-1404.0331v1 | Strong AJ conjecture, cables of torus knots | partial: scan | none | A-polynomial/AJ results. No physical content. | none | none |
| arxiv-2006.02042v1 | Strong AJ conjecture, figure-8 knot | partial: scan | none | AJ conjecture for 4_1. Background on Vol(4_1)-adjacent knot theory only. | none | none |
| arxiv-2601.15862v1 | Synthetic differential jet bundles are reduced | partial: scan | none | Synthetic differential geometry statement. | none | none |
| arxiv-math-0405126v1 | Asymptotics of colored Jones, torus knots | partial: scan | none | Colored-Jones asymptotics for torus knots. Math background for the trefoil/Hopf side. | context | none |
| gambaudo-ghys-braids-signatures-2005 | Braids and signatures | partial: scan, no physics terms found | none | Signature as quasi-morphism on braid groups; relation to Meyer cocycle. | context | none |
| 0510388v1 | Electrodynamics and Gauss linking integral on S^3, H^3 (DeTurck-Gluck) | partial: organisation/statements + scan (no "Coulomb" string; Green's operator and magnetic field) | Coulomb (heavy site sums) by keyword | Biot-Savart / Green's-operator formulas on S^3 and H^3 (Part A). These are field integral formulas on curves, not a nuclear Coulomb energy. Column: neither corpus coulomb_energy_mev nor lattice coul_beta_MeV; no number. | requirement (link-integral formulas only if a link-energy statement is wanted) | none |
| agt-v7-n2-p13-s | Quantum hyperbolic geometry (Baseilhac-Benedetti) | partial: scan; "Hecke" hits are cross-refs | none | Quantum dilogarithm/6j-symbol machinery and Vol-type invariants. Does not give a mass or binding rule. | context | none |
| arxiv-0905.1873v2 | SRG evolution of nuclear many-body forces (Jurgenson et al.) | full (4 pages) | binding (light nuclei; 3-body/4-body forces) | Eq. (2): flow dH/dlambda = -(4/lambda^5)[[T,H],H]. Induced 4-body contribution to 4He is small; E(3H)=-8.473 MeV and E(4He)=-28.50 MeV from chi-EFT with fitted NNN. Fitted-force numbers; comparison only. | comparator | none |
| arxiv-1101.3374v1 | Pontryagin invariants / Milnor triple linking | partial: scan + intro | none | Integral formulas for Milnor mu(123). Could matter for triple-linking in a 3-body (Borromean) contact budget as a definition, but gives no value. | context | none |
| arxiv-1206.6004v2 | SIGMA (volume front matter/collection) | partial: scan, no matching terms | none | Not a single result. | none | none |
| arxiv-1504.00792v2 | Z-invariant massive Laplacian on isoradial graphs | partial: scan | none ("mass" is a Laplacian mass term, not particle mass) | Elliptic-function massive Laplacian on isoradial graphs; quantum-integrable lattice. Not a lattice Coulomb sum in the nuclear sense; no coul_beta_MeV link. | none | none |
| arxiv-1807.01453v2 | SM extension with flipped generations | partial: intro + keyword scan | mass (generation hierarchy) | New SU(2)_hid and extra fermion generations; free Yukawa parameters. Does not derive fermion masses. | comparator | none |
| arxiv-2104.01786v1 | Spin(11,3), particles and octonions | partial: intro + scan | mass (generations) | Embeds one SM generation in a real 64-dim Spin(11,3) spinor. Group-theoretic; no mass values. | context | none |
| arxiv-2403.00360v2 | Causal fermion systems and octonions | partial: intro + scan | mass (generations) | Dictionary between causal fermion systems and octonionic models. No mass derivation rule found by scan. | context | none |
| arxiv-gr-qc-0407051v2 | Black hole entropy from quantum geometry | partial: scan | none | Loop-quantum-gravity entropy counting. | none | none |
| arxiv-hep-th-9504111v1 | Discrete Heisenberg-Weyl group and modular group | partial: whole text scanned (12 kB) | none | Discrete HW group and SL(2,Z); background for a Weil representation. | none | none |
| arxiv-math-0508291v1 | Stein's method and random character ratios (Fulman) | partial: scan; Hecke hits minor | none | Normal approximation for character ratios of S_n. Possible background on Plancherel-measure fluctuation. | context | none |
| arxiv-math-9907032v1 | Combinatorial optimization in geometry | partial: scan | none | Survey on geometry optimization. | none | none |
| arxiv-nucl-th-0610105v2 | Universal properties of 4-body system, large scattering length | partial: intro + scan of binding-energy sections | binding (light nuclei, contact budget) | Universal correlation between 3-body and 4-body binding energies with a 3-body contact parameter L_3 (EFT, bosons). Needs a fitted L_3 input; not a derivation. | comparator | none |
| jensen-nenciu2006b | Fermi golden rule: degenerate eigenvalues | partial: scan (42 golden-rule hits) | beta (weak vertex rate) | Mathematical statement of the golden-rule decay rate for degenerate eigenvalues. Could give the rate-form for a weak vertex placement once a coupling is fixed; no Q_beta factor. | requirement | none |
| thurston | Geometry and Topology of Three-Manifolds | partial: scan of 128 sections (647 kB) | none (tagged Coulomb by keyword only) | Hyperbolic volume background (Vol(4_1), Dehn filling). No nuclear content. | context | none |

### Slice 4

# Slice 4 review (25 documents)

Read-depth caveat: about 3.5 MB of section text. I did NOT read every section fully. For each document I read the brief, the introduction/abstract, and keyword-grepped the full section text for gap terms (Coulomb, binding, beta, neutron/proton, shell, spin-orbit, mass, muon, Hecke). Depth is stated per row. Nothing was run.

## Closure-candidates
None found. No document in this slice states a derivation rule, implementable as a mathematical statement, for any open gap (binding edge share/pairing/shell/bond length/contact/surface; Q_beta factor 2.236 or weak vertex; electron mass/m_s/m_hat/m_mu/baryon octet; Coulomb mirror displacement or heavy site sums).

Closest to usable (requirement/context only, not closure):
- arxiv-0911.4494v2 (Jones-Ocneanu trace as equivariant cohomology on SL_n): structural reading of the Markov trace; does not give any gap quantity.
- klein-few-body-systems-in-lattice-effective-field-theory-the (sec-011 "Scattering theory for Coulomb forces", sec-034 results): a lattice-EFT comparator for how Coulomb is treated in few-body lattice calculations. Comparison only. If any number is used, name its column (corpus coulomb_energy_mev vs lattice coul_beta_MeV).

## Table

| doc_id | title | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| arxiv-0911.4494v2 | Geometry of Markov traces | partial: intro + Hecke keyword hits (45); theorem statement of intro | none directly (braid-hecke context) | Interprets the Jones-Ocneanu trace via equivariant cohomology of sheaves on SL_n / Hecke category; does not give any binding/beta/mass/Coulomb quantity | context | none |
| arxiv-hep-th-0703041v2 | Faddeev-Volkov solution of YBE | partial: intro, section list | none | Faddeev-Volkov model (q=e^{i pi b^2}) and discrete conformal symmetry; relevant to the Phi_q/modular double only as background | context | none |
| 104171-rmi-1408 | Octonions to composition superalgebras via tensor categories | partial: intro | none | Char-3 composition superalgebras; no gap content | none | none |
| arxiv-0808.2716v4 | Cusp areas of Farey manifolds | partial: intro + abstract | none (Vol/cusp geometry only) | Two-sided cusp-area estimates for punctured-torus bundles and 2-bridge link complements; does not give a bond-length d or contact rule | none | none |
| arxiv-1011.0679v2 | Arthur formula and affine Hecke algebras | partial: intro | none | Formula relating tempered affine-Hecke reps; Plancherel/spectral measure of Hecke algebras. Does not give a binding quantity | none | none |
| arxiv-1504.07260v3 | Fricke S-duality in CHL models | partial: intro + abstract | none | String-duality; does not give any gap quantity | none | none |
| arxiv-2012.12159v3 | Funk perspective on billiards, Mahler volume | partial: intro | none | Convex-geometry; does not give any gap quantity | none | none |
| arxiv-2605.20846v1 | TFTs and algebraic structures of the two-sphere | partial: intro | none | Presentations of S^2 bordisms in Cob(3); does not give any gap quantity | none | none |
| arxiv-math-0410233v4 | Cusp shapes under cone deformation | partial: intro | none | Hyperbolic cusp-shape deformation; does not give any gap quantity | none | none |
| kwiat-2024-jhepgc-elementary-fermions | Elementary fermions: strings, Planck constant, preons | partial: abstract + mass/proton/neutron keyword hits | mass (electron origin, baryon octet) | Heuristic model: fermion as two coupled real strings with coupling proportional to mass m; hbar derived from internal features. No mass spectrum derivation (no formula for m_e, m_mu, octet). Heuristic, not a mathematical derivation rule | context | none |
| 1-s20-s009731651830061x-main | Gog/Magog trapezoid constant terms | partial: abstract | none (beta tag is keyword noise) | Combinatorial enumeration; no gap content | none | none |
| alvarez-gaume-moore-vafa-1986-theta-functions-modular-invari | Theta functions, modular invariance, strings | partial: intro | none | Quillen-theorem / modular transformation of string quantities; background for modular-double objects only | none | none |
| arxiv-1001.2937v3 | Microscopic spectrum of Wilson Dirac operator | partial: abstract/intro (document has 2 sections) | none | chiral PT / RMT lattice spectral density; no mass rule for m_s/m_hat in the Hecke model | comparator | none |
| arxiv-1108.2164v2 | Lattice Green's functions, higher-D fcc | partial: intro | Coulomb (heavy site sums, only by keyword "lattice") | Computer-algebra LGFs for fcc lattices up to 6D; does not give a Coulomb site sum for the model's lattice | none | none |
| arxiv-1208.1663v2 | 3D index of ideal triangulation | partial: intro | none | DGG 3D index and angle structures; no gap content | none | none |
| arxiv-1506.04490v3 | Multispecies TASEP and combinatorial R | partial: intro | none | Combinatorial R / Ferrari-Martin algorithm; no gap content | none | none |
| arxiv-1811.05376v4 | Resurgence of quantum invariants, Seifert spheres | partial: sec 1 | none | q-series Z-hat resurgence; no gap content | none | none |
| arxiv-2109.00379v1 | Twisted Neumann-Zagier matrices | partial: intro | none | Symplectic NZ matrices for ideal triangulations; no gap content | none | none |
| arxiv-2404.03933v2 | Tensor powers of vector rep of U_q(sl2) | partial: intro | none (braid-hecke context) | Decomposition of tensor powers at even roots of unity; Plancherel asymptotics of multiplicities. Does not give binding magnitudes | context | none |
| arxiv-hep-lat-0003021v3 | Staggered Dirac spectrum at finite temperature | partial: intro | none | Lattice QCD Dirac spectrum / RMT universality; does not give any gap quantity | comparator | none |
| arxiv-hep-th-9609174v2 | Universality of microscopic correlation functions | partial: brief + intro | none | RMT universality in microscopic limit; no gap content | none | none |
| arxiv-math-0605242v1 | N-fold integer programming | partial: brief | none | Poly-time integer programming for N-fold structure; no gap content | none | none |
| arxiv-math-ph-0010012v1 | Random polynomials review | partial: brief | none | Zeros of random polynomials; no gap content | none | none |
| arxiv-q-alg-9712055v2 | q-Fourier transform (Jackson integral) | partial: brief | none | q-analog Fourier transform on lattice q^{2Z}; no gap content | none | none |
| klein-few-body-systems-in-lattice-effective-field-theory-the | Few-body systems in lattice EFT | partial: brief, Coulomb sections (sec-011, sec-034, sec-053) by grep; 124 section files, not read in full | Coulomb, binding (light nuclei) | Lattice-EFT treatment of few-body binding and Coulomb scattering theory; fitted/EFT-matched, so a comparator only. Does not give a derivation rule in the Hecke model | comparator | none |

Wording note: all "none" and "does not give" statements are scope-(a): they describe what I read in this slice, not an exclusion of the topic.

### Slice 5

# Slice s5 review (25 documents)

Method note: keyword and section-title survey of all 25 documents, plus a full read of the intro and method sections of lattice2021-543 and arxiv-1107.1559v1. Section-title survey and spot reads for arxiv-hep-ph-9511320v1 and the other physics-adjacent documents. The pure-math documents (fusion categories, 2-vector spaces, periodic elliptic operators, colored Jones, WRT, Habiro skein, overpartitions, angled triangulations, DEC Navier-Stokes, isoradial/discrete analytic) were read at abstract and section-title level plus a keyword grep (binding energy, spin-orbit, Coulomb, beta decay, mass difference, octet, electron mass: 0 hits). They were NOT read in full, so every "none" for them is a "does not give" at that depth.

## Closure candidates

None found in this slice. No document states a derivation rule, implementable as a mathematical statement, for a missing quantity (edge share, pairing, shell gap, d, contact budget, surface term, Q_beta factor 2.236, m_e origin, m_s/m_hat, m_mu, octet, mirror displacement, site sums).

Nearest to a requirement: lattice2021-543 (comparator for the n-p mass split, QED vs QCD parts; see table).

## Table

| doc_id | title | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| arxiv-1502.02882v2 | Fusion categories via string diagrams | partial: titles + grep | binding / braid-hecke | General diagrammatic fusion-category calculus; does not give any quantity for the open gaps | context | none |
| arxiv-hep-th-9408045v1 | Constrained analysis of TMG | partial: titles, brief | beta, mass (keyword only) | Gravity quantization; does not give anything for beta or mass gaps | none | none |
| agt-v3-n1-p17-p | Skein-theoretical derivation of Habiro formulas | partial: titles + grep | coulomb, braid-hecke | Skein derivation of Habiro identities; possibly relevant to the Habiro-element machinery, does not give Coulomb sums | context | none |
| arxiv-0810.2361v2 | 2-vector spaces and groupoids | partial | beta | Groupoid/2-vector-space framework; does not give a weak-vertex placement rule | context | none |
| arxiv-1107.1559v1 | Quaternion-Octonion SU(3) flavor symmetry | full intro + SU(2) section; rest skimmed | mass | Quaternion/octonion rewrite of isospin and SU(3) shift operators (I, U, V); algebraic reformulation, does not give mass relations, m_s/m_hat or octet masses | none | none |
| arxiv-1510.00971v4 | Overview of periodic elliptic operators | partial: titles + grep | beta | Spectral theory of periodic operators; does not give a beta quantity | none | none |
| arxiv-2209.06973v1 | Geometry of two state models for colored Jones | partial | coulomb, braid-hecke | State-model geometry; does not give Coulomb site sums | context | none |
| arxiv-hep-ph-9511320v1 | Chiral Lagrangians, baryons + massive spin-1 | partial: section titles, octet-related passages | binding, mass | Effective Lagrangian with baryon octet and vector mesons; EM form-factor equivalence (tensor vs vector formulation). Phenomenological couplings; does not give a derivation rule for octet masses or binding | comparator | none |
| arxiv-math-0411505v2 | Non-commutative formula for colored Jones | partial | beta, braid-hecke | Formula for colored Jones function; relevant to Habiro/tower side, does not give weak-vertex placement | context | none |
| lattice2021-543 | The neutron-proton mass difference | full intro, method, LIBE definitions; results from abstract-level text | beta, mass | RM123 lattice result: M_n - M_p = 1.73(69) MeV, QED part -1.16(25) MeV, QCD part 3.10(59) MeV (stat. only; scheme-dependent split). Empirical lattice numbers: comparison only, never in a proof claim. Not a Coulomb-energy column (neither corpus coulomb_energy_mev nor lattice coul_beta_MeV); it is a hadronic QED split. Does not give a derivation rule for the Q_beta factor | comparator | none (a comparison row could be preregistered by the owner; not run) |
| 161008425v1 | Photosynthetic energy transfer coherence | partial | mass (keyword false hit) | Does not give anything relevant | none | none |
| angled-survey | Angled triangulations to hyperbolic structures | partial | coulomb (keyword) | Angle-structure/volume machinery; does not give Coulomb sums | context | none |
| arxiv-1003.4485v2 | Invitation to higher gauge theory | partial | coulomb | Higher gauge theory background; does not give Coulomb quantities | none | none |
| arxiv-1108.3035v2 | RMT for Hermitian Wilson Dirac, chGUE-GUE | partial | beta (keyword) | Random-matrix spectra; does not give a beta quantity | none | none |
| arxiv-1208.3475v2 | Poisson-RMT transition in QCD Dirac spectrum | partial | mass (keyword) | Anderson-transition spectral statistics; does not give mass relations | none | none |
| arxiv-1508.01166v2 | DEC for Navier-Stokes on surface meshes | partial | coulomb (keyword) | Numerics; does not give anything relevant | none | none |
| arxiv-1908.07065v3 | Non-perturbative quantum Seiberg-Witten curve | partial | mass (keyword) | Quantum curve/TBA methods; does not give mass derivation for the open gaps | none | none |
| arxiv-2202.06733v1 | SU(3), octonions, geometric algebra | partial: section titles | mass | Geometric-algebra representations of SU(3)/G2; does not give mass relations | none | none |
| arxiv-2406.18369v2 | 112 years of listening to Riemannian manifolds | partial | coulomb (keyword) | Spectral geometry survey; does not give Coulomb quantities | none | none |
| arxiv-hep-lat-9806003v2 | Thouless energy in lattice QCD Dirac spectra | partial | coulomb (keyword) | Spectral statistics; does not give anything relevant | none | none |
| arxiv-math-0005296v1 | Ohtsuki invariant example | titles only (2 sections: front matter, refs; body not extracted) | coulomb (keyword) | Does not give anything relevant; body text appears not extracted | none | none |
| arxiv-math-0605314v1 | Unified WRT invariant for integral homology spheres | partial: 72 sections, titles + grep | coulomb (keyword) | Unified WRT invariant; context for quantum-invariant side, does not give Coulomb sums | context | none |
| arxiv-math-ph-0202018v1 | Discrete analytic functions / critical weights (Kenyon) | partial: section titles | coulomb (keyword: lattice Laplacian) | Discrete analytic function / isoradial Laplacian theory; a possible technical source for lattice Green-function site sums, but does not give heavy-nucleus Coulomb sums or mirror displacement | context | none |
| cor-ma1 | Overpartitions, lattice paths, Rogers-Ramanujan | partial | coulomb (keyword) | q-series identities; does not give anything for the open gaps | none | none |
| kondev-2021-chinese-phys-c-45-030001 | NUBASE2020 | partial: section list (119 sections, mass excess, spin-parity, half-life tables) | binding | Evaluated nuclear data (mass excess, J-pi, half-lives). Empirical data: comparator only; useful as comparison table for shell gaps and mirror pairs, no derivation rule | comparator | none |

### Slice 6

# Slice 6 review (25 documents)

Read-depth note: fully read = arxiv-1508.06401v2, arxiv-1210.5756v1 (theorem statements, Secs 2, 7.1, 7.2). Partial = abstract, section titles and keyword grep (binding energy, nucle*, beta decay, Coulomb, mirror, spin-orbit, shell) over all sections for the rest. About 2.5 MB of text sits in this slice, and I did not read the pure-mathematics papers line by line.

## Closure-candidates (derivation rule for a missing quantity)

None found. No document in this slice states a derivation rule for any of: edge share, pairing, shell gaps, bond length d, surface term, Q_beta factor 2.236, weak vertex placement, electron mass origin, m_s/m_hat, m_mu, octet, mirror displacement or heavy site sums.

## Requirement-type pure-math ceiling (contact budget)

- arxiv-1210.5756v1 (Bezdek-Reid, Contact graphs of unit sphere packings). Theorem 1: touching pairs < 6n − 0.926 n^(2/3). Theorem 2: touching triplets <= (25/3) n, touching quadruples <= (11/4) n. Octahedral/FCC construction (Sec 7.1): n(k) = (2k^3 + k)/3 balls with N4(k) = 4(k−2)(k−1)k/3 touching quadruples and N3(k) = (4/3)(k−1)k(4k−5) touching triplets. This is a mathematical upper bound on contact counts. It does not derive the contact budget.

## Table

| doc_id | title | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| arxiv-1508.06401v2 | Isospin splittings, 3-flavour lattice QCD+QED | full (all 5 sections) | mass (octet), Coulomb (comparator) | Eqs (1)-(4), (13)-(14): flavour-symmetry-breaking expansion of M^2; Table 1 splittings (Mn−Mp QED part −2.20 MeV, QCD 3.51, total 1.35); m_u/m_d = 0.52(2), m_s/m_d = 19.7(9) (Eq 15). All fitted or measured by lattice. | comparator | Comparison only: any model-derived n−p splitting split into Coulomb and strong parts must be set against the Table 1 QED/QCD columns, with the Coulomb column named explicitly. Do not use in a proof claim. |
| arxiv-math-0203060v10 | On fusion categories (ENO) | abstract + grep (0 hits) | none directly | General theorems: global dimension positive; Ocneanu rigidity. Background for the Hecke/fusion setting only. | context | none |
| arxiv-0706.3688v1 | Why the Standard Model (Chamseddine-Connes) | abstract + section titles + grep | mass (structure), beta (weak vertex, only as multiplet structure) | Classification of finite NC geometries; dimension per generation = k^2, giving k = 4 and the SM quantum numbers. No Q_beta, no mass values. | context | none |
| arxiv-0903.1376v1 | Particle topology, braids and braided belts | abstract + section titles + grep (2 hits) | mass/beta (braid-to-quantum-number dictionary) | Standard form for framed 3-strand braids as a real vector. Qualitative charge/colour assignments only. No derivation of a missing quantity. | context | none |
| arxiv-1107.5322v1 | Origin of neutrino mass: GUT to LHC | abstract + section titles + grep | beta (double-beta only) | Neutrinoless double beta decay and see-saw. Does not give the free-neutron Q_beta factor or vertex placement. | none | none |
| arxiv-1511.09168v2 | Multispecies TAZRP and U_q(sl_L-hat) combinatorial R | abstract + grep (0 hits) | none | Matrix-product stationary states from the combinatorial R. Braid/Hecke context only. | none | none |
| arxiv-2301.02038v1 | Vinogradov's secondary calculus | abstract + grep (0 hits) | none | None for the open gaps. | none | none |
| arxiv-hep-th-0610241v1 | Chamseddine-Connes-Marcolli, NCG unified SM | abstract + grep (1 hit) | mass (Yukawa sum rule) | Spectral-action relations among gauge couplings, Higgs quartic, and the sum of squared Yukawas at the unification scale. This is a relation inside a different (spectral action) framework. It does not give electron mass origin or m_mu in the Hecke model. | comparator | none |
| arxiv-math-0608414v1 | Costin, transseries and Borel summation | abstract + grep (0 hits) | none | General ODE resummation. | none | none |
| lin-wang-1999-on-ohtsukis-invariants-of-integral-homology-3 | Ohtsuki invariants of integral homology 3-spheres | abstract + grep (3 hits, all non-physical) | none | Explicit formula for lambda_2; lambda_2 is always an integer divisible by 3. Knot-invariant background. | context | none |
| 5s032x | Standard Model symmetry and qubit entanglement | abstract + section titles + grep (2 hits) | mass (heuristic) | Hopf-fibration route to SU(3)xSU(2)xU(1)/Z6 from three qubits. Qualitative; no numbers. | none | none |
| arxiv-0707.2340v2 | Strongly Rayleigh measures | abstract + grep (0 hits) | none | None for the open gaps. | none | none |
| arxiv-1004.1435v1 | Lattice Green functions, d-dim diamond/sc/bcc/fcc | abstract + intro + grep (5 hits; only link is effective resistance of networks) | Coulomb (heavy site sums) | Constant-term and closed forms of LGFs on fcc and other lattices. The paper does not mention Coulomb energy, so any use for site sums would be my inference. It would need a separate derivation. | partial (tool, unverified) | Falsifiable arithmetic check, written before any run: if the model's lattice Coulomb self-term is the fcc LGF at the origin, the ratio of that coefficient to the model's own site-sum coefficient must match to the model's stated tolerance. Not run. |
| arxiv-1108.4389v1 | Gauge theories labelled by three-manifolds | abstract + grep (46 hits, all "Coulomb branch"/"mirror" in the gauge-theory sense) | none | Dictionary between triangulated 3-manifolds and 3d N=2 theories. The "Coulomb" and "mirror" hits are unrelated to nuclear Coulomb energy or mirror nuclei. | none | none |
| arxiv-1210.5756v1 | Contact graphs of unit sphere packings revisited | full (Thms 1-7, Sec 7.1-7.2) | binding (contact budget, edge share, light nuclei) | Upper bounds listed in the Requirement section. Sec 7.1 gives exact FCC/octahedral counts. The paper treats balls only and does not mention nuclei or energies. | requirement | Written before any run, pure arithmetic: for every n in the model's nucleus list, model contacts E(n) must satisfy E(n) < 6n − 0.926 n^(2/3), triplets T(n) <= 25n/3, quadruples Q(n) <= 11n/4. Any violation falsifies the model's contact count as a packing. Also check the octahedral formulas against the model's k=2,3,4 counts: n(2)=6, n(3)=19, n(4)=44. |
| arxiv-1508.01627v4 | Murnaghan-Nakayama for unipotent characters | abstract + grep (0 hits) | none | None for the open gaps. | none | none |
| arxiv-1909.06797v5 | Quantum mechanics of Plancherel growth | abstract + grep (2 hits) | none | Plancherel growth equals the GWW gap-less phase. Plancherel-measure background only. | context | none |
| arxiv-2205.01282v2 | WRT invariants and homological blocks, plumbed 3-manifolds | abstract + grep (0 hits) | none | Proof of the GPPV conjecture for a class of plumbed manifolds. | none | none |
| arxiv-2507.12454v1 | Cohomology rings of character varieties | abstract + grep (9 hits; "Coulomb branch" in the algebraic-geometry sense) | none | None for the open gaps. | none | none |
| arxiv-hep-ph-0003017v2 | Verbaarschot, random matrix theory and chiral symmetry in QCD | abstract + grep (13 hits; "Coulomb gas", shell-model RMT, generic) | shell gaps (generic) | RMT universality. It does not give nuclear spin-orbit or shell-gap rules. | none | none |
| arxiv-math-0010054v1 | Hitchin, geometry of three-forms in 6 and 7 dimensions | abstract + grep | none | None for the open gaps. | none | none |
| arxiv-math-0611504v1 | Quantum hyperbolic geometry (Baseilhac-Benedetti) | abstract + grep (0 hits) | none | Quantum hyperbolic field theories. Geometric background. | context | none |
| arxiv-math-ph-0405028v2 | WRT invariant for Brieskorn homology spheres | abstract + grep (0 hits) | none | Eichler-integral form of the WRT invariant. Background. | none | none |
| deligne-mostow-1986 | Monodromy of hypergeometric functions | abstract not available; section titles + grep (0 hits) | none | None for the open gaps. | none | none |
| milnor-1982-hyperbolic-geometry-the-first-150-years | Milnor, hyperbolic geometry: the first 150 years | grep (0 hits) | none | None for the open gaps. | none | none |

### Slice 7

# Slice 7 review (25 documents)

Method note: total section text is about 7 MB, which I could not read in full. "Full" below means all relevant sections of a short document. "Partial" means the introduction, abstract, section headings and keyword greps (binding, Coulomb, beta, mass ratio, Coleman-Glashow, R, spin-orbit). Documents marked partial were judged on that reading only.

## Closure-candidates

None. No document in this slice states a derivation rule, implementable as a mathematical statement, for a missing quantity. This is scope-(a): nothing I read gives one.

## Requirement / context notes worth keeping

- arxiv-math-9301212v1 (Möbius invariance of knot energy). It gives E(gamma) = ∫∫ (1/|g(u)-g(v)|^2 - 1/D^2) |g'||g'| du dv. It is invariant under similarities, and the circle is the minimum.
  - This is a scale-free energy, so by itself it does not give a length d (requirement for any bond-length-from-knot-energy route).
  - The minimum-energy threshold for knotting is a mathematical statement, not a number to be fed into a proof as empirical.
- arxiv-1206.3156v2 (octet isospin breaking). Section 2 gives the Coleman-Glashow relation as a check at first order in SU(3) breaking. Comparator only, with empirical lattice inputs.

## Table

| doc_id | title | read depth | gap(s) | what it gives | verdict | preregistered test |
|---|---|---|---|---|---|---|
| arxiv-1604.01247v2 | Exceptional quantum geometry and particle physics | partial (intro, sec 2-4 headings, keyword grep for masses/beta) | mass | Algebraic account of three generations from exceptional Jordan algebra J3(8); no mass values, mass ratios or beta quantities found by grep | none | none |
| arxiv-math-0203060v11 | On fusion categories | partial (abstract, headings) | beta (weak vertex placement) | General fusion-category structure results (ENO); no stated link to a weak vertex | context | none |
| arxiv-0707.2052v1 | The Mukai pairing I | partial (abstract) | binding (pairing) | Categorical Hochschild-homology pairing; no connection to the nuclear pairing term stated | none | none |
| arxiv-0907.4143v1 | Soft/supersoft X-ray sources in symbiotic stars | partial | none | Astrophysical thermonuclear runaways; keyword match is spurious | none | none |
| arxiv-1206.3156v2 | Isospin breaking in octet baryon mass splittings | partial (intro, sec 2 octet baryons, sec 4.3, sec 6, appendix) | mass (baryon octet) | Lattice SU(3)-breaking expansion with the Coleman-Glashow relation as a check (sec 2); empirical lattice fits | comparator | none |
| arxiv-1608.07234v3 | Derived Hecke algebra and cohomology of arithmetic groups | partial (abstract, headings) | none | Graded Hecke algebra for arithmetic-group cohomology; unrelated to the project's q-Hecke braid algebra beyond the name | none | none |
| arxiv-2306.13098v2 | Three generations from Cayley-Dickson sedenions | partial (abstract, headings, mass/beta grep) | mass | Algebraic generation structure with S3 family symmetry; no derived mass or Q_beta values found | none | none |
| arxiv-hep-th-9310070v1 | Quantum dilogarithm | full (9 short sections, skimmed) | binding (volume-type terms) | Quantum Rogers five-term identity with the classical limit as the Rogers identity; useful background for the dilogarithm machinery, no new rule for a missing quantity | context | none |
| arxiv-math-9301212v1 | Möbius invariance of knot energy | full (5 pages) | binding (bond length d) | See note above: the energy is Möbius and scale invariant, so it supplies no length scale | requirement | Written before any run: if d is claimed to follow from this energy alone, the claim fails unless an extra scale input is named, since E is invariant under x → λx |
| poincare-proof-outline | Poincaré disc model formalization (Isabelle/HOL) | partial (headings, abstract) | none | Formalization of hyperbolic geometry in Isabelle; different proof assistant | none | none |
| 72-4-841 | Euclidean quantum gravity on a flat lattice | partial (3 sections: front matter, reflection positivity, appendix) | none | Lattice gravity; reflection positivity | none | none |
| arxiv-0809.5123v1 | Root polytopes and growth series of root lattices | partial (intro, sec 2, sec 5.1) | Coulomb (heavy site sums) | Growth series (shell counts) of root lattices, with Theorem 1 combinatorial and Theorem 2 derived from it | context | none |
| arxiv-1006.1099v3 | Floer cohomology and pencils of quadrics | partial (abstract) | none | Symplectic topology | none | none |
| arxiv-1109.1919v3 | Combinatorial descent data for gerbes | partial (abstract) | none | Descent data in crossed groupoids | none | none |
| arxiv-1210.6243v1 | Controlled double-slit electron diffraction | partial | mass (electron mass origin) | Experimental electron diffraction; does not give a mass origin | none | none |
| arxiv-1509.09018v1 | Multispecies TASEP and the tetrahedron equation | partial (abstract, headings) | Coulomb (keyword only) | Integrable-probability construction from the tetrahedron equation; no Coulomb content | none | none |
| arxiv-2002.04901v5 | Weak proregularity, derived completion, prisms | partial (abstract) | none | Commutative algebra; keyword match is spurious | none | none |
| arxiv-2207.07246v2 | Path-integral Quantum Monte Carlo for light nuclei | partial (secs on Hamiltonian, model space, radii, outlook) | binding (light nuclei), Coulomb | Binding energies and radii of light nuclei from AV6' and local N2LO chiral interactions with the pp Coulomb force (v^C P^p P^p). Comparator values only, with fitted inputs. Coulomb enters as the pp projector term; for any use, name the column (corpus coulomb_energy_mev vs lattice coul_beta_MeV) | comparator | none |
| arxiv-2603.25236v1 | Concentration of measure in lattice Yang-Mills | partial (abstract) | none | Gaussian concentration of the Haar pushforward of the YM action | none | none |
| arxiv-hep-ph-0601023v3 | Proton stability in GUTs, strings, branes | partial (abstract, headings) | none | Review of proton decay | none | none |
| arxiv-math-0104104v3 | Four-vector fields on quaternionic flag manifolds | partial (abstract) | none | Differential geometry | none | none |
| arxiv-math-0612655v1 | Homogeneous nearly Kähler manifolds | partial (abstract) | none | Classification result | none | none |
| arxiv-nucl-th-0006014v1 | CD-Bonn charge-dependent NN potential | partial (intro, sec 4, appendix A.4) | Coulomb (mirror displacement), binding | Fitted charge-dependent NN potential; in pp the Coulomb force is added via effective range expansion, CIB/CSB differences are fine-tuned to data (sec 4). Empirical, so comparator | comparator | none |
| deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin | Triple linking numbers, ambiguous Hopf invariants, integral formulas | partial (abstract, headings) | binding (Borromean contact) | Integral formulas for Milnor triple linking of three-component links; relevant to Borromean structure but gives no energy or share rule | context | none |
| np-b250-1985-465 | Gasser-Leutwyler, chiral perturbation theory in m_s | partial (intro, secs on m_K^2 - m_K0^2, ratio R, references) | mass (m_s/m_hat) | Determination of quark-mass ratios from meson masses with R = 43.7 ± 2.7 and Dashen's theorem; empirical input, so comparator | comparator | none |

