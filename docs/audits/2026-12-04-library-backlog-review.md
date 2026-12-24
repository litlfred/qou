# Library backlog review and re-scan for every new question (2026-12-04)

Thread "Ingest M_95_38 and apply to open gaps". Owner, 18:10Z: *"lots of qou-priavet/uploads
backload to review. also look at biblio abd qou-private/library. some of it ingested long ago
w/o 'is it useful' and for only very specific context. Update the research skills in processes
... so that the Library can be re-looked at whenever there is a new question to see if there's
anything relevant."* Also covers bean qou-vayp item 3 (test-particle literature).

## What changed

- **Re-scan tool.** `scripts/library-question-scan.py "<question>"` ranks every held document
  (full or referenced) against a new question, BM25 over title, INDEX.md brief, manifest
  narrative, candidate statements and reference notes. No network, no model. Batch form
  `--questions FILE`. The score is topical proximity; the agent opens the hits and judges.
- **Process.** `processes/content/evidence-gathering-and-provenance.bpmn`: new first task
  `Task_RescanLibrary` and new last task `Task_UsefulnessReport`.
- **Skills.** `document-intake` §Re-scan the library for every new question;
  `evidence-gathering-and-provenance` §0 step 1; `corpus-grep-checklist` §Literature first step 1.
- **Backlog.** qou-private `uploads/` held 136 PDFs, 55 not in the library. 51 are now
  recorded as referenced (fair-use) sources: 46 new references and 5 existing references that
  gained a `library/<id>/` entry. Not recorded: a second Habiro RIMS copy (duplicate), a
  `.patch` file (not a paper), the WHO SMART brochure (not useful). Cairns 1951 had two copies,
  recorded once. Each entry passes `check-l1-complete`; text withheld per the fair-use ruling.
- **Test particles (qou-vayp item 3).** Two references added, no PDF held: Souriau,
  *Structure of Dynamical Systems* (Birkhäuser 1997, ISBN 9780817636951) and Caianiello,
  "Is there a maximal acceleration?" (Lett. Nuovo Cimento 32 (1981) 65, DOI 10.1007/BF02745135).
  Majid–Simão, *Quantum Jet Bundles* (arXiv:2202.03067) was already held in full.

## Literature checked

Each row is a question the open threads are working on, scanned against the whole library
(top 4 hits, `[referenced]` = fair-use entry with identity and result index only).

```
## Nuclear binding gaps
   28.63  arxiv-1906.12122v2                           [full] Nuclear eﬀective ﬁeld theory: status and perspectives  (nuclear, binding, energy, alpha, cluster, lattice, nucleon)
   18.59  klein-few-body-systems-in-lattice-effective-field-theory-the [full] Few-Body Systems in Lattice Effective Field Theory  (nuclear, binding, energy, lattice, nucleon)
   17.19  arxiv-nucl-th-0610105v2                      [full] Universal Properties of the Four-Body System with Large Scattering Len  (nuclear, binding, energy, cluster, nucleon)
   12.50  arxiv-2207.07246v2                           [full] Path Integral Quantum Monte Carlo Method for Light Nuclei  (binding, energy, lattice, nucleon)

## Coulomb radius c(A)
   23.13  arxiv-1906.12122v2                           [full] Nuclear eﬀective ﬁeld theory: status and perspectives  (energy, nuclear, radiu, charge, effective)
   15.36  doyle-snell1984                              [referenced] Random Walks and Electric Networks  (network, effective, resistance)
   14.66  klein-few-body-systems-in-lattice-effective-field-theory-the [full] Few-Body Systems in Lattice Effective Field Theory  (coulomb, energy, nuclear, effective)
    9.35  arxiv-nucl-th-0103005v2                      [full] arXiv:nucl-th/0103005v2 6 Mar 2001  (energy, nuclear, distribution)

## Alpha preformation
   18.78  xu-et-al2015-po212                           [referenced] Alpha decay width of 212Po from a quartetting wave function approach  (alpha, decay, quartetting)
   18.75  yang-et-al2019-alpha-doubly-magic            [referenced] Alpha decay to doubly magic core in quartetting wave function approach  (alpha, decay, quartetting)
    9.76  arxiv-hep-ph-0601023v3                       [full] Proton Stability in Grand Unified Theories, in Strings and in Branes  (alpha, decay, factor)
    8.64  qi-liotta-wyss2020-single-particle-unit      [referenced] The single-particle unit for alpha decay  (alpha, decay)

## Deuteron deficit
   19.72  arxiv-nucl-th-0006014v1                      [full] The high-precision, charge-dependent Bonn nucleon-nucleon potential (C  (deuteron, binding, two-nucleon)
   13.47  arxiv-1906.12122v2                           [full] Nuclear eﬀective ﬁeld theory: status and perspectives  (deuteron, binding, force)
   10.62  arxiv-nucl-th-0409040v2                      [full] On the correlation between the binding energies of the triton and the   (binding, force)
    8.59  arxiv-nucl-th-0610105v2                      [full] Universal Properties of the Four-Body System with Large Scattering Len  (binding, force)

## Mass tower unknowns
   35.49  s0273-0979-1985-15304-2                      [full] Jones, A polynomial invariant for knots via von Neumann algebras (Bull  (jon, polynomial, markov, trace, hecke, algebra, braid, closure, toru, knot)
   27.38  li-braid-closures                            [full] Knot polynomials on braid closures  (jon, polynomial, trace, hecke, algebra, braid, closure, knot)
   24.91  black-samson-phd2010sp                       [full] REPRESENTATIONS OF HECKE  (jon, polynomial, markov, trace, hecke, algebra, braid, closure, knot)
   23.48  amc-2730                                     [full] Braid representatives minimizing the number of simple walks *  (jon, polynomial, markov, braid, closure, toru, knot)

## Meson-electron coincidence
   15.54  arxiv-math-0606435v2                         [full] arXiv:math/0606435v2 [math.GT] 10 Oct 2007  (hopf, link, braid, closure, conjugacy, set)
   14.67  black-samson-phd2010sp                       [full] REPRESENTATIONS OF HECKE  (link, braid, closure, clas, super, set)
   13.92  pjm-v161-n1-p02-p                            [full] Studying links via closed braids. III. Classifying links which are clo  (link, braid, conjugacy, clas, set)
   13.72  oberwolfachreports1223-v20120708-9-40        [full] Mathematisches Forschungsinstitut Oberwolfach Report No. 28/2012 Invar  (hopf, link, braid, closure, clas, set)

## q-NS triple-product positivity
    9.83  on-the-garoufalidis-kashaev-state-integral-invariant [full] ON THE GAROUFALIDIS-KASHAEV STATE-INTEGRAL INVARIANT  (quantum, haar, state, positivity)
    9.76  arxiv-math-0405249v5                         [full] Twisted homology of quantum SL (2)  (quantum, su, haar, state)
    8.91  arxiv-1202.4698v3                            [full] 6j symbols for the modular double, quantum hyperbolic geometry, and su  (quantum, su, state, clebsch-gordan)
    8.45  arxiv-math-9910147v1                         [full] arXiv:math/9910147v1 [math.QA] 27 Oct 1999  (quantum, su, haar, state)

## Racah integrality
   20.37  arxiv-math-9910147v1                         [full] arXiv:math/9910147v1 [math.QA] 27 Oct 1999  (coefficient, 6j, symbol, q-racah, polynomial)
   14.54  arxiv-math-0305113v3                         [referenced] $6j$ symbols for $U_q(\mathfrak{sl}_2)$ and non-Euclidean tetrahedra  (6j, symbol, recursion)
   11.51  arxiv-1202.4698v3                            [full] 6j symbols for the modular double, quantum hyperbolic geometry, and su  (coefficient, 6j, symbol)
    7.80  0306345v1                                    [full] agt-3-17.dvi  (coefficient, polynomial, recursion)

## q-ILP and 3D R
   27.72  arxiv-1302.6298v3                            [referenced] A common structure in PBW bases of the nilpotent subalgebra of $U_q(\m  (tetrahedron, equation, 3d, matrix, quantized, ring, pbw)
   24.52  arxiv-1411.7824v1                            [referenced] Quantized coordinate rings, PBW-type bases and $q$-boson algebras  (quantized, coordinate, ring, pbw, basi, crystal)
   18.60  arxiv-1208.1586v4                            [referenced] Tetrahedron and 3D reflection equations from quantized algebra of func  (tetrahedron, equation, 3d, matrix, quantized)
   18.04  0309214v3                                    [full] The colored Jones function is q –holonomic  (equation, matrix, quantized, ring, pbw, basi, integer)

## KLR filter
   17.43  arxiv-1108.1048v3                            [full] CONSTRUCTION OF IRREDUCIBLE REPRESENTATIONS OVER KHOVANOV-LAUDA-ROUQUI  (klr, algebra, crystal, basi)
   13.63  arxiv-1411.7824v1                            [referenced] Quantized coordinate rings, PBW-type bases and $q$-boson algebras  (algebra, pbw, crystal, basi)
   12.20  arxiv-1304.0323v3                            [full] SYMMETRIC QUIVER HECKE ALGEBRAS  (algebra, quiver, hecke, basi)
   10.96  arxiv-hep-th-9408113v2                       [full] Dilogarithm identities  (algebra, hecke, crystal, basi)

## Tower convergence via tetrahedra
   18.72  s40687-023-00400-3                           [full] Twisted Neumann–Zagier matrices  (tetrahedra, triangulation, pachner, mov)
   18.63  on-the-garoufalidis-kashaev-state-integral-invariant [full] ON THE GAROUFALIDIS-KASHAEV STATE-INTEGRAL INVARIANT  (tetrahedra, triangulation, pachner, mov, convergence)
   15.94  0406242v4                                    [full] On canonical triangulations of once-punctured torus bundles and two-br  (tetrahedra, triangulation, folding, volume)
   14.63  topologicalinvariance3dindex                 [full] 1-EFFICIENT TRIANGULATIONS AND THE INDEX OF A CUSPED HYPERBOLIC 3-MANI  (tetrahedra, triangulation, mov, volume)

## Vol(4_1) transcendence
   21.11  arxiv-q-alg-9601025v2                        [full] The hyperbolic volume of knots from the quantum dilogarithm  (hyperbolic, volume, figure-eight, knot, dilogarithm)
   19.05  arxiv-math-0604094v1                         [full] Generalized volume conjecture and the A-polynomials: the Neumann-Zagie  (hyperbolic, volume, figure-eight, knot, dilogarithm)
   18.74  arxiv-2410.14661v1                           [full] On the asymptotic expansion of various quantum invariants III: the Res  (hyperbolic, volume, figure-eight, knot, dilogarithm)
   17.69  1172-5                                       [full] Optimistic calculations about the Witten-Reshetikhin-Turaev invariants  (hyperbolic, volume, figure-eight, knot, dilogarithm)

## Cyclotomic boundary
   14.86  arxiv-quant-ph-0606114v3                     [full] q - Deformed Spin Networks, Knot Polynomials and Anyonic Topological Q  (polynomial, root, unity, temperley-lieb, diagram)
   14.74  arxiv-math-0209324v1                         [full] Cyclotomic completions of polynomial rings  (cyclotomic, polynomial, root, unity)
   12.52  arxiv-1710.04865v2                           [full]   (cyclotomic, polynomial, root, unity)
   12.21  arxiv-1106.6298v1                            [full] ON THE UNIFICATION OF QUANTUM 3–MANIFOLD INVARIANTS  (cyclotomic, polynomial, root, unity)

## CKM and PMNS mixing
   10.99  s40879-023-00706-0                           [full] Bring’s curve: old and new  (matrix, permutation, group, s5)
    8.21  arxiv-2010.12819v2                           [full] The action of the Virasoro algebra in quantum spin chains. I. The non-  (mixing, matrix, overlap)
    8.19  arxiv-1610.02592v3                           [full] An Introduction to Geometric Topology  (matrix, permutation, group, s3)
    8.18  sigma12-065                                  [full] Bring's Curve: its Period Matrix and the Vector of Riemann Constants  (matrix, group, s5)

## Confinement
   12.69  witten1989-cmp-jones                         [full] Quantum field theory and the Jones polynomial (Witten, Commun. Math. P  (flux, wilson, loop, law)
    6.82  kwiat-2024-jhepgc-elementary-fermions        [full] Elementary Fermions: Strings, Planck Constant, Preons and Hypergluons  (string, tension)
    6.62  arxiv-hep-th-0006183v1                       [full] Fine-tuning and the Wilson renormalization group  (wilson, loop)
    6.53  arxiv-gr-qc-0407052v1                        [full] Black hole entropy in loop quantum gravity  (loop, area)

## Generations and chirality
   19.74  arxiv-1807.01453v2                           [full] Standard Model Extension with Flipped Generations  (generation, chirality, anomaly)
   11.19  arxiv-0904.1556v2                            [full] The Algebra of Grand Uniﬁed Theories  (generation, hypercharge)
   10.16  arxiv-hep-ph-0503213v2                       [full] A topological model of composite preons  (generation, hypercharge)
    9.72  arxiv-1611.09182v1                           [full] uWaterloo LaTeX Thesis Template  (generation, hypercharge)

## alpha_EM chain
   10.45  arxiv-1601.08181v3                           [full] LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL  (structure, two-loop, period)
    9.53  sigma12-065                                  [full] Bring's Curve: its Period Matrix and the Vector of Riemann Constants  (structure, constant, period)
    7.99  arxiv-1302.3288v1                            [full] The nitrogen-vacancy colour centre in diamond  (fine, structure)
    6.90  bn                                           [full] bn.dvi  (structure, constant, period)

## Bring surface degree five
   20.52  s40879-023-00706-0                           [full] Bring’s curve: old and new  (bring, curve, a5, genu)
   14.09  sigma12-065                                  [full] Bring's Curve: its Period Matrix and the Vector of Riemann Constants  (bring, curve, genu)
   13.83  arxiv-1206.6004v2                            [full]   (bring, curve, genu)
   13.10  arxiv-2208.13692v1                           [full]   (bring, curve, genu)

## Habiro ring and q-series
   20.27  arxiv-1106.6298v1                            [full] ON THE UNIFICATION OF QUANTUM 3–MANIFOLD INVARIANTS  (habiro, ring, cyclotomic, completion, quantum, form)
   18.55  arxiv-math-0209324v1                         [full] Cyclotomic completions of polynomial rings  (habiro, ring, cyclotomic, completion)
   16.56  arxiv-2412.04241v2                           [full] The Habiro ring of a number field  (habiro, ring, cyclotomic, completion, quantum, form)
   16.00  arxiv-2111.04763v2                           [full] Resurgence of Chern-Simons theory at the trivial flat connection  (habiro, ring, q-sery, modular, form)

## RH restatement
   22.47  fulltext                                     [full] The Dilogarithm Function  (zeta, function, functional, equation, bernoulli, polylogarithm)
   21.95  zagier-the-dilogarithm-function              [full] The Dilogarithm Function  (zeta, function, functional, equation, bernoulli, polylogarithm)
   21.33  zagier-the-dilogarithm-function-copy-b       [full] The dilogarithm function.  (zeta, function, functional, equation, bernoulli, polylogarithm)
   13.50  modularqholonomicmodules                     [full] MODULAR q-HOLONOMIC MODULES  (function, functional, equation, cocycle, eisenstein)

## Formal groups
   11.95  leitner2005-thesis                           [full] Deformation Theory of Non-Commutative Formal Groups in Positive Charac  (formal, group, law, ring)
   11.16  arxiv-2412.04241v2                           [full] The Habiro ring of a number field  (formal, group, logarithm, ring)
    7.84  arxiv-math-0203194v1                         [full] Period mappings and differential equations. From C to Cp  (formal, group, logarithm, ring)
    7.68  motivicperiodsandp1minus3pointsv3            [full] MotivicPeriodsandP1minus3pointsv3.dvi  (formal, group, law, ring)

## Modular tensor categories
   23.89  arxiv-1006.3501v5                            [full] On two approaches to 3-dimensional TQFTs  (modular, category, ribbon, fusion, tqft)
   23.75  arxiv-0812.2426v1                            [full] CATEGORICAL CENTERS AND RESHETIKHIN-TURAEV INVARIANTS  (modular, category, ribbon, fusion, reshetikhin-turaev)
   22.91  arxiv-2101.10016v16                          [full] Unitary coboundary weak quasi-Hopf algebras in the Kazhdan-Lusztig-Fin  (modular, category, ribbon, fusion, root, unity)
   19.65  arxiv-1004.1533v3                            [full] TURAEV-VIRO INVARIANTS AS AN EXTENDED TQFT  (category, fusion, reshetikhin-turaev, tqft)

## Wigner observables Hochschild
   15.05  arxiv-math-0510265v3                         [full] Triply-graded link homology and Hochschild homology of Soergel bimodul  (hochschild, cohomology, bimodule)
   13.78  arxiv-1905.11619v2                           [full] L2-COHOMOLOGY, DERIVATIONS AND QUANTUM MARKOV SEMI-GROUPS ON q-GAUSSIA  (hochschild, cohomology, bimodule)
   13.73  arxiv-1006.1099v3                            [full] FLOER COHOMOLOGY AND PENCILS OF QUADRICS  (hochschild, cohomology, deformation, bimodule)
   13.73  arxiv-0911.4494v2                            [full] The geometry of Markov traces  (hochschild, cohomology, bimodule)

## Test particles
    9.44  arxiv-math-0407113v3                         [full] arXiv:math/0407113v3 [math.AG] 9 Jan 2013  (space, jet, maximal)
    8.10  arxiv-2202.03067v4                           [full] QUANTUM JET BUNDLES  (jet, bundle)
    6.90  arxiv-1703.10007v5                           [full] A Course in Interacting Particle Systems  (particle, evolution, space)
    6.43  arxiv-1006.1099v3                            [full] FLOER COHOMOLOGY AND PENCILS OF QUADRICS  (spinning, space, bundle)
```

Read on these hits (verdicts):

- **Coulomb radius c(A):** `doyle-snell1984` and `arxiv-1103.3475v3` (electrical networks and
  Lie theory) are on point for the electrical-network reading of the cell radius; held since
  earlier ingests for other questions. Background; nothing enters a proof.
- **Racah integrality:** `arxiv-math-9910147v1` (q-Racah / Askey–Wilson) is on point; plus the
  new q-tetrahedron-algebra entries below.
- **q-ILP and 3D R:** `arxiv-1302.6298v3`, `arxiv-1411.7824v1`, `arxiv-1208.1586v4` held and on
  point, plus the new tetrahedron-equation entries.
- **Meson–electron:** `arxiv-math-0606435v2` and the closed-braids paper `pjm-v161-n1-p02-p`
  are background for the super-summit-set route (N23).
- **Tower convergence via tetrahedra:** twisted Neumann–Zagier (`s40687-023-00400-3`) and the
  3D-index invariance paper are on point.
- **Wigner / Hochschild:** `arxiv-0911.4494v2` (geometry of Markov traces) is on point.
- **Test particles:** nothing held on Souriau or Caianiello. Majid–Simão: in the held candidate
  statements the braid relations on the generalised braiding are a **hypothesis** of the
  higher-order Leibniz rules and of the jet-bundle propositions ("If σ satisfies the braid
  relations, then ..."), and Ω(S₃) has exactly two left-invariant flat torsion-free connections
  of the stated kind. So the qou-vayp phrase "3rd-order jets force braid relations" overstates
  what the held statements say: braid relations are sufficient there, not shown necessary.

## Usefulness report

**Useful now (literature support for an open thread):**

- *q-tetrahedron algebra* (Ito–Terwilliger 2006, 2007; Funk-Neubauer 2008): Leonard pairs and
  tridiagonal pairs give the q-Racah structure. Helps the Racah integrality thread.
- *Tetrahedron equation, 3D R and 3D reflection* (Sergeev 1997; Yoneyama 2021; Sun–Yagi 2022;
  Inoue–Kuniba–Terashima 2023; Inoue–Kuniba 2025): helps the 3D R at q = 0 vs ILP thread.
- *Simplicial effective resistance* (Duval–Kook–Lee–Martin; García-Redondo et al. 2025;
  Hudoba de Badyn–Summers 2026): helps the Coulomb c(A) electrical-network question,
  together with the re-found Doyle–Snell.
- *Modular categories and Hecke* (Beliakova–Blanchet 2000; Blanchet 1998; Rowell 2005; Müger
  2012; Ostrik 2005; Lusztig 2003; Rouquier 2005; Doty–Giaquinto 2022; Gromada 2020;
  Habbestad–Neshveyev 2021): helps the cyclotomic boundary and Temperley–Lieb threads;
  Habbestad–Neshveyev's subproduct systems also meet the Bost–Connes Toeplitz structure (#11424).
- *PL topology and triangulations* (Cairns 1951; Brown 1960; Zeeman 1963; Lickorish 1999;
  Rudyak 2001; Jaco–Rubinstein 2002; Bryant; Hatcher; Hales; Tverberg; Rolfsen; Turaev 2010)
  and *tetrahedral packings* (Conway–Torquato 2006; 4d hard spheres 2008; Laves 2026;
  Sierpiński tetrahedron 2017): helps the tower convergence via tetrahedra folding thread.

**Useful as comparison literature only (empirical; never in a proof):** quartetting and alpha
decay (Röpke et al. 2014; Xu et al. 2015; Yang et al. 2019; Sandulescu et al. 2012;
Sambataro–Sandulescu 2015; Qi et al. 2014, 2016, 2020), tetrahedral nuclei (Schunck 2003;
Tagami et al. 2013, 2014; Xu–Zhao 2026), Cook 2011/2013 FCC nucleus. Help the nuclear binding,
alpha preformation and FCC-vs-Coulomb (qou-fcct) threads as context.

**Test particles:** Souriau and Caianiello recorded as background; Caianiello's bound is
physical input and stays out of proofs. Majid–Simão corrects the qou-vayp wording above.

**Proved or unblocked:** nothing new is proved by the backlog itself; no Lean is added for it
(no result was formalised or cited yet, so each candidate index is empty). The re-scan is the
change: every future question now starts from the whole library.
