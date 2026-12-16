# Glossary coverage QA

Commit `c5b40b6d07e9`. Advisory: a gap is a warning, never a publish block.

## fothleitner2003-quaternionic-flags

| Measure | Count |
|---|---:|
| Distinct terms found in prose | 13 |
| ... with a glossary entry | 0 |
| ... whose entry links Lean | 0 |
| ... with no glossary entry | 13 |
| Glossary entries | 0 |
| ... linking a Lean declaration | 0 |
| Blocks scanned | 59 |
| Blocks with every term linked (pass) | 0 |
| Blocks with a gap (warn) | 33 |
| Blocks using no listed term (n/a) | 26 |

### Terms with no glossary entry (most-used first)

| Term | Blocks | Mathlib declaration to link |
|---|---:|---|
| manifold | 17 | none in Mathlib: needs a qou definition |
| matrix | 10 | none in Mathlib: needs a qou definition |
| Lie algebra | 7 | none in Mathlib: needs a qou definition |
| group | 5 | none in Mathlib: needs a qou definition |
| determinant | 4 | none in Mathlib: needs a qou definition |
| orbit | 4 | none in Mathlib: needs a qou definition |
| Lie group | 2 | none in Mathlib: needs a qou definition |
| subgroup | 2 | none in Mathlib: needs a qou definition |
| commutative ring | 1 | none in Mathlib: needs a qou definition |
| group action | 1 | none in Mathlib: needs a qou definition |
| linear map | 1 | none in Mathlib: needs a qou definition |
| quaternion | 1 | none in Mathlib: needs a qou definition |
| vector space | 1 | none in Mathlib: needs a qou definition |

## leitner2005-formal-groups

| Measure | Count |
|---|---:|
| Distinct terms found in prose | 25 |
| ... with a glossary entry | 0 |
| ... whose entry links Lean | 0 |
| ... with no glossary entry | 25 |
| Glossary entries | 0 |
| ... linking a Lean declaration | 0 |
| Blocks scanned | 118 |
| Blocks with every term linked (pass) | 0 |
| Blocks with a gap (warn) | 87 |
| Blocks using no listed term (n/a) | 31 |

### Terms with no glossary entry (most-used first)

| Term | Blocks | Mathlib declaration to link |
|---|---:|---|
| group | 52 | none in Mathlib: needs a qou definition |
| ideal | 24 | none in Mathlib: needs a qou definition |
| subgroup | 16 | none in Mathlib: needs a qou definition |
| bialgebra | 15 | none in Mathlib: needs a qou definition |
| category | 14 | none in Mathlib: needs a qou definition |
| Lie algebra | 14 | none in Mathlib: needs a qou definition |
| ring | 13 | none in Mathlib: needs a qou definition |
| commutative ring | 9 | none in Mathlib: needs a qou definition |
| power series | 9 | none in Mathlib: needs a qou definition |
| matrix | 4 | none in Mathlib: needs a qou definition |
| polynomial | 4 | none in Mathlib: needs a qou definition |
| tensor product | 4 | none in Mathlib: needs a qou definition |
| determinant | 3 | none in Mathlib: needs a qou definition |
| Lie group | 3 | none in Mathlib: needs a qou definition |
| binomial coefficient | 2 | none in Mathlib: needs a qou definition |
| functor | 2 | none in Mathlib: needs a qou definition |
| Hopf algebra | 2 | none in Mathlib: needs a qou definition |
| natural isomorphism | 2 | none in Mathlib: needs a qou definition |
| scheme | 2 | none in Mathlib: needs a qou definition |
| symmetric group | 2 | none in Mathlib: needs a qou definition |
| valuation | 2 | none in Mathlib: needs a qou definition |
| vector space | 2 | none in Mathlib: needs a qou definition |
| group homomorphism | 1 | none in Mathlib: needs a qou definition |
| local ring | 1 | none in Mathlib: needs a qou definition |
| representation | 1 | none in Mathlib: needs a qou definition |

## quantum-observable-universe

| Measure | Count |
|---|---:|
| Distinct terms found in prose | 627 |
| ... with a glossary entry | 613 |
| ... whose entry links Lean | 455 |
| ... with no glossary entry | 13 |
| Glossary entries | 606 |
| ... linking a Lean declaration | 448 |
| Blocks scanned | 5332 |
| Blocks with every term linked (pass) | 2763 |
| Blocks with a gap (warn) | 2032 |
| Blocks using no listed term (n/a) | 537 |

### Model terms (physical names): defined in Lean and indexed

| Term | Blocks using it | Definition | Lean | Status |
|---|---:|---|---|---|
| baryon | 127 | `def:borromean-baryon` | `qou:QOU.Archimedean.BorromeanBaryon` | unregistered |
| nucleon | 405 | `def:nucleon-hecke-element` | `qou:NucleonHeckeElement` | linked |
| proton | 321 | `def:categorical-proton` | `qou:QOU.StandardModel.Particles.protonContent` | linked |
| electron | 273 | `def:electron-knot` | `qou:QOU.StandardModel.Particles.electronWord` | linked |
| quark | 265 | `def:quark` | `qou:QOU.StandardModel.Particles.Quark` | linked |
| neutron | 238 | `def:categorical-neutron` | `qou:QOU.StandardModel.Particles.neutronContent` | linked |
| atom | 210 | `def:atom-word` | `qou:QOU.BraidKnot.AtomWord` | linked |
| photon | 190 | `def:photon` | `qou:QOU.StandardModel.PhotonClass.photonClass` | linked |
| lepton | 180 | `def:lepton` | `qou:QOU.StandardModel.Particles.Lepton` | linked |
| nucleus | 168 | `def:stable-nucleus` | `qou:QOU.Torsion.StableNucleus` | linked |
| muon | 121 | `def:muon` | `qou:QOU.StandardModel.Particles.muonWord` | linked |
| hadron | 109 | `def:hadron` | `qou:QOU.Hadron` | linked |
| deuteron | 101 | `def:deuteron` | `qou:QOU.StandardModel.Particles.deuteron` | linked |
| meson | 84 | `def:categorical-meson` | `qou:QOU.Torsion.CategoricalMeson` | linked |
| fermion | 71 | `def:fermion-boson-decomposition` | `qou:QOU.Fermion` | linked |
| boson | 69 | `def:fermion-boson-decomposition` | `qou:QOU.Fermion` | linked |
| antiparticle | 64 | `def:antiparticle` | `qou:QOU.StandardModel.Particles.antiparticleCP` | linked |
| gluon | 53 | `def:gluon` | `qou:QOU.StandardModel.Particles.IsGluon` | linked |
| isotope | 53 | `def:isotope-word` | `qou:QOU.BraidsAndKnots.IsotopeWord` | linked |
| neutrino | 48 | `def:neutrino-knot` | `qou:QOU.StandardModel.Particles.neutrinoWord` | linked |
| down quark | 44 | `def:down-quark` | `qou:QOU.StandardModel.Particles.downQuark` | linked |
| pion | 44 | `def:pion` | `qou:QOU.StandardModel.Particles.pionPlus` | linked |
| up quark | 39 | `def:up-quark` | `qou:QOU.StandardModel.Particles.upQuark` | linked |
| positron | 24 | `def:positron-knot` | `qou:QOU.StandardModel.Particles.positronWord` | linked |
| triton | 18 | `def:triton` | `qou:QOU.StandardModel.Particles.triton` | linked |
| Higgs boson | 17 | `def:higgs-boson` | `qou:QOU.StandardModel.Particles.higgsBosonWord` | linked |
| strange quark | 15 | `def:strange-quark` | `qou:QOU.StandardModel.Particles.strangeQuark` | linked |
| kaon | 12 | `def:kaon` | `qou:QOU.StandardModel.Particles.kaonPlus` | linked |
| tau lepton | 9 | `def:tau-lepton` | `qou:QOU.StandardModel.Particles.tauWord` | linked |
| alpha particle | 8 | `def:alpha-particle` | `qou:QOU.StandardModel.Particles.alphaParticle` | linked |
| graviton | 7 | `def:graviton` | `qou:QOU.StandardModel.Particles.IsGraviton` | linked |
| helion | 6 | `def:helion` | `qou:QOU.StandardModel.Particles.helion` | linked |
| W boson | 5 | `def:w-boson` | `qou:QOU.StandardModel.Particles.wBosonWord` | linked |
| Z boson | 3 | `def:z-boson` | `qou:QOU.StandardModel.Particles.zBosonWord` | linked |

### Terms with no glossary entry (most-used first)

| Term | Blocks | Mathlib declaration to link |
|---|---:|---|
| chain complex | 2 | `ChainComplex` |
| free group | 2 | `FreeGroup` |
| gallagher-moszkowski-pairing | 1 | none in Mathlib: needs a qou definition |
| interacting-quantum-partition-function | 1 | none in Mathlib: needs a qou definition |
| lipkin-nogami-deformed-gap | 1 | none in Mathlib: needs a qou definition |
| named-choice-n63 | 1 | none in Mathlib: needs a qou definition |
| named-choice-n68 | 1 | none in Mathlib: needs a qou definition |
| neutral-atomic-tfs-qbeta-lift | 1 | none in Mathlib: needs a qou definition |
| nilsson-quadrupole-trace-zero | 1 | none in Mathlib: needs a qou definition |
| shared-core-isobaric-cancellation | 1 | none in Mathlib: needs a qou definition |
| thm:jones-markov-trace | 1 | none in Mathlib: needs a qou definition |
| trans-magic-cliff-asymmetry | 1 | none in Mathlib: needs a qou definition |
| wigner-su4-isobaric-step | 1 | none in Mathlib: needs a qou definition |

### Definition drift

word-defined-twice: 1

| Kind | Term | Blocks | Lean |
|---|---|---|---|
| word-defined-twice | isotope | `def:isotope-word`, `def:nuclide` |  |

### Glossary entries with no Lean link

`aether`, `balanced-writhe-knot-energy`, `borromean-step`, `brane`, `bratteli-diagram`, `chiral-quantum-pressure`, `chiral-torsion-coupling`, `chiral-torsion-energy`, `cohomology`, `colour-weak-kron-schur-coupling`, `compact-closed-category`, `coxeter-step`, `estimate-status-by-construction`, `estimate-status-calibration`, `estimate-status-conditional`, `estimate-status-derived`, `estimate-status-discrepant`, `estimate-status-identification`, `estimate-status-not-compared`, `estimate-status-open`, `estimate-status-selected`, `estimate-status-unclassified`, `estimate-status-within-1-sigma`, `estimate-status-within-3-sigma`, `gluon-octet`, `gqou-index-d`, `gqou-index-h`, `gqou-index-j`, `gqou-index-k`, `gqou-index-psi`, `gqou-index-y`, `gqou-index-ym`, `gqou-index-z`, `gqou-operator-multi-index`, `groebner-shirshov-basis`, `kashaev-invariant`, `knot`, `kron-reduction`, `littlewood-richardson-rule`, `markov-trace`, `modified-trace`, `named-choice-n1`, `named-choice-n10`, `named-choice-n11`, `named-choice-n12`, `named-choice-n13`, `named-choice-n14`, `named-choice-n15`, `named-choice-n16`, `named-choice-n17`, `named-choice-n18`, `named-choice-n19`, `named-choice-n2`, `named-choice-n20`, `named-choice-n21`, `named-choice-n22`, `named-choice-n23`, `named-choice-n24`, `named-choice-n25`, `named-choice-n26`, `named-choice-n27`, `named-choice-n28`, `named-choice-n29`, `named-choice-n3`, `named-choice-n30`, `named-choice-n31`, `named-choice-n32`, `named-choice-n33`, `named-choice-n34`, `named-choice-n35`, `named-choice-n36`, `named-choice-n37`, `named-choice-n38`, `named-choice-n39`, `named-choice-n4`, `named-choice-n40`, `named-choice-n41`, `named-choice-n42`, `named-choice-n43`, `named-choice-n44`, `named-choice-n45`, `named-choice-n46`, `named-choice-n47`, `named-choice-n48`, `named-choice-n49`, `named-choice-n5`, `named-choice-n50`, `named-choice-n51`, `named-choice-n52`, `named-choice-n53`, `named-choice-n54`, `named-choice-n6`, `named-choice-n64`, `named-choice-n65`, `named-choice-n66`, `named-choice-n67`, `named-choice-n7`, `named-choice-n8`, `named-choice-n9`, `neutral-kron-schur-coupling`, `no-quasi-zeros`, `pivotal-category`, `plancherel-measure`, `q-bit`, `q-bit-skein`, `q-tetrahedral-packing-energy`, `quantum-pressure-gradient`, `quantum-star-mesh-coupling`, `reshetikhin-turaev-functor`, `row-alpha-form-b`, `row-alpha-form-c`, `row-be8-wkb-width`, `row-binding-edge-share-unknown-mechanism`, `row-binding-light-full-bond-share`, `row-binding-one-cell-edge-share`, `row-binding-pauli-ladder`, `row-binding-pauli-ladder-edge-share`, `row-binding-turnback-bulk-share`, `row-coulomb-3h-3he-watson-fcc`, `row-delta-m-np`, `row-delta-m-np-borromean-quadrupole`, `row-delta-m-np-strong-type-b`, `row-ft-00-superallowed`, `row-g-a-shared-g`, `row-g-a-zero`, `row-m-e`, `row-m-k`, `row-m-mu`, `row-m-mu-type-b`, `row-m-n`, `row-m-n-borromean-quadrupole`, `row-m-p`, `row-m-pi`, `row-m-tau-over-m-e`, `row-mk-over-mpi`, `row-mu-p-mu-n`, `row-nuclear-rest-mass-3d`, `row-q-beta-borromean-quadrupole`, `row-q-beta-free-neutron`, `row-q-beta-pauli-ladder`, `row-q-beta-pauli-pairing`, `row-q-beta-tritium-15-strand`, `row-rydberg-form-b`, `row-rydberg-form-c`, `row-t-half-137cs-1u`, `row-t-half-3h-mirror`, `row-tau-n-bare`, `row-tau-n-coulomb`, `row-tau-n-inner-sharedg`, `row-tau-n-inner-sym3`, `row-tau-n-outer`, `row-tetrahedral-3d-simplicial`, `row-v-ud-cayley`, `row-v-weak`, `spectral-sequence`, `vacuum-monoid`, `vacuum-ring`, `wedderburn-decomposition`

## speculative-open-problems

| Measure | Count |
|---|---:|
| Distinct terms found in prose | 57 |
| ... with a glossary entry | 8 |
| ... whose entry links Lean | 8 |
| ... with no glossary entry | 49 |
| Glossary entries | 8 |
| ... linking a Lean declaration | 8 |
| Blocks scanned | 160 |
| Blocks with every term linked (pass) | 3 |
| Blocks with a gap (warn) | 141 |
| Blocks using no listed term (n/a) | 16 |

### Terms with no glossary entry (most-used first)

| Term | Blocks | Mathlib declaration to link |
|---|---:|---|
| polynomial | 43 | none in Mathlib: needs a qou definition |
| group | 40 | none in Mathlib: needs a qou definition |
| root of unity | 35 | none in Mathlib: needs a qou definition |
| eigenvalue | 33 | none in Mathlib: needs a qou definition |
| ring | 24 | none in Mathlib: needs a qou definition |
| functor | 23 | none in Mathlib: needs a qou definition |
| representation | 21 | none in Mathlib: needs a qou definition |
| commutative ring | 19 | none in Mathlib: needs a qou definition |
| ideal | 19 | none in Mathlib: needs a qou definition |
| orbit | 18 | none in Mathlib: needs a qou definition |
| category | 14 | none in Mathlib: needs a qou definition |
| matrix | 14 | none in Mathlib: needs a qou definition |
| elliptic curve | 11 | none in Mathlib: needs a qou definition |
| knot | 11 | none in Mathlib: needs a qou definition |
| Lie group | 9 | none in Mathlib: needs a qou definition |
| Markov trace | 9 | none in Mathlib: needs a qou definition |
| subgroup | 9 | none in Mathlib: needs a qou definition |
| valuation | 9 | none in Mathlib: needs a qou definition |
| Laurent polynomial | 8 | none in Mathlib: needs a qou definition |
| Hecke algebra | 7 | none in Mathlib: needs a qou definition |
| partition | 6 | none in Mathlib: needs a qou definition |
| Riemann zeta function | 6 | none in Mathlib: needs a qou definition |
| determinant | 5 | none in Mathlib: needs a qou definition |
| sheaf | 5 | none in Mathlib: needs a qou definition |
| abelian group | 4 | none in Mathlib: needs a qou definition |
| power series | 4 | none in Mathlib: needs a qou definition |
| braid group | 3 | none in Mathlib: needs a qou definition |
| Hopf algebra | 3 | none in Mathlib: needs a qou definition |
| continued fraction | 2 | none in Mathlib: needs a qou definition |
| equivalence of categories | 2 | `CategoryTheory.Equivalence` |
| fundamental group | 2 | none in Mathlib: needs a qou definition |
| manifold | 2 | none in Mathlib: needs a qou definition |
| natural isomorphism | 2 | none in Mathlib: needs a qou definition |
| prime number | 2 | none in Mathlib: needs a qou definition |
| surreal number | 2 | none in Mathlib: needs a qou definition |
| symmetric group | 2 | none in Mathlib: needs a qou definition |
| tensor product | 2 | none in Mathlib: needs a qou definition |
| vector bundle | 2 | none in Mathlib: needs a qou definition |
| Bernoulli number | 1 | none in Mathlib: needs a qou definition |
| Chebyshev polynomial | 1 | none in Mathlib: needs a qou definition |
| coalgebra | 1 | none in Mathlib: needs a qou definition |
| group homomorphism | 1 | none in Mathlib: needs a qou definition |
| homotopy | 1 | none in Mathlib: needs a qou definition |
| linear map | 1 | none in Mathlib: needs a qou definition |
| modular form | 1 | none in Mathlib: needs a qou definition |
| positive semidefinite | 1 | none in Mathlib: needs a qou definition |
| ring homomorphism | 1 | none in Mathlib: needs a qou definition |
| vector space | 1 | none in Mathlib: needs a qou definition |
| Young diagram | 1 | none in Mathlib: needs a qou definition |

## unital-groebner-bases

| Measure | Count |
|---|---:|
| Distinct terms found in prose | 8 |
| ... with a glossary entry | 0 |
| ... whose entry links Lean | 0 |
| ... with no glossary entry | 8 |
| Glossary entries | 0 |
| ... linking a Lean declaration | 0 |
| Blocks scanned | 33 |
| Blocks with every term linked (pass) | 0 |
| Blocks with a gap (warn) | 21 |
| Blocks using no listed term (n/a) | 12 |

### Terms with no glossary entry (most-used first)

| Term | Blocks | Mathlib declaration to link |
|---|---:|---|
| commutative ring | 11 | none in Mathlib: needs a qou definition |
| ideal | 11 | none in Mathlib: needs a qou definition |
| representation | 4 | none in Mathlib: needs a qou definition |
| Lie algebra | 3 | none in Mathlib: needs a qou definition |
| ring | 3 | none in Mathlib: needs a qou definition |
| category | 1 | none in Mathlib: needs a qou definition |
| group | 1 | none in Mathlib: needs a qou definition |
| polynomial | 1 | none in Mathlib: needs a qou definition |

## visualizer

| Measure | Count |
|---|---:|
| Distinct terms found in prose | 5 |
| ... with a glossary entry | 0 |
| ... whose entry links Lean | 0 |
| ... with no glossary entry | 5 |
| Glossary entries | 0 |
| ... linking a Lean declaration | 0 |
| Blocks scanned | 7 |
| Blocks with every term linked (pass) | 0 |
| Blocks with a gap (warn) | 6 |
| Blocks using no listed term (n/a) | 1 |

### Terms with no glossary entry (most-used first)

| Term | Blocks | Mathlib declaration to link |
|---|---:|---|
| ring | 5 | none in Mathlib: needs a qou definition |
| fundamental group | 2 | none in Mathlib: needs a qou definition |
| knot | 2 | none in Mathlib: needs a qou definition |
| ideal | 1 | none in Mathlib: needs a qou definition |
| orbit | 1 | none in Mathlib: needs a qou definition |

