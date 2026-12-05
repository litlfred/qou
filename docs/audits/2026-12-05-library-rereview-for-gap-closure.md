# Library re-review for gap closure (2026-12-05)

Issue litlfred/qou#12194. Extends [`2026-12-05-literature-and-gaps-table.md`](2026-12-05-literature-and-gaps-table.md) (PR 12188) to documents already in `library/`.

## Scope and depth (read this first)

- Population: all 918 ingested documents. (a) 204 whose keywords match binding, beta, mass or Coulomb and which no earlier 2026-12-05 audit names: a first pass (slices s0 to s7) and a deeper second pass (slices d0 to d11, which read the relevant sections in full rather than by snippet). (b) the other 714: one structural pass each (slices t0 to t8: title, brief, theorem list, keyword and formula grep; hit sections read for the top documents). 28 tag-matched documents were read by earlier audits and are not repeated.
- Depth by pass: (a) per-row "sections read" is listed in the d-tables; about 40 documents had relevant sections read in full across d0 to d11. (b) every one of the 714 has a row, but most rows rest on title plus keyword counts (about 10 to 15 per slice had hit sections read). A "none" in the t-tables is a screening verdict, not a reading.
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

## Second-pass additions

No closure candidate in either pass. Items worth a preregistered check, stated mathematically (none wired, none a closure):

| Lead | Document | Statement to test | Bears on |
|---|---|---|---|
| Markov-trace z family contains z_D | `arxiv-1105.0091v1` §7; `arxiv-1202.5547v1` Thm 3; `arxiv-1403.4021v2` §5, Thm 6.4–6.12; `generalised-markov-traces` Thm 3.1.4, 3.2.2; `arxiv-2507.19896v1` | Convert q, z to each paper's normalisation, then test whether z_D = q³/(q²+1) lies in the family and gives y_(1³) = 0 at n = 3. Normalisation conversion is the open step; not run | N30 weak parameter, trace convention |
| Weights of Markov traces | `arxiv-math-9806163v1` Prop 6.1 | type-A y_λ must return as a specialisation before any binding number is read | pairing weights |
| Habiro rule for twist knots | `0306345v1` Thm 1.1 eq 7, Thm 5.1 eq 49 (Masbaum); `arxiv-math-0209324v1` | exact colored-Jones coefficients for 4_1 (all 1) and trefoil, N = 2..6, as a cross-check of the c_k ladder; applies only if the ladder lies in Habiro's ring (unproved) | Q_β ladder |
| QED part of n−p | `lattice2021-543` eqs 12, 19, 20; `s10052-020-08615-2` eqs 106–107 | model QED part must be linear in (q_u² − q_d²) = 1/3; scheme-dependent split gates any "QED part of Q_β" comparison | Q_β QED |
| Octet sum rules | `arxiv-hep-ph-0103325v4`, `arxiv-1607.01632v2` | evaluate eq 8 at the real q0 and compare with the classical 0.58 % Gell-Mann–Okubo residual; source q = e^{iπ/7} is fitted, so comparator only | octet |
| Golden-rule width form | `jensen-nenciu2006b` (1.11, Thm 1) | form of the weak-vertex width Γ = ε² Im⟨Ψ0, A* D G D A Ψ0⟩; coupling not given | weak vertex |
| Contact ceilings | `arxiv-1210.5756v1` | **run, below** | contact budget |
| FCC lattice Green function | `arxiv-1004.1435v1`, `arxiv-1108.2164v2` | **run, below** | heavy Coulomb sums |
| Isoradial Laplacian | `arxiv-math-ph-0202018v1` (Kenyon) Thm 1.1/1.2 | 2D template for an edge-share statement; check: reproduce hexagonal dimer entropy ≈ 0.1615 per vertex | edge share |
| Fibonacci / √5 | (earlier audits) | the ratio (m_n−m_p)/m_QED(Cottingham 2020) = 2.23 ± 0.6 is within 0.01 σ of √5: carries no information at the stated error | Q_β ×2.236 |

## Checks run in this session (arithmetic only, scope a)

**Bezdek–Reid contact ceiling vs model edge counts** (`arxiv-1210.5756v1`: touching pairs < 6n − 0.926 n^(2/3); model counts E from `computations/probes/port_cap_valence/probe.out.txt`).

| A | model E | ceiling | E / ceiling |
|---|---|---|---|
| 4 | 6 | 21.7 | 0.28 |
| 16 | 48 | 90.1 | 0.53 |
| 40 | 150 | 229.2 | 0.66 |
| 80 | 330 | 462.8 | 0.71 |
| 140 | 624 | 815.0 | 0.77 |
| 208 | 961 | 1215.5 | 0.79 |

Passes everywhere, but it is not the binding constraint: the model's own valence budget 3A/2 is far tighter (A = 208: 312 against 1215). So the pure-math ceiling gives no information on the contact budget; it only confirms the lattice contact graph is a legal packing graph. The Cohn–Elkies and Kamei bounds were not run: Cohn–Elkies bounds density and kissing number, not the cluster counts here, and Kamei needs an edge-weight assignment that the model has not stated.

**FCC lattice Green function** (`arxiv-1004.1435v1`): the lattice kernel G(x) of the nearest-neighbour random walk on the FCC lattice was computed by Fourier quadrature (N = 160 midpoint grid, float64, so a scratch result of order 1e-3 and **not** a corpus probe; script at `/mnt/project-files/library-rereview/lgf_fcc_kernel_scratch.py`; it was run before this paragraph was written, so it is not preregistered). Calibration check: G(0) − G(nearest neighbour) = 1.00000 as it must (hitting-time identity). Compared with the continuum kernel c/r with c = 3/(2π) (cube normalisation 3/(4π) × 2 for the doubled cell), after removing the finite-grid constant (about 0.0055):

| shell (integer coords) | r | r·G (shifted) / 0.4775 |
|---|---|---|
| (1,1,0) nearest neighbour | 1.414 | 1.02 |
| (2,0,0) | 2.000 | 0.96 |
| (2,2,0) | 2.828 | about 1.0 |
| (6,2,0) | 6.325 | 1.00 |

Reading: the lattice kernel and 1/r agree to about 4 % at shell 1 to 2 and to the grid precision beyond. So the choice of "graph Green function" versus "1/r" for a pair kernel moves short-range pairs by a few per cent and long-range pairs not at all. This is a statement about the kernel only. It uses **no Coulomb column** and does not touch the corpus `coulomb_energy_mev` or lattice `coul_beta_MeV`; to test the heavy drift (PR 11819) it would have to be re-run in mpmath and summed over the model's site set, which this session did not do. Note the paper itself concerns the lattice Laplacian, never Coulomb energy; the Coulomb use is an inference.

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


## Deep second pass (204 documents, slices d0 to d11)

### Slice d0

# d0 deep pass (17 docs). Read-only on /home/user/qou. Scope-(a) wording: "does not give".

## Closure-candidates
No document gives a derivation rule for any listed missing quantity (edge share, pairing, shell gaps/spin-orbit, d, contact budget, surface term, Q_beta x2.236 / QED part, weak vertex, electron mass, m_s/mhat, m_mu, octet, mirror displacement, heavy Coulomb sums). Four documents give statements usable as mathematical CONSTRAINTS on the model. They are checks, not closures.

### C1. Contact-graph bounds as a falsifier of the contact budget (arxiv-1210.5756v1, Thms 1, 2, Sec 7.1; first pass read the same material)
State: for the model's contact graph on n unit-ball sites, E(n) < 6n - 0.926 n^(2/3) (Thm 1), triples T(n) <= 25n/3, quadruples Q(n) <= 11n/4 (Thm 2). FCC/octahedral family n=(2k^3+k)/3 has Q=4(k-2)(k-1)k/3, T=(4/3)(k-1)k(4k-5) (Sec 7.1).
Preregistered check (written before any run): for every nucleus in the model's list, tabulate E, T, Q from the model's own edge set; PASS iff all three inequalities hold for all n; any single violation falsifies the edge set as a packing. Also record the ratio E(n)/(6n - 0.926 n^(2/3)) as a diagnostic only; it must not be tuned. Does not give the contact budget, only an upper bound.

### C2. Ocneanu rigidity + cyclotomic global dimension as a no-free-parameter check (arxiv-math-0203060v11, Sec 2.7 Ocneanu rigidity theorem and multi-fusion version; global dimension in a cyclotomic field; Sec 2 results on squared norms/global dimensions)
State: a fusion category has no nontrivial deformation; for given fusion rules there are finitely many categories; global dimension lies in a cyclotomic field and is >= 1.
Preregistered check: for each fusion/Hecke-quotient category the model uses at q0, compute dim(C) = sum_i d_i^2 exactly in Q(q); PASS iff (i) it is a cyclotomic-field element when q is a root of unity, (ii) dim >= 1, (iii) no continuous parameter besides q enters the fusion rules. Does not give any missing quantity; constrains where a fitted continuous parameter could hide.

### C3. Borromean triple-linking count as an integer invariant of the 3-body core (0110001v3, Mellor-Melvin theorem, Sec 1/3)
State: when pairwise linking numbers vanish, Milnor mu-bar(123) equals the algebraic count of triple points of the pairwise-disjoint-by-component Seifert surfaces. For the Borromean rings this is +-1.
Preregistered check: compute the signed triple-point count for the model's Borromean core word from Seifert surfaces (or mu-bar via Magnus expansion of longitudes mod pi_4); PASS iff it equals +-1. Does not give a binding weight or edge share.

### C4. Euler-Poincare pairing for tempered modules as a candidate definition of a pairing form (arxiv-1011.0679v2, Thm 1 / Thm 3.x Arthur formula, Sec 3)
State: EP(pi,pi') = sum_i (-1)^i dim Ext^i has an Arthur-type closed form in terms of the analytic R-group and det(1-w) on T_xi(Xi_un), for affine Hecke algebras with positive parameters.
Preregistered check: for the finite-type Hecke algebra H_n(q0) (not affine), the analogous alternating-Ext pairing of two irreducibles must be diagonal in the Wedderburn basis; compute for n<=4 and PASS iff EP is the identity matrix on irreducibles at generic q. Applies to affine Hecke algebras with positive parameters, not directly to H_n(q); does not give the nuclear pairing energy.

## Per-document table
doc_id | read depth (sections) | gap | gives | verdict
--- | --- | --- | --- | ---
arxiv-1910.09966v1 | sec-012 (4.5), 014-021 (5.1-5.4, 6, 7, 8, 9) in full; keyword grep of 000-011 | mass, beta | Charge spectrum 0,+-e/3,+-2e/3,+-e from Dehn twist/signature (Sec 5.3); fermions as 3-braids (4.5); skein algebra K_t quantization (6); Sec 9 states mass and weak/colour charge are open. Does not give a mass or beta rule. | context
arxiv-0811.1338v1 | pages 018, 036, 042 in full; keyword grep of all 104 pages (spin-orbit, pairing, shell, Coulomb, saturation, CIB) | shell/spin-orbit, mirror displacement | EFT review: CIB a_CIB = 5.64 +- 0.40 fm, CSB a_CSB = 1.6 +- 0.6 fm (Eq 2.26-2.27, empirical, comparison only); nuclear matter saturation form with parameter-free beta in chiral limit (Eq 3.8) and spin-orbit from chiral pion dynamics (refs 420-423). Does not give a derivation inside a Hecke/braid model; LECs are fitted. Coulomb: none used. | comparator
furey-2018-epjc-78-375 | sec-016, 017, 020, 024 partly; grep of all | mass, weak vertex | SU(3)xSU(2)xU(1) ladder symmetries from Cl(6)/Cl(4) minimal ideals; weak isospin as Cl(4) ideals. Does not give masses or a beta rate. | context
0110001v3 | sec-000, 001 (intro + proof), whole paper 24 kB skimmed | contact budget (3-body core) | Mellor-Melvin triple linking = triple point count (see C3). Does not give energies. | constraint (C3)
arxiv-math-9808030v1 | abstract, sec-004 heading and intro | pairing | Plancherel measure on quantum Euclidean group E_q(2) from SU_q(2) contraction. Does not give Hecke-algebra weights. | none
arxiv-math-0305423v3 | sec-000 in full; headings of 001-004 | pairing (Plancherel weights) | Plancherel weight n!/prod h(x)^2 = w_lambda(1); Kerov CLT for character ratios on transpositions with error term. Classical (q=1) only. Does not give q-deformed w_lambda(q). | context
arxiv-hep-th-0001202v2 | abstract + headings only | none | Hopf algebra of rooted trees bigrading. Does not give any listed quantity. | none
arxiv-2006.02042v1 | abstract + headings (secs 000-011) | Vol(4_1)/Q_beta (indirect) | Strong AJ conjecture verified for the figure-eight knot via colored Jones recurrence. Does not give Q_beta or mass. | none
arxiv-2403.00360v2 | sec-017 (4.3) and sec-020 (5.2) in full; headings of all | m_mu, octet, weak vertex | Three generations: octonionic approaches give one generation; CFS gives g=3 from well-posedness of continuum limit (sec-017); chiral breaking put in by hand (sec-020). Does not give m_mu or the octet. | context
arxiv-1011.0679v2 | sec-000 (intro, Thm 1/2 statement), sec-007 (3, opening) | pairing | Arthur formula for EP pairing of tempered affine Hecke modules (C4). Does not give nucleon pairing energy. | constraint (C4)
arxiv-1811.05376v4 | abstract + headings (secs 000-014) | none | GPPV q-series at q->e^{2 pi i/k} equals WRT; Borel poles = complex CS values. Does not give a nuclear quantity. | none
arxiv-0810.2361v2 | abstract/headings only | none | 2-vector spaces/groupoids. Does not give a listed quantity. | none
arxiv-1508.01166v2 | headings only | none | DEC Navier-Stokes on surface meshes. Not relevant. | none
arxiv-0706.3688v1 | sec-006 (conclusion), front matter, headings | mass | Finite NC geometries: per-generation dimension k^2, k=4; photon massless; N=3 is input. Does not give masses. | context
arxiv-1210.5756v1 | Thms 1-2, Sec 7.1 (re-read, matching first pass; remaining sections not re-read) | contact budget, edge share | See C1. | constraint (C1)
arxiv-math-0203060v11 | sec-001 (2 results), sec-008 (2.7 Ocneanu rigidity) in full; keyword grep of all 116 | none | Rigidity and cyclotomic global dimension (C2). Does not give any listed quantity. | constraint (C2)
arxiv-1109.1919v3 | headings only | none | Descent data for gerbes. Does not give a listed quantity. | none

Depth caveat: of ~1.6 MB in this slice, I read about 250 kB in full; rows marked "headings only"/"abstract" were not read in body, so "none" for those means not found in the surfaces read.


### Slice d1

# d1 deep pass (slice /tmp/slices/d1.json, 17 docs)

## Closure candidates

None that closes a gap. No document in this slice states a derivation rule, in a q-deformed Hecke/braid model or otherwise, for edge share, pairing, shell gaps/spin-orbit, bond length d, contact budget, surface term, the Q_beta x2.236 factor, the weak vertex, the electron mass, m_s/mhat, m_mu, the octet, mirror displacement, or heavy-site Coulomb sums. The nuclear and hadronic papers hold fitted or modelled inputs, so they are comparison data only. The rest are mathematics papers with no nuclear content.

Three weak structural leads, all scope-(a): they supply a mathematical form but no value.

**L1. Virial/Beth-Uhlenbeck cluster assembly** (arxiv-nucl-th-0507033v2, section 2.2 fugacity relation and section 2.3 coefficients).
- What it gives: bound states enter the second virial coefficient as b_nuc = (3/sqrt2)(e^{E_d/T} - 1) - 2^{-5/2} + phase-shift integral (sec 2.3, b_nuc eq.), with z_alpha = z_p^2 z_n^2 e^{E_alpha/T}.
- Mathematical statement: take the partition function Z(q) = sum_lambda y_lambda chi_lambda over Hecke blocks. Then b_2 is the trace over the two-strand block, with the deuteron as the bound-state pole of that block. The binding energy would be an output of the trace, not an input.
- Why it is weak: this paper takes E_d = 2.22 MeV and E_alpha = 28.3 MeV as inputs (empirical, comparison only). It fixes where binding enters a thermodynamic assembly, not what B is.
- Preregistered falsifiable check, written before any run: with the canonical trace, the model's B(2H) in MeV, taken as e^{E_d/T} at T = 4 MeV, must reproduce b_nuc(T=4) to within the paper's stated b_nuc^(3) = +/-10 band. Failure on either side is a scope-(a) negative for this assembly. B_AME(2H) enters the comparison only, and the Coulomb column is not used because 2H has no Coulomb.

**L2. Isospin-breaking sign structure for Q_beta, QED part** (cd2018-045, Eq. 1.1 and Eqs. 2.10, 2.16, 2.17; physrevd111094513, Eq. 1).
- What it gives: the EM part delta M_gamma(p-n) is a Cottingham integral over measured form factors and structure functions plus a subtraction function T_1(0,Q^2), plus a counterterm proportional to the isovector quark-mass operator. The paper itself says QED and QCD(m_d - m_u) cannot be separated scheme-independently (sec 2.1).
- Consequence for QOU: any model "QED part of Q_beta" has no scheme-independent target. A derived model value can be compared only to the combined value, with the QED/QCD split carrying scheme uncertainty. The comparison values 0.76(30) MeV (Gasser-Leutwyler 1975), 1.30(03)(47) MeV (Walker-Loud, Carlson, Miller) and 1.04(35) MeV (Erben et al.) show a spread of about 0.5 MeV, which is much larger than the model's 0.17% cross-check. They are empirical and comparison-only.
- Preregistered check: the model's total Q_beta residual, delta = Q_model - Q_CODATA (0.7823334 MeV), is to be compared with the literature range for the EM part only after fixing whether the model's trace contains the m_d - m_u part. If it does not, the comparison is void and the residual is not to be compared with delta M_gamma. This is a bookkeeping gate, not a value.

**L3. Braid word and twist-vector bookkeeping** (arxiv-0903.1376v1, Eqs. 1-8; arxiv-1803.02202v2, Eqs. 2.5, 4.1-4.5).
- What it gives: a mathematical identity, not physics. Each generator trades for half-twists: sigma_1 -> [1/2,1/2,-1/2], sigma_2 -> [-1/2,1/2,1/2], with inverses negated (Eq. 1). The product law is [r,s,t]B1[u,v,w]B2 = [r,s,t] P_{B1}([u,v,w]) B1B2 (Eq. 2). (sigma_2^-1 sigma_1)^3 reduces to pure twist-word [0,0,0] (Eq. 7).
- Also: the Clifford sigma_k = (1 + e_{k+1} e_k)/sqrt2 satisfies the braid relations with order 8 (Eq. 4.1-4.2).
- Relevance: this is invariant bookkeeping for the pure-twist form of a 3-strand word, and sigma_1 sigma_2^-1 (the positron word) is a chiral-vertex-type word. It gives no mass, binding or weak-vertex value, and no Hecke deformation (the Clifford representation is at q = 1 type).
- Preregistered check, if someone wishes to use it: the pure twist-word of the QOU photon vertex sigma_0 sigma_1^-1 by the Eq. 8 stack rule must be a fixed, parameter-free vector. Compute it once and compare it to the charge assignment the model needs. A mismatch is a scope-(a) negative.

## Per-document table

| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| arxiv-1803.02202v2 | sec 1, 2, 2.1, 2.2, 3, 3.1-3.3, 4.1-4.3 in full; 6 (discussion, first half); 4.4-5.2 and appendix not read | mass, beta | Braid-group representations on Clifford/division algebras (Clifford Braiding Theorem, Eq. 4.1-4.2) and framed-braid composition law (Eq. 2.5). Does not give a mass or Q_beta rule. | no closure; L3 context |
| arxiv-1011.1343v1 | all 11 sections read (sec 1-6, 4.1-4.4, 5) | binding | Chiral EFT review. LECs c_i are fitted (c_1 = -0.9, c_2 = 3.3, c_3 = -4.7, c_4 = 3.5 GeV^-1). Gives lattice EFT E(3H) - E(3He) = 0.78(5) MeV vs 0.76 empirical (Coulomb included), and nuclear-matter E/A near -16 MeV at kF near 1.3 fm^-1. Does not give a derivation rule for shell gaps, pairing or the surface term. | no closure; comparison values only |
| physrevd111094513 | abstract, sec I and VI in full; sec II-V and appendices not read | coulomb (n-p EM splitting) | Lattice determination of the Compton subtraction function S_1(Q^2); confirms the Q^-2 asymptotics at pion mass about 400 MeV. Does not give a closed formula for delta m_gamma. Quotes 0.76(30) MeV. | no closure; L2 context |
| 90-1-219 | structure and keyword scan only (no nuclear hits) | coulomb | Does not give a nuclear or Coulomb statement. | none |
| arxiv-nucl-th-0507033v2 | sec 1, 2, 2.1-2.3, 3, 3.1-3.5, 4 read (heads and bulk); appendices not read | binding, surface | Virial expansion with n, p, alpha. Uses E_d = 2.22 MeV and E_alpha = 28.3 MeV as inputs. b_nuc, b_n, b_alpha, b_alpha-n through phase shifts. Symmetry energy S_E = (3/8) T lambda^3 n_b (b_pn - b_n + ...). Does not give a derivation of B. | no closure; L1 weak |
| cd2018-045 | all 10 pages (full text) | beta (QED part), mass | Cottingham formula Eq. 1.1, renormalisation (Eqs. 2.7-2.10), models Eqs. 2.12, 2.16; values 1.30(03)(47) and 1.04(35) MeV. Says QED/QCD separation is scheme-dependent. Does not give a parameter-free value. | no closure; L2 |
| arxiv-math-0312084v1 | abstract, keyword scan (2 hits) | coulomb | Noncommutative hypergeometric identities. Does not give a nuclear Coulomb statement. | none |
| arxiv-2601.15862v1 | abstract and scan only | coulomb, math | Synthetic differential jet bundles. Does not give a nuclear statement. | none |
| arxiv-gr-qc-0407051v2 | abstract and scan only | coulomb | LQG state counting. Does not give a nuclear statement. | none |
| arxiv-1504.07260v3 | abstract and scan only | beta, coulomb | CHL-model S-duality. Does not give a nuclear statement. | none |
| arxiv-2109.00379v1 | abstract and scan only | coulomb | Twisted Neumann-Zagier matrices. Does not give a nuclear statement. | none |
| arxiv-1107.1559v1 | sec 1-3 and start of SU(3) section (quaternion/octonion forms, Eqs. 1-32) | mass | Isospin and SU(3) generators in quaternion/octonion language. Does not give a mass formula or splitting. | none |
| arxiv-1908.07065v3 | abstract and scan only | mass | Quantum Seiberg-Witten curve. "Mass" there is a hypermultiplet parameter. Does not give a hadron mass. | none |
| arxiv-0903.1376v1 | all 7 sections (sec 1-5, conclusions skimmed) | beta, braid-hecke | Pure-twist reduction of 3-braids (Eqs. 1-8). Does not give a mass or weak-vertex rule. | no closure; L3 |
| arxiv-1508.01627v4 | abstract, intro, sec headings (Hecke type B_n mention) | mass | Murnaghan-Nakayama rule for unipotent characters on regular semisimple elements (Thm in sec 3.4). Character-table method, not QOU physics. | none; possible tool only |
| arxiv-0707.2052v1 | abstract and scan only | binding, math | Mukai pairing on Hochschild homology. Does not give a nuclear pairing. | none |
| arxiv-1210.6243v1 | abstract only | mass | Double-slit electron diffraction experiment. Does not give a mass rule. | none |

Notes: sections not named above were not read. 11 of the 17 documents were only abstract/keyword-scanned because they contain no nucleon, binding, Coulomb, beta or Hecke text. Coulomb column: none used. The only Coulomb-related number is the 3H - 3He lattice-EFT value of 0.78(5) MeV, which is neither the corpus coulomb_energy_mev nor the lattice coul_beta_MeV; it is a third, independent comparison value.


### Slice d2

# Deep pass d2 (17 docs). Scope-(a) wording only. Read-only on /home/user/qou.

## Closure candidates
None of the 17 documents gives a derivation rule for any of the named open gaps (edge share, pairing, shell gaps/spin-orbit, bond length d, contact budget, surface term; Q_beta x2.236 and QED part, weak vertex; m_e, m_s/mhat, m_mu, octet; mirror displacement, heavy site sums). Two give usable exact statements that bear on existing corpus objects only as supporting citations:

1. Kashaev, arxiv-q-alg-9601025v2, eq. (main) `2 log|<L>| ~ N V(L)` and eq. (vol4_1) `V(4_1)=2.02988321...`. This does not give a derivation of m_mu (the quantity is Vol(4_1), already in the corpus as the CAL-2 proxy numerator; the doc gives no mass relation). Mathematical statement: for gamma = pi/N, |<4_1>| ~ exp(V(4_1)/(2 gamma)). Falsifiable preregistered check (write before running): at mp.dps=60 compute <4_1> = sum_k |(w)_k|^2 (eq. 4_1, w = exp(2 pi i/N)) for N = 20, 40, 80, 160 and fit log|<4_1>|/N against V(4_1)/(2 pi) = 2.02988321/(2 pi) (the paper states 2 pi log|<>| ~ N V; confirm the exact 2pi convention from the PDF, text extraction dropped symbols). Pass if the ratio differs from 2.02988321 by less than 1/N-order corrections and the sequence is monotone; fail otherwise. This only verifies Vol(4_1) = 2 Cl_2(pi/3); it closes no gap.
2. Murakami, arxiv-math-0405126v1, Theorem 1.1 and the Morton formula for J_N(T(a,b); t). States the colored Jones of torus knots in closed form, plus the recursion (3.3) (Hikami). Does not give an energy, binding or mass rule. Could be implemented as an exact check of the Hecke-model torus-knot traces (trefoil, Hopf-adjacent deuteron per owner ruling A). Preregistered check: for T(2,3), compute J_N at N=2 from the Morton sum and compare with the corpus Jones polynomial J_{3_1}(q) at the substrate q; exact rational-function equality at q symbolic, mismatch at any q falsifies the identification of conventions (not the corpus claim).

## Table
| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| arxiv-q-alg-9601025v2 | full: sec-000..004 (intro, invariant for 4_1/5_2/6_1, classical limit, 4_1, summary) | m_mu (Vol(4_1)) | Eqs. (4_1),(5_2),(6_1) sums; (main) volume asymptotics; V(4_1)=2.02988321, V(5_2)=2.82812208, V(6_1)=3.16396322. Does not give a mass or ratio rule | support (citation for Vol values) |
| symmetry-04-00039-v3 | read in full: sec-016 (delta), sec-018 (7.3 beta decay), sec-036 (App. D beta switch); grep-with-context of mass in sec-000, 001-008, 015, 022; titles of the remaining 30 sections only | beta (weak vertex), octet | Qualitative quirk-switch diagrams for n->p e nu (Figs 38-41) and the "beta switch" as an unknot difference (App. D); mass is stated to emerge as a solitonic property with no formula. Does not give a Q_beta factor, a weak-vertex rule in q, or an octet mass formula. Not a Hecke model | context, none |
| arxiv-math-0405126v1 | full: sec-000 (Thm 1.1), sec-002 (comments, recursion 3.3); sec-001 (proof) not read line-by-line | none | Closed form of colored Jones of T(a,b); MMR comment (3.1)-(3.2). Does not give a nuclear quantity | support (exact torus-knot Jones check) |
| arxiv-2404.03933v2 | sec-000 (intro, character measure p_N^{(l)}, Gaussian p_2 and p_1), sec-008 first 110 lines (Thms on asymptotics) ; remaining sections by title | none | Tilting-module multiplicities for U_q(sl2) at roots of unity, character measure, Plancherel limit (xi_0 = 0). Does not give a nuclear or mass quantity | none (Plancherel/TL background) |
| arxiv-1909.06797v5 | section sizes/titles surveyed, not read | none | Plancherel growth as unitary matrix model; no nuclear statement identified | none (not read) |
| arxiv-math-9906120v3 | titles/sizes only | none | Plancherel measure as limit of Charlier/Meixner ensembles; no gap quantity identified | none (not read) |
| arxiv-1107.5322v1 | titles/sizes only | m_nu (not a listed gap) | See-saw review, SO(10)/SU(5). Does not give a quantity for the listed gaps | none (not read) |
| arxiv-1202.0461v1 | title only | - | White-dwarf merger astrophysics; outside scope | none (not read) |
| arxiv-0907.4143v1 | title only | - | Symbiotic star X-ray sources; outside scope | none (not read) |
| arxiv-0901.1612v1 | title, tag | Coulomb (keyword hit) | Triple linking integral formulas; first pass found no binding rule | none (not re-read) |
| helicity03mmj | title, tag | Coulomb (keyword hit) | Higher helicities; no nuclear rule identified | none (not re-read) |
| 0406276v1 | title, tag | Coulomb (keyword hit) | Gauss linking integral on S^3/H^3; no nuclear rule identified | none (not re-read) |
| arxiv-hep-th-9504111v1 | title, tag | - | Discrete Heisenberg-Weyl and modular group; no gap quantity identified | none (not read) |
| arxiv-2012.12159v3 | title, tag | - | Funk billiards / Mahler volume; the keyword hits are billiard-geometry, not packing sums | none (not read) |
| arxiv-1510.00971v4 | title, tag | - | Periodic elliptic operators overview | none (not read) |
| arxiv-2202.06733v1 | title, tag | - | no title extracted; not identified | none (not read) |
| arxiv-1509.09018v1 | title, tag | - | Multispecies TASEP / tetrahedron equation; no gap quantity identified | none (not read) |

Coulomb column: none used. No empirical values were taken. Limitation: of 17 docs only 5 were read to a meaningful depth; 10 were judged off-topic by title and were not opened, so "none" for those is "not read", not "measured absent".


### Slice d3

# Deep pass d3 (17 docs). Read-only on /home/user/qou. Scope-(a) wording throughout.

Reading method: header-stripped full text of each section named in the "read depth" column. "Full" means every section file of the document was read in full. "Part" lists exactly what was read. "Abstract + titles" means the front matter and section list only. No corpus-grep path (audits, beans, content, computations) was run for this slice, so nothing below is a claim about what the corpus already holds.

## Closure candidates

Verdict first: no document in this slice gives a derivation rule that closes any listed gap (edge share, pairing, shell gaps/spin-orbit, bond length d, contact budget, surface term, Q_beta x2.236 and its QED part, weak vertex, electron mass, m_s/mhat, m_mu, octet masses, mirror displacement, heavy site sums). Four items can be stated as mathematical statements in the q-deformed Hecke/braid model. All four are structural checks or tooling, not gap closures, and none supplies a missing number.

### C1. Coleman-Glashow / S3 relation for the octet (gap: octet)
Source: arxiv-1206.3156v2, secs 2 and 4.3 (eqs 4, 10-17, 49-52).

Statement: take any S3-equivariant assignment M^2(aab) = M0^2 + A1(2 dm_a + dm_b) + A2(dm_b - dm_a) + quadratic S3-invariant terms (eq 4), with dm_u + dm_d + dm_s = 0. Then for splittings built through eqs (13)-(15):
(Mn - Mp) - (M_Sigma- - M_Sigma+) + (M_Xi- - M_Xi0) = O(dm^3)   [eq 16]
The S3 maps d<->s etc. (eq 17) relate the isospin splittings to the SU(3) splittings.

What the paper does not give: values of A1, A2, B1..B3. The lattice values (Table 1: A1~ = 10.15(12), A2~ = 1.828(157), ...) are fits to simulation data. Comparison only.

How to state it mathematically: any model that supplies a flavour-labelled mass function M(a,a,b) over the S3-orbit of quark-mass labels satisfies the linear identity (A1' - 2A2') - (2A1' - A2') + (A1' + A2') = 0 at first order, and the corresponding quadratic identity at second order. This follows from algebra on eq 4 alone. It says nothing about the size of A1 or A2.

Preregistered check, written before any run:
- Input: exact Fractions for A1', A2', B1', B2', B3' (arbitrary random rationals), dm_d - dm_u = e, dm_d + dm_u = s.
- Compute D1 = eq 13, D2 = eq 14, D3 = eq 15 from the model's own flavour-labelled expansion.
- PASS iff D1 - D2 + D3 equals the O(dm^3) remainder exactly: zero through order 2 in exact rational arithmetic, nonzero allowed only at order 3.
- FAIL means the model's flavour labelling breaks S3 equivariance, i.e. an implementation or structure error.
- This is an implementation-consistency check and carries no empirical content.
- Empirical comparison, not a model claim: PDG splittings from eq 3 give 1.293333 - 8.079 + 6.85 = 0.0643 MeV. Hand check of the paper's own Table 1 at LO: with A1' = 5.075 and A2' = 0.914, the three LO coefficients are 3.247, 9.236 and 5.989, which sum with signs to 0.000.
- If the owner wants a physics statement beyond the identity, the model needs a flavour-labelled octet first. The rows for m_s/mhat and the octet are not touched by this paper's content.

### C2. Loop weight and Temperley-Lieb module dimensions (gap: pairing; context for the convention-D two-row quotient)
Source: arxiv-2010.12819v2, secs 2.1-2.4 (eqs 8-15, 21).

Statements the paper gives:
- TL relations e_j^2 = m e_j, e_j e_{j+-1} e_j = e_j, with m = q + q^{-1} (eq 8).
- Standard-module dimension d^_j = C(N, N/2 + j), and irreducible-quotient dimension d-_j = d^_j - d^_{j+k} at the resonance e^{i phi} = q^{2j+2k} (eqs 10-12).
- XXZ realisation of e_j as a 4x4 matrix with entries q^{-1}, -1, -1, q (eq 21).
- Hamiltonian normalisation uses gamma with q = e^{i gamma}, m in [-2, 2] (eq 15).

The scope limit matters: the paper's physical regime is |m| <= 2. The substrate q0 ~ 1.10998 gives m = q0 + 1/q0 ~ 2.0107 > 2. Eq 15 carries gamma/(pi sin gamma), which is not defined for real q > 1 without continuation, so the paper's Hamiltonian and Virasoro results do not apply at q0. Only the algebraic TL statements (eqs 8-14) are q-generic.

Mathematical statement for the model (finite, non-affine analogue, standard): the two-row quotient of H_n(q) at generic q is TL_n with irreps indexed by two-row shapes, dimensions C(n,k) - C(n,k-1), and dim TL_n = sum over k of (C(n,k) - C(n,k-1))^2 = Catalan(n). The paper states the affine version, not this one. The finite-N version is textbook and is not cited from this document.

Preregistered check, exact integers:
- For n in {3, 6, 9, 12}, the Wedderburn blocks that carry nonzero weight y_lambda under the D-quotient are exactly the shapes with <= 2 rows.
- The sum of (f^lambda)^2 over them equals Catalan(n): 5, 132, 4862, 208012.
- PASS iff the number of blocks with y_lambda != 0 and this dimension sum match.
- FAIL says the convention-D support is not the TL quotient.
- Related Lean results are already named in AGENTS.md (conventionD_kills_antisymmetriser etc.), so this check would duplicate a corpus result; run corpus-grep path 0 before treating it as new.

### C3. Signature and Borromean-word test for (sigma1^{-1} sigma2)^m (gap: none; independent test of the word used for V^3)
Sources: gambaudo-ghys-braids-signatures-2005, pages 1-8 (Theorem A, Remarks 1-3, Theorem B); arxiv-2209.06973v1, secs 1, 5, 9, 10 (eqs for f_+ and f_-, state-sum formula, weaving links W(3,m)).

Statements given:
- Theorem A: sign_omega(alpha.beta^) - sign_omega(alpha^) - sign_omega(beta^) = -Meyer(B_omega(alpha), B_omega(beta)). Remark 2 gives sign_omega of any braid closure as a sum of Meyer terms over a word, using Burau matrices (sparse).
- Remark 3: sign(sigma_1^l) = 1 - l for l >= 1.
- Theorem B: sign + (2/3) lk3 descends to SL(2,Z) and equals -(1/3) Rademacher.
- The 2209 paper: the weaving links are ((sigma1^{-1} sigma2)^m)^, m = 1 gives the unknot, m = 2 the figure-eight knot, m = 3 = W(3,3) the Borromean rings, m = 4 the knot 8_18. All W(3,m) are stated amphichiral.
- The 2209 paper also gives, for n = 1, the framed skein relation v^{-1/2} J'(K+) - v^{1/2} J'(K-) = (v^{-1} - v) J'(K0).

Link to the model, as a statement and not a result: the corpus Borromean core is V^3 = (sigma_0 sigma_1^{-1})^3. Under the index shift sigma_0 -> sigma_1, sigma_1 -> sigma_2, that is the same braid as W(3,3). This paper therefore supplies an independent exact route to invariants of that word (signature, colored Jones by state sum). It supplies nothing for F_Bor = |tr_M(beta_Bor)| [3]_q!/q^3 until the model's trace is shown to equal a Jones/TL trace at a stated variable change. The corpus says convention D is a TL quotient; this was not verified here.

Preregistered check (compute nothing before the thresholds are fixed):
- Prediction 1: sign_{-1} of the closure of (sigma1^{-1} sigma2)^m is 0 for m = 1..6 by Remark 2. Reason offered, not proved: amphichirality with compatible orientation. FAIL on any nonzero value (it indicates an implementation error in the Burau-Squier form or a wrong orientation).
- Prediction 2: lk3 = 0 for every m, so Theorem B says Rademacher of the SL(2,Z) image is 0. Cross-check by the independent cutting-sequence definition.
- Prediction 3 (state sum, exact Laurent polynomials in t, not floats): for n = 1 the 2209 state sum for (sigma1^{-1} sigma2)^3 equals the Laurent polynomial from the skein relation above, up to the [2]^k unlink factor and the stated framing power. FAIL on any coefficient mismatch.
- No fitted constant enters. All arithmetic is exact in Q(t).

### C4. Symmetry reduction of the operator-selection LP (gap: tooling for the LP/SDP selection, not a quantity)
Source: arxiv-1012.4941v2, secs 1 and 2 (Corollary on a fixed optimal solution; Theorem on the barycenter polyhedron). Gatermann-Parrilo Theorem 3.3 (SDP) is cited there and was not read.

Statement: for LP(A,b,c) with automorphism group Gamma, an optimal solution exists in Fix_Gamma(R^n), and the reduced LP with rows summed over Gamma-orbits plus the fixed-space equations E x = 0 has the same optimum.

Use: the operator-selection LP with S_n or Wedderburn-block symmetry can be reduced to orbit variables. This is a computational equivalence, not a derivation of any gap quantity.

Preregistered check: random integer symmetric LP instances (>= 20, n = 6..9), solved with `Fraction` arithmetic both ways. PASS iff the optimal values are equal exactly in every instance. Any mismatch indicates an error in the orbit-summing code.

## Per-document table

Gap columns use the task's list. "Gives" is scope-(a): what the sections read do not give is stated, not asserted globally.

| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| arxiv-0709.3157v1 | Full: introduction, secs 1-5, conclusions, front matter | none (keyword: beta, mass) | Chiral Lagrangian with tensor sources; O(p^4) has four LECs L1..L4 (eq O4); O(p^6) basis of 117 operators (110 for n_f = 3, 75 for 2) plus 3 contact terms; f_V^perp/f_V(1 GeV) = 0.75(14) and f_T = 0.24(4) are fitted matchings. Does not give m_s/mhat or a Q_beta factor | none |
| arxiv-1211.7094v2 | Abstract + page 1; keyword counts on all 5 pages (4 hits "nuclear", all in a spin-bath context) | none | NV-centre T2 ~ 0.5 s at 77 K; magnetic-noise decoupling. Does not touch nuclear or weak gaps | none |
| arxiv-2010.12819v2 | Part: secs 2.1-2.4 in full (TL algebra, standard modules, Hamiltonian, indecomposability, Koo-Saleur generators); section list of all 52; intro and appendices not read | pairing (context) | TL relations (eq 8), module dimensions (10)-(13), resonance e^{i phi} = q^{2j+2k} (11), XXZ matrix (21), central charge c = 1 - 6/(x(x+1)) (32). Regime |m| <= 2 excludes q0. Does not give a Coulomb or mass quantity | context (C2) |
| arxiv-1012.4941v2 | Part: front matter, intro, sec 2 (Corollary + barycenter Theorem); secs 3-8 titles only | LP/SDP tooling (contact budget indirectly) | Symmetric-LP reduction to the fixed space (C4). Does not give a physical quantity | tooling (C4) |
| s00601-022-01745-1 | Full (editorial, both pages and reference list) | binding | History of chiral EFT nuclear forces; no formula | none |
| 978-3-98547-562-9-volume-4-chapter-5483 | Abstract + section titles only (10 files); body not read | none (Coulomb tag from keyword) | Floer theory and birational geometry; abstract states cohomological McKay correspondence and quantum cohomology of birational Calabi-Yau manifolds. Nothing on a gap quantity found | none |
| arxiv-nucl-th-0507064v2 | Full: secs 1-3.2 (virial coefficients and pressure) including Tables 1 and 2; sec 3.3 onward (entropy, energy, conclusions) skimmed to the end of the pressure section only | binding/beta (keyword) | b_n = (1/(2^{1/2} pi T)) integral dE e^{-E/2T} delta_tot(E) - 2^{-5/2} (eq 5); delta_tot = sum (2J+1) delta (eq 6); unitary limit b_2 = 3/2^{5/2} = 0.530; neutron b_n ~ 0.31 (full), 0.29 with CIB; a_np = -23.768 fm, r_e = 2.68 fm. Uses empirical Nijmegen phase shifts. Does not give a binding or weak-vertex rule | comparator only |
| gambaudo-ghys-braids-signatures-2005 | Part: pages 1-8 in full (abstract, Theorems A-C, Remarks 1-3, Burau intro); pages 9-40 not read | none direct | Exact signature formula for braid closures (C3). Does not give a mass, binding or Coulomb quantity | context for the word V^3 (C3) |
| arxiv-math-0508291v1 | Part: secs 3.1-3.3 in full (class-algebra structure constants, Plancherel-chain CLT, S_n i-cycles); intro, secs 2, 4-6 not read | pairing (classical q = 1) | Lemma countsol: number of products in classes equals prod |C_j| sum_chi (dim chi^2/|G|) prod chi(C_ij)/dim chi * conj(chi(C_k)/dim chi). Corollary: random-walk eigenvalues are chi(C)/dim chi with multiplicity dim chi^2. Thm main1 and limgroup: W = sqrt(C(n,i)(i-1)!) chi^lambda(C)/dim lambda is normal with error <= A_i n^{-1/4}. Group case only, no q-deformation, no Hecke algebra | context at q = 1 |
| arxiv-2605.20846v1 | Abstract + section list; sec 2 file is a heading only | none | Presentations of S^2 bordisms in Cob(3), P/L-monoids. Nothing on any gap | none |
| arxiv-hep-lat-0003021v3 | Abstract + section titles | none | Low-lying staggered Dirac eigenvalues, rho(lambda) ~ (lambda - lambda_0)^{1/2} above T_c; a determination of the chiral transition location. Does not give gap quantities | none |
| arxiv-2209.06973v1 | Part: secs 1, 5, 9 in full; sec 10 start (3-braid words); secs 2-4, 6-8, 11 not read | none direct | Colored-Jones state sum: f_+ and f_- crossing weights, skein relation at n = 1, weaving links W(3,m) including Borromean (C3). Does not give a Coulomb site sum | context (C3) |
| arxiv-2406.18369v2 | Abstract + section titles | none | Spectral-geometry survey (Weyl law, isospectral tori). Does not give a gap quantity | none |
| arxiv-1511.09168v2 | Abstract + sec 4.1 (combinatorial R) | none | n-species TAZRP, combinatorial R as quantum R at q = 0 (NY-rule, formula for Q_i). q = 0 only; nothing at generic q | none |
| arxiv-2205.01282v2 | Abstract + section titles | none | Proof of the GPPV conjecture for plumbed spheres; Gauss-sum vanishing. Does not give a gap quantity | none |
| arxiv-1206.3156v2 | Part: secs 1, 2, 3.1, 3.2 (to Table 1), 4, 4.1-4.3, 5 start, 6, 7.1, 7.2 (eqs 53-57) in full; secs 7.3, A, B and tables 4-6 not read | octet, beta (QED part in the sense that QCD part is separated), m_s/mhat (via dm_s) | S3-symmetry relations for the octet (C1). Lattice fits: n - p QCD part 3.13(15)(16)(76) MeV, Sigma 8.10(14)(33)(193), Xi 4.98(10)(21)(120); coefficients 0.599, 1.553, 0.954 in units of (M_K0^2 - M_K+^2). Lattice values, comparison only. Not a Coulomb column (neither corpus coulomb_energy_mev nor lattice coul_beta_MeV): this is a hadronic QED/QCD split | comparator; structural identity (C1) |
| arxiv-2002.04901v5 | Abstract + section titles | none | Derived completion, weak proregularity, prisms. Keyword match is spurious | none |

## Remarks on the first pass

The first pass rows for these documents are not contradicted. One difference: first pass listed arxiv-1206.3156v2 as comparator with Coleman-Glashow as a check; this pass additionally states the S3-equivariance identity as a model-side structural statement (C1) and records that it does not involve any fitted coefficient.

## Not done

- No run of any check above. All four are preregistered text only.
- Unread material in documents with partial depth is unread, not empty. The largest unread sections are arxiv-2010.12819v2 secs 3-8 and appendices (about 190 kB of text), gambaudo-ghys pages 9-40, arxiv-math-0508291v1 secs 4-6, and arxiv-2209.06973v1 secs 6-8.


### Slice d4

# d4 deep pass (17 docs, slice /tmp/slices/d4.json). Read-only on /home/user/qou. Nothing was run on the model.

Honest summary: no document gives a derivation rule that closes any open gap. Four statable candidates below, ranked; none is a closure. Depth is uneven: 6 docs read in the relevant sections, 11 are off-topic and only their opening sections and keyword hits were read (stated per row). Coulomb columns named below: the corpus column is coulomb_energy_mev, the lattice column is coul_beta_MeV; the QMC numbers here come from a third source (pp Coulomb inside AV6'/N2LO potentials) and are comparison only.

## Closure candidates (scope-(a): "does not give" wording)

### K1. Coulomb pair kernel as the Green function of the ambient space (gap: heavy site sums; mirror displacement). Source 0510388v1 sec-006 (scalar Green operators), sec-008 (Thm 4, Maxwell on S3/H3), sec-002 (Thm 1 kernels), sec-056.
Statement the doc gives: fundamental solutions phi0 = -1/(4 pi a) in R3; -(1/4pi^2)(pi-a)cot a on S3 (Delta phi0 = delta - 1/(2pi^2)); -(1/4pi)(coth a - 1) in H3 (decay at infinity). Hyperbolic scalar uniqueness is NOT settled in the doc (sec-006 comment; sec-056 shows the vector Green operator in H3 is non-unique).
Mathematical form for a Hecke/braid site model: E_C = sum_{i<j} Z_i Z_j kappa(a_ij), kappa_flat = 1/a, kappa_S = (pi-a)cot(a)/pi = 1/a - 1/pi - a/3 + ..., kappa_H = coth a - 1 = 1/a - 1 + a/3 - ... (units of the curvature radius R). Consequence: the first curvature correction is a constant per pair, so it appears as a term proportional to Z(Z-1)/2, indistinguishable from a relabelled Coulomb coefficient. The doc gives no rule tying R to q0 or to hbar_q; without such a rule R is a free parameter and using it would be a fit.
Preregistered check (written before any run):
 P1 (transcription, no model): at mp.dps=50, residual of the radial Laplacian formulas of sec-006 applied to phi0_S (target -1/(2pi^2)) and phi0_H (target 0) at a in {0.3,0.7,1.1,2.0,2.9 (S3 only for <pi)}; pass if all |residual| < 1e-30.
 P2 (model-facing, parameter-free, flat limit only): rho = DeltaE_C(7Be-7Li)/DeltaE_C(3He-3H) computed from the model's own site graph with kappa=1/a and one common bond length (cancels in the ratio). Pass if |rho_model/rho_AME - 1| <= 0.15 with rho_AME taken from AME2020 mass differences at run time; report which Coulomb column the site graph used. No curvature term may be switched on unless a rule for R is stated first; none exists in these documents.
 Status: unrun. It is a statement of a kernel, not a derivation of any nuclear quantity.

### K2. Split of the n-p mass difference into QED and QCD parts as the comparison target for Q_beta (gap: QED part of beta; Q_beta factor). Source s10052-020-08615-2 sec-008 (Eqs 26-34), sec-011, sec-014 (Eqs 62-65), sec-023..025 (Eqs 101-108), sec-028 (Eq 109), sec-030 (items 1-16).
Gives: m_QED = m_el + m_Fbar + m_F2 + m_Sbar (Eq 28); m_el = 0.75(2) MeV (Eq 101) from form factors; m_Sbar = -0.17(16) (Eq 104); m_Fbar, m_F2 about -0.0004, -0.0039 (Eq 105); result m_QED(p-n) = 0.58(16) MeV (Eq 106/113) and m_QCD = -1.87(16) (Eq 107/114). The inputs are measured form factors and structure functions plus a Reggeon-dominance assumption; this is a data-driven evaluation, not a rule derivable in a q-deformed model. Eq 109 gives an explicit elastic correction in terms of G_E, G_M; a model would need its own G_E, G_M, and none is stated.
Use that is mathematically statable: the target Q_beta must be declared QED-inclusive (T_full = 0.7823334 MeV) or QED-free (T_QCD = 1.87 - 0.511 = 1.359(160) MeV) before comparing a model cell. Which one epsilon means is the owner decision of bean qou-99qc; I do not make it.
Preregistered check: for each ruled cell Q in {0.4447004 (z_D, order-zero E0), 0.8798906 (z=q), 0.65185631 (dashboard cell), 0.353415698 (bar-odd letter)}, report Q/T_full and Q/T_QCD; pass criterion for either target: |Q/T - 1| <= 0.10. Arithmetic done now (no model run): Q/T_QCD = 0.327, 0.647, 0.480, 0.260, none inside the window. So the QED-free target moves every ruled cell farther from its target, because the EM part lowers n-p; this does not help any cell. Numerology guard: (m_n-m_p)/m_QED = 1.293/0.58 = 2.23 sits within the +-0.16 MeV error of sqrt5 = 2.236; that is a coincidence inside the error band and is NOT a candidate for the "x2.236" gap.

### K3. Light-nucleus benchmark numbers for bond length d, mirror displacement and shell structure (comparison only). Source arxiv-2207.07246v2 sec-017, sec-018, sec-039, sec-040 (Tables 1-2), sec-042 (Tables on radii), sec-047.
Gives (AV6' with pp Coulomb with proton form factor; local N2LO): E0 (MeV) 2H -2.24(4)/-2.203(2); 3H -7.953(5)/-7.74(1); 3He -7.336(6)/-7.11(1); 4He -26.162(4)/-25.00(1); expt 2H -2.22, 3H -8.48, 3He -7.72, 4He -28.30. Point radii r_m, r_p, r_n (fm): 3H 1.7261, 1.6240, 1.7751; 3He 1.7426, 1.7962, 1.6289; 4He 1.4716, 1.4736, 1.4693; 2H 1.98(2). N2LO: 3H 1.7497, 1.6430, 1.8007; 4He 1.4860, 1.4882, 1.4834; 2H 1.991.
Derived here, by arithmetic from those tables: 3He-3H binding difference 0.617 (AV6') and 0.63 (N2LO) against 0.76 expt, so pp Coulomb alone accounts for about 81 percent of the experimental mirror displacement in these potentials; the same sign convention applies for the 3H/3He pair. For a regular tetrahedron the vertex-to-centre distance is a*sqrt(3/8), giving a = 2.40 fm (AV6') / 2.43 fm (N2LO) for 4He; the deuteron separation is 2*1.98 = 3.96 fm. These are data-derived lengths, not derivations of d.
Falsifiable statement for a one-bond-length model: for A=3 the three sites are equivalent, so r_n(3H)/r_p(3H) = 1 exactly. Benchmark gives 1.7751/1.6240 = 1.093 (AV6') and 1.8007/1.6430 = 1.096 (N2LO); 4He gives 1.003. Preregistered: a model with a single universal d fails the A=3 test if |ratio - 1| > 0.02; it fails (scope-(a): a single universal bond length does not reproduce the like-pair vs unlike-pair separation seen in these potential models). The potentials are phenomenological with fitted parameters, so this is a benchmark, not evidence about the framework.
Does not give: spin-orbit/shell gaps, contact budget or surface term as a rule (the PIMC doc only builds the v_LS term into the potential, sec-017).

### K4. Natural semiclassical parameter of the quantum-group 6j symbol versus hbar_q (gap: m_mu; why hbar_q^2). Source arxiv-1202.4698v3 sec-007, sec-008 (Eqs U, Delta, Vol, saddle equation), sec-009 (Eqs 6j-asymptotics, quasclas).
Gives: with q = e^{i pi b^2}, the b-6j symbol has quasi-classical form exp((1/(2 pi i b^2)) W), whose imaginary part is the volume of a hyperbolic tetrahedron (Murakami formula, Eq (volume)); for the figure-eight complement two ideal tetrahedra give 2.0299 (Vol = 2 Cl_2(pi/3); Lambda/Cl_2 coefficient as in AGENTS). The expansion parameter is b^2, i.e. ln q (here |2 pi b^2| = 2 ln q0 for q0 = 1.10998), not hbar_q = 1 - q^-1.
Arithmetic (no model): Vol/(ln q0)^2 = 2.02988/0.10435^2 = 186.4 against Vol/hbar_q^2 = 206.77 (the pinned ratio); an 11 percent difference. So the doc's natural parameter does not reproduce m_mu/m_e; reading hbar_q^2 as the semiclassical parameter is therefore an extra identification not supplied by the doc. Preregistered check: Vol/(2 pi b^2 coefficient)^2 at q0 within 1e-3 of 206.768; pass criterion fails (186.4). Scope-(a): does not give the hbar_q^2 factor.

## Not candidates, but usable as method (rows below)
- Rivin 9907032 sec-013 Thm "hext": existence of a (weak) linear hyperbolic structure on an ideally triangulated 3-manifold is an LP (angle sums pi per simplex, 2 pi per edge) with a dual certificate given by normal surfaces of negative Euler characteristic. Template for primal/dual certificates (matches the LP/SDP dual discipline); does not give Vol or any gap quantity.
- Flyspeck 0902.0350 sec-007, sec-008: refutation of each tame graph by an LP infeasibility certificate with interval arithmetic (2565 of 2771 verified, 206 open). Template for a certified contact-budget infeasibility check; it states no kissing number or contact count itself.

## Table
| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| arxiv-0911.3693v1 | heads of sec-000, 001, 002 only; rest not read | Coulomb (lattice) | Quadrilateral-lattice integrability and tetrahedron equation (sec-002 elementary-geometry fact); no Coulomb sum | does not give any gap quantity; off-topic |
| arxiv-1602.04574v2 | heads of sec-000..002 and keyword grep (only hit is the reference list) | Coulomb | Multispecies zero-range process, 3D R-operator | does not give anything for the gaps |
| s10052-020-08615-2 | sec-008, 011, 014, 023, 024, 025, 028, 030 in full; sec-022 empty; sec-001-007, 009-010, 012-013, 015-021, 026-027, 029, 032-034 not read | beta (QED part), mass | m_QED = 0.58(16) MeV, m_QCD = -1.87(16) (Eqs 106-107), decomposition Eq 28, elastic 0.75(2) Eq 101 | comparison only (K2); not derivable in the model; Coulomb columns not applicable |
| arxiv-1202.4698v3 | sec-000 (partial), 001, 002 heads; sec-007, 008, 009 in full; sec-010-032 not read | m_mu (hbar_q^2) | b-6j semiclassics gives tetrahedron volume with parameter b^2 (K4) | does not give hbar_q^2; 11 percent off if ln q is used |
| symmetry-11-01298 | sec-000-006, 012, 013, 016, 018, 019, 021 in full; sec-014, 015 read; sec-007-011, 017, 020 not read (listing says 007-011 are octonion/torus-bundle material) | mass (electron), beta | Charge spectrum {0,+-1/3,+-2/3,+-1} e from Hirzebruch defect h = 3 sigma(M) - p1 = Qe (Eq 22); states mass and couplings are not computed (sec-000, sec-021); duplicate of arxiv-1910.09966v1 | does not give an electron mass or Q_beta rule; its cosmology numbers (e-folds, Omega_Lambda) are fits to data |
| arxiv-0902.0350v1 | sec-000, 002, 003, 007, 008 (first ~60 lines each); sec-004-006, 009-011 not read | contact budget | Flyspeck status; LP certificates for contact-graph refutation (method) | does not give a kissing or contact count |
| jensen-nenciu2006a | sec-000 and head of sec-002; rest not read | beta (golden rule) | Resonance behaviour of a threshold zero eigenvalue under perturbation (Schrodinger, odd dim) | does not give a Q_beta factor |
| 0510388v1 | sec-000, 001 (empty), 002, 004, 006, 008, 056; sec-003, 005, 007, 009-055, 057-061 not read | Coulomb heavy site sums; linking | Green functions on S3/H3 (K1); Gauss linking integral kernels (Thm 1: (pi-a)cot a, (pi-a)csc a, csch a); Maxwell on S3/H3 (Thm 4) | K1 candidate; does not give R(q0) or the site geometry |
| arxiv-math-9907032v1 | sec-000, 003, 012, 013 in full; sec-002, 004-011 not read | contact budget | Delaunay/dihedral-angle LP conditions (sum rule Eq sumdih); linear hyperbolic structure LP and its normal-surface dual (sec-013) | does not give a number; method only |
| arxiv-math-0410233v4 | heads of sec-000-002 only; rest not read | none | Bounds on cusp shape under Dehn filling; abstract notes cusp-volume packing bounds | does not give any gap quantity |
| arxiv-hep-th-9609174v2 | head of sec-000 and keyword grep | none | Orthogonal polynomial asymptotics for chiral unitary ensembles (Theorem 1) | does not give anything for the gaps |
| arxiv-hep-ph-9511320v1 | sec-000, 001, 007, 011 and one line of 010; sec-002-006, 008, 009, 012 not read | octet masses; binding | Weinberg-term low-energy theorem 1/F_pi^2 reproduced by rho exchange with KSFR M_rho^2 = 2 g^2 F_pi^2 (sec-000); form factors F1,F2 with LECs (Eqs fft, ffv) | does not give octet mass relations or quark-mass dependence |
| arxiv-hep-lat-9806003v2 | heads of sec-000-002 and keyword grep | none | RMT unfolding of Dirac spectra | does not give anything for the gaps |
| arxiv-2301.02038v1 | head of sec-000-002 and keyword grep (0 hits) | none | Diffieties / secondary calculus | does not give anything for the gaps |
| arxiv-2507.12454v1 | heads of sec-000-002 and grep ("Coulomb" only as Coulomb branch) | none | Character varieties; k=4,n=2 trace-coordinate example (Fricke) | does not give a Hecke trace rule for the nuclear model |
| arxiv-1608.07234v3 | heads of sec-000-002 (intro, derived Hecke algebra) and index; large body not read | none | Derived Hecke algebra of arithmetic groups (Ext over p-adic Hecke algebra) | name overlap only; no relation to the q-Hecke braid algebra |
| arxiv-2207.07246v2 | sec-017, 018, 039, 040, 042, 047; sec-013-016, 019-038, 041, 043-071 not read | binding (light nuclei), Coulomb, bond length | Tables of E0 and radii (K3); pp Coulomb via v^C P^p P^p with proton form factor | comparison only; third Coulomb source (neither corpus coulomb_energy_mev nor lattice coul_beta_MeV) |


### Slice d5

# Deep pass, slice d5 (16 documents). Scope-(a) wording throughout ("does not give").

## Literature section
Slice covers few-body EFT, NCG standard model, division-algebra generations, string-pair fermions, q-geometry (quantum hyperbolic, NZ matrices, 3D lattices), KL-Finkelberg weak quasi-Hopf categories, colored Jones, and unrelated-by-keyword items (Coulomb-gas tag false: grep "Coulomb" returns 0 hits in 9 of the tagged docs). Corpus Coulomb columns (coulomb_energy_mev, lattice coul_beta_MeV) are not used by any document read here.

## Closure candidates (ranked; none closes a gap)
No document in this slice states a derivation rule that closes a named gap. Three give a mathematical statement worth recording as a REQUIREMENT or CONSTRAINT. None is a closure.

### C1. Yukawa trace sum rule (Chamseddine-Connes-Marcolli, arxiv-hep-th-0610241v1, eq. 4.15-4.17, Lemma 4.6)
- Gives: Tr(k*_(1)k_(1) + k*_(3)k_(3) ...) = 2 g^2, which with k = (g/2M) m yields sum over generations of (m_nu^2 + m_e^2 + 3 m_u^2 + 3 m_d^2) = 8 M^2 (eq. 4.16), one relation among all 12 fermion masses and the W-scale M. Free moduli remain: C3 has real dimension 10, C1 dimension 21 (Prop 2.24, Lemma 2.27).
- Does not give m_e, m_mu, m_s/mhat or octet masses individually.
- Mathematical statement for a q-deformed Hecke/braid model: a normalisation constraint "sum over Wedderburn blocks lambda of y_lambda * (squared block mass) = const" fixing one linear combination of squared masses. Whether the sum weights are 1, 1, 3, 3 (colour multiplicity) is the content to match against the tower.
- Falsifiable preregistered check (written before any run): with m_e set by CAL-1 and m_mu/m_e = Vol(4_1)/hbar_q^2 at the proton-pin q0, the constraint predicts an upper bound m_e^2 + m_mu^2 < 8 M^2 / (flavour weights) for any M; test: the model's own M (from W-scale in the model, if defined) must satisfy 8 M^2 >= m_tau^2 + m_mu^2 + m_e^2 with the model's m_tau. This is a consistency inequality, not a prediction; it fails if the model assigns M below m_tau/sqrt(8). Not run.
- Verdict: requirement/context.

### C2. Kazhdan-Wenzl rigidity (arxiv-2101.10016v16, Sec. 25 and Theorem 2.6)
- Gives: ribbon fusion categories with sl_N Verlinde fusion rules are classified by a root-of-unity parameter q (and a cocycle twist), so the associator is determined by fusion rules plus one scalar. Stated for roots of unity, pseudounitary.
- Does not give anything at real q > 1 (the QOU archimedean point), and does not give trace values or masses.
- Statement for QOU: the choice of Hecke associator at generic q is a single scalar; a model assignment that needs a second free scalar per Wedderburn block is outside the classification. Check (preregistered): count free scalars per block in the weak-vertex placement; classification predicts 1. Not run.
- Verdict: context.

### C3. Neumann-Zagier twisted 1-loop data for 4_1 (s40687-023-00400-3, Sec. 3.1, 5.1)
- Gives: gluing matrices G, G', G'' for 4_1 with shapes z1=z2=(1+sqrt(-3))/2 and a combinatorial flattening (f, f', f'') = (0,0),(1,1),(0,0); twisted 1-loop invariant tau^CS(T,t) formula from these.
- Does not give a relation to m_mu/m_e beyond the hyperbolic volume already used; does not give q-dependence at real q.
- Verdict: context (data for Vol(4_1) side of CAL-2 only).

## Per-document table
| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| arxiv-1211.1812v5 | 3.3 main result (sec-008) in full; headings of all 16 | Coulomb (keyword false: no "Coulomb" in text) | Presheaf of tensor categories of superselection charges on curved spacetimes; no nuclear content. Does not give a Coulomb or binding quantity. | none |
| arxiv-2007.15570v1 | sec-003 (nuclear configuration) in full, sec-012 (correlation effects) in full, headings of all | binding | Hamiltonian H = sum p^2/2m + v_ij(AV18) + V_ijk(IL7); the three-body parameters are fitted to A=3-10 spectra (sec-003). Mean-free-path/transparency results. Does not give a derivation rule for edge share, pairing or bond length; empirical/fitted comparator only. Short-range correlation hole ~1-2 fm (sec-012) is a comparison number. | comparator |
| arxiv-0801.0129v3 | Conclusion (sec-012) in full, headings of all 14, no Coulomb hits | Coulomb (keyword false) | Quantisation of 3D circular quadrilateral lattices; two solutions of the tetrahedron equation. Does not give a lattice Coulomb/Madelung sum. | context |
| arxiv-1307.6697v2 | sec-006 (figure-eight example) opened; headings of all | none | Edge/face gluing equations for 4_1 flag tetrahedra, PGL(3) representations. Does not give nuclear quantities. | context |
| arxiv-2101.10016v16 | Sec. 25 (Kazhdan-Wenzl) in full; headings of 82 sections; grep for nuclear/Hecke hits | beta, braid-hecke | See C2. Does not give a weak-vertex placement or Q_beta factor. | context |
| arxiv-1101.2451v2 | intro (sec-000) and headings; grep | none | Navier-Stokes/Einstein duality; no nuclear content. | none |
| s40687-023-00400-3 | sec-003, sec-009 (4_1), sec-013 (4_1 continued) | none | See C3. | context |
| agt-v7-n2-p13-s | sec-001 to sec-003 (building blocks, QHG pseudomanifolds); headings of 25 | none | Flat/charged ideal tetrahedra and matrix dilogarithms R_N for odd N (state sums at roots of unity). Does not give real-q trace values. | context |
| arxiv-nucl-th-0610105v2 | sec-000 to sec-006 read in full (intro, EFT equations, 2-,3-,4-body sectors, spectrum) | binding, contact budget | Faddeev/Yakubovsky equations (eq. faddeq, eq:yaku); limit cycle lambda_3(Lambda) = (c/Lambda^4) sin(s0 ln(Lambda/L3) - arctan(1/s0)) / sin(s0 ln(Lambda/L3) + arctan(1/s0)), s0 = 1.00624, c = 0.074 +/- 0.003, scale factor exp(pi/s0) = 22.7. Requires one 3-body input L_3 (a fitted/measured energy). Does not give an L_3 from the model; does not give a bond length d. Universal-correlation comparator only. | comparator |
| kwiat-2024-jhepgc-elementary-fermions | sec-001, 005, 006, 007 in full (coupled-string model, eqs 18-34); headings of all | mass (electron, octet) | Two coupled real strings with coupling proportional to m reproduce the Schroedinger equation with hbar tied to string tension (eq. 28-32). Does not give a mass formula for m_e, m_mu, or the octet. Heuristic, not a statement in a Hecke/braid model. | context |
| arxiv-math-0605242v1 | sec-003 (packing problems) in full; headings of all | contact budget | Integer-programming formulation of shipment/packing problems; Graver-basis polynomial-time algorithm for n-fold IP. Gives an algorithmic tool for integer contact-count problems, not a contact budget. | context |
| arxiv-math-0411505v2 | sec-000, 002, 004, 006 (definitions, zeta function, enhanced arc graph, Lin-Wang theorem); headings of 22 | beta, braid-hecke | Noncommutative algebra A(A) with q-commutation relations; Jones polynomial from flows on the arc graph (Thm via Bass-Ihara-Selberg zeta). Does not give weak-vertex placement; relevant to Habiro/tower side only as an exact Jones formula. | context |
| arxiv-math-0005296v1 | whole text (references + front matter, 2 sections) | none | Two lens spaces distinguishing Ohtsuki from the SO(3) invariant. Does not give nuclear content. | none |
| arxiv-hep-th-0610241v1 | sec-006, 007, 020 in full; headings of 26 | mass | See C1 (eq. 4.15-4.17, Prop 2.24). Does not give individual masses. | requirement |
| arxiv-hep-ph-0003017v2 | grep for nucle/shell/Coulomb across 92 sections; sec-036 hits; no nuclear shell or spin-orbit rule found | mass, shell gaps | Random-matrix universality for Dirac spectra. Does not give shell gaps, spin-orbit or m_s/mhat. | none |
| arxiv-2306.13098v2 | sec-000, 010, 013, 014 in full; grep of mass/charge hits in the rest | mass (generations) | S3 order-3 automorphism psi with psi^2(A) + psi(A) + A = 0 and coefficients a=(sqrt3-1)/2, b=(-sqrt3-1)/2 (a+b=-1, ab=-1/2); three color generations. Does not give masses; charge operator works for one generation only (sec-011). | context |
| arxiv-2603.25236v1 | front matter (abstract + opening) | none | Gaussian concentration of the lattice Yang-Mills action. Does not give nuclear content. | none |

## Honest summary
Read about 45 percent of the text of the high-priority documents (nucl-th-0610105, kwiat, hep-th-0610241, 2306.13098, 2007.15570 partial, 0411505 partial). 2101.10016 (810 kB) and hep-ph-0003017 (213 kB) were read by section grep plus one in-depth section each, not in full. No closure candidate found; no derivation rule for edge share, pairing, shell gaps, bond length d, contact budget, surface term, Q_beta factors, weak vertex, m_e, m_s/mhat, m_mu, octet, mirror displacement or heavy site sums.


### Slice d6

# Deep pass d6 (17 docs). Scope-(a) wording throughout: "does not give" = not found in the sections read.

## Closure candidates (none closes a listed gap; two are mathematical rules usable inside the Hecke/braid model)

### C1. Habiro/Masbaum cyclotomic rule for twist-knot colored Jones (0306345v1) -- relevant to the c_k ladder / Q_beta Habiro element, NOT to a named gap directly
Source: Masbaum, Thm 1.1 eq (7) c_{n,+} = (-1)^n a^{n(n+3)/2}/{n}!, eq (5) <R_n,S_n> = (-1)^n {2n+1}!/{1}, Thm 3.2 (c_{n,p}), Thm 5.1 eq (49):
J'_{K_p}(N) = sum_{n>=0} f_{K_p,n} * {N-n}{N-n+1}...{N+n}/{N}, f = a^{n(n+3)/2} c'_{n,p}, {k}=a^k-a^-k, q=a^2=A^4.
Special cases stated: figure-eight (K_{-1}) f_n = 1; left trefoil (K_1) f_n = (-1)^n a^{n(n+3)}.
How to state: define in H_n(q) the Habiro basis P_n(N) = prod_{k=1..n} {N-k}{N+k}; the figure-eight colored Jones is the all-ones cyclotomic sum. This is a derivation rule with no fitted input and a closed coefficient. It fits the "figure-eight = muon pin Vol(4_1)" anchor and gives an exact organising basis for a Q_beta series, but does not give the Q_beta x2.236 factor, the QED part or any weak vertex.
Hand check done (arithmetic only, not a code run): N=2 fig-8: 1+{1}{3} = q^2-q+1-q^-1+q^-2 (correct known J); N=2 trefoil: 1 - q^2*{1}{3} = q+q^3-q^4 (correct left trefoil).
PREREGISTERED check (write before run): for N=2..6, in exact Laurent arithmetic, (i) fig-8 sum over n<N equals the standard figure-eight colored Jones J'_{4_1}(N); (ii) trefoil sum equals J'_{3_1}(N) (K_1 left-handed); (iii) terms n>=N vanish identically. Pass = exact polynomial equality for all N. Failure of any N falsifies my reading of {.} conventions, not the theorem. Only then evaluate at q0 (proton pin) as a comparison.
Scope: statement is about colored Jones; connecting it to Q_beta ladder coefficients c_k is a separate, unproved identification (conditional, not established).

### C2. Charge-factor structure of the n-p mass splitting (lattice2021-543) -- comparator + structural template for the "QED part of Q_beta" gap
Source eqs (12), (19), (20), (18). Strong part: (Mn-Mp)_QCD = -2 dm_ud^QCD [N^M_1 - N^M_2 - N^M_3]. QED part: (q_u^2-q_d^2)[N^self_1 - N^self_2 - N^self_3 - N^exch_23] + sea-loop terms + counterterms. The charge dependence enters only via (q_u^2-q_d^2) times a diagram sum, with q_u=2/3, q_d=-1/3 so q_u^2-q_d^2 = 1/3.
How to state in the model: if a braid/Hecke trace assigns self- and exchange-contributions per strand pair, the QED part of the splitting is predicted to be (1/3) * (S - E) with S,E the self/exchange traces (a charge-weighted linear form). This is a structural rule only; the document does not give S or E in closed form (they are lattice correlators) and eq (18) carries a scheme constant -22.595 with log(a mu).
Comparison values only (not derived): Mn-Mp = 1.73(69) MeV [exp 1.29333205(51)], QCD 3.10(59), QED -1.16(25) MeV (eqs 26-28). No nuclear Coulomb column is used or implied.
PREREGISTERED check: any model prediction of the QED part must satisfy the ratio test QED_part(p)/QED_part(n-p) fixed by charges, i.e. be exactly proportional to (q_u^2-q_d^2); a model whose QED part is not linear in (q_u^2-q_d^2) at fixed diagrams is falsified. Numeric agreement with -1.16(25) is then a comparison, not a fit.

### C3. Golden-rule width as a rule for a weak vertex (jensen-nenciu2006b) -- gives a width formula, no Q_beta factor
Source: eq (1.11) F(z,eps) = E0 P0 + eps P0 W P0 - eps^2 S(z,eps) - z P0, Thm 1 (2.2)-(2.6): resonance lambda_eps = x0(eps) - i Gamma(eps), Gamma = -I(x0,eps); error O(eps^2) for G in C^{n,theta}, n+theta>1; degenerate case Thm 4 (reduced Hamiltonian h(eps) of (2.23)).
How to state: for a weak vertex W = A* D A on a Hecke/braid state space with a bound state E0 in the continuum, Gamma = eps^2 * Im<Psi0, A* D G(E0+i0) D A Psi0> + O(eps^3). It fixes the FORM of a width given W and the spectral data G; it does not fix W or its normalisation, so the weak-vertex gap is not closed.
PREREGISTERED check: Gamma must scale as eps^2 (log-log slope 2.00 +- 0.05 over eps in [1e-3,1e-2]) in any finite-dimensional model with a continuum approximated by a dense spectrum; slope far from 2 falsifies the implementation.

## Per-document table
doc_id | read depth (sections) | gap | gives | verdict
--- | --- | --- | --- | ---
lattice2021-543 | all 9 (sec-000..006 in full; refs skimmed) | beta/mass: QED part of n-p splitting | eqs (10)-(12),(18)-(20): charge-factor decomposition; values (24)-(28) | comparator + template (C2); no derivation of S,E
arxiv-1704.06561v2 | sec-000 intro, sec-004 B (fig 3 text), sec-007 VI (eqs 56-60) in full; other 12 by title only | mass m_d-m_u, EM shift | eq (57) (M_K+^2-M_K0^2)_QED = 8 pi alpha_em M_K [..]; eq (59) ChPT fit form; results (1)-(15) | comparator only (lattice meson splittings); does not give nucleon/nuclear Coulomb
arxiv-2212.04436v1 | pages 1-3 of 6 | beta: none | pionless-EFT neutron matter energies via hidden-nucleon NQS, eq (1)-(3) | none; does not give a beta or Coulomb quantity; pages 4-6 unread
arxiv-1001.2933v4 | sec "Figure-Eight Knot" in full (eqs 5.40-5.45); other 25 titles only | Coulomb tag spurious | A-polynomial A(l,m)=l-(m^4-m^2-2-m^-2+m^-4)+l^-1 eq (5.43); flat connections A+- tied to complete hyperbolic metric at m=+-1 | context for Vol(4_1) anchor; does not give a gap quantity; (algebraic check at m=1 gives l=-1)
arxiv-1606.01832v3 | titles of 9 sections only | beta (keyword noise) | commutative algebra (a-adic flatness) | none
0306345v1 | sec-000, 001, 003 (partial), 005 in full | braid-hecke / Habiro | Thm 1.1, 3.2, 5.1 (see C1) | closure-adjacent candidate C1
arxiv-1203.6041v2 | titles only (13 sections) | Coulomb tag spurious | isospin-2 pipi phase shifts, lattice | none; does not give Coulomb/binding
arxiv-0904.1247v3 | titles only (32) | none | Hecke category = 2-dualizable CY monoidal; center/trace = character sheaves | context; does not give a number or q-formula for a gap
arxiv-0905.1873v2 | all 4 pages | binding | eq (2) SRG flow dH/dl = -(4/l^5)[[T,H],H]; E(3H)=-8.473(4), E(4He)=-28.50(2) MeV (chiEFT, fitted NNN); induced 4-body ~50 keV at l=2 fm^-1 | comparator only; does not give bond length, pairing, shell or contact budget
jensen-nenciu2006b | pages 1-5 (statement of Thm 1, assumptions A1-A5) ; pages 6-14 unread | beta weak vertex | width formula, C3 | requirement-level; does not give a coupling
1-s20-s009731651830061x-main | abstract/titles only | none | Gog/Magog constant-term formulas | none (combinatorics; beta tag noise)
arxiv-math-ph-0010012v1 | titles only | none | random polynomials | none
arxiv-math-0605314v1 | sec-039 (eq of tau_zeta, Omega_r), sec-002, "Knots" title; 72 titles scanned | coulomb tag spurious | Omega_r = sum [i+1] V_i; I_r(L)=J_L(Omega_r..); tau_zeta(M)=I_zeta(L)/(I_zeta(U+)^s+ I_zeta(U-)^s-) | context for Habiro/WRT side; does not give a physical gap quantity
arxiv-math-0608414v1 | titles only | none | transseries/Borel summation | none
arxiv-math-0010054v1 | titles only | none | 3-forms in 6,7 dimensions | none
arxiv-hep-th-9310070v1 | all 9 pages | binding (volume term) | eqs (1.3),(1.5),(2.4),(3.9): quantum pentagon; classical limit = Rogers identity; theta^N=1 version on Fermat curve | context for Li2^q / Vol(4_1)=2Cl2(pi/3) machinery; does not give a rule for any listed gap (q0>1 real is not a root of unity)
arxiv-hep-ph-0601023v3 | titles only (62) | Coulomb tag spurious | proton decay in GUTs | none; does not touch the gaps


### Slice d7

# Deep pass d7 (17 docs). Scope-(a) wording throughout: "does not give" = not found in the sections I read.

## Closure candidates
No document in this slice states a derivation rule for any listed gap (edge share, pairing, shell gaps/spin-orbit, bond length d, contact budget, surface term, Q_beta x2.236 / QED part, weak vertex, electron mass, m_s/mhat, m_mu, octet, mirror displacement, heavy site sums). One weak structural lead, one background fact.

### C1 (weak, structural only): Kenyon, Laplacian and Dbar on isoradial graphs (arxiv-math-ph-0202018v1)
- Gives: Thm 1.1 (log det_1 Delta = (1/N) sum_e [ (1/pi)(L(theta)+L(pi/2-theta)) + (2 theta/pi) log tan theta ], c(e)=tan theta, L = Lobachevsky function) and Thm 1.2 (log det_1 Dbar = (1/N) sum_e [ L(theta)/pi + (theta/pi) log 2 sin theta ], nu(e)=2 sin theta). Sec 10.3 identifies dimer entropy with the volume of an ideal hyperbolic polyhedron. Sec 7.1/Thm 7.1 gives an explicit Green's function G = -(1/2pi) log|v2-v1| - gamma/(2pi) + O(1/|v|) (that is the 2D log potential, not 1/r).
- Why it matters: a derivation rule that turns a per-edge lattice sum into Lobachevsky (hyperbolic-volume) values, the same function class as Vol(4_1)=2 Cl2(pi/3). It is a possible template for an "edge share" (per-edge weight L(theta_e)) statement. It does NOT give 3D Coulomb site sums, heavy-nucleus sums, or mirror displacement; the Green's function is 2D.
- Mathematical statement (conditional, not a QOU claim): for a periodic bipartite isoradial graph, the per-vertex log-determinant is a sum over edges of local terms depending only on the rhombus half-angle theta_e. A q-model claim would need a dictionary from QOU edges to theta_e; none is supplied here, and choosing theta_e to match nuclear data would be a fit.
- Preregistered check (written before any run; calibrates reading of the theorem only): evaluate Thm 1.2 for the hexagonal lattice in both candidate conventions (theta=pi/6 with nu=1, and theta=pi/3 with nu=sqrt3), N = 2 vertices per cell, 3 edges per cell. Prediction: exactly one convention returns the known hexagonal dimer entropy 0.1615 per vertex (|diff| < 1e-4). If neither does, my reading of N/theta is wrong and C1 is withdrawn. Use mpmath, no float64. Only after that passes may a QOU edge dictionary be proposed; that proposal then needs its own owner decision.

### Background fact (not a closure): affine cellular algebras and asymptotic algebras (arxiv-2607.03827v1)
- Sec 6.3 recalls, citing Mathas (cellular algebras with Jucys-Murphy elements obeying the separation condition), that Gram determinants G(i) of Hecke algebras of type A over Z[q^{+-1}] are non-zero, and non-zero at specialisations with [1]_q[2]_q...[n]_q != 0 (Mathas 1999, Thm 3.32). Source: sec-008 text, "In the case of extended affine Hecke algebras of type A, no determinant of a swich matrix is a zero-divisor" and the JM paragraph.
- Use: a literature anchor for nonvanishing of cell-module Gram forms in H_n(q) away from [k]_q=0. It does not address the Markov-trace Gram singularity under convention D (bean qou-cds2), whose object is different. Falsifiable check, preregistered: for n=2..5 at the proton q0, every cell-module Gram determinant is non-zero iff [k]_q != 0 for k<=n; at q0 ~ 1.1099 all [k]_q > 0, so the prediction is "all non-zero".

## Per-document table
| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| arxiv-2311.02632v2 | title/brief and section list only (19 sections); not read in full | mass (keyword) | Laplace spectrum, multiplicity of first eigenvalue of Fricke-MacBeath surface; does not give anything on nuclear or particle masses | none |
| arxiv-2604.05244v1 | brief and section list (29); not read in full | beta (keyword = beta ensembles/edges) | Floquet sideband edge kernels (Airy, Pearcey); does not give nuclear beta decay or "edge share" in the binding sense | none |
| arxiv-1304.2934v4 | brief and section list (55); not read in full | beta, Coulomb (keyword) | mod-phi convergence, deviation estimates; does not give physics content for the gaps | none |
| arxiv-2008.09788v2 | brief and section list (10) | Coulomb (keyword) | nonstandard analysis, Groebner basis undecidability; does not give anything for the gaps | none |
| arxiv-0805.1447v2 | brief, section list (12) | braid-hecke | Dehornoy floor and braid foliation vs closure geometry; does not give a trace formula or weights | none |
| arxiv-1309.3313v1 | sec-000 to sec-003 in full (intro, pion form factor, meson and baryon polarizabilities) | mass | relativistic ChPT polarizabilities, meson static polarizability table (alpha-beta, alpha+beta), proton/neutron PDG polarizabilities, Eqs 6-14; fitted LECs (L9, L10) and empirical G_rho. Does not give octet mass rules or any q-deformed rule; comparator only | none |
| arxiv-2607.03827v1 | sec-000 (intro), sec-007 (6.2), sec-008 (6.3) in full; sec-001..006 not read | beta, mass, braid-hecke | Lusztig embedding phi_c, Lemma "phi_c injective"; Gram nonvanishing via JM separation (Mathas); see Background fact | background (cite-only) |
| arxiv-1101.3374v1 | sec-000 (intro), sec-001 (Milnor mu) in full; sec-002..008 not read | Coulomb (keyword) | Thm A: 2 mu(L) = nu(g_L); mu(Borromean)=+-1; delta move changes mu by 1; Thm B integral formula for mu (p=q=r=0). Gives a topological invariant of the Borromean core, not an energy, bond length or contact count | none |
| thurston | brief, section list; grep for figure-eight only; 128 sections not read | Coulomb (keyword) | hyperbolic 3-manifold volume background (figure-eight appears in sec-030/053/075/079/083, not read in full); does not give the Vol(4_1)-to-mass chain used by QOU beyond what the corpus already holds | none |
| alvarez-gaume-moore-vafa-1986-theta-functions-modular-invari | brief and section list (18); sections not read | Coulomb (keyword) | theta functions and modular invariance in strings; does not give anything for the gaps | none |
| arxiv-q-alg-9712055v2 | sec-000 intro only; sec-001..003 not read | Coulomb (keyword) | q^2-lattice Fourier transform (Jackson integral); does not give a Coulomb or site-sum rule | none |
| 161008425v1 | only back-matter sections exist (4 sections: refs, acknowledgments, supplement); no body text in the ingest | mass (keyword) | does not give anything (photosynthetic coherence; body not ingested) | none |
| arxiv-math-ph-0202018v1 | sec-001, sec-014, sec-015, sec-016 in full; sec-002..013, 017..024 not read | Coulomb (keyword) | Thm 1.1, 1.2, 4.2, 7.1, 7.3(asymptotics), 8, 10.3; see C1 | lead (weak) |
| lin-wang-1999-on-ohtsukis-invariants-of-integral-homology-3 | brief and section list (20) | Coulomb, braid-hecke (keyword) | Ohtsuki invariants of homology spheres; does not give a nuclear trace formula | none |
| arxiv-math-0611504v1 | sec-000 intro and sec-020 (6.2, cusped-manifold surgery) in part; sec-001..019 not read | Coulomb (keyword) | QHFT, matrix dilogarithm tensors for ideal tetrahedra, partition functions H_N(W,L,rho); closed-form q-formulas are in the unread sections. Does not give a mass or binding rule in what I read | none |
| arxiv-math-9301212v1 | all 5 pages in full | Coulomb (keyword), bond length d | Mobius energy E(g)=double integral[1/|g(u)-g(v)|^2 - 1/D^2]|g'||g'|; Mobius invariance (E(T g)=E(g), minus 4 if through infinity); Thm A round circle E=4 minimal; Thm D 2 pi c + 4 <= E; trefoil ~74 (numerical, comparator). Scale-invariant, so it gives no length; does not give bond length d | none |
| arxiv-math-0104104v3 | brief and section list (9) | Coulomb (keyword) | quaternionic flag manifold 4-vector fields; does not give anything for the gaps | none |

## Honesty notes
- Rows marked "section list only" were not read for content; verdicts on them rest on titles and doc_brief. A deeper read would target thurston secs 030/053/075 (figure-eight volume) and arxiv-math-0611504v1 secs 001-019 (matrix dilogarithm formulas in N and q) as the only unread parts with possible q-formula content.
- No Coulomb column was used; no empirical value was used as input.


### Slice d8

# d8 deeper pass (16 docs). Scope-(a) wording throughout: "does not give" = not found in the sections read.

## Closure candidates
None of the 16 documents states a derivation rule for any of the listed gaps (edge share, pairing, shell/spin-orbit, bond length d, contact budget, surface term, Q_beta x2.236 / QED part, weak vertex, m_e, m_s/mhat, m_mu, octet, mirror displacement, heavy Coulomb sums). Two items are usable as preregistered comparison checks, and one as a structural cross-check. All are comparison-only.

### C1. Tjon-line correlation B(3H) vs B(4He) as a falsifiable output check (klein, sec-041, sec-043, sec-044, sec-042)
- Source gives: lattice NLEFT numbers, not a rule. At a=1.97 fm: 4He LO -30.32(2)(1), 2N EM +0.86(4)(2) (+0.91(3) Lanczos), 3N N2LO -5.1; EM energy +0.881(1) and +0.809(1) at the other two spacings (sec-041/042). Final 4He -28.37(28)(4) MeV vs exp -28.30; triton ~-7.95/-8.48 (sec-043). The Tjon band is cited from [72], so the band is not defined in this thesis.
- Mathematical statement for the Hecke/braid model: the model's per-nucleus binding B(A=3) and B(A=4), computed WITHOUT any new parameter, must satisfy the existing empirical relation B(4He) = f_Tjon(B(3H)) within the band. This is a check on two outputs, not a derivation of a missing quantity.
- Preregistered check (written before any run): take the derived B(3H), B(3He), B(4He) from the current canonical producer; compute residual = B(4He)_model - f_Tjon(B(3H)_model) using the band centre quoted in the cited Tjon paper [72] (fetch the numeric band before running). PASS if |residual| <= band half-width; FAIL otherwise. Record the Coulomb column used: corpus coulomb_energy_mev vs lattice coul_beta_MeV. Klein's EM term (0.81-0.91 MeV for 4He) is a comparison value for whichever column is used, tolerance +-0.1 MeV; not an input.
- Verdict: comparison/check only. Not a closure.

### C2. Geck-Lambropoulou / Webster-Williamson Markov-trace family as a classification of admissible trace parameters (arxiv-0911.4494v2, sec-002 Def. markov-B; intro Theorem; sec-004; sec-006)
- Source gives: for A_n the unique system Tr_n with Tr_n(sigma_n a) = -t Tr_{n-1}(a), Tr_n(a) = ((1+q^{1/2}t)/(1-q)) Tr_{n-1}(a), Tr_n(sigma_n^{-1} a) = q^{1/2} Tr_{n-1}(a); for B/C/D types an extra free scalar y (Def. markov-B); and the identity Tr(C'_w) = mixed Poincare polynomial of B-equivariant IC cohomology of closure(BwB), expanded in characters via Molien series and Lusztig Fourier transform (intro, sec-005/006).
- Possible use (a mathematical statement, not a physical derivation): the Markov parameter z of the QOU model corresponds to the pair (t, q) here; a trace with a non-type-A tower (B/C/D) carries a further free parameter y. Statement to test: the convention-D z = q^3/(q^2+1) corresponds, in this paper's normalisation, to a specific t(q) obtained from the Markov condition; verify the translation algebraically (symbolic, exact), including the sigma-normalisation difference (here (sigma - q^{1/2})(sigma + q^{-1/2}) = 0, QOU uses (sigma - q)(sigma + q^{-1}) = 0, so q_here = q_QOU^2).
- Preregistered check: exact symbolic equality of the n=3 Markov weights y_(3), y_(2,1), y_(1^3) from this recursion (with q_here = q_QOU^2) against the sorry-free convention-D weights; in particular y_(1^3) = 0 must hold exactly at the t that corresponds to z_D, else the dictionary is wrong.
- Verdict: structural cross-check on trace conventions; does not give a value for any missing quantity. It is relevant to the weak-vertex/z_D question only as a dictionary.

### C3. Chiral LEC document as comparison for m_s/mhat and octet gaps (arxiv-hep-ph-0702263v1)
- Source gives: empirical/lattice values of L_i (Table, MILC lattice column), g_8 = 3.65-5.09, g_27 = 0.294-0.303 (weak octet, Table g827), r_{+0} = 1.024(3). It does not give a rule for m_s/mhat or g_8; it states those are LECs fixed from phenomenology/resonance saturation (1/N_c factorisation, sec-002).
- Use: comparison values only, to be set beside any model-derived octet coupling after the model produces one. Preregistered check: model g_8/g_27 ratio compared with 3.65/0.303 (IB column, O(G_F p^4)) = 12.0, tolerance stated before the run (suggest +-25 percent given the 1/N_c uncertainty cited in the source).
- Verdict: comparator.

## Per-document table
| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| klein-few-body-systems-in-lattice-effective-field-theory-the | read in full: sec-004, 007, 011, 028, 033, 041, 043, 044; partial (EM and Tjon lines, grep + context): 034, 037, 040, 042; 62 sections, ~290 KB, remaining sections (lattice methods, scattering, appendices, bibliography) not read | Coulomb (4He EM), binding, contact budget | Eq 2.17 LO potential with 4 contact LECs (C_S, C_T, C_U, C_V), Eq 5.3-5.4 smeared contact c0, css, cii, csi, 10 NLO contact terms (5.10-5.19); 4He EM +0.81..0.91 MeV; Tjon correlation. LECs are fitted to phase shifts, so no derivation of contact budget | comparator (C1) |
| arxiv-hep-ph-0702263v1 | all 7 sections in full | m_s/mhat, octet, weak vertex | LEC tables; g_8, g_27; Kl3 isospin ratio; no rule | comparator (C3) |
| arxiv-0911.4494v2 | sec-000, 002, 004 in full; 003, 005, 006 headings and statements only | weak vertex (trace convention) | Def. markov-B; Tr(C'_w) = IC mixed Poincare polynomial; Gomi trace identification; Molien-series character expansion | structural cross-check (C2) |
| arxiv-1808.08110v1 | sec-007 (discussion) in full; others by heading | mass (generations) | J_3(O) structure group SU(3)c x SU(3)ew/Z3 for generations; does not give m_e or m_mu | context |
| 5s032x | sec-015 (about 40 percent, to the Bloch-vector/mixed-state argument), headings of others | mass | massive particle as mixed state, time-like Bloch vector; does not give a mass value | context |
| arxiv-math-0006057v2 | sec-027 (principal graphs) skimmed; others by title | none | finite quantum groupoid / subfactor principal graph = Bratteli diagram; no physics | not relevant |
| arxiv-1001.2937v3 | brief and headings | mass | random-matrix microscopic spectrum of Wilson Dirac operator; no nuclear or mass rule | not relevant |
| arxiv-2302.02540v3 | brief; keyword scan of 33 sections for nuclear terms: 0 hits | pairing/packing (surface term) | LP bounds for hyperbolic surfaces (sphere-packing style); does not give a nuclear packing rule | not relevant |
| arxiv-1002.0126v1 | keyword scan | none | volume conjecture intro; no nuclear terms | not relevant |
| arxiv-1704.01735v4 | brief and keyword scan | none | E8 root lattice from X(13); does not give a contact/lattice-sum rule for nuclei | not relevant |
| 04procbryden | keyword scan | none | Ohtsuki series computations; no physics terms found | not relevant |
| arxiv-1206.6004v2 | brief and keyword scan | none | Bring curve period matrix (already a QOU object); no gap-relevant formula found | not relevant |
| angled-survey | keyword scan | none | hyperbolic structures from angled triangulations | not relevant |
| cor-ma1 | keyword scan | none | overpartitions and Rogers-Ramanujan identities | not relevant |
| arxiv-math-ph-0405028v2 | brief and keyword scan | none | exact asymptotics of WRT invariant for Brieskorn spheres | not relevant |
| poincare-proof-outline | keyword scan | none | formalisation of Poincare disc | not relevant |
| arxiv-math-0612655v1 | keyword scan | none | homogeneous nearly Kahler manifolds | not relevant |

Keyword scan = grep over all sections of the document for nucle*, binding energy, beta decay, Coulomb, quark mass, neutron, proton: 0 hits in each of the 12 non-physics documents. The "coulomb" gap tag on those documents is not supported by their text. Not read: Klein sections 000-003, 005-006, 008-010, 012-027, 029-032, 034-040 (except grep lines), 045-060.


### Slice d9

# Deep pass d9 (17 docs) — QOU open gaps

Scope-(a) wording throughout: "does not give" means the sections read do not state it; it is not a claim about the paper's other parts. Empirical numbers are comparison only. Coulomb columns are named where used.

## Closure candidates (none closes a gap; three are statable mathematically)

**None of the 17 documents states a derivation rule for edge share, pairing, shell gaps/spin-orbit, bond length d, contact budget, surface term, Q_beta x2.236, the QED part, the weak vertex, the electron mass, m_s/mhat, m_mu, the octet, mirror displacement, or heavy-site Coulomb sums.** What they give are mathematical tools. Candidates, ordered by usefulness:

### C1. Coulomb kernel as the lattice Green function (arxiv-1108.2164v2 Eqs. 2-4, Thm 1; arxiv-1504.00792v2 Thm 1)
- Gap: heavy Coulomb site sums (and, indirectly, mirror displacement).
- Statement: define the model's Coulomb kernel on its contact graph G as K = (Laplacian)^-1, so K(x,0) = P(x;1) - P(0;1) up to sign. Here P(x;z) = pi^-d * Int e^{ix.k} / (1 - z*lambda(k)) dk (Eq. 3 of 1108.2164, lambda = structure function). Site sums are then finite-d integrals, and the return probability is R = 1 - 1/P(0;1) (Eq. 4). For planar isoradial graphs, arxiv-1504.00792 Thm 1 gives a closed local formula for the massive Green function. It is 2D only, so it cannot be a 3D Coulomb kernel.
- Caveat: this is a graph-Laplacian Green function, not 1/r. It decays like 1/r in 3D, but the amplitude is fixed by the lattice, not by e^2. Whether the QOU "lattice coul_beta_MeV" column is of this form is a model choice, not given by the documents.
- Preregistered falsifiable check (written before any run): (i) the fcc-3D value P(0;1) from Eq. 3 must satisfy the reference-literature fcc return probability, R about 0.256 (I recalled this value; it is not in the document. A midpoint-rule integral with n=200 gives 0.2552, limited by the integrable singularity); (ii) for each nucleus with a lattice placement, the lattice column coul_beta_MeV must equal e^2/(4 pi eps0 a) * [K(x_i - x_j) summed over proton pairs] with K normalised so K(x) -> 1/|x| at large |x|, where a is fixed by the same sum for one reference (not fitted per nucleus). Falsified if the ratio coul_beta_MeV(A)/(pair sum with K) is not constant across A. Then the lattice column is not a graph Green function. Corpus coulomb_energy_mev is not used.

### C2. Positivity as a state condition: reflection positivity (72-4-841 Thm 1, Eq. 3.3) and Frobenius-pairing positivity (arxiv-1502.02882v2 Thm 3.19, Cor 4.7)
- Gap: a derivation rule for pairing/edge weights from positivity, instead of from a fit.
- Statement: <F theta(F)> >= 0 for gauge-invariant F supported on one side of a reflection plane (Thm 1). In a fusion category the paired dimensions d_{i,i*} are real and positive (Thm 3.19), with d_{i,i*} = 1/(a_i a_i*) (Cor 4.7). Stated for the model: the Markov trace tr_M, as a functional on the *-algebra H_n(q), must satisfy tr_M(x^* x) >= 0 on the reflection-symmetric half-braid algebra. This is a constraint, not a value. It restates positivity reading 1/2/3 of bean qou-ales in OS language, and does not choose among them.
- Preregistered check: for n = 3..6, at the proton q0 (convention D, z_D), compute tr_M(x^* x) on the span of half-braid words with a fixed reflection; the pre-stated prediction is that tr_M(x^* x) >= 0 for all x iff y_lambda >= 0 on every block with nonzero weight. Falsified by any negative eigenvalue of the Gram matrix with y_lambda > 0 (this is reading 1, already known to fail for nuc11_interleaved on (2,1)). Weaker than existing results. It adds only the OS framing and the sign-pivotal formula T^i_jk = p_i p_j p_k Y^-1 A Y of Thm (sec 4.3).

### C3. Isospin channel structure of pion exchange (nucl-th/0006014v1 Secs 3.1-3.2, one-pion-exchange potentials in np/pp)
- Gap: pairing (T=0 vs T=1 weights); mirror displacement (CSB/CIB sources).
- Document statements: V_OPE(pp) = V_pi0; V_OPE(np, T=1) = -V_pi0 + 2 V_pi±; V_OPE(np, T=0) = -V_pi0 - 2 V_pi±. With equal pion masses the T=1 channels coincide, and the classical isospin factor tau1.tau2 is +1 (T=1) and -3 (T=0). Pion mass splitting (3.4%) is the largest CIB source. The doc says that nucleon mass splitting explains about 15% of Delta a_CSB, and the CSB from two-boson exchange explains the rest.
- Mathematical statement for the model: the T=1 / T=0 pair weights are the symmetric/antisymmetric eigenspaces of sigma in H_2(q), eigenvalues q and -q^-1 (Sec. 7a skein convention). The ratio of channel weights has classical limit -3 at q = 1.
- Preregistered check: (a) at q = 1 any q-deformed pair factor must give exactly +1 / -3; (b) list every candidate q-analogue before comparing with any data, e.g. Casimir form [j][j+1] and the form 2*sigma-1. They differ at O(h^2) and one cannot be preferred by accuracy (anti-fit rule). Falsified if no candidate recovers (1, -3) at q = 1. This is a consistency requirement and does not close the gap.

### Not candidates but worth recording
- arxiv-hep-th-0703041v2 Eqs. 28-31 (quasi-classical limit of Faddeev-Volkov weights): A(theta|rho) = i Li2(-e^{rho-i theta}) - i Li2(-e^{rho+i theta}) - theta*rho >= 0, minimum 0 at rho = 0. Confirms the b -> 0 limit gives Euler dilogarithm (Lobachevsky/Vol type). QOU uses the real-q dilogarithm at q0, not the b -> 0 limit, so this gives no m_mu/Vol(4_1) rule.
- arxiv-2605.15740v1 (Bailey pairs): Habiro unified invariants of Brieskorn spheres Sigma(2,3,6p±1) via twist-knot sums H_p^(1), H_p^(8) (Eqs. h1, h8). Exact q-series for twist-knot (family containing 4_1) data. Gives no beta/mass quantity.

## Table

Read depth is "full" where every section was read in text, otherwise the listed sections (section numbers as in the filenames).

| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| arxiv-nucl-th-0103005v2 | sec-001 (Hamiltonian, AV18/IL2 3N forms), sec-004 (energy results; Tables 1-5), sec-000 intro, sec-002 VMC (parts); sec 5-10 headings | binding; shell gaps/spin-orbit; mirror displacement | GFMC comparator tables: spin-orbit-type splittings (Table 3, same L,S different J: 5He 1.20, 6Li 2.12, 7Li 0.47/2.05, 8Li 0.98 MeV expt); isovector/isotensor coefficients a_n(A,T) split into K^CSB, v_C1(pp), other EM, strong CSB/CD (Table 5; pp Coulomb dominates: 3H-3He 757 vs 764 keV; Coulomb column here is AV18 v_C1(pp), neither corpus nor lattice); notes that spin-orbit/3N needs IL2 terms, not a rule. | comparator only |
| arxiv-math-0110009v3 | sec-002 intro, sec-004 (Thm 3.1, 3.2), sec-005, sec-006, sec-008 (numerics), sec-012 appendix C table headings | contact budget; bond length d | Cohn-Elkies LP bound (Thm 3.1/3.2): admissible f with f(0)=hat f(0), f<=0 outside radius r, hat f>=0 gives density <= vol of ball(r/2); sharp in dim 1, 8, 24 conjecturally (E8, Leech). A mathematical upper bound on contacts/density; not a rule that fixes the model's contact count. | requirement (checkable bound) |
| arxiv-2506.10206v2 | sec-000, sec-001 (Li2, Rogers L, Clausen), sec-002 headings; sec-021 (Gieseking/Cl2(pi/3) identity) | m_mu (Vol(4_1)); beta | dilogarithm identities/ladders; Cl2(pi/3) closed forms; no link to q0, mass ratio or beta. | context |
| arxiv-2605.15740v1 | sec-000 (intro), sec-001 (Bailey pairs, Lemmas), sec-002-004 headings | beta / m_mu (twist-knot invariants) | Bailey-pair proof of Lawrence-Zagier-Hikami identities for Habiro unified WRT of Sigma(2,3,6p±1); exact q-hypergeometric sums at roots of unity. Does not give a trace formula for nucleon data. | context |
| arxiv-1305.7175v4 | sec-000..004 (intro, overview, traces in category theory), sec-011 (traces and dimensions) | trace formulas (weak vertex, Markov trace) | categorical trace/dimension functoriality (dualizable objects, trace = composite of coevaluation/evaluation); no q-quantity. | context |
| arxiv-2102.00255v1 | sec-000 intro, section headings | none | Rigid residue complexes (algebraic geometry); no gap content. | none |
| arxiv-0806.3105v3 | all 5 sections (intro; knot rep; preon rep; SU_q(2) interpretation; preons as particles) | electron mass; octet | Trefoil SU_q(2) matrix elements D^{3/2}, charge labels (Q = e(t3+t0), k fixed by charge matching); no mass/octet rule. | comparator (charge labels) |
| arxiv-1504.00792v2 | sec-000, 001-003 (isoradial graphs), 007-008, 015-016 (massive Green function; local formula Thm 1), 026-028 (periodic case) headings and asymptotics | heavy Coulomb site sums (2D) | closed local formula for the massive Green function on isoradial graphs via elliptic functions (Thm 1/12); planar, so not a 3D Coulomb sum. | requirement (C1, 2D only) |
| arxiv-hep-th-0703041v2 | sec-000, 001, 003 (quasi-classical limit Eqs. 28-31) | m_mu (Vol); weak vertex | Faddeev-Volkov Boltzmann weights; limit b->0 is Euler dilog A(theta|rho); star-triangle relation; no mass rule. | context |
| arxiv-1108.2164v2 | sec-000, 001, 003 (Eqs. 2-4), 009-011 (creative telescoping, Thm 1), headings of rest | heavy Coulomb site sums | fcc LGF P(0;z) as d-dim integral (Eq. 3); return probability R=1-1/P(0;1) (Eq. 4); ODEs for 4D-6D fcc. No 3D 1/r sum, no charge. | requirement (C1) |
| arxiv-1502.02882v2 | sec-008 (pivotal operators Def, Thm 3.x involution), sec-009 (Prop 3.x: d_j d_k = sum Tr(T) d_i; Thm 3.19 positivity), sec-014-015 (a_i, d_{i,i*}=1/(a_i* a_i), T = p_i p_j p_k Y^-1 A Y), headings of rest | pairing (positivity); weak vertex | positivity of paired dimensions; explicit pivotal operator formula in terms of associator monodromy. No nuclear numerics. | requirement (C2) |
| arxiv-1003.4485v2 | headings; keyword scan (no Coulomb/nuclear terms found) | none | Higher gauge theory introduction. | none |
| kondev-2021-chinese-phys-c-45-030001 | sec-000, 001-004 (isomers, mass excess, spin and parity rules), 009 (trends in neighboring nuclei); tables not read | binding; shell gaps | NUBASE2020 evaluation rules; spin/parity assignments by systematics (TNN, flagged #); tabulated empirical data only. | comparator (empirical) |
| arxiv-0707.2340v2 | sec-003 (strongly Rayleigh), 010 (determinantal measures, Eq. det-me), 015 (Feder-Mihail Thm: CNA), headings | pairing; edge share | strongly Rayleigh / determinantal measures give negative correlation; Plancherel/Schur-type measures listed as determinantal. Gives no value. | context (agrees in sign with corpus b3<0 result; does not derive it) |
| deligne-mostow-1986 | headings; keyword scan (no Coulomb/nuclear terms) | none | Monodromy of hypergeometric functions, lattice condition. | none |
| 72-4-841 | sec-000 (Thm 1 reflection positivity, Eq. 3.3), appendix heading | pairing (positivity) | lattice gauge reflection positivity theorem. Gives no energy. | requirement (C2) |
| arxiv-nucl-th-0006014v1 | sec-000, 001 (model), 002-004 (CSB, CIB), 006 (deuteron) headings; deuteron page sections not read | pairing; mirror displacement | pion-exchange channel structure V(pp), V(np,T=1), V(np,T=0); pion mass splitting 3.4% as main CIB source; nucleon mass splitting explains ~15% of Delta a_CSB. Phenomenological (fit to scattering data). | comparator + requirement (C3) |

Anti-fit note: C3(b) lists every candidate q-analogue before any comparison. Selecting one because it gets a better number is selection against the target.


### Slice d10

# d10 deep pass (17 docs). Read-only on /home/user/qou. Scope-(a) wording throughout.

Honest read-depth note: the slice is ~1.2 MB. I read IN FULL: arxiv-math-0008027v1 (all prose sections 1,2,3.3,4), arxiv-1901.01312v1 (secs 5.1, 6.1, 6.2, 6.3, 7), arxiv-0809.5123v1 (sec 1 incl. Thms 1-2, Thm 13 in sec 3), milnor-1982 (Appendix, Lemma 1, eq (2)), deturck-melvin... (Statement of results, Thms A, B). The remaining 12 docs were only section-listed and keyword-grepped by me (details per row); I did not read them in full. No computation was run.

## Closure candidates (none closes a listed gap; these are the only statable derivation rules found)

C1. Vol(4_1) as a saddle point of the Kashaev R-matrix state sum (relevant to the m_mu/m_e = Vol(4_1)/hbar_q^2 anchor, CAL-2 proxy; NOT to a missing quantity).
- Source: Murakami math/0008027 sec 2 (R-matrix, enhanced Yang-Baxter operator, Prop. angle) and sec 4 eq (4.1).
- Rule as written there: <4_1>_N = sum_{j=0}^{N-1} (q)_j (q^{-1})_j, q = exp(2 pi i/N); saddle of V(z) = -Li2(z)+Li2(1/z) at z0^2 - z0 + 1 = 0; Vol = V(z0) = 2 x (regular ideal tetrahedron); same equation as the cusp/consistency condition b^2-b+1=0 (sec 3.3).
- Mathematical statement for the Hecke/braid model: Vol(4_1) is the exponential growth rate of an exact R-matrix trace at q=e^{2 pi i/N}: lim_{N->inf} (2 pi/N) log|sum_j (q)_j (q^{-1})_j| = 2 Cl_2(pi/3) = 6 Lambda(pi/3) = 2.0298832128...
- Scope (a): this derives the volume constant only. It does not give q_0 (real, > 1), hbar_q, or any muon mass; passage from root-of-unity q to real q_0 is not supplied by the paper. Murakami states the volume conjecture is proved here only for 4_1 by saddle-point heuristics (not a rigorous proof).
- Preregistered falsifiable check (written before any run): with exact rational/mp arithmetic at 60 dps, compute f(N) = (2 pi/N) log|S_N|, S_N = sum_{j=0}^{N-1} (q)_j (q^{-1})_j, N = 25, 50, 100, 200, 400. Prediction: f(N) -> 2.029883212819307 with |f(N) - 2.0298832| decreasing and of order (log N)/N; FAIL if f(400) differs from 2.0298832 by more than 0.02 or the sequence is not eventually monotone in |error|. Also prediction: S_N is real and positive for every N (the sum is of conjugate pairs). Check with the corpus Lambda convention (Lambda(t)=Cl_2(2t)/2).

C2. Lobachevsky function identities as exact checks on the Lambda vs Cl_2 coefficient (guard in AGENTS.md).
- Source: Milnor 1982 Appendix, Lemma 1: Lambda is odd, period pi, Lambda(n t) = n sum_{k mod n} Lambda(t + k pi/n); eq (2): sum_{n>=1} sin(2 n t)/n^2 = 2 Lambda(t). These fix Lambda(t) = Cl_2(2t)/2, matching the corpus convention.
- Statement: Vol(4_1) = 2 Cl_2(pi/3) = 6 Lambda(pi/3); one regular ideal tetrahedron = 3 Lambda(pi/3) = Cl_2(pi/3) = 1.01494...
- Check (preregistered): Lambda(3t)/3 = Lambda(t)+Lambda(t+pi/3)+Lambda(t+2pi/3) at t = 0.1, 0.37, 0.8 to 1e-40; FAIL on any miss. Scope (a): bookkeeping for a coefficient already ruled; closes no gap.

C3. Exact graph-metric shell counts of the fcc lattice (candidate input to "edge share / contact budget", NOT to Coulomb sums).
- Source: Ardila-Beck-Hosten-Pfeifle-Seashore, arxiv-0809.5123, Thm 2 (citing Conway-Sloane, Bacher-de la Harpe-Venkov), Thm 13: coordinator polynomial h_{A_n}(x) = sum_k C(n,k)^2 x^k; growth series G(x) = h(x)/(1-x)^n. A_3 is fcc.
- Statement: for fcc with generators the 12 nearest-neighbour vectors, shell sizes in word length k are the coefficients of (1+9x+9x^2+x^3)/(1-x)^3.
- Preregistered check: S(1)=12, S(2)=42, only S(1)=12 and S(2)=42 are asserted; test by brute-force enumeration of fcc points by minimal number of nearest-neighbour steps. Cross-check 42 = (6 at Euclid distance sqrt2) + (24 at sqrt3) + (12 at 2) in nn-distance units. FAIL if enumeration differs.
- Scope (a): this is word-length (graph) distance, not Euclidean distance. It does not give a Coulomb site sum (no 1/r weight), nor a contact budget for a nucleus with finite A; it gives no rule choosing the lattice.

## Per-document table

| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| s10052-023-11923-y-a | titles + first-pass notes only (not re-read by me; duplicate of arxiv-2306.13098v2) | mass (generations), octet | Sedenion / S3 family counting. Does not give a mass or mass ratio. | none |
| arxiv-math-9805116v3 | section titles + keyword grep only | beta tag | Weak Hopf algebra integral theory, C*-structure. Does not give a weak-vertex or beta rule; "weak" is algebraic. | none |
| arxiv-math-0008027v1 | full: front matter, 1, 2, 3 (intro, 3.3), 4 | Vol(4_1) in muon anchor (not a missing quantity) | Kashaev invariant formula <4_1>_N = sum (q)_j(q^-1)_j; saddle eq (4.1) z^2-z+1=0 gives Vol; see C1. Does not give q_0 or any nuclear quantity. | context (C1) |
| arxiv-hep-ph-9302246v1 | sec titles + grep (m_s, constituent, gap) | m_s/mhat, octet | ENJL cut-off model; low-energy chiral Lagrangian with M=diag(mu,md,ms) input. Does not give m_s/mhat (it is an input). | none |
| arxiv-1901.01312v1 | full: 5.1, 6.1, 6.2, 6.3, 7; secs 2-4 only by headings | electron mass, octet charges | Ribbon-braid twist vectors [1/2,1/2,-1/2] for sigma_i; C and H representations of B_2, B_3^c not faithful, giving charges 0, +-e/3 and 18 quaternion classes; three generations from J_3(O) as speculation. Does not give a mass, weak-vertex or Hecke-trace rule; charge counting is of equivalence classes, not a q-formula. | context |
| arxiv-2308.16266v1 | first-pass notes (abstract, methods, spin-orbit passages); I did not re-read | shell gaps / spin-orbit | NQS-QMC with LO pionless EFT; spin-orbit emerges without a one-body term; fitted three-body regulator. Comparator only; its Coulomb is point protons with finite size (not corpus coulomb_energy_mev, not lattice coul_beta_MeV). Does not give a derivation rule. | comparator |
| arxiv-1010.4386v5 | titles + grep | beta tag | Homology of completion/torsion; "beta" hit is a Greek letter. Does not give anything for the gaps. | none |
| arxiv-1807.01453v2 | first-pass + grep | masses | SM extension with free Yukawa parameters; does not derive masses. | none |
| 104171-rmi-1408 | section titles + grep (no braid/Hecke/q hits) | binding tag | Composition superalgebras, extended Freudenthal magic square; "binding" is not nuclear. Does not give a rule. | none |
| arxiv-1208.1663v2 | intro and def of tetrahedron index only | Coulomb tag (false) | I_Delta(m,e)=sum_n (-1)^n q^{n(n+1)/2-(n+e/2)m}/((q)_n (q)_{n+e}); existence criterion via index structures. A q-series invariant of triangulations; does not give a Coulomb or nuclear quantity. | none |
| arxiv-hep-th-9408045v1 | title + grep | beta;mass | Constrained analysis of topologically massive gravity; not about nuclei. Does not give anything. | none |
| arxiv-1108.3035v2 | title + grep | beta tag | Random-matrix beta=2 ensembles for Wilson-Dirac; "beta" is the Dyson index. Does not give anything. | none |
| arxiv-1508.06401v2 | first-pass read (all 5 sections); not re-read by me | octet / n-p splitting, Coulomb | Lattice QCD+QED: Table 1 splittings (Mn-Mp QED part -2.20 MeV, QCD 3.51, total 1.35); m_u/m_d=0.52(2), m_s/m_d=19.7(9) (eq 15). Fitted/measured. Comparator for any model n-p splitting; name the Coulomb column (QED column of Table 1) if used. Does not give a derivation rule. | comparator |
| arxiv-1004.1435v1 | sec 1.1, 1.2, 2.5 headings and grep; abstract | heavy site sums | Lattice Green functions (Watson integrals) of the lattice Laplacian / random-walk generating function on diamond, sc, bcc, fcc. This is the discrete-Laplacian Green function, not the 1/r Coulomb kernel; the paper does not use Coulomb energy. Does not give a Madelung or finite-nucleus site sum. | none (tool for a different kernel) |
| milnor-1982-hyperbolic-geometry-the-first-150-years | read: Appendix, Lemma 1, eq (2); 4_1 two-tetrahedra remark | muon anchor Vol | Lobachevsky function identities (C2); figure-eight complement = two regular ideal simplices. Does not give a physical quantity. | context (C2) |
| arxiv-0809.5123v1 | full: sec 1 (Thms 1-2), sec 3 Thm 13; A_n only; C_n, D_n by grep | edge share / contact budget, heavy site sums | Closed form h_{A_n}(x)=sum C(n,k)^2 x^k, hence exact graph-metric shell counts of fcc (C3). Does not give Euclidean shell sums or a Coulomb weight. | context (C3, graph metric only) |
| deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin | read: Statement of results, Thms A and B | self vs mutual linking (qou-brng), 3-body | Milnor mu_123 of a 3-component link with zero pairwise linking = (1/2) integral of V_L x V_L . grad(phi) over T^3 x T^3 (Thm B), and twice mu = Pontryagin nu of the characteristic map (Thm A). A topological invariant; no energy scale and no q-deformation; does not give a binding multiplier or why mutual rather than self linking enters binding. | context |

## Explicit negatives (scope (a))
- No document in this slice states a derivation rule for: edge share, pairing, shell gaps / spin-orbit, bond length d, contact budget, surface term, Q_beta x2.236, QED part of Q_beta, weak vertex, electron mass, m_s/mhat, m_mu (beyond the Vol(4_1) route in C1), octet, mirror displacement, or heavy site sums. "Not found in the sections I read" is the measured claim for the 5 fully-read docs; for the 12 others it is "not found by title/keyword scan", which is weaker.


### Slice d11

# d11 deeper pass (17 docs). Read-only on /home/user/qou. Scope-(a) wording throughout ("does not give").
No Coulomb column used anywhere (neither corpus coulomb_energy_mev nor lattice coul_beta_MeV): the "coulomb" keyword tag on 9-81, 9504015, 0209324, 1404.0331, 0808.2716, 1506.04490, agt-v3-n1-p17, 1108.4389, 1604.01247, 1006.1099 was a keyword false positive (only gauge-theory "Coulomb branch", Rozansky Gauss-sum material, etc.). Empirical values below are comparison only.

## Closure candidates (none closes a gap; two are statable as mathematical statements with preregistered checks)

### C1. Kamei (9-81): unique ideal-volume critical point selects angles from edge weights  [edge share / contact budget; tool, not closure]
- Source: Lemma 2.1/2.5 (feasibility criterion, LP duality Thm 2.2), Lemma 3.3 (V = sum of Milnor volumes L(a)+L(b)+L(c), eq (2),(3), has a unique critical point = maximum on the affine feasible set A(S,w)), Lemma 3.5/3.6/3.7, Thm 3.8, Thm 4.1 (branched surface), Thm 4.2 (3-complex). Read in full (all 7 pages).
- Mathematical statement: let S be a 2-complex with positive edge weights w(e) (a "contact budget"). A positive angle assignment with face-angle sum pi and sum over faces at e of the opposite angle = w(e) exists iff, for every face subset F', sum_{e in E(F')} w(e) is at least pi|F'|, with equality only for F'=all faces or empty (the inequality symbol was lost in the PDF text extraction; reading follows Lemma 2.1's proof: the edges of F' also collect angles from faces outside F'). Then the angles are fixed uniquely by maximising V = sum L(angles), L = Lobachevsky function (same L as in Vol(4_1) = 2 Cl_2(pi/3) = 6 Lambda(pi/3)). This is a selection rule with no free parameter, once w is given.
- Does not give: the weights w (edge share), any bond length, any energy. It only converts a weight assignment into a unique geometry.
- Preregistered check (written before any run): take S = boundary of a tetrahedron (4 faces, 6 edges, valence 2). Claim A: uniform w = 2pi/3 is feasible (face-subset inequalities hold) and the unique V-maximiser is all angles pi/3, V = 12 L(pi/3) = 4 v_3 = 4.0598 (v_3 = 1.01494). Claim B: perturb one edge weight to 2pi/3 + 0.1 and re-balance another by -0.1; the maximiser must stay unique (strictly concave on A, Lemma 3.2 notes convexity of -V sign convention as in paper) and the holonomy of every dual cycle (Lemma 3.5) must vanish to 1e-12 at the optimiser. Falsified if two distinct local maxima or non-zero holonomy appear. Use mpmath at >= 60 dps.
- Link to QOU: usable only if the QOU edge-share assignment is first derived elsewhere; it would then give the geometry for free. Otherwise silent.

### C2. Masbaum (agt-v3-n1-p17-p) + Habiro (arxiv-math-0209324): determination of a Habiro-ring element by one root-of-unity expansion  [Q_beta x2.236 / c_k ladder; structural context]
- Source: Masbaum eq (35), c'_{n,1} = (-1)^n a^{n(n+3)/2}, c'_{n,-1} = a^{-n(n+3)/2} (Sec 1/4), general-p formula eq (35)/Thm 3.2, Thm 4.5 (c'_{n,p} in Z[A^{±}]), twist-knot colored Jones (Sec 5, eq (47)). Habiro cyclotomic completion: Thm 1 (injectivity of expansion at roots of unity), Thm 13, Thm 3 (injectivity of values at roots of unity), Thm 2, Prop (Z[q]^ is not ideal-adic). Read Masbaum sections 0-5 and Habiro theorem statements in secs 5-7; Habiro secs 1-4 only skimmed.
- Mathematical statement: IF the Q_beta precision ladder Q_base * prod(1 + c_k u^k) is the image of an element of Z[q]^ (Habiro's ring), THEN it is determined by its q-expansion at any single root of unity, so the ladder has no free coefficients beyond that jet; and each Habiro coefficient c'_n(q) must lie in Z[q,q^-1].
- Does not give: membership of the QOU ladder in Z[q]^ (an unproved hypothesis; per the corpus's "conditional-proved is not premise-established" rule this stays conditional), the c_k themselves, or the x2.236 factor.
- Preregistered check: for the twist-knot family K_p, p=1,-1 (trefoil, figure eight), recompute c'_{n,+-1} from eq (35) symbolically for n<=8 and confirm the closed forms above and Laurent-polynomial integrality; then test whether the corpus's c_2 = -1 (structural) is the n=2 coefficient of an integral Habiro series. Falsified if any c'_n is non-integral or the closed form fails at n<=8. Exact rational arithmetic only (no floats).

### C3. Platter-Hammer-Meissner (arxiv-nucl-th-0409040): no independent 4-body parameter  [light-nucleus binding; comparator]
- Source: whole paper read (abstract, intro, eq (1)-(6), results, Fig 1 caption). eq (4): SU(4)-symmetric 3-body contact V3 = P_a lambda3 h h; eq (5): limit-cycle running lambda3(Lambda) = c/Lambda^4 sin(s0 ln(Lambda/L3) - arctan(1/s0))/sin(s0 ln(Lambda/L3) + arctan(1/s0)), s0 = 1.00624, period factor exp(pi/s0) = 22.7; Yakubovsky eq (6).
- Statement: at leading order in l/|a| the alpha-particle binding follows from (a_s, a_t or B_d, plus B_t) with no 4-body input; this is the Tjon line (Bt, Balpha). Results: B_alpha = 29.5 MeV (a_t input) or 26.9 MeV (B_d input) at B_t = 8.48 MeV, versus Coulomb-corrected experiment 29.0 +- 0.1 MeV (comparison only; the paper itself notes Coulomb not included).
- Does not give: a derivation rule in q-Hecke terms; it is built on empirical a_s = -23.5 fm, a_t = 5.42 fm, B_t (fits/inputs), a cutoff and a numerical Yakubovsky solve.
- Preregistered check for QOU (comparison only): once QOU produces B_t and B_alpha without fitting either, the pair must satisfy the Tjon-line correlation with slope of the LO band (use the paper's two LO curves, Fig 1, as the envelope; the 30 % LO error is the tolerance). Pre-state: a QOU A=4 value more than ~30 % off the line through (8.48, 26.9-29.5) is a miss, not a refinement. Does not close any gap.

## Per-document table
| doc_id | read depth (sections) | gap | gives | verdict |
|---|---|---|---|---|
| 9-81 | all 7 pages in full (abstract, Sec 1-4, refs) | edge share, contact budget | Rivin/Kamei feasibility inequality on edge weights (Lemma 2.1/2.5, Thm 4.1/4.2), LP-duality proof (Thm 2.2), unique max of ideal volume V=sum L (Lemma 3.3, Thm 3.8) | tool for geometry given weights (C1); does not give the weights |
| arxiv-nucl-th-0409040v2 | all (front-matter incl. body, acknowledgments/refs) | light-nucleus binding, A=3/A=4 | no 4-body force at LO; eq (4)-(6); B_alpha 29.5/26.9 MeV vs 29.0 | comparator (C3); empirical inputs; does not give a derivation |
| arxiv-q-alg-9504015v2 | sec-000, sec-001 (abstract, intro) and keyword hits in sec-014, sec-024 only (of 66) | none | Ohtsuki prime-K invariants and trivial-connection contribution; checked-Dedekind-sum material | does not give any quantity for the gaps; not deeply read |
| arxiv-math-0209324v1 | thm statements in sec 5-7, abstract, intro (of 16 files) | Q_beta ladder (structural) | injectivity of expansions/values at roots of unity in Z[q]^ (Thm 1, 13, 3, 2) | context for C2; does not give c_k |
| arxiv-2510.21576v1 | sec-001, 009, 013 (of 32); other sections skimmed by title | binding, beta | STA lepton-nucleus cross sections for 3He/4He with relativistic one-body currents; "spin-orbit" there is a current term, not shell spin-orbit | does not give binding or shell/spin-orbit gap content; comparator for response functions only |
| arxiv-2608.15898v1 | front matter, fig-2/eq (8) section (both files, partially) | none | hadronization shape-function convolution eq (8) for DIS 1-jettiness | does not give anything for the gaps (the "mass" tag is a keyword hit) |
| arxiv-1404.0331v1 | abstract, intro only (of 30) | none | strong AJ conjecture for cables of torus knots | does not give physical content |
| arxiv-2104.01786v1 | intro, sec-030, 033, 034 (of 72), titles of the rest | electron mass, m_mu, octet (mass) | mass-term structure: Phi_Q = (m1+i m2) I + ..., Phi_L = (-3 m1 + i m2) I + ... (Sec 7.3), a GUT-type quark/lepton relation the author calls of no phenomenological interest | does not give electron or muon mass values; context only |
| arxiv-0808.2716v4 | intro, sec-001/002/003, sec-021-026 (3-braid, Schreier, Jones/volume) selectively (of 60) | bond length d / volume of nucleon-braid closures | Thm (punctured torus): 16sqrt3/147 s <= area < 2sqrt3 (v8/v3) s; 2-bridge: 8sqrt3/147 (t-1) <= area < 2sqrt3 (v8/v3)(t-1); Thm 3braid-volume: 4 v3 s - 277 < vol(S^3 minus K) < 4 v8 s for generic Schreier word C^k s1^p1 s2^-q1 ...; Thm hyperbolic-3braid (hyperbolic iff generic and not s1^p s2^q); Jones-coefficient/volume relations | two-sided inequalities only (factor v8/v3 = 3.6 apart, additive 277); does not give an equality or a bond length |
| arxiv-1506.04490v3 | abstract and intro | none | Ferrari-Martin algorithm as combinatorial R; TASEP steady state | does not give gap content |
| agt-v3-n1-p17-p | all 6 sections | Q_beta ladder / Habiro elements | closed forms c'_{n,+-1}, eq (35), Thm 4.5 integrality, twist-knot colored Jones | context for C2; does not give c_k for the nucleon words |
| arxiv-1208.3475v2 | abstract, intro | none | Dirac-spectrum Poisson/RMT transition at finite T | does not give mass relations |
| arxiv-math-0203060v10 | statement scan (Thm/Cor/Prop headings), sec-000/001 skim (of 116) | none | global dimension, Ocneanu rigidity, weak Hopf results | background to fusion/Hecke setting; does not give a trace formula |
| arxiv-1108.4389v1 | abstract, contents (of 56) | none | 3-manifold/3d N=2 dictionary | does not give nuclear Coulomb or mirror content |
| arxiv-1604.01247v2 | sec-027 (conclusion) in full; section titles of all 58 | mass (generations) | Jordan-algebra three-generation structure, no dynamics (author says dynamics missing) | does not give mass values |
| arxiv-1006.1099v3 | abstract, contents | none | Floer cohomology and quadrics | does not give anything relevant |
| np-b250-1985-465 | sec-000, 027, 029, 033, 036 (of 86) | m_s/mhat | chiral-PT expansion in m_s at O(p^4) with LECs L_1..L_10; (M_pi+ - M_pi0)_QCD = 0.17 +- 0.03 MeV, EM part 4.43 +- 0.03 MeV (eq 11.10-11.11); R = 43.7 +- 2.7 (sec-023); LECs from data and large-N_c | comparator (m_s/mhat as determined from meson masses with empirical LECs); does not give a derivation |

## Bottom line
No document gives a derivation rule that closes a named gap. Best-stated mathematical items are C1 (selection of geometry from edge weights, weights still missing) and C2 (uniqueness within the Habiro ring, membership still hypothetical). Reading was thorough for 9-81, nucl-th-0409040, agt-v3-n1-p17-p; partial (selected sections) for 0808.2716, 2104.01786, np-b250, 2510.21576; abstract/statement-level only for the rest. Not read in full: most of math-0203060 (116 files), 1006.1099 (76), 1108.4389 (56), q-alg-9504015 (66), 0808.2716 (cusp-area proofs).



## Structural pass (714 documents, slices t0 to t8)

### Slice t0

# Slice t0 (80 docs)

## Closure-candidates
None firm. One partial lead:

- **arxiv-1105.0091v1 (sec. 7, Jones-Ocneanu traces)**: states that for z = -(1-q)(1-t), t in [0,1], q>0, the Markov trace tau_z is a positive (irreducible) character equal to chi^{omega_{q,t}} (Thoma-type classification). Math statement: admissible Markov parameters z yielding a positive trace are parametrised by (q,t). Falsifiable preregistered check: convert convention D z_D = q^3/(q^2+1) into this paper's normalisation of z, then test whether it lies in the positive range for q0 = proton pin before computing any y_lambda; failure is a scope-(a) result for reading 3 only. This does not give a value for any listed gap. Normalisation conversion is unverified here.
- Coulomb column: nuclear EFT review (arxiv-1906.12122v2) is comparison only; it does not give a q-deformed rule. No corpus coulomb_energy_mev or lattice coul_beta_MeV values used.

## Table
doc_id | title short | depth | gap | gives | verdict
022201-1-online | Efficient algorithms for approximating quantu | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
07243231 | Elias, Ben; Makisumi, Shotaro; Thiel, Ulrich; | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
1-s20-s0166864101002632-main | PII: S0166-8641(01)00263-2 | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
1172-5 | Optimistic calculations about the Witten-Resh | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
52036 | Torus Knots Extremizing the Möbius Energy | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
aif-2000-50-4-1021-0 | Systèmes aux q-différences singuliers régulie | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
ant-v14-n7-s-p06 | Moments of quadratic twists of elliptic curve | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-0705.2975v1 | On the Deﬁnitions of Diﬀerence Galois Groups | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-0710.4405v1 | Chiral Low-Energy Constants : Status and Pros | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-0804.4214v1 | On the idempotents of Hecke algebras | read | pairing weights | Tr(E_T) depends only on shape | context
arxiv-0810.1697v1 | ON THE CABLE EXPANSION FORMULA | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-0905.0591v3 | A SURVEY OF TWISTED ALEXANDER POLYNOMIALS | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-0912.3701v1 | Representations of A-type Hecke algebras 1 In | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1007.1250v4 | NONABELIAN MULTIPLICATIVE INTEGRATION ON SURF | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1101.0956v3 | ALGEBRAIC CONSTRUCTIONS IN THE CATEGORY OF VE | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1105.0091v1 | A central limit theorem for the characters of | read | binding: positivity/pairing (reading-3 y_lambda>=0) | Thoma-type positivity of Markov traces | partial
arxiv-1108.5286v3 | Hochschild homology of affine Hecke algebras | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1202.0067v3 | CHARACTER DEFLATIONS AND A GENERALIZATION OF  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1203.6531v1 | Groebner-Shirshov basis and reduced words for | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1207.4990v3 | Toeplitz matrices and Toeplitz determinants u | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1303.0720v2 | ASYMPTOTIC EXPANSION OF POLYANALYTIC BERGMAN  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1309.0865v1 | SOERGEL CALCULUS | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1405.0356v1 | Introduction to 1 -summability and resurgence | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1409.2799v2 | DIAGRAM CATEGORIES FOR Uq-TILTING MODULES | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1503.00315v3 | SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1511.00400v2 | Reidemeister torsion, hyperbolic three-manifo | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1604.08304v4 | STOCHASTIC R MATRIX FOR Uq(A(1) n ) | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1610.05082v3 | WEIGHTED DEPENDENCY GRAPHS AND THE ISING MODE | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1704.00850v3 | Estimating the spectral gap of a trace-class  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1707.06608v1 | Fractional Hopﬁons in the Faddeev-Skyrme mode | read | binding (soliton energy) | Hopfions Faddeev-Skyrme | context
arxiv-1801.05145v1 | MONOIDAL CATEGORIFICATION OF CLUSTER ALGEBRAS | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1810.11563v1 | Three Lectures on Complexity and Black Holes | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-1906.12122v2 | Nuclear eﬀective ﬁeld theory: status and pers | read | Coulomb; contact; beta | Nuclear EFT review (Coulomb sec 7) | comparator
arxiv-1912.10638v2 | Asymptotics of some quantum invariants of the | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2008.05806v2 | Sum rule for the Compton amplitude and implic | read | isospin breaking / n-p | Compton sum rule, p-n mass diff | comparator
arxiv-2104.04941v2 | Fock–Goncharov Coordinates for Semisimple Lie | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2108.09349v2 | GEOMETRIC TRIANGULATIONS OF A FAMILY OF HYPER | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2202.10298v2 | STOKES PHENOMENA, POISSON–LIE GROUPS AND | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2208.13692v1 | BRING’S CURVE: OLD AND NEW | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2302.04022v1 | The second largest eigenvalue of normal Cayle | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2305.14884v2 | PERTURBATIVE INVARIANTS OF CUSPED HYPERBOLIC  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2402.08782v1 | Hecke–Farey coordinates for Bring’s surface | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2410.20973v1 | SUMMABILITY FOR STATE INTEGRALS OF HYPERBOLIC | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2502.02662v1 | The String Dual to Two-dimensional Yang-Mills | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2508.03145v1 | Θ -Categories and Tannakian duality | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2601.05136v2 | State integrals for the quantized SL 2 ( C )  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-2605.28781v1 | The sum-product conjecture is false for real  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-cond-mat-0404617v2 | String-net condensation: A physical mechanism | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-hep-ph-0503213v2 | A topological model of composite preons | read | weak vertex/mass | Helon preon model | context
arxiv-hep-th-0205308v2 | WDVV Equations as Functional Relations | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-hep-th-9308100v1 | Gedanken Experiments Involving Black Holes | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-hep-th-9810250v1 | 3-Sasakian Manifolds | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0103228v2 | arXiv:math/0103228v2 [math.QA] 9 Apr 2002 | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0111205v1 | arXiv:math/0111205v1 [math.CT] 19 Nov 2001 | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0305275v1 | Hyperbolic volume of representations of funda | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0405249v5 | Twisted homology of quantum SL (2) | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0410111v2 | Integer Polynomial Optimization in Fixed Dime | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0506456v1 | Asymptotics of the quantum invariants for sur | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0604057v2 | Volume conjecture, regulator and SL2(C)-chara | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-0612592v1 | Analytic q -diﬀerence equations | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-9805023v1 | q-Laguerre polynomials and big q-Bessel funct | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-math-9910019v1 | Symmetrized random permutations | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-physics-0203048v1 | Towards a third-order topological invariant f | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
arxiv-quant-ph-9907009v2 | arXiv:quant-ph/9907009v2 10 Nov 1999 | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
bn | Braid groups and Hodge theory | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
cherednik1991-kz-dunkl | A unification of Knizhnik-Zamolodchikov and D | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
disssubmission | Tannakian categories of perverse sheaves on a | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
ecalle-81-05 | Les fonctions résurgentes, Tome I: Les algèbr | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
fujii-1992-on-totally-geodesic-boundaries-of-hyperbolic-3-ma | On totally geodesic boundaries of hyperbolic  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
hdr | Hecke algebras, generalisations and represent | read | pairing weights | Hecke/TL/Markov trace background | context
ki52 | On the asymptotic expansion of the Kashaev in | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
lee-yang-1956-physrev-104-254 | Question of Parity Conservation in Weak Inter | read | weak vertex | Parity violation in weak interactions | comparator
modified-quantum-dimensions-and-re-normalized-link-invariant | Modified quantum dimensions and re-normalized | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
nist-1086-walls1995 | The quest to understand and reduce 1/f noise  | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
pjm-v159-n2-p06-s | Skeins and handlebodies | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
resur-and-mld-calc-d-sauzin-hal | Resurgence and Mould Calculus | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
s0273-0979-1985-15304-2 | A polynomial invariant for knots via von Neum | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
sm10137-eng | Rate of convergence in the central limit theo | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
van-der-hoeven2006 | Transseries and Real Diﬀerential Algebra | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none
zagier-the-dilogarithm-function-copy-b | The dilogarithm function | scan | - | does not give a rule for a listed gap; keyword hits only (Hecke/Jones/etc. as background) | none


### Slice t1

# Slice t1 structural pass (80 docs)
## Closure candidates
None. Scope-(a): no doc in this slice gives a derivation rule for the listed gaps.
Nearest partial: arxiv-math-9806163v1 Prop 6.1 (Markov-trace weights W(α,β)(q), type B/D Hecke). Falsifiable preregistered check: if type-B/D weights are claimed to give a nucleon-pairing rule, the type-A weights y_lambda must be recovered as its specialisation before any binding number is read. Not yet tested.
Comparators (values only, no Coulomb column used): arxiv-1406.4088v2, revmodphys97025002pdf.

| doc_id | title short | depth | gap | gives | verdict |
|---|---|---|---|---|---|
| 0307092v2 | Extended Bloch group and the Cheeger–Che | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| 0803219 | An introduction to the volume conjecture | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| 104171-owr-2018-52 | Enveloping Algebras and Geometric Repres | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| 13116841v1 | Observables in Loop Quantum Gravity with | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| 67-6-1860 | Quaternionic Weinberg-Salam | grep | isospin/Yukawa | quaternionic isospin model; no derivation of mass ratios usable here | context |
| aif-2009-59-1-347-0 | On q-summation and confluence | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| ant-v14-n7-s-p07 | Nonvanishing of hyperelliptic zeta funct | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-0706.0137v1 | Resurgent functions and splitting proble | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-0711.4229v2 | Modified quantum dimensions | hits | Markov trace | modified traces on link invariants; does not give a rule for missing quantities | context |
| arxiv-0806.2317v1 | Bounds codes/designs complex subspaces | grep packing | packing | Delsarte LP bounds for Grassmannian packings; does not give a nucleon contact/kissing budget | context |
| arxiv-0811.2435v1 | Stability structures, motivic Donaldson- | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-0906.1500v4 | Twisted Alexander invariant and non-abel | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1001.2180v2 | Asymptotics q-Plancherel measures | hits Hecke | q-Plancherel | q-Plancherel asymptotics (relevant to Delta_lambda weights); no physical rule | context |
| arxiv-1007.2335v1 | Hopf solitons in the Nicole model | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1101.1563v1 | Gröbner-Shirshov bases for categories | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1105.1998v3 | A Connection Formula of the Hahn-Exton q | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1108.5365v2 | Representation of the Quantum Plane, its | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1202.4556v2 | Extremely Low-Loss Acoustic Phonons in a | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1203.6551v1 | Number of hyperbolic 3-manifolds of given volume | grep packing | packing | cusp/ball packing counts for volume; does not give a binding rule | context |
| arxiv-1207.6711v1 | GLUING EQUATIONS FOR PGL(n, C)-REPRESENT | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1303.5278v1 | 1-EFFICIENT TRIANGULATIONS AND THE INDEX | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1312.3086v1 | Quantum repeater with Rydberg blocked at | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1406.4088v2 | Ab initio n-p mass difference | read intro | mass splitting/Coulomb/isospin | lattice QCD+QED value of n-p mass difference (comparison value only); does not give a Hecke/braid rule | comparator |
| arxiv-1409.2849v1 | MOD-GAUSSIAN CONVERGENCE AND ITS APPLICA | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1503.06237v2 | Holographic quantum error-correcting cod | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1511.05628v1 | QUANTUM MODULARITY AND COMPLEX CHERN-SIM | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1606.00639v2 | Product blocking measures and a particle | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1610.09640v4 | Derived Categories | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1704.02352v2 | GAUSSIAN FLUCTUATIONS OF JACK-DEFORMED R | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1710.04865v2 | THE COLORED JONES POLYNOMIAL AND KONTSEV | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1802.10441v2 | A Primer on Resurgent Transseries and Th | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1901.08945v2 | Decompositions of derived categories of  | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1907.00949v2 | OPTIMIZATION ON FLAG MANIFOLDS | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-1912.13486v2 | Index for a Model of 3d-3d Correspondenc | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2009.03688v6 | E 8 -singularity, invariant theory and m | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2104.06067v1 | Irreducible chars Iwahori-Hecke A | read intro | Hecke character values (Markov-trace ingredients) | vertex-operator computation of chi_lambda on H_n(q); does not give a nuclear/binding rule | context |
| arxiv-2109.04664v4 | ON THE ASYMPTOTIC BEHAVIOR OF THE COLORE | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2203.06568v4 | SDP bounds binary codes | grep kissing | kissing | SDP code bounds, kissing only in citations; does not give a rule | none |
| arxiv-2208.14188v2 | Resurgence in complex Chern-Simons theor | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2302.05903v2 | On combinatorial generalization(s) of Bo | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2305.16769v3 | Second Class Particle Behaviour in Block | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2404.02087v1 | Extreme plasmons | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2411.03801v2 | 1-LOOP EQUALS TORSION FOR TWO-BRIDGE KNO | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2502.06229v5 | Equivalences fusion categories quantum groups | hits | quantum group | fusion category equivalences; does not give a physical rule | context |
| arxiv-2509.02354v2 | Holonomy braiding U_xi(sl2) | hits r-matrix | R-matrix | R-matrix formulas for U_xi(sl2); does not give a physical rule | context |
| arxiv-2601.07042v1 | A Tannakian description of the local Kal | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-2607.10525v1 | Fiber Functors of Equivariantizations of | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-cond-mat-0407325v1 | arXiv:cond-mat/0407325v1 [cond-mat.mes-h | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-hep-ph-0702179v1 | Large-NC estimate of the chiral low-ener | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-hep-th-0206161v1 | SEIBERG-WITTEN PREPOTENTIAL FROM INSTANT | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-hep-th-9310164v2 | SPHERICAL CATEGORIES | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-hep-th-9811173v1 | Determinations of rational Dedekind-zeta | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-0104249v1 | Irrationality of values of the zeta-func | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-0203003v2 | R-matrix/quantum group (math.QA) | hits | R-matrix | quantum-group R-matrix material; does not give a physical rule | context |
| arxiv-math-0307087v1 | Chen Lie algebras | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-0405258v2 | SECOND ORDER FREENESS AND FLUCTUATIONS O | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-0411647v2 | Asymptotics of characters of symmetric g | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-0508100v6 | ASYMPTOTICS OF THE COLORED JONES FUNCTIO | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-0604094v1 | Generalized volume conjecture and the A- | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-0701051v4 | VALENTIN FÉRAY AND PIOTR ŚNIADY Tr ρλ(π) | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-math-9806163v1 | Weights Markov traces Hecke B/D | read abstract+prop 6.1 | Markov-trace weights/gaps | Prop 6.1: closed weight formulas W(α,β)(q) for Markov trace on type D Hecke (and type B); type A not treated here | partial |
| arxiv-math-9910147v1 | arXiv:math/9910147v1 [math.QA] 27 Oct 19 | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-q-alg-9504020v1 | A link invariant from quantum dilogarith | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| arxiv-solv-int-9801015v1 | arXiv:solv-int/9801015v1 13 Jan 1998 | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| bq28-r2r7 | Classical and Quantum Algorithms for Cha | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| chinta-2025-j-phys-a-math-theor-58-035203 | The discrete analogue of the Gaussian | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| download-1 | Central and L p -concentration of 1-Lips | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| ecalle-81-06 | Les fonctions résurgentes, Tome II: Les  | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| fujii-2005-degeneration-of-hyperbolic-structures-figure-eigh | Degeneration of hyperbolic structures on | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| hecidem | Idempotents of Hecke algebras A | hits+head | Hecke idempotents | explicit primitive idempotents for H_n(q); does not give a missing-quantity rule | context |
| ki6c | On the asymptotic expansions of the Kash | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| leitner2005-thesis | Deformation Theory of Non-Commutative Fo | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| modularqholonomicmodules | MODULAR q-HOLONOMIC MODULES | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| noniterativeroth2 | A PROOF OF ROTH’S THEOREM ON ARITHMETIC  | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| pjm-v161-n1-p02-p | Studying links via closed braids. III. C | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| revmodphys97025002pdf | CODATA recommended values | grep | mass ratios (m_p/m_e etc.) | tabulated constants; comparison values only | comparator |
| s0894-0347-00-00337-4 | AMERICAN MATHEMATICAL SOCIETY S 0894-034 | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| springer-1976-invent-36-173 | Trigonometric Sums, Green Functions of F | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| vonneumann2015 | Von Neumann Algebras | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |
| zagier-the-dilogarithm-function | The Dilogarithm Function | keyword grep + title | none | does not give a nuclear/beta/mass rule (no substantive hits) | none |


### Slice t2

# Slice t2 structural pass (N=2, 80 docs)

## Closure candidates
None. No doc in this slice states a derivation rule (not a fit) for a missing binding/beta/mass/Coulomb quantity usable in the q-deformed Hecke/braid model. Scope-(a): this slice does not give one; judged from keyword scan of sections/ocr plus reading of the hit sections of arxiv-1607.01632v2; others judged from brief/title/TOC (depth column).

Nearest: arxiv-1607.01632v2 gives q-deformed baryon mass relations (eq 11, 12, 22, 23) but picks n=7 (q=e^{i pi/7}) by best agreement with data, so it is a fitted comparator for the octet question, not a derivation. Empirical errors (0.06%, 0.02%) are comparison only. No Coulomb column used.

| doc_id | title | depth | gap | gives | verdict |
|---|---|---|---|---|---|
| 0309214v3 | The colored Jones function is q –holonomic | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| 1-s2-0-0097316595900136-main | A q-Rational Murnaghan-Nakayama Rule | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| 104171-qt-83 | On the asymptotic expansion of the Kashaev in | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| 18 | Combinatorial scalar curvature and rigidity o | grep | binding: contact budget | Thurston-type ball-packing curvature/rigidity; no nuclear content; packing/kissing counts only geometric | context |
| 6gtx-j455 | Ultraviolet Completion of the Big Bang in Qua | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| akemann-2022-j-phys-a-math-theor-55-194002 | Consecutive level spacings in the chiral Gaus | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| ant-v14-n7-s-p08 | Burgess bounds for short character sums evalu | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-0706.2213v3 | NON–ABELIAN REIDEMEISTER TORSION FOR TWIST KN | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-0712.2456v4 | Nonlinear Fluid Dynamics from Gravity | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-0806.4741v1 | The deformation quantizations of the hyperbol | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-0812.2426v1 | CATEGORICAL CENTERS AND RESHETIKHIN-TURAEV IN | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-0906.3494v2 | THE THIRD ORDER HELICITY OF MAGNETIC FIELDS V | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1002.0168v2 | Non-cyclotomic fusion categories Introduction | brief | TL/Jones | non-cyclotomic fusion categories; context | context |
| arxiv-1009.4034v1 | KEROV’S CENTRAL LIMIT THEOREM FOR SCHUR-WEYL  | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1102.3530v1 | The colored Jones polynomial, the Chern-Simon | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1105.2919v1 | Chiral eﬀective ﬁeld theory and nuclear force | grep+TOC | binding: contact, edge share | chiral EFT nuclear-force review (contact Lagrangians sec 2.3, 4); LECs fitted to data; no Hecke/braid rule | comparator |
| arxiv-1109.3255v2 | FLOER COHOMOLOGY IN THE MIRROR OF THE PROJECT | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1202.5426v2 | Hard analysis meets critical knots | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1204.4824v2 | Spectral networks | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1208.2521v1 | ON q-ANALOGUES OF THE FOURIER AND HANKEL TRAN | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1303.6444v3 | VIRIAL EXPANSION BOUNDS | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1312.6411v4 | DUALITY AND TILTING FOR COMMUTATIVE DG RINGS | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1406.7337v4 | Semi-Adequate Closed Braids and Volume | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1409.4073v1 | SHEAFIFICATION FUNCTORS AND TANNAKA’S RECONST | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1504.05069v3 | Super q-Howe duality and web categories | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1512.04993v2 | Complexity, action, and black holes | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1607.01632v2 | Charge speciﬁc baryon mass relations with def | shallow+read | mass: octet/m_s | q-deformed SU_q(3) GMO-type relations (eq 11,12,22,23) at q=e^{i pi/n}; n=7 chosen by fit to data; Cabibbo relation suggested | comparator |
| arxiv-1611.03697v5 | RIEMANN-HILBERT PROBLEMS FROM DONALDSON-THOMA | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1705.01853v2 | Line Operators in the Standard Model | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1711.08944v2 | The second largest eigenvalues of some Cayley | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1803.04009v2 | Symmetry enhancement and closing of knots in  | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1903.10084v2 | Probing the linear polarization of photons in | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-1907.03683v4 | EXPLICIT DESCRIPTION OF CHRISTOFFEL DEFORMATI | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2002.07369v2 | Groebner-Shirshov bases for the Coxeter group | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2010.12445v1 | STACKS OF FIBER FUNCTORS AND TANNAKA’S RECONS | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2104.07437v4 | Peacock patterns and new integer invariants i | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2111.04763v2 | Resurgence of Chern-Simons theory at the triv | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2203.17029v1 | MODULAR q -HOLONOMIC MODULES | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2210.09583v1 | A NEW PRESENTATION OF THE osp(1/2)-POLYNOMIAL | brief | Hecke/Markov | osp(1|2) link invariant, Markov trace; context | context |
| arxiv-2302.08363v2 | On the structure of trans-series in quantum f | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2311.05446v3 | New Brunn--Minkowski and functional inequalit | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2404.19155v2 | Octahedral coordinates from the Wirtinger pre | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2411.04021v1 | On the Gram determinants of the Specht module | brief | Gram dets | Gram determinants of Specht modules (q=1); possible context for Gram singularity | context |
| arxiv-2503.08846v1 | A Tutorial on Knots and Quantum Mechanics | grep | Hecke/TL/Markov trace | tutorial on knots, TL algebra, Markov trace; expository | context |
| arxiv-2509.02365v3 | A quantization of the SL 2 ( C ) Chern-Simons | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2601.07906v2 | A universal sum over topologies in 3d gravity | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-2607.29018v1 | The Aldous property for normal Cayley graphs  | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-cond-mat-0703002v2 | Charge insensitive qubit design derived from  | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-hep-ph-9306237v1 | Chiral Perturbation to One Loop Including the | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-hep-th-0306165v1 | Three-Dimensional Quantum Gravity, Chern-Simo | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-hep-th-9408099v1 | Monopoles, duality and chiral symmetry breaki | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-0004133v1 | From Finite Sets to Feynman Diagrams | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-0105186v2 | A long exact sequence for symplectic Floer co | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-0203160v3 | arXiv:math/0203160v3 [math.QA] 28 Oct 2002 | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-0309426v2 | ELEMENTARY DIVISORS OF SPECHT MODULES | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-0405508v1 | Markov traces and knot invariants related to  | brief | beta/mass: Markov trace | Markov traces on type-B Iwahori-Hecke algebras (knot invariants); algebraic trace classification, no physical quantity | context |
| arxiv-math-0501112v3 | arXiv:math/0501112v3 [math.CO] 31 May 2005 | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-0510265v3 | Triply-graded link homology and Hochschild ho | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-0606222v2 | QUANTUM DIMENSIONS AND THEIR NON-ARCHIMEDEAN  | brief | Hecke | quantum dimensions, Hecke algebras of p-adic groups; context | context |
| arxiv-math-0702128v3 | PENTAGON AND HEXAGON EQUATIONS | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-9807106v2 | An Extension of the Character Ring of sl(3) a | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-math-9911033v1 | On the lower bound estimates of sections of t | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| arxiv-q-alg-9606021v4 | arXiv:q-alg/9606021v4 3 Jun 1999 | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| asens-1986-4-19-1-57-0 | Entropy and index for subfactors | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| bsmf-2002-130-3-457-0 | Hyperideal polyhedra in hyperbolic 3-space | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| cjdoubletwistfinal | THE COLORED JONES POLYNOMIAL AND KONTSEVICH-Z | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| download-3 | Algebraic index theorem | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| ecalle-85-05 | Les fonctions résurgentes, Tome III: L'équati | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| fulltext | The Dilogarithm Function | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| hecke-alg | Hecke algebras and Schur algebras of the symm | brief | Hecke | Hecke/Schur algebra representation theory (Mathas); context | context |
| kirbycal | A Calculus for Framed Links in S^3 | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| li-braid-closures | Knot polynomials on braid closures | brief | Jones/Hecke | knot polynomials on braid closures; context | context |
| moffatt1969-jfm-knottedness | The degree of knottedness of tangled vortex l | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| nrarith | Arithmetic of Hyperbolic Manifolds | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| procrsoclondona92 | Helicity and the Calugareanu invariant | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| rosso-1988-cmp-117-581 | Finite dimensional representations of the qua | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| s0894-0347-08-00618-8 | AMERICAN MATHEMATICAL SOCIETY S 0894-0347(08) | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| squier-burau-unitary-1984 | The Burau representation is unitary | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |
| wenzl1988 | Hecke algebras of type A_n and subfactors | brief | Markov trace | H_n(q) at q=e^{2 pi i/l}, Markov trace weights, semisimple quotients; foundational for model, no missing-quantity rule | context |
| zhao-standard-2010 | Standard Relations of Multiple Polylogarithm  | title+scan | - | no relevant statement found by keyword scan (hits, if any, are non-nuclear/general-math context) | none |

### Slice t3

# t3 structural pass (79 docs, keyword/abstract scan; hits read for the ~12 above)

## Closure candidates
None. Scope-(a): in this slice no document gives a derivation rule for the listed gap quantities (edge share, pairing, shell gaps, d, contact budget, Q_beta factor, weak vertex, m_mu/m_s, octet, mirror displacement). Nearest partial: arxiv-1202.5547v1 (Markov traces on Coxeter Hecke algebras, parametrised by z; Thm 3); a preregistered check would be whether its z-family contains z_D=q^3/(q^2+1) as a special case at type A, which does not fix the weak-vertex choice by itself. Comparators (empirical, not derivations; no Coulomb column used): Cottingham papers, AME2020.

| doc_id | title short | depth | gap | gives | verdict |
|---|---|---|---|---|---|
| 0310279v5 | Stabilization in the braid groups I: MTW | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| 1-s20-0040938385900047-main | Volumes of hyperbolic three-manifolds | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| 104171-rmi-1356 | Handlebody diagram algebras | read hits | none | algebra structure only | context |
| 19781611972443fm | Algebraic and Geometric Ideas in the The | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| 9305356 | Introduction to Left-Right Symmetric Mod | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| amc-2730 | Braid representatives minimizing the num | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| ant-v14-n7-s-p09 | Galois action on the principal block and | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-0706.3077v2 | Exact solution of the Faddeev-Volkov mod | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-0801.0083v4 | CENTRAL EXTENSIONS OF GERBES | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-0807.2679v1 | A cabling formula for the colored Jones  | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-0903.0246v1 | Hasse–Schmidt derivations, divided power | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-0908.3425v1 | Chiral Perturbation Theory: Introduction | read hits | mass: octet | EFT low-energy constants (empirical); does not give derivation | context |
| arxiv-1002.4860v2 | A STATE-SUM FORMULA FOR THE ALEXANDER PO | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1010.5321v3 | Formulas on hyperbolic volume ∗ | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1102.4148v4 | On cluster theory and quantum dilogarith | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1106.2975v1 | The Polyanalytic Ginibre Ensembles | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1110.6212v2 | On calibrated representations and the Pl | read hits | none | weights; does not give a nucleon/binding quantity | context |
| arxiv-1202.5547v1 | Markov property and Khovanov-Rozansky ho | read hits | partial | Markov-trace parameter family z for general Coxeter type; does not give a rule fixing the QOU z_D/weak-vertex choice | context |
| arxiv-1204.5807v1 | FROM HOPF ALGEBRAS TO TENSOR CATEGORIES | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1210.7777v1 | Cottingham formula for the electromagnet | read hits | mass: p-n EM splitting | empirical/dispersive comparison only; does not give a derivation rule in Hecke model | comparator |
| arxiv-1304.0323v3 | SYMMETRIC QUIVER HECKE ALGEBRAS | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-1401.5542v1 | THE PTOLEMY FIELD OF 3-MANIFOLD-REPRESEN | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1407.1950v1 | An addressable quantum dot qubit with fa | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1411.6062v2 | EVALUATION OF STATE INTEGRALS AT RATIONA | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1506.06747v3 | Cottingham formula and nucleon polarizab | read hits | mass: p-n EM splitting | comparison only | comparator |
| arxiv-1601.02479v5 | Cohomological Donaldson-Thomas theory of | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1608.02961v3 | Perturbative and nonperturbative aspects | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1611.09182v1 | Standard model physics from an algebra? | read hits | mass: octet/isospin | algebraic isospin assignment; does not give mass rule | context |
| arxiv-1705.10485v2 | Mod-φ convergence, II: Estimates on the  | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1711.09011v1 | Quantum groups and braid groups as funda | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-1804.03926v3 | Weighted Poincaré inequalities, concentr | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1904.05612v3 | ON ORTHOGONAL SYSTEMS, TWO-SIDED BASES A | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-1907.05459v1 | On the Cottingham formula and the electr | read hits | mass: p-n EM splitting | comparison only | comparator |
| arxiv-2003.00024v1 | New material platform for superconductin | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-2011.12932v2 | MODULAR CATEGORIES AND TQFTS BEYOND SEMI | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-2104.14491v1 | Khovanov polynomials for satellites and  | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-2111.06645v3 | Knots, Perturbative Series and Quantum M | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-2204.12175v1 | Beyond the Standard Model with Lepton Fl | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-2211.08164v2 | INFINITELY MANY RIEMANN SURFACES WITH A  | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-2303.08330v2 | A Cable Knot and BPS-Series II John Chae | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-2311.14221v2 | FIBRE FUNCTORS AND RECONSTRUCTION OF HOP | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-2406.02111v3 | Categorical Quantum Volume Operator | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-2412.02281v1 | Explicit evaluation of the q -Stokes mat | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-2504.18825v2 | Murnaghan-Nakayama rule for the cyclotom | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-2509.04267v3 | Quantum Cocycle Invariants of Knots from | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-2602.15276v1 | Compact Q-balls and Q-shells within a $C | read hits | shell gaps | "shell" is soliton shell, not nuclear | none |
| arxiv-2608.25107v1 | ADoNIS: A Differentiable generatOr of Ne | read hits | none | event generator | none |
| arxiv-cond-mat-9802013v1 | arXiv:cond-mat/9802013v1 2 Feb 1998 | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-hep-ph-9308276v1 | The Electroweak Chiral Lagrangian for th | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-hep-th-0308152v1 | TORUS KNOT AND MINIMAL MODEL | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-hep-th-9408113v2 | Dilogarithm identities | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-0005038v1 | Braid groups are linear | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-math-0108011v1 | The Homfly polynomial of the decorated H | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-0203194v1 | Period mappings and differential equatio | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-0311245v7 | Cluster ensembles, quantization and the  | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-0407113v3 | arXiv:math/0407113v3 [math.AG] 9 Jan 201 | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-0502018v2 | Ergodic coactions with large multiplicit | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-math-0511710v2 | Higher gauge theory | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-0606435v2 | arXiv:math/0606435v2 [math.GT] 10 Oct 20 | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-0703096v1 | KNOTS From combinatorics of knot diagram | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| arxiv-math-9810105v2 | arXiv:math/9810105v2 [math.CO] 26 Mar 19 | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-math-ph-0012035v3 | Non-Abelian Stokes theorem in action | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| arxiv-q-alg-9608020v2 | Shifted Jack polynomials, binomial formu | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| bar-natan-1995-vassiliev | On the Vassiliev knot invariants | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| bujack-et-al-2022-the-non-riemannian-nature-of-perceptual-co | The non-Riemannian nature of perceptual  | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| crmath-2011-349-19-20-1037-0 | Classification analytique et théorie de  | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| download | Concentration of empirical distribution  | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| eps-hep2019-615 | PoS(EPS-HEP2019)615 | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| funaba-2014-j-phys-conf-ser-544-012019 | Conference Series | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| huang-2021-chinese-phys-c-45-030002 | The AME 2020 atomic mass evaluation (I). | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| kmj-48-2-255 | A Formula for the Colored Jones Polynomi | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| m4-24 | Problems on invariants of knots and 3-ma | keyword+title | - | knot/quantum-algebra background; does not give a rule | context |
| monodromyhitchiny | On the monodromy of the Hitchin connecti | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| oberwolfachreports1223-v20120708-9-40 | Mathematisches Forschungsinstitut Oberwo | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| proctor1988 | Odd symplectic groups | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| roth-lemma | ROTH'S LEMMA | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| s10955-022-02992-6 | Cluster Expansions: Necessary and Suffic | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| stateintegralsqseries | FROM STATE INTEGRALS TO q-SERIES | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |
| witten1989-cmp-jones | Commun. Math. Phys. 121, 351-399 (1989)  | keyword+title | - | knot/quantum-algebra background; does not give a rule | none |

### Slice t4

# t4 structural pass (79 docs). Read-only on /home/user/qou.

## Closure candidates

None firm. Scope-(a): this slice does not give a rule fixing any listed gap quantity. Weak partials:

1. generalised-markov-traces (Thm 3.1.4, 3.2.2, Cor 3.2.5): Markov trace with rho=1+a, mu=v-v^-1 in types A,B,D with free parameter y. Statement: tr_{zeta_n} satisfies (U1),(M2). Falsifiable preregistered check: in H_3(q) at the corpus pin, verify tr_{zeta} reproduces the Ocneanu weights y_lambda at z=q^3/(q^2+1) with y_(1^3)=0 BEFORE looking at any Q_beta value; the paper does not state which y/z is physical, so it can only constrain, not select (no fit).
2. q-alg-9702017 idempotents + 9511222 Murnaghan-Nakayama: computational support for chi_lambda(w) on Wedderburn blocks (reading-3 Frobenius positivity checks); no gap closed.

Coulomb: no doc here supplies a column; arxiv-2003.13612 is empirical (EM mass difference), comparison only, not corpus coulomb_energy_mev nor lattice coul_beta_MeV.

## Table

doc_id | title short | depth | gap | gives | verdict
---|---|---|---|---|---
0310280v4 | Stabilization in the braid groups II: Transversal  | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
1-s20-0040938387900097-main | STATE MODELS AND THE JONES POLYNOMIAL | scanned hits | Markov trace | State models for Jones polynomial (Markov-trace realisation); background | context
1104248094 | Hochschild and cyclic homology of quantum groups | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
1992evansberger | A Hierarchy of Linking Integrals | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
9511222v1 | Murnaghan–Nakayama rules for characters of Iwahori | scanned hits | pairing/characters | Murnaghan-Nakayama rules for Iwahori-Hecke characters; computational tool for chi_lambda(w); does not give a missing-quantity rule | partial
ant-v14-n7-s-p01 | p-adic Asai L-functions of Bianchi modular forms | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
ant-v14-n7-s-p10 | Abelian extensions in dynamical Galois theory | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-0707.2003v2 | A geometric model for Hochschild homology of Soerg | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-0801.3233v4 | Twisted Deformation Quantization of Algebraic Vari | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-0808.1533v1 | On the third order helicity of magnetic ﬁelds on i | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-0903.0853v3 | Local analytic classification of q-difference equa | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-0908.4305v3 | Higher Dimensional Algebra VII: Groupoidiﬁcation | scanned hits | Hecke | Groupoidification of Hecke algebras; background | context
arxiv-1003.4808v2 | Quantum Field Theory and the Volume Conjecture | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-1011.4891v1 | Mechanical Normal Forms of Knots and Flat Knots A. | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-1103.1035v4 | MC ELEMENTS IN PRONILPOTENT DGLIE ALGEBRAS | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1106.3614v1 | Laser cooling of a nanomechanical oscillator into  | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1111.2828v2 | THE COMPLEX VOLUME OF SL(n, C)-REPRESENTATIONS OF  | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1202.6268v2 | THE QUANTUM CONTENT OF THE GLUING EQUATIONS | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-1205.1453v2 | An asymptotic formula of the divergent bilateral b | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1211.1525v2 | PARTIAL TRANSPOSE OF RANDOM QUANTUM STATES: EXACT  | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1304.2705v1 | FROM STATE INTEGRALS TO q-SERIES | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-1402.4615v3 | GAUSSIAN FLUCTUATIONS OF YOUNG DIAGRAMS AND STRUCT | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1408.3518v3 | On Augmentation Algorithms for Linear and Integer- | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1412.4229v4 | THE SQUARING OPERATION FOR COMMUTATIVE DG RINGS | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1507.03238v3 | TRIANGULATION INDEPENDENT PTOLEMY VARIETIES | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1601.08181v3 | LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEG | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1608.03227v4 | Knot homology and sheaves on the Hilbert scheme of | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-1612.07165v2 | Unification and Local Baryon Number | scanned hits | proton stability | SU(4)xSU(3)xSU(3) baryon-number gauge model; does not give a rule for binding/mass quantities in a Hecke model | none
arxiv-1706.06168v3 | A Representation Theoretic Explanation of the Borc | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1712.03058v3 | Iterated ﬁltering methods for Markov process epide | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-1804.10084v1 | Concentration of Lipschitz Functions of Negatively | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1904.12095v2 | Verified computations for closed hyperbolic 3-mani | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-1908.11677v1 | Variational formulae and estimates of O’Hara’s kno | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-2003.13612v3 | On the mass difference between proton and neutron | hits read (abstract/refs only) | Coulomb/mirror, p-n mass | Cottingham formula for EM part of p-n mass difference; Reggeon-dominance numerics. Empirical values, comparison only; does not give a Hecke/braid rule | comparator
arxiv-2011.13340v1 | A Matrix Bernstein Inequality for Strong Rayleigh  | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-2105.07724v2 | SL2 tilting modules in the mixed case | scanned hits | TL/quantum group | SL2 tilting modules, TL algebra; background | context
arxiv-2111.12409v4 | On the generalisation of Roth’s theorem | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-2205.06874v2 | State sum models with defects based on spherical f | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-2211.12836v2 | QUANTUM COHOMOLOGY OF THE GRASSMANNIAN AND UNITARY | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-2304.04367v1 | Angle-dependent pair production in the polarized t | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-2311.15631v3 | Classification of connected étale algebras in pre- | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-2406.05311v1 | A quantum Murnaghan–Nakayama rule for the flag man | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-2412.04241v2 | The Habiro ring of a number field | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-2505.00799v2 | Quantum Modular Forms and Resurgence | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-2509.20302v1 | Universality in the resurgence of generalized Trac | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-2603.12136v1 | Folding Mixed-Integer Linear Programs and Reflecti | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-alg-geom-9408004v1 | Cubics, Integrable Systems, and Calabi-Yau Threefo | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-cond-mat-9811142v1 | arXiv:cond-mat/9811142v1 [cond-mat.mes-hall] 10 No | scanned hits | none | mesoscopic; no relevant hit | none
arxiv-hep-ph-9502366v1 | Chiral Perturbation Theory | scanned hits | electron/quark mass ratios, m_s/mhat | Chiral perturbation theory mass ratios (isospin, m_s/mhat): empirical comparator values; does not give a Hecke-model derivation | comparator
arxiv-hep-th-9211141v1 | arXiv:hep-th/9211141v1 1 Dec 1992 | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-hep-th-9506138v1 | Black Hole Complementarity vs. Locality | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-math-0006051v1 | Finite and p-adic polylogarithms | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-math-0108046v3 | Presenting Schur algebras | scanned hits | Hecke | Presenting Schur algebras; background | context
arxiv-math-0203206v1 | arXiv:math/0203206v1 [math.QA] 20 Mar 2002 | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-math-0401068v1 | THE COLORED JONES POLYNOMIAL AND THE A-POLYNOMIAL  | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-math-0408078v2 | A basis for the full Homfly skein of the annulus | scanned hits | Hecke | Homfly skein of annulus basis; background | context
arxiv-math-0502543v2 | CONTINUITY OF VOLUMES – ON A GENERALIZATION OF A C | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-math-0601458v1 | CATEGORIFIED ALGEBRA AND QUANTUM MECHANICS | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-math-0607416v6 | PÓLYA-SCHUR MASTER THEOREMS FOR CIRCULAR DOMAINS A | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
arxiv-math-9201302v1 | The Quantum G_2 Link Invariant | scanned hits | quantum group | G2 link invariant; background | context
arxiv-math-9901120v3 | A table of boundary slopes of Montesinos knots | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
arxiv-math-ph-0105039v1 | Hyperbolic Structure Arising from a Knot Invariant | scanned hits | R-matrix/Jones | Hyperbolic structure from Jones/R-matrix (volume conjecture side); background | context
arxiv-q-alg-9702017v2 | Idempotents of Hecke algebras of type A | scanned hits | pairing/edge share | Primitive idempotents of Hecke algebras type A (Wedderburn blocks); does not give a nuclear-quantity rule | partial
bar-natan-1997-non-associative-tangles | Non-associative tangles | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
candetgl | The Biot–Savart operator for application to knot t | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
cspaper | Combinatorics of Triangulations and the Chern-Simo | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
drinfeld1991-quasitriangular | On quasitriangular quasi-Hopf algebras and a group | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
equations-aux-q-differences | Équations aux q-différences | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
generalised-markov-traces-and-jucys-murphy-element | Glasgow Mathematical Journal (2026), 1–10 | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
hyperbolicandneumann | HYPERBOLIC 3-MANIFOLDS, THE BLOCH GROUP | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
kohno1987-aif | Monodromy representations of braid groups and Yang | scanned hits | braid reps | Braid monodromy, Hecke/TL reps via KZ; background | context
malkin-2021-galois-action-on-motivic-fundamental-groups-thes | On the Galois action on motivic fundamental groups | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
motivicperiodsandp1minus3pointsv3 | Motivic periods and P^1 minus 3 points | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
ojm27-03-04 | Hyperbolic 3-manifolds with totally geodesic bound | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
qt2pf5d0mn | UC Santa Barbara | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
s0002-9947-96-01660-1 | Invariants of piecewise-linear 3-manifolds | structure+grep hits | none | knot/braid/quantum-algebra background; does not give a nuclear/mass rule | context
s40879-023-00706-0 | Bring’s curve: old and new | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
the-period-matrix-of-bring-s-curve-1hik02mwva | The period matrix of Bring’s curve | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none
woronowicz1987-twisted-su2 | PubL RIMS, Kyoto Univ. 23 (1987), 117-181 Twisted  | structure+grep hits | none | no derivation rule for a listed gap quantity (does not give one) | none

### Slice t5

# Structural pass t5 (N=5), 79 docs

Scope-(a): this pass reports what each document gives or does not give; absence of a hit is not evidence of absence elsewhere. Depth: read = hit sections read; skim = abstract/brief + hit lines; meta = title/brief only. Coulomb column: none used; no document supplies coulomb_energy_mev or lattice coul_beta_MeV.

## Closure candidates

None. No document in this slice states a derivation rule for a missing quantity (edge share, pairing, shell gap/spin-orbit, d, contact budget, surface term, Q_beta factor 2.236, weak vertex, electron mass, m_s/mhat, m_mu, octet, mirror displacement, heavy site sums) that is usable in the q-Hecke/braid model. Nearest partial: arxiv-1403.4021v2 (Markov traces on BMW): classifies which Markov traces factor through BMW (Kauffman or Homfly type when y!=1; Sec.5 recovers the classical Hecke traces). It does not give the physical z; it bounds the admissible trace family.
Preregistered check, if pursued: confirm that the Hecke Markov-trace family used for the weak vertex (z_D = q^3/(q^2+1)) lies in the Homfly-type family of Sec.5 of arxiv-1403.4021v2, using its stated parametrisation; pass/fail is membership, no fitting.

## Table

doc_id | title short | depth | gap | gives | verdict
---|---|---|---|---|---
04010141 | Cellular algebras and diagram algebras in repres | skim | Temperley-Lieb | cellular algebras, TL/diagram algebras; structural background | context
1-s20-0040938391900102-main | Energy of a knot | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
1172-1 | On a computation method for the colored Jones po | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
2018sorus020 | Reidemeister torsion on character varieties | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
9710022v2 | Harmonic Analysis on the quantum Lorentz group | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
ant-v14-n7-s-p02 | Pro-unipotent harmonic actions and dynamical pro | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
ant-v14-n7-s | Algebra & Number Theory | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-0707.3682v2 | ON THE p-ADIC BEILINSON CONJECTURE FOR NUMBER FI | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-0801.4877v5 | G.A. Edgar, Department of Mathematics, The Ohio  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-0808.1533v3 | On the third order helicity of magnetic fields o | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-0903.2472v1 | Exact Results for Perturbative Chern-Simons Theo | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-0910.0096v1 | Gröbner-Shirshov bases for Coxeter groups I∗ | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1004.1533v3 | TURAEV-VIRO INVARIANTS AS AN EXTENDED TQFT | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1011.6483v3 | DERIVED HIGHER HOCHSCHILD HOMOLOGY, TOPOLOGICAL  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1103.2082v1 | MODIFIED TRACES ON DELIGNE’S CATEGORY Rep(St) | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1106.6298v1 | ON THE UNIFICATION OF QUANTUM 3–MANIFOLD INVARIA | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1111.6565v4 | THE (q, t)-GAUSSIAN PROCESS | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1203.1256v1 | The Laplacian on planar graphs and graphs on sur | read | lattice Green / effective resistance | Laplacian on resistor networks, Dirichlet-to-Neumann, spanning trees; effective resistance only generic; no Coulomb site-sum rule for heavy nuclei | context
arxiv-1205.4003v1 | TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEO | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1301.4504v4 | Quantum Computation vs. Firewalls | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1304.3481v1 | Quadruply-Graded Colored Homology of Knots | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1403.4021v2 | MARKOV TRACES ON THE BIRMAN-WENZL-MURAKAMI ALGEB | read | Markov-trace parameter z (weak vertex) | Prop/Thm 6.4-6.8, 6.12 and Sec.5: for y!=1 the only Markov traces factoring through BMW are Kauffman or Homfly type; classical Markov traces on Hecke recovered (Sec.5) | requirement
arxiv-1409.0435v2 | Asymptotics for Toeplitz determinants: perturbat | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1412.4711v1 | CHARACTER VARIETIES FOR SL(3, C): THE FIGURE EIG | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1507.06276v2 | UNIVERSAL K-MATRIX FOR QUANTUM SYMMETRIC PAIRS | skim | R-matrix | universal K-matrix for quantum symmetric pairs; structural | context
arxiv-1602.00764v1 | INHOMOGENEOUS GENERALIZATION OF MULTISPECIES TOT | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1608.07308v1 | Flag Hilbert schemes, colored projectors and Kho | skim | Hecke/Markov trace | colored projectors, Hecke; no physical quantity | context
arxiv-1701.06567v2 | BPS spectra and 3-manifold invariants | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1706.06494v2 | Sampling General N-Body Interactions with Auxili | skim | contact budget | N-body contact auxiliary-field sampling for lattice QMC; no Hecke/braid link | context
arxiv-1712.04212v4 | 1. Introduction | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1806.09450v1 | Deducing the symmetry of the standard model from | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1904.13129v1 | On the regularity of critical points for O’Hara’ | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-1909.06744v1 | Springer correspondence for symmetric spaces | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2004.04939v1 | BRAID GROUP ACTION ON THE MODULE CATEGORY OF | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2012.00062v3 | PEACOCK PATTERNS AND RESURGENCE IN COMPLEX CHERN | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2105.09342v1 | A Unitary Matrix Model for q-deformed Plancherel | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2111.13842v1 | Signatures of linear Breit-Wheeler pair producti | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2205.07095v1 | Virial Expansions for Correlation Functions in C | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2211.13362v2 | Double-slit experiment revisited | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2304.07001v3 | RESURGENCE, HABIRO ELEMENTS AND STRANGE IDENTITI | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2312.00624v1 | On the structure of wave functions in complex Ch | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2407.04744v2 | Magnetic structure of A ≤ 10 nuclei using the No | read | binding, spin-orbit, contact budget | Norfolk chiral-EFT QMC magnetic moments A<=10; LECs fitted to d/trinucleon moments; cluster/IS-IV pair counts qualitative. Empirical values comparison only; no q-Hecke rule | comparator
arxiv-2501.00914v2 | L-spaces and knot traces | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2505.02719v2 | On the Palais-Smale condition in geometric knot  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2510.04782v2 | $q$-Hodge complexes over the Habiro ring | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-2604.16077v1 | Volume Conjecture and quantum hyperbolic invaria | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-alg-geom-9512001v2 | arXiv:alg-geom/9512001v2 18 Jul 1996 | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-gr-qc-0407052v1 | Black hole entropy in loop quantum gravity | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-hep-ph-9612303v1 | The q-deformed quark model : quantum isospin and | read | mass (octet/m_s), isospin | Sec.6: q-isospin SU(2)_q nucleon wavefunctions; q fitted from nucleon magnetic moments (a fit, comparator); says q drops out of mass formulae and q-isospin cannot hold the pi+/pi0 split. Gives no derivation rule for a missing quantity | comparator
arxiv-hep-th-9212088v1 | arXiv:hep-th/9212088v1 14 Dec 1992 | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-hep-th-9610193v1 | KNOTS AND PARTICLES | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0006111v2 | Approximate factorization and concentration for  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0108152v4 | arXiv:math/0108152v4 [math.DG] 28 Jan 2002 | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0203273v3 | arXiv:math/0203273v3 [math.CT] 12 Oct 2002 | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0401084v3 | Some limits of the colored Jones polynomials of  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0408210v3 | A simple algebraic proof of the algebraic index  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0503040v3 | arXiv:math/0503040v3 [math.RT] 20 Apr 2005 | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0602138v1 | Non-Commutative Formal Groups in Positive Charac | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-0610591v3 | SCHUR–WEYL DUALITY IN POSITIVE CHARACTERISTIC | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-9511223v1 | Seminormal representations of Weyl groups and Iw | skim | Hecke seminormal | Seminormal representations of Weyl groups/Iwahori-Hecke algebras: tool for Wedderburn/y_lambda, no physical rule | context
arxiv-math-9905032v2 | Asymptotics of Plancherel measures for symmetric | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
arxiv-math-ph-0305057v1 | Rhombic embeddings of planar graphs with faces o | skim | lattice Green | Isoradial embeddings, discrete complex analysis; Green function on rhombic graphs. Not applied to Coulomb column | context
arxiv-q-alg-9707006v1 | Drinfeld twist for quantum su(2) in the adjoint  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
behavior-of-current-divergences-undersu3su3 | (untitled) | skim | octet mass | Current-divergence behavior under SU(3)xSU(3); octet context, no derivation rule for q-model | context
celebratio-mathematica-neumann-hyperbolic-3-manifolds | Jump to Bibliography by Stavros Garoufalidis and | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
cuspshapes | CUSP SHAPE AND TUNNEL NUMBER | skim | packing | cusp shape/tunnel number; hyperbolic geometry, no kissing/packing rule for nuclei | context
ds15v1-2008 | Rogers-Ramanujan-Slater Type Identities | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
erlijman-wenzl-pjm-231-2 | Subfactors from braided C* tensor categories | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
gn2 | SOME RESULTS ABOUT THE KAUFFMAN BRACKET SKEIN MO | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
ihpmay2025 | IHP LECTURES ON HYPERBOLIC 3-MANIFOLDS | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
kuperberg-1996-cmp-180-109-spiders | Spiders for Rank 2 Lie Algebras | skim | TL/spiders | rank-2 spiders; structural background | context
maximal-hoermander-q-var-revised-v03 | q-variational Hörmander functional calculus and  | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
murasugi-1958-genus-alternating-knot-i | On the genus of the alternating knot, I | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
on-the-garoufalidis-kashaev-state-integral-invariant | ON THE GAROUFALIDIS-KASHAEV STATE-INTEGRAL INVAR | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
quaternioms | Quaternionic and Octonionic Frameworks for Quant | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
s00209-021-02825-4 | A representation theoretic explanation of the Bo | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
schechtman-varchenko1991-arrangements | Arrangements of hyperplanes and Lie algebra homo | meta | none | Abstract/brief and keyword hits show no nuclear/mass/Coulomb content; no derivation rule for a gap quantity | none
tlcat | The Temperley-Lieb Category | skim | TL | Temperley-Lieb category; structural | context
wu-1957-physrev-105-1413 | Experimental Test of Parity Conservation in Beta | skim | beta (weak vertex) | Experimental parity violation in Co-60 beta decay; empirical, comparison only; gives no Q_beta factor | comparator


### Slice t6

# Slice t6 structural pass (79 docs; read-only)

## Closure candidates
None. Scope-(a): across the 79 docs, the grep hits do not give a derivation rule for any listed gap (edge share, pairing, shell gaps, bond length d, contact budget, surface term, Q_beta 2.236/QED, weak vertex, electron mass, m_s/mhat, m_mu, octet, mirror displacement, heavy site sums). Nearest tools (requirements only, not closures): Ram 1991 Frobenius formula and Cellular/Centers-of-Hecke papers for evaluating chi_l in tr_M=sum y_l chi_l. Falsifiable check if used: chi_l via Ram's formula must reproduce the corpus Wedderburn character table at n=3,4 at proton q0 exactly (rational in q). No Coulomb column was used (neither corpus coulomb_energy_mev nor lattice coul_beta_MeV).

Depth key: abs = title/brief + counts of keyword hits; read-hits = hit sections skimmed. Empirical values are comparison only.

| doc_id | title short | depth | gap | gives | verdict |
|---|---|---|---|---|---|
| 0406242v4 | On canonical triangulations of once-punc | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| 1-s20-s000187089891800x-main | Spherical Categories | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| 1172-2 | L^2-torsion of 3-manifolds | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| 2023unat1343 | 2023-UNAT-1343, Ann-Christin Raschdorf U | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| acsv231201 | Analytic Combinatorics in Several Variab | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| ant-v14-n7-s-p03 | Nouvelles cohomologies de Weil en caract | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| ariasabad2015-revcolmat | Intro to braid-group reps | abstract+hits | Hecke/Jones tools | R-matrix, Burau/Hecke/Jones reps; does not give a nuclear rule | context |
| arxiv-0707.3799v3 | Equivariant Satake category and Kostant- | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-0802.1072v2 | A note on closed 3-braids ∗ | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-0808.1923v3 | Connections on Non-Abelian Gerbes and th | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-0904.1556v2 | Algebra of GUTs | hits (isospin/nucleon) | isospin/mass | Lie-algebra GUT; isospin/nucleon mentions are particle-content; does not give a derivation rule in a Hecke model | context |
| arxiv-0910.5695v2 | ON BLOCKS OF DELIGNE’S CATEGORY Rep(St) | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1004.2461v2 | Sasaki-Einstein Manifolds | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1012.1039v2 | SIMPLICIAL VOLUME AND FILLINGS OF HYPERB | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1103.3475v3 | ELECTRICAL NETWORKS AND LIE THEORY | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1107.5588v2 | Dimers and cluster integrable systems | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1111.6782v2 | Stationary Points of O’Hara’s Knot Energ | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-1203.2182v1 | Volume Conjecture: Reﬁned and Categoriﬁe | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-1205.4617v1 | Quaternion Octonion Reformulation of Gra | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1301.6953v1 | Chiral Perturbation Theory and Mesons | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1304.4737v1 | Toroidal domain walls as Hopﬁons Abstrac | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1404.0724v1 | Intro to braid-group reps | abstract+hits | Hecke/Jones tools | same text as ariasabad (duplicate work); does not give a nuclear rule | context |
| arxiv-1409.0848v3 | FACTORIZATION HOMOLOGY OF STRATIFIED SPA | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1501.01574v3 | KNOT CABLING AND THE DEGREE OF THE COLOR | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-1508.01458v1 | Knotty inﬂation and the dimensionality o | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-1603.06017v2 | Automatic Theorem Proving in Walnut | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1609.03550v3 | MATHEMATICAL STUDY OF SCATTERING RESONAN | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1702.00039v1 | Gentle introduction to Soergel bimodules | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1706.09531v1 | SU(4)-color unity | hits (proton decay/Yukawa) | mass ratio | proton-lifetime/Yukawa phenomenology; empirical values comparison only; does not give a Hecke-model rule | comparator |
| arxiv-1712.04887v3 | BLOCH GROUPS, ALGEBRAIC K -THEORY, UNITS | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1808.02836v2 | On minimal ideal triangulations of cuspe | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-1905.02045v3 | MODULARITY AND VALUE DISTRIBUTION OF QUA | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-1910.12400v2 | e+e- distributions (nuclear transitions) | hits (nuclear/Coulomb) | Coulomb/beta | experimental pair-spectrum data; comparison only, no corpus Coulomb column used | comparator |
| arxiv-2005.12667v1 | Circuit Quantum Electrodynamics | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-2101.05931v3 | CATEGORICAL BRAID GROUP ACTIONS | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-2106.01332v4 | Braided matter via 1-handle | hits (Jones/quantum group) | weak vertex/braid | braided-matter picture in quantum gravity; does not give a weak-vertex or Q_beta rule | context |
| arxiv-2201.05665v1 | HAROLD WIDOM’S WORK IN RANDOM MATRIX THE | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-2206.14086v3 | KPZ limit theorems | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-2301.00125v3 | Generating Function for Pinsky’s Combina | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-2304.09377v2 | Knots and Their Related $q$-Series | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-2401.04019v1 | TRUNCATED THETA SERIES RELATED TO THE JA | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-2408.04921v2 | IRREDUCIBLE CHARACTERS OF THE GENERALIZE | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-2501.03260v1 | Preons, braid topology | hits (shell/neutron) | electron/mass | braid-state counting of particles (on-shell states); no mass or binding derivation; does not give electron mass | context |
| arxiv-2507.13840v2 | Quantifying mixed-state entanglement via | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-2512.02998v1 | Stability of knot equivalence at low reg | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-2605.09605v2 | Cocycle Actions on Hidden Quantum Markov | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-alg-geom-9705010v1 | Seiberg-Witten Integrable Systems | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-hep-lat-9912004v2 | arXiv:hep-lat/9912004v2 9 Mar 2000 | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-hep-th-0006111v2 | arXiv:hep-th/0006111v2 14 Jul 2003 | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-hep-th-9303139v2 | arXiv:hep-th/9303139v2 5 Apr 1993 | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-hep-th-9711057v2 | arXiv:hep-th/9711057v2 30 Apr 1998 | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-0008040v1 | Rectangle diagrams for the Lusztig cones | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-0108215v1 | arXiv:math/0108215v1 [math.GT] 30 Aug 20 | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-0205185v1 | arXiv:math/0205185v1 [math.QA] 16 May 20 | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-0401152v2 | Classification des variétés approximativ | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-0409393v1 | ALGEBRAIC CONSTRUCTION OF THE STOKES SHE | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-0503227v2 | An Inductive Proof of the Berry-Esseen T | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-0603217v3 | A version of the volume conjecture | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-math-0611181v2 | Proof of the volume conjecture for White | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| arxiv-math-9802116v1 | Quasialgebra structure of the octonions | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-9905075v2 | arXiv:math/9905075v2 [math.GT] 10 Jun 19 | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-math-ph-0605041v2 | Cluster expansion for abstract polymer m | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| arxiv-q-alg-9709040v1 | Deformation quantization of Poisson mani | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| birkhoff-generalizedriemannproblem-1913 | The Generalized Riemann Problem for Line | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| centsim | Iwahori-Hecke centers/simple modules | abstract+hits | pairing | central characters / simple modules of H_n; does not give any binding or beta quantity | requirement |
| czechmathj-60-2010-1-4 | Czechoslovak Mathematical Journal | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| du-1995-algebra-colloq-2-363 | A note on quantized Weyl reciprocity at  | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| exploring-the-geometric-buchberger-algorithm-in-integer-prog | exploring-the-geometric-buchberger-algor | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| gt-v10-n3-p07-p | Stabilization in the braid groups II:Tra | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| invariant-eigendistributions-2 | Invariant eigendistributions on a semisi | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| le-murakami-1996-universal-vassiliev-kontsevich | The universal Vassiliev-Kontsevich invar | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| mcmullen-braids-hodge-2013 | Braiding of the attractor and the failur | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| murasugi-1958-genus-alternating-knot-ii | On the genus of the alternating knot, II | abs+hit counts | Jones/Hecke background | does not give a rule for a listed gap (pure math/other topic) | context |
| phys-rep09 | Magnus expansion applications | hits (nuclear) | Omega_2 / Magnus | Magnus series methods incl. nuclear-physics applications; method only, does not give a nuclear rule | context |
| ram1991-frobenius-formula | Hecke char. Frobenius formula | read-hits | pairing / tr_M=sum y_l chi_l | character formula for Hecke algebra H_n(q) (Ram); a tool for evaluating chi_l, no nuclear quantity | requirement |
| s0025-5718-07-02027-3 | Li(p)-service? An algorithm for computin | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| sigma12-065 | Bring's Curve: its Period Matrix and the | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| topologicalinvariance3dindex | 1-EFFICIENT TRIANGULATIONS AND THE INDEX | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |
| xi | Cellular algebras | abs+hit counts | - | does not give a rule for a listed gap (pure math/other topic) | none |

### Slice t7

# t7 structural pass (N=7, 79 docs)

## Closure candidates
None firm. One partial lead, scope-(a) wording:

- **arxiv-hep-ph-0103325v4 (octet mass / m_s over m_d).** Eq. (8): q-deformed octet relation
  [2]M_N + [2]M_Xi/([2]-1) = [3]M_Lambda + ([2]^2/([2]-1) - [3])M_Sigma + (A_q/B_q)(M_Xi+[2]M_N-[2]M_Sigma-M_Lambda),
  built from U_q(su_n) with [n] the q-integers (same [n]_q family as the Hecke tower). Setting A_q=0 at roots of unity q_m=e^{i pi/m} gives eq. (11) (m=7) and eq. (12).
  The paper does not give a rule for choosing m from a Hecke/braid model: m=7 is tied to the Cabibbo angle (pi/7 = 2 theta_C), an empirical input, so as a selection rule it is a fit.
  Octet masses and m_s/m_d = 18.63 are comparison only (empirical).
  Preregistered falsifiable check: with the Hecke-tower parameter q0 (real, about 1.1099786, not a root of unity), evaluate the full eq. (8) with A_q/B_q computed from its stated polynomials in [2]_{q0}, and compare the residual to the PDG octet masses. Prediction made before computing: residual is not smaller than the 0.58% classical GMO value unless a derived (non-Cabibbo) argument fixes A_q/B_q. If the paper's A_q, B_q are not explicit, the check cannot be run from this source.
  The source does not give explicit A_q/B_q (cites refs ga-bre, ga-uzh); verdict partial.

## Not closure
- arxiv-2202.01613v1 (n-p mass difference, lattice QCD+QED): comparator only; does not give a Hecke-model rule; no Coulomb column used (neither coulomb_energy_mev nor coul_beta_MeV).
- Markov-trace papers (2106.07444, 2409.09372): give trace constructions on other Hecke algebras (Weyl-group, degenerate cyclotomic); does not give a rule for Q_beta factor 2.236, weak vertex, edge share, shell gaps or contact budget.
- No doc in this slice states binding, shell/spin-orbit, kissing/packing, lattice Green or effective-resistance rules (grep hits for these terms were non-nuclear, e.g. LP packing bounds for space-time codes).

## Table
| doc_id | title short | depth | gap | gives | verdict |
|---|---|---|---|---|---|
| 0504116v2 | On deformations of hyperbolic 3–manifolds wit | title+grep | none | no derivation rule for listed gaps found by grep | none |
| 1-s20-s002212362200012x-main | Journal of Functional Analysis Log concavity  | title+grep | none | no derivation rule for listed gaps found by grep | none |
| 1172-3 | ON THE COLORED JONES POLYNOMIALS OF SOME SIMP | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| 210811825v1 | Properties of Eigenvalues on Riemann Surfaces | title+grep | none | no derivation rule for listed gaps found by grep | none |
| afst-2007-6-16-3-665-0 | Galois theory of q-difference equations | title+grep | none | no derivation rule for listed gaps found by grep | none |
| ant-v14-n7-s-p04 | Elliptic curves over totally real cubic field | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-0704.1313v1 | Mutant knots and intersection graphs | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-0707.3910v1 | LANDEN TRANSFORMATIONS AND THE INTEGRATION OF | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-0803.1227v1 | Linear programming bounds for unitary space t | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-0809.4303v2 | Exact vortex solutions in an extended Skyrme- | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-0905.0228v4 | A CURIOUS q-ANALOGUE OF HERMITE POLYNOMIALS | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-0911.1038v2 | ASYMPTOTICS OF CHARACTERS OF SYMMETRIC GROUPS | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1005.4580v4 | THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUA | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| arxiv-1012.4090v1 | Generalized Skyrme Crystals | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1103.4815v3 | Four Equivalent Versions of Non-Abelian Gerbe | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1108.0687v3 | Concentration of Lipschitz functionals of det | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1112.0030v2 | Homological Algebra of Knots and BPS States | title+grep+hits | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1203.3404v1 | On local solutions of the Ramanujan equation  | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1205.4619v1 | Quaternion-Octonion Unitary Symmetries and An | hits | isospin | quaternion-octonion unitary symmetries, isospin Casimirs; no Hecke/q-deformation | none |
| arxiv-1302.0342v1 | Tying knots in light ﬁelds | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1306.3655v1 | The Murnaghan-Nakayama rule and some virtual  | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1404.1354v2 | Principal minors and rhombus tilings | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1409.0902v1 | Cocenters and representations of affine Hecke | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| arxiv-1501.04614v1 | KNOT CABLING AND THE DEGREE OF THE COLORED JO | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| arxiv-1508.05448v1 | Concentration of Measure Techniques and Appli | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1603.07827v1 | Braiding With Majorana Fermions | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1609.08719v1 | AN EXPERIMENTAL INVESTIGATION OF NEUMANN’S CO | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1703.01995v3 | TRANSSERIES AS GERMS OF SURREAL FUNCTIONS | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1707.00196v3 | Yang-Baxter representations of the inﬁnite sy | hits | R-matrix/Hecke | Yang-Baxter reps of infinite symmetric group, TL/Hecke quotients | context |
| arxiv-1712.08953v1 | REPRESENTATIONS OF THE ORIENTED SKEIN CATEGOR | hits | Hecke structure | oriented skein category / quantum gl_n reps | context |
| arxiv-1808.05026v1 | GRÖBNER-SHIRSHOV BASES FOR TEMPERLEY-LIEB ALG | hits | TL structure | Groebner-Shirshov bases for TL | context |
| arxiv-1905.06064v1 | ON O’HARA KNOT ENERGIES I: REGULARITY FOR CRI | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-1911.04486v4 | Knots and the Maxwell Equations | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-2007.10190v2 | THE RESURGENT STRUCTURE OF QUANTUM KNOT INVAR | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-2103.00651v1 | On Concentration Inequalities for Vector-Valu | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-2106.07444v2 | FROM THE HECKE CATEGORY TO THE UNIPOTENT LOCU | read-hits | Markov trace | Markov trace <.>_q on Hecke category, rationality/pole theorem (Weyl groups) | context |
| arxiv-2202.01613v1 | The neutron-proton mass difference | deep | Coulomb/n-p splitting | lattice QCD+QED n-p mass difference (empirical/lattice values) | comparator |
| arxiv-2208.12678v4 | STATIONARY CURVES UNDER THE MÖBIUS-PLATEAU EN | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-2301.08311v4 | FLOER COHOMOLOGY AND HIGHER MUTATIONS | title+grep+hits | none | no derivation rule for listed gaps found by grep | none |
| arxiv-2304.12545v1 | HYPERBOLIC 3-MANIFOLDS, THE BLOCH GROUP, AND  | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-2402.01890v4 | On the spherical partition algebra | title+grep+hits | none | no derivation rule for listed gaps found by grep | none |
| arxiv-2409.09372v4 | Markov traces on degenerate cyclotomic Hecke  | read-hits | Markov trace | non-normalized Markov traces on degenerate cyclotomic Hecke algebras (Tr(1)=0) | context |
| arxiv-2501.03424v1 | Soergel bimodules and Kazhdan-Lusztig polynom | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| arxiv-2507.13873v1 | Probing the singularity at the holographic sc | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| arxiv-2512.17832v1 | From Lead to Helium: Discovery Potential for  | skim | none | jet quenching in small collision systems; nuclear PDFs | none |
| arxiv-2605.19310v1 | A Fourier-Free Density-Increment Proof of Rot | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-astro-ph-0203462v1 | arXiv:astro-ph/0203462v1 26 Mar 2002 | skim | none | r-process abundances in a halo star (empirical) | comparator |
| arxiv-hep-ph-0103325v4 | Quantum algebras in phenomenological descript | deep | octet mass; m_s/m_d | q-deformed octet sum rule [2]M_N+...=[3]M_Lambda+... (eq 8-12), roots of unity q_m=e^{i pi/m}; m_s/m_d from octet masses | partial |
| arxiv-hep-th-0006156v1 | Strongly coupled quantum discrete Liouville t | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-hep-th-9304063v2 | arXiv:hep-th/9304063v2 29 Jan 1999 | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-hep-th-9712256v2 | On structure constants and fusion rules in th | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-0011062v2 | arXiv:math/0011062v2 [math.DG] 10 Nov 2000 | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-0110119v1 | Idempotents of the Hecke algebra become Schur | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| arxiv-math-0302267v2 | Groupes fondamentaux motiviques de Tate mixte | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-0403224v1 | Difference equation of the colored Jones poly | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| arxiv-math-0409565v2 | Unital Gröbner Bases over Arbitrary Commutati | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-0505056v2 | Matrix factorizations and link homology II | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-0603444v2 | QUASIHOMOGENEITY OF ISOLATED HYPERSURFACE SIN | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-0611521v1 | The q-analogue of the wild fundamental group | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-9804005v3 | RINGS WITH AUSLANDER DUALIZING COMPLEXES | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-math-9909027v1 | Planar Algebras, I | hits | TL/Markov trace | Planar algebras I | context |
| arxiv-nucl-th-0309051v5 | Reinterpretation of Faddeev-Niemi Knot in Sky | title+grep | none | no derivation rule for listed gaps found by grep | none |
| arxiv-q-alg-9712003v1 | arXiv:q-alg/9712003v1 29 Nov 1997 | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| black-samson-phd2010sp | REPRESENTATIONS OF HECKE | hits | Markov trace/Hecke reps | Hecke-algebra reps, Markov trace, TL quotients (background) | context |
| characteristic | ON THE CHARACTERISTIC AND DEFORMATION VARIETI | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| descendants-colored-jones | The descendant colored Jones polynomials | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| du-fu-quantum-gln-qschur-survey | Quantum gl_n, q-Schur algebras and their infi | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| fd58d8e182edda805fed0946606c5ab82f81 | GRÖBNER-SHIRSHOV BASES FOR TEMPERLEY-LIEB ALG | hits | TL structure | duplicate of arxiv-1808.05026v1 | context |
| hal-01215114 | FPSAC 2011, Reykjavík, Iceland | title+grep | none | no derivation rule for listed gaps found by grep | none |
| ising | WEIGHTED DEPENDENCY GRAPHS AND THE ISING MODE | title+grep | none | no derivation rule for listed gaps found by grep | none |
| lect-mathematical-ideas-notions-qft-2002 | Mathematical ideas and notions of quantum fie | title+grep | none | no derivation rule for listed gaps found by grep | none |
| milnor-hyperbolic | BULLETIN (New Series) OF THE | title+grep | none | no derivation rule for listed gaps found by grep | none |
| neumann-zagier-1985-volumes-of-hyperboli | ToporoPy Vol. 24, No. 3, pp. 307-332. 1985. 0 | title+grep | none | no derivation rule for listed gaps found by grep | none |
| physrevd108106023 | Knot-quiver correspondence for double twist k | title+grep+hits | none | Hecke/Jones/quantum-group background; no nuclear/mass rule | context |
| raza-fadel-cesarano-2025-two-variable-q- | Two-variable q-Legendre polynomials | title+grep | none | no derivation rule for listed gaps found by grep | none |
| s00453-026-01372-w | Concentration of Submodular Functions and Rea | title+grep | none | no derivation rule for listed gaps found by grep | none |
| silliman1963-smoke-rings |  | title+grep | none | no derivation rule for listed gaps found by grep | none |
| traczyk1991-periodic-knots | Periodic knots and the skein polynomial | title+grep+hits | none | no derivation rule for listed gaps found by grep | none |
| yanagihara-1980-meromorphic-solutions-di | Meromorphic Solutions of Some Difference Equa | title+grep | none | no derivation rule for listed gaps found by grep | none |


### Slice t8

# t8 structural pass (N=8), 79 docs

## Closure-candidates
None. Scope-(a): no document in this slice gives a derivation rule for edge share, pairing, shell gaps, bond length d, contact budget, surface term, the 2.236 factor, QED part, weak vertex, electron mass, m_s/mhat, m_mu, octet, mirror displacement, or heavy-site Coulomb sums.

## Partial (requirement-level, not closure)
- arxiv-2507.19896v1 (Tolmachov-Zhylinskyi). Thm "Markov traces via JM elements": tr_{zeta_n}, zeta_n = prod_{i=1}^n (1 + a^-1 J_i), is a Markov trace with rho = 1+a, mu = v - v^-1; Thm "geometric Markov traces": a^k coefficient is <e_k(J_1..J_n), .>. Type A uniqueness up to scaling is cited (Jones/Ocneanu), lambda1*lambda2^n rescaling noted.
  Math statement: the Markov weights are fixed by (U1)/(M2) constants rho, mu; the corpus convention-D weights must satisfy them.
  Falsifiable preregistered check: at n=2,3 compute y_lambda at z_D = q^3/(q^2+1) in H_n(q) and test phi_n(iota(h)) = rho*phi_{n-1}(h), phi_n(iota(h) t_n) = mu*phi_{n-1}(h) with rho, mu read off from the n=1,2 values; pass/fail decided before running. This tests consistency of the trace, it does not supply a missing nuclear quantity. Gives nothing for the binding or beta gaps by itself.

## Comparators (empirical values, comparison only)
- arxiv-nucl-th-9605013v1: SU_q(2) rotor with q = e^{i tau} fitted to rare-earth bands; the paper does not give a rule fixing q (a fit), so not usable as derivation.
- arxiv-2501.08619v2: lattice-QCD Compton subtraction function, proton/neutron mass difference context; no Coulomb column used (neither corpus coulomb_energy_mev nor lattice coul_beta_MeV).
- arxiv-hep-ph-0210230v2: left-right model neutrino/Yukawa relations; empirical.

## Table
| doc_id | title | depth | gap | gives | verdict |
|---|---|---|---|---|---|
| 0603022v2 | Quantum Gravity and the Standard Model | grep+hit-lines | quantum-group mention in spin-network context | no mass/binding rule found by grep | context |
| 1-s20-s0097316524000426-main | Proof of a conjecture of Ballantine and Merca on | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| 1172-4 | Notes on Construction of the Knot Invariant from | grep+hit-lines | Jones from quantum dilogarithm | knot invariant from q-dilog | context |
| 4geo-dedi-rev | On the quantum Teichmüller invariants of fibred  | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| agt-v12-n2-p04-s | The twisted Alexander polynomial for finite abel | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| ant-v14-n7-s-p05 | Motivic Gauss–Bonnet formulas | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-0705.1468v1 | Knots in the Skyrme-Faddeev model | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-0710.4310v2 | On Two-Dimensional Holonomy | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-0804.0917v1 | Composition-Diamond Lemma for Modules ∗ | grep+hit-lines | GS reducer | composition-diamond lemma for modules | context |
| arxiv-0810.1064v1 | Multiple polylogarithm values at roots of unity | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-0905.0488v5 | TWISTED DEFORMATION QUANTIZATION OF ALGEBRAIC VA | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-0911.3569v1 | MULTIVARIATE STABLE POLYNOMIALS: THEORY AND APPL | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1006.3501v5 | On two approaches to 3-dimensional TQFTs | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1012.5432v4 | Towards topological quantum computation? Knottin | grep+hit-lines | knots/anyons; Coulomb mentions are gauge-theory | none for nuclear quantities | context |
| arxiv-1104.0755v2 | A connection formula between the Ramanujan funct | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1108.1048v3 | CONSTRUCTION OF IRREDUCIBLE REPRESENTATIONS OVER | grep+hit-lines | Hecke reps | Khovanov-Lauda-Rouquier Hecke reps | context |
| arxiv-1112.5179v1 | 3-Manifolds and 3d Indices | grep+hit-lines | 3d index; Hecke/Jones mentions | 3d indices; Coulomb hits are gauge-theory branch, not nuclear | context |
| arxiv-1203.4538v1 | The exponential-logarithmic equivalence classes  | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1206.5522v6 | FACTORIZATION HOMOLOGY OF TOPOLOGICAL MANIFOLDS | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1302.3288v1 | The nitrogen-vacancy colour centre in diamond | grep+hit-lines | nuclear hits are NV hyperfine/nuclear spin | solid-state spin-orbit, not nucleon physics | none |
| arxiv-1308.2499v1 | Towards a regularity theory for integral Menger  | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1404.2541v1 | The Stokes phenomenon for the Ramanujan’s q -diﬀ | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1409.1198v1 | TRACE AS AN ALTERNATIVE DECATEGORIFICATION FUNCT | grep+hit-lines | Hecke trace / Markov trace | trace as decategorification; Hecke and quantum group trace statements | context |
| arxiv-1502.06472v1 | Gröbner-Shirshov bases and PBW theorems | grep+hit-lines | GS reducer | GS bases and PBW | context |
| arxiv-1508.07379v2 | Convergence of Mayer and Virial expansions and t | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1604.02688v1 | THE 3D-INDEX AND NORMAL SURFACES | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1610.02592v3 | An Introduction to Geometric Topology | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1703.10007v5 | A Course in Interacting Particle Systems | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1707.02991v1 | BPS states, knots and quivers | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1801.04409v4 | ON SEMISIMPLIFICATION OF TENSOR CATEGORIES | grep+hit-lines | quantum group semisimplification | tensor-category semisimplification | context |
| arxiv-1809.08419v1 | GRÖBNER-SHIRSHOV BASES FOR NON-CRYSTALLOGRAPHIC  | grep+hit-lines | Hecke GS reducer | GS bases for non-crystallographic Coxeter groups | context |
| arxiv-1905.11619v2 | L2-COHOMOLOGY, DERIVATIONS AND QUANTUM MARKOV SE | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-1912.09457v3 | GENERALIZED NEGLIGIBLE MORPHISMS AND THEIR TENSO | grep+hit-lines | negligible morphisms / TL | tensor ideals, TL mention | context |
| arxiv-2007.13108v1 | Log concavity and concentration of Lipschitz fun | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2103.07383v1 | On the Analyticity of Critical Points of the Gen | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2108.03616v2 | Circuit imbalance measures and linear programmin | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2202.03067v4 | QUANTUM JET BUNDLES | grep+hit-lines | quantum group | quantum jet bundles | context |
| arxiv-2208.13448v2 | ON THE COMPUTATION OF THE DIFFERENCE GALOIS GROU | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2302.01469v1 | Ultraviolet superradiance from mega-networks of  | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2305.07425v1 | LARGEST HYPERBOLIC ACTIONS OF 3–MANIFOLD GROUPS | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2402.04839v2 | On a volume invariant of 3-manifolds | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2410.14661v1 | On the asymptotic expansion of various quantum i | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2501.08619v2 | Lattice QCD calculation of the Compton amplitude | grep+hit-lines | proton-neutron mass difference / Coulomb-EM | lattice-QCD Compton subtraction function; empirical-type values, comparison only | comparator |
| arxiv-2507.19896v1 | Generalized Markov traces and Jucys-Murphy eleme | read-hits | Markov trace weights (beta/Q_beta channel, binding trace) | Def (M1),(U1),(M2); Thm (tr_zeta Markov trace, rho=1+a, mu=v-v^-1); Thm geom-mark-trac-1 (a^k coeff = e_k of JM elements); type A uniqueness cited from Jones/Ocneanu | partial |
| arxiv-2512.18642v1 | A Hidden Quantum Markov model framework for Enta | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-2605.22763v1 | Advancing Mathematics Research with AI-Driven Fo | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-cond-mat-0112325v6 | Knots in Condensed Matters | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-hep-ph-0210230v2 | The Minimal Left-Right Symmetric Model and Radia | grep+hit-lines | Yukawa/neutrino mass | left-right model, empirical mass relations, comparison only | comparator |
| arxiv-hep-th-0006183v1 | Fine-tuning and the Wilson renormalization group | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-hep-th-9306069v2 | The stretched horizon and black hole complementa | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-hep-th-9803007v2 | arXiv:hep-th/9803007v2 17 Jun 1998 | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-math-0102098v1 | Skein theory and the Murphy operators | grep+hit-lines | Hecke central elements | Murphy-operator sum central; power sums of Murphy ops as skein elements | context |
| arxiv-math-0111022v1 | Some remarks on q-deformed multiple polylogarith | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-math-0304010v1 | Kerov's central limit theorem for the Plancherel | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-math-0404010v1 | YANG–BAXTER OPERATORS ARISING FROM ALGEBRA STRUC | grep+hit-lines | Markov trace from Yang-Baxter operators | Markov trace constructions for YB operators | context |
| arxiv-math-0409593v1 | Categorification of sl_2 and braid groups | grep+hit-lines | Hecke/TL braid categorification | sl_2 categorification and braid group action | context |
| arxiv-math-0505170v2 | AN AVERAGING PROCESS FOR UNIPOTENT GROUP ACTIONS | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-math-0603732v2 | DUALISING COMPLEXES AND TWISTED HOCHSCHILD (CO)H | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-math-0611941v3 | HECKE ALGEBRAS OF FINITE TYPE ARE CELLULAR | grep+hit-lines | Hecke cellularity | cellular structure of finite-type Hecke algebras | context |
| arxiv-math-9804015v2 | arXiv:math/9804015v2 [math.QA] 28 Oct 1998 | grep+hit-lines | Jones/quantum group | quantum-group link invariants | context |
| arxiv-math-9909088v1 | The Gauss Map and a Noncompact Riemann-Roch Form | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| arxiv-nucl-th-9605013v1 | Nuclear beta- and gamma- collective bands in the | read-hits | shell/collective spectra comparator | SU_q(2) rotor energy and B(E2) formulas, q treated as fitted phase q=e^{i tau}; empirical rare-earth values comparison only | comparator |
| arxiv-quant-ph-0606114v3 | q - Deformed Spin Networks, Knot Polynomials and | grep+hit-lines | TL / Jones | q-deformed spin networks, TL, Jones | context |
| bm-markov-j | On Markov's Theorem | grep+hit-lines | Markov moves | Markov theorem proof | context |
| chen-1977-iterated-path-integrals | Iterated path integrals | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| di-cairano-2022-j-phys-commun-6-015002 | On the derivation of a Nonlinear Generalized Lan | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| dyatlov-zworski2019 | MATHEMATICAL THEORY OF SCATTERING RESONANCES Ver | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| ft-dpm-quaternion-kernel-ieee-tit-2014 | Quaternion Reproducing Kernel Hilbert Spaces: Ex | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| hasse-schmidt-1937-differentialquotienten | Noch eine Begründung der Theorie der höheren Dif | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| joannopoulos2008 |  | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| lee-vanderveen-colored-jones-polynomials-without-tails | COLORED JONES POLYNOMIALS WITHOUT TAILS | grep+hit-lines | Jones | colored Jones tails | context |
| mod-phi-convergence-approximation-of-discrete-measures-and-2 | ANNALES DE L’INSTITUT FOURIER | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| neumann-zagier-1985-volumes-of-hyperbolic-three-manifolds | ToporoPy Vol. 24, No. 3, pp. 307-332. 1985. 0040 | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| pjm-v154-n1-p09-s | The period matrix of Bring's curve | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| reshetikhin-turaev | Ribbon graphs and their invariants derived from  | grep+hit-lines | R-matrix invariants | ribbon-graph invariants from quantum groups | context |
| s00526-018-1443-6 | On the analyticity of critical points of the Möb | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| silver2006-knot-theory-odd-origins | ake a length of rope, loop and weave it around i | brief+grep | - | pure math, no hits in gap vocabulary beyond incidental | none |
| turaev1988 | The Yang-Baxter equation and invariants of links | grep+hit-lines | Yang-Baxter invariants | YB-operator link invariants, Markov trace | context |
| yuasa-rims-kokyuroku-2163-05 | Twist formulas for one-row colored A_2 webs and  | grep+hit-lines | TL/sl3 webs | sl3 tail twist formulas | context |


