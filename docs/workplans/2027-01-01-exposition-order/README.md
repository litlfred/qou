# The order of the exposition: map, knots, plans

Other pages: [the three plans and the reader paths](PLANS.md) · [contents under plan B](CONTENTS-B.md) · [contents under plan C](CONTENTS-C.md) · [a sample, before and after](SAMPLE.md) · [Observation chapter: new opening texts](OBSERVATION.md) · [The old flavour sentence](FLAVOUR-SENTENCE.md) · [The two lemmas](LEMMAS.md) · [The last forward references](MORE-MOVES.md)

Owner, 2027-01-01, verbatim: *"also, can we reorgnaize the expostion chapters/sections and inter-Vol depenednecies so easier to follow?...."*

**This is a proposal. No page has moved, and none moves until the owner approves.**
Measured on `main` at `12e700358a`. Pages merged later are not counted.

## Result in short

1. **No real circle found.** Every loop of blocks was read; each opens by correcting a citation, or by stating one small lemma earlier. This is a reading by an agent, not a formal proof.
2. **153 logical forward references** join chapters today, and 31 chapters lie in one loop. A repair removes all of them and the loop: **move 67 statements** (99 blocks with their proofs), **correct 88 citations**, and state **2 small lemmas** earlier.
3. **The chapters can stay in the order the owner fixed on 2026-12-29.** Re-ordering whole chapters alone only lowers 153 to 112.

The repair was simulated on the list of references. It has not been tried on the pages, so each move still needs its text read in the new place.

## 1. The map

How it is counted. A *logical* reference stands in a definition, statement, proof or algorithm. A *navigational* one stands in an introduction, remark, table, example, conjecture or connecting text. *Forward* means to a later chapter. Numbers in brackets count the logical references to that chapter after the repair.

| No. | Chapter | Needs before it (logical references, after the repair) | Gives | Blocks | Words | Logical forward | Navigational forward |
|---|---|---|---|---:|---:|---:|---:|
| 0.1 | Introduction | — | overview and results | 22 | 25k | 0 | 131 |
| 0.2 | Author's Note | — | author's note | 6 | 2k | 0 | 0 |
| 0.3 | Quantum Universes | — | duals, closed diagrams, traces, observers; the axioms of a quantum universe | 185 | 53k | 8 | 3 |
| 0.4 | Dynamics of the Vacuum | 0.3 (46) | the vacuum ring, strands and forces, the Hecke relation, calculus, Dirac operator, Lagrangian and action | 159 | 42k | 12 | 2 |
| 0.5 | Quantum Observable Universes | 0.3 (117), 0.4 (93) | the axioms W0, W1, volume, weights, Schur–Weyl, the Jones–Markov trace, existence and examples | 664 | 214k | 18 | 29 |
| 0.6 | Models of QOUs | 0.5 (12), 0.3 (2), 0.4 (2) | the five-step arc; real, p-adic and finite-field models; q = 1 | 82 | 21k | 12 | 1 |
| 0.7 | Lifting and Descent | 0.5 (18), 0.3 (8), 0.4 (7), 0.6 (1) | jets and the tower of branes, lifting, descent, energy–momentum relation | 231 | 64k | 1 | 0 |
| 0.8 | Braids and Knots | 0.5 (65), 0.3 (4), 0.4 (3), 0.7 (1) | braid action, Hecke normal forms, Markov trace, closures of braids, quantum groups | 335 | 113k | 7 | 5 |
| 0.9 | Quantum Networks and Entanglement | 0.5 (17), 0.4 (5), 0.8 (5), 0.3 (1) | electrical networks, linear programming over ordered rings, confinement programme | 106 | 39k | 2 | 5 |
| 0.10 | Valuations and Periods | 0.5 (2), 0.3 (1), 0.8 (1) | valuations, surreal gradings, the algebra of periods | 23 | 3k | 0 | 0 |
| 1.1 | q-Geometry | 0.8 (23), 0.9 (22), 0.7 (10), 0.5 (9) | q-tetrahedra, hyperbolic volume, gluing, figure-eight and 5_2, q-difference modules | 190 | 92k | 15 | 8 |
| 1.2 | Stokes Data of 4_1 and 5_2 | 1.1 (6) | Stokes matrices of 4_1 and 5_2, tetrahedron index | 56 | 32k | 2 | 0 |
| 1.3 | Bring's Surface | 0.8 (26), 0.5 (21), 1.1 (12), 0.7 (11) | Bring's surface, colour tubes, torus-knot generators, genus filtration | 346 | 113k | 7 | 23 |
| 1.4 | The Mass Endomorphism | 0.5 (57), 0.7 (16), 0.8 (11), 1.3 (7) | the mass identity, Markov-trace functional, Gram matrix, Habiro ring, complex volume | 352 | 127k | 0 | 3 |
| 1.5 | q-Hyperbolic Geometry | 1.1 (21), 0.5 (9), 1.4 (3), 0.8 (2) | Möbius energy, knot-operator energy, volume conjecture limits | 94 | 30k | 2 | 0 |
| 1.6 | Mechanics of the Aether | 0.5 (23), 0.9 (14), 0.7 (9), 0.4 (9) | quantum pressure, q-Navier–Stokes, clock, entropy, horizons | 278 | 82k | 1 | 6 |
| 1.7 | Fluid Dynamics of the Brane | 0.5 (12), 1.3 (2), 1.6 (1), 1.1 (1) | vortices, energy budgets, turbulence, tensor categories of observables | 132 | 39k | 0 | 1 |
| 2.1 | Particles | 0.5 (15), 0.4 (13), 0.8 (12), 0.1 (7) | definitions of photon, leptons, quarks, W, Z, Higgs, hadrons, nuclei, atoms | 145 | 41k | 31 | 2 |
| 2.2 | Forces and Charges | 0.4 (23), 0.3 (4), 2.1 (2), 0.5 (1) | the three strands and the Standard Model axioms, charges, handedness | 31 | 12k | 0 | 8 |
| 2.3 | QED | — | reading guide to QED | 6 | 1k | 0 | 0 |
| 2.4 | QCD | — | reading guide to QCD | 6 | 1k | 0 | 0 |
| 2.5 | The Weak Force | — | reading guide to the weak force | 6 | 1k | 0 | 0 |
| 2.6 | One Generation | 0.4 (11), 2.2 (6), 0.5 (4) | the sixteen states of one generation | 15 | 5k | 0 | 1 |
| 2.7 | Knots, Particles, and Confinement | 2.1 (83), 0.5 (30), 0.8 (23), 1.4 (14) | dictionary of knots and particles, confinement level, electroweak carriers | 325 | 96k | 13 | 12 |
| 2.8 | The Eightfold Way and Flavor Structure | 0.5 (13), 0.8 (11), 0.4 (7), 2.1 (4) | flavour, meson octet, baryon octet and decuplet | 156 | 76k | 0 | 1 |
| 2.9 | Mass Analysis | 0.5 (28), 1.4 (21), 0.8 (18), 2.1 (14) | transfer matrices, normal form of mass, Gram duality, vertex factorisation | 211 | 71k | 9 | 2 |
| 2.10 | Habiro Completion, Plancherel Measure | 1.4 (17), 0.5 (16), 0.8 (14), 1.3 (13) | Hoefsmit convergence, Gröbner–Shirshov bases, Plancherel measure, binding filtration | 304 | 100k | 10 | 6 |
| 2.11 | Post-Wall Archimedean Period | 0.5 (47), 1.4 (40), 2.9 (34), 0.8 (27) | the passage to real numbers, periods, lepton tower, trilogarithms | 546 | 169k | 2 | 13 |
| 2.12 | Nuclear Interactions | 0.5 (60), 0.4 (42), 2.1 (26), 2.7 (26) | operator selection, binding, magic numbers, beta decay | 516 | 185k | 0 | 7 |
| 2.13 | Molecular Construction | 1.6 (5), 2.7 (3), 0.5 (3), 2.1 (2) | molecular Hecke algebra, electron shells, small molecules | 129 | 33k | 0 | 4 |
| 2.14 | Organic Chemistry from Hopf Chains | 2.13 (3) | covalent bonds as Hopf chains, rings, benzene | 31 | 5k | 0 | 1 |
| 2.15 | Gravity and Spacetime Emergence | 1.6 (2), 0.6 (2), 2.9 (1), 0.4 (1) | routes to a gravitational coupling | 21 | 12k | 0 | 1 |
| 2.16 | Stochastic Mechanics | 0.5 (5), 2.9 (2), 0.8 (1), 0.3 (1) | the stochastic reading, coupling from the Markov closure | 25 | 7k | 0 | 1 |
| 2.17 | Information-Theoretic Perspectives | 1.6 (14), 2.10 (6), 2.9 (5), 0.7 (5) | entropy, complexity, phase transitions, horizons | 176 | 49k | 1 | 0 |
| 2.18 | Measurement and Observation | 0.5 (8), 0.4 (5), 0.9 (2), 2.1 (2) | state bundles, cost of observation, cell expansion | 38 | 10k | 0 | 0 |
| 3.1 | Predicted Particle Spectra | 2.9 (8), 2.7 (5), 2.10 (5), 2.1 (5) | predicted values over the real numbers | 246 | 66k | 0 | 9 |
| 3.2 | Physical Observations | 0.8 (7), 2.7 (7), 0.5 (5), 0.4 (4) | comparison with experiment | 415 | 134k | 0 | 7 |
| 3.3 | Pre-Registered Predictions and Falsifiers | — | predictions fixed in advance | 16 | 10k | 0 | 3 |
| AA | Reference Atlas | 2.7 (1), 2.1 (1), 2.10 (1), 2.11 (1) | reference atlas | 40 | 107k | 0 | 0 |
| AB | Algorithms | 2.7 (6), 1.4 (5), 2.12 (4), 0.8 (3) | algorithms | 14 | 5k | 0 | 0 |
| AC | Standard Model Interface | 0.5 (47), 0.4 (26), 2.1 (12), 1.3 (8) | the 26 parameters, anomalies, Lagrangian terms | 224 | 113k | 0 | 2 |
| AD | Surreal Valuations | 0.5 (5), 1.5 (4), 1.4 (4), 1.1 (3) | surreal lift | 110 | 35k | 0 | 0 |
| AE | Formal Verification | 2.10 (1) | notes on the Lean development | 34 | 6k | 0 | 0 |
| AF | Notation and Glossary | 2.1 (1) | symbols and glossary | 161 | 78k | 0 | 0 |
| AG | Classical Results Used by Reference | — | theorems cited | 1 | <1k | 0 | 0 |
| AH | (pointer) Stokes Data | — | pointer page | 1 | <1k | 0 | 0 |
| AI | Finite Duality over Ordered Rings | — | pointer page | 1 | <1k | 0 | 0 |
| AJ | Transfer Matrix Tables | 0.8 (4), 2.10 (3) | tables and worked examples | 52 | 11k | 0 | 0 |
| AK | Closed-Access References | — | index of references | 1 | 36k | 0 | 0 |

Totals: 7264 blocks, 153 logical and 297 navigational forward references between chapters.

QED, QCD and The Weak Force show nothing in the "needs" column because they contain no definition, statement or proof: they are reading guides of six blocks each.

### Picture: which chapter uses which

![Dependency pictures, now and after the repair](dependencies.svg)

### Picture: the main line after the repair

Only links carrying at least 12 logical references are drawn, and a link already implied by two others is left out.

```mermaid
flowchart LR
  c0_3["0.3 Quantum Universes"]
  c0_4["0.4 Dynamics of the Vacuum"]
  c0_5["0.5 Quantum Observable Universes"]
  c0_6["0.6 Models of QOUs"]
  c0_7["0.7 Lifting and Descent"]
  c0_8["0.8 Braids and Knots"]
  c0_9["0.9 Quantum Networks and Entanglement"]
  c1_1["1.1 q-Geometry"]
  c1_3["1.3 Bring's Surface"]
  c1_4["1.4 The Mass Endomorphism"]
  c1_5["1.5 q-Hyperbolic Geometry"]
  c1_6["1.6 Mechanics of the Aether"]
  c1_7["1.7 Fluid Dynamics of the Brane"]
  c2_1["2.1 Particles"]
  c2_2["2.2 Forces and Charges"]
  c2_7["2.7 Knots, Particles, and Confinement"]
  c2_8["2.8 The Eightfold Way and Flavor Structure"]
  c2_9["2.9 Mass Analysis"]
  c2_10["2.10 Habiro Completion, Plancherel Measure"]
  c2_11["2.11 Post-Wall Archimedean Period"]
  c2_12["2.12 Nuclear Interactions"]
  c2_17["2.17 Information-Theoretic Perspectives"]
  c0_3 --> c0_4
  c0_4 --> c0_5
  c0_4 --> c2_2
  c0_5 --> c0_6
  c0_5 --> c0_7
  c0_5 --> c0_8
  c0_5 --> c0_9
  c0_5 --> c1_7
  c0_5 --> c2_8
  c0_7 --> c1_4
  c0_8 --> c1_1
  c0_8 --> c2_1
  c0_9 --> c1_1
  c0_9 --> c1_6
  c1_1 --> c1_3
  c1_1 --> c1_5
  c1_3 --> c2_10
  c1_4 --> c2_7
  c1_4 --> c2_10
  c1_6 --> c2_17
  c2_1 --> c2_7
  c2_7 --> c2_9
  c2_7 --> c2_12
  c2_8 --> c2_12
  c2_9 --> c2_11
  c2_10 --> c2_11
  c2_10 --> c2_12
```

### How much of the Standard Model volume needs geometry

Volume 2 makes 236 logical references to Volume 1. **More than half, 134, go to one chapter, The Mass Endomorphism**, and mostly to its algebra (the mass identity, the Markov trace, the Gram matrix).

| Chapters of Volume 2 | Logical references to Volume 1 |
|---|---|
| Forces and Charges; One Generation; Organic Chemistry; Stochastic Mechanics; Measurement | none |
| Eightfold Way; Molecular Construction; Gravity | 5, 5 and 2 |
| Particles | 10 (7 to The Mass Endomorphism) |
| Information | 17 (14 to Mechanics of the Aether) |
| Nuclear Interactions | 26 (22 to The Mass Endomorphism) |
| Knots, Particles, Confinement | 30 |
| The three mass chapters | 30, 40 and 71 |

So the Standard Model itself (axioms, charges, one generation) needs no geometry. The mass chapters do.

## 2. The knots

### 2a. No real circle

Fifteen groups of blocks lean on each other in a loop, if a mention in the text counts as a use. All were read. They open in one of these ways:

- **The page only mentions the other block**, often saying "this is not used here". Many of the 15.
- **Order inside a page group.** The hyperbolic volume pages in q-Geometry cite one another in a loop. The order that works is: three facts on the function Λ, law of sines, flat tetrahedron, Kummer and Rivin, volume, gluing, figure-eight, additivity.
- **Definitions that name each other.** Quark and isospin; hadron and meson; the two Navier–Stokes obstruction pages; Higgs field and Higgs boson. The wording goes round, the mathematics does not: one object can be defined first in each pair.

### 2b. Small lemmas to state once, earlier

These are steps already inside an existing proof. No new mathematics.

| Lemma | Now hidden in | Needed by |
|---|---|---|
| Normal words form a basis of the Hecke algebra, over any commutative ring | `prop:shell-closure-normal-form` (2.10) | `prop:hecke-groebner-shirshov-basis` (0.8) |
| The finite Rothe identity | `thm:mtower-jacobi-triple-product-rothe` (2.11) | `prop:garoufalidis-wheeler-pochhammer-monodromy` (1.2) |
| The Haar trace is fixed by the antipode | `prop:haar-pairing-time` (0.5) | `thm:comodule-universe` (0.5) |
| The surface of a closed braid, made of discs and bands | `prf:embeddability-closure` (1.3) | `prf:positive-braid-genus` (0.8) |
| Three facts on Λ: derivative, symmetry, duplication | `prf:ideal-tetrahedron-volume` (1.1) | the Kummer and Rivin pages (1.1) |

The first two remove forward references between chapters. The other three open loops or remove a link that is not yet declared.

### 2c. Statements to move: 67

This is close to the smallest possible. With the chapters in their present order and the corrections of 2d, the exact minimum is 66. One more is moved so that chemistry stays in the chemistry chapters. Proofs move with their statements. Labels do not change.

| Statement | From | To | Reason |
|---|---|---|---|
| `prop:module-connection-twist` | 0.3 | 0.4 | uses `def:categorical-dirac-operator` |
| `def:quantum-su2` | 0.5 | 0.4 | used earlier by `def:quantum-plane-covariant-action`, `prop:quantum-plane-module-algebra` and 1 more |
| `prop:braiding-eigenvalue-extraction` | 0.4 | 0.5 | uses `prop:braiding-hecke-relation` |
| `def:bar-involution` | 0.8 | 0.5 | used earlier by `prop:bar-dual-golden-node`, `prop:hecke-braid-inversion-markov-trace-law` |
| `prop:hecke-semisimple-criterion` | 0.8 | 0.5 | used earlier by `prop:weyl-module-dimension` |
| `prop:hecke-standard-basis` | 0.8 | 0.5 | used earlier by `prop:hecke-separable-quantum-integers`, `prop:hecke-one-dimensional-exchange-channels` and 1 more |
| `prop:hoefsmit-seminormal-form` | 0.8 | 0.5 | used earlier by `prop:quantum-schur-weyl-duality`, `prop:weyl-module-dimension` and 5 more |
| `rem:hecke-algebra-from-braiding` | 0.8 | 0.5 | used earlier by `prop:hecke-jucys-murphy-central-spectrum`, `prop:hecke-standard-basis` |
| `prop:three-fold-quantum-schur-weyl-channels` | 0.5 | 0.8 | uses `prop:a2-from-three-strands` |
| `prop:positive-full-twist-braid-minimality` | 0.6 | 0.8 | uses `prop:markov-theorem`, `def:polygonal-link-type` |
| `prop:hecke-three-strand-wedderburn` | 0.9 | 0.8 | used earlier by `prop:hecke-h3-cocenter-length-filtration` |
| `prop:markov-loop-bar-product` | 0.9 | 0.8 | used earlier by `prop:toroidal-legendre-markov-variable-change` |
| `def:algebraic-quantum-volume` | 1.4 | 1.1 | used earlier by `def:habiro-ring` |
| `def:habiro-ring` | 1.4 | 1.1 | used earlier by `prop:figure-eight-kashaev-habiro-reading`, `thm:knot-habiro-cyclotomic-expansion` |
| `prop:drinfeld-kohno-theorem` | 1.4 | 1.3 | used earlier by `prop:colour-tube-monodromy-braided`, `prop:colour-tube-monodromy-quantum-weyl` |
| `cor:descartes-knot-eigenbasis` | 1.3 | 1.4 | uses `prop:markov-trace-recursive-reducer` |
| `lem:mi-sw-abelianisation-cartan` | 1.3 | 1.4 | uses `def:mass-identity` |
| `prop:descartes-knot-eigenbasis-general-q` | 1.3 | 1.4 | uses `cor:descartes-knot-eigenbasis` |
| `prop:skein-transseries-counting-barrier` | 1.1 | 1.6 | uses `prop:jvw-tractable-orders` |
| `thm:spacetime-aw3-unimodular-td-pachner` | 1.1 | 1.6 | uses `thm:reeb-hodge-continuum-maxwell-limit`, `prop:colour-cubic-inversion-symmetry` |
| `def:bundle-initial-conditions` | 2.18 | 1.6 | used earlier by `def:big-bang-state` |
| `def:fixed-strand-q-ilp` | 0.9 | 2.1 | uses `def:labelled-mass-trace`, `def:confined-particle` |
| `prop:active-pair-crossings` | 0.9 | 2.1 | uses `prop:pair-activation`, `def:fixed-strand-q-ilp` |
| `prop:active-pair-emission-test` | 0.9 | 2.1 | uses `prop:active-pair-crossings`, `def:fixed-strand-q-ilp` |
| `prop:active-pair-order` | 0.9 | 2.1 | uses `prop:active-pair-crossings`, `def:fixed-strand-q-ilp` and 1 more |
| `prop:pair-activation` | 0.9 | 2.1 | uses `def:fixed-strand-q-ilp` |
| `def:confined-particle` | 2.7 | 2.1 | used earlier by `def:fixed-strand-q-ilp`, `def:neutrino-knot` |
| `def:confinement-level` | 2.7 | 2.1 | used earlier by `def:confined-particle` |
| `def:crossing-energy` | 2.7 | 2.1 | used earlier by `def:hadron`, `def:antineutrino-knot` |
| `def:hadron-fibre-embedding` | 2.7 | 2.1 | used earlier by `prop:skein-generation` |
| `def:lepton-number-categorical` | 2.7 | 2.1 | used earlier by `def:antineutrino-knot` |
| `def:localized-hadron` | 2.7 | 2.1 | used earlier by `def:hadron-fibre-embedding` |
| `prop:pairwise-interaction-decomposition` | 2.7 | 2.1 | used earlier by `def:borromean-baryon`, `def:crossing-energy` |
| `rem:hadron-operations` | 2.7 | 2.1 | used earlier by `prop:skein-generation` |
| `tbl:knot-particle-dictionary-table1-data` | 2.7 | 2.1 | used earlier by `def:confined-particle` |
| `def:borromean-quark` | 2.9 | 2.1 | used earlier by `def:up-quark` |
| `prop:skein-generation` | 2.9 | 2.1 | used earlier by `def:borromean-quark` |
| `rem:skein-generation-hadron-reading` | 2.9 | 2.1 | used earlier by `def:borromean-quark` |
| `def:lp-stable` | 2.12 | 2.1 | used earlier by `def:stable-atom`, `prop:categorical-proton-exists` and 1 more |
| `def:charged-lepton-braids` | 2.1 | 2.2 | uses `def:standard-model` |
| `def:atom-word` | 2.1 | 2.7 | uses `lem:pn-crossing-trace-average` |
| `def:higgs-boson` | 2.1 | 2.7 | uses `def:higgs-bidoublet-vacuum` |
| `def:higgs-field` | 2.1 | 2.7 | uses `def:higgs-boson` |
| `def:isotope-word` | 2.1 | 2.7 | uses `def:atom-word` |
| `def:stable-atom` | 2.1 | 2.7 | uses `def:atom-word` |
| `prop:categorical-neutron-unique` | 2.1 | 2.7 | uses `prop:hadron-unique`, `prop:categorical-proton-unique` |
| `prop:categorical-proton-unique` | 2.1 | 2.7 | uses `prop:hadron-unique` |
| `prop:frobenius-positivity-separation` | 2.1 | 2.7 | uses `def:stable-atom` |
| `def:demand-profile` | 2.12 | 2.7 | used earlier by `prop:knot-operator-selection`, `prop:knot-operator-lp-selection` |
| `prop:confinement-operator-selection` | 2.12 | 2.7 | used earlier by `prop:confinement-lp` |
| `thm:trace-energy-rule` | 2.1 | 2.8 | uses `def:flavoured-quantum-observable-universe` |
| `def:hadron-braids` | 2.1 | 2.9 | uses `prop:photon-vertex-cube-commutator`, `def:standard-model` |
| `prop:qbeta-counit-closed-form` | 2.12 | 2.9 | used earlier by `prop:calibration-lengths` |
| `rem:energy-scale-planck` | 2.12 | 2.9 | used earlier by `prop:neutron-qvalue-symbolic`, `prop:qbeta-counit-closed-form` |
| `def:binding-scale-catalan` | 2.9 | 2.10 | uses `prop:plancherel-term-7-rescaling`, `def:deep-block-trace-mass` |
| `prop:confinement-lp` | 2.12 | 2.10 | used earlier by `prop:operator-selection-lp`, `prop:confinement-sdp` |
| `prop:neutron-qvalue-symbolic` | 2.12 | 2.10 | used earlier by `prop:q-beta-over-e0-classical-vanishing` |
| `rem:beta-decay-energy-scale` | 2.12 | 2.10 | used earlier by `prop:q-beta-over-e0-classical-vanishing` |
| `lem:jones-mobius-diagonal` | 1.5 | 2.11 | uses `prop:markov-pair-z2` |
| `def:stable-nucleus` | 2.1 | 2.12 | uses `def:skein-binding-lagrangian` |
| `prop:nuclear-spin-parity` | 2.7 | 2.12 | uses `def:stable-nucleus` |
| `prop:lepton-ladder-confinement-chirality` | 2.7 | 2.13 | uses `def:iterated-confinement-layer` |
| `prop:molecular-bond-binding-from-trefoil-insertion` | 2.11 | 2.13 | uses `def:covalent-bond-types` |
| `def:covalent-bond-types` | 2.14 | 2.13 | used earlier by `prop:molecular-bond-binding-from-trefoil-insertion`, `def:molecular-braid` and 1 more |
| `rem:metallic-character-knot` | 2.14 | 2.13 | used earlier by `def:covalent-bond-types` |
| `prop:benzene-threading-emergence` | 2.13 | 2.14 | uses `def:threading-link` |
| `def:cluster-n-body-term` | 2.10 | 2.18 | uses `def:cell-term`, `thm:cell-expansion-connected` and 1 more |

The count includes 20 uses that the text makes but the block does not list in `uses`. They were found by reading the 109 such links that point forward, the glossary aside.

### 2d. Citations to correct: 88 (and the 2 served by lemmas)

- **44** are listed in `uses` but never cited in the text.
- **27** are only pointers ("see also"). The link stays in the text and leaves `uses`.
- **17** point to the glossary. The same rule applies.

Before a silent entry is dropped, its Lean file must be checked. A first check by name found one of the 68 silent references in Lean (`thm:hecke-level-one-klr`).

<details><summary>The list</summary>

| Block | Reference | Reason |
|---|---|---|
| `lem:nakayama-twist-properties` | `prop:sweedler-frobenius-nakayama` | only a pointer |
| `prop:closed-diagram-observer-independence` | `rem:glossary-monoidal-functor` | points to the glossary |
| `def:rigid-monoidal-category` | `rem:glossary-no-quasi-zeros` | points to the glossary |
| `def:categorical-trace` | `rem:glossary-pivotal-category` | points to the glossary |
| `prop:pivotal-structures-torsor` | `rem:glossary-pivotal-category` | points to the glossary |
| `prop:vacuum-monoid` | `rem:glossary-vacuum-monoid` | points to the glossary |
| `cor:vacuum-ring` | `rem:glossary-vacuum-monoid` | points to the glossary |
| `prop:dq-square-varying-parameter` | `prop:categorical-dq-squared-curvature` | only a pointer |
| `def:covariant-q-laplacian` | `def:q-casimir` | only a pointer |
| `prop:q-dirac-weitzenbock` | `conj:categorical-lichnerowicz` | only a pointer |
| `def:aether-parameter` | `rem:glossary-braided-monoidal-category` | points to the glossary |
| `def:strand-force` | `rem:glossary-braided-monoidal-category` | points to the glossary |
| `def:strand-degree` | `rem:glossary-braided-monoidal-category` | points to the glossary |
| `def:elementary-strand` | `rem:glossary-braided-monoidal-category` | points to the glossary |
| `def:strand-sector` | `rem:glossary-braided-monoidal-category` | points to the glossary |
| `def:independent-strands` | `rem:glossary-monoidal-category` | points to the glossary |
| `prop:q-codifferential-formula` | `ex:reeb-decomposition` | listed in `uses` but never cited in the text |
| `prf:q-codifferential-formula` | `ex:reeb-decomposition` | listed in `uses` but never cited in the text |
| `prop:braiding-induced-ordering` | `rem:hecke-algebra-from-braiding` | listed in `uses` but never cited in the text |
| `prop:reeb-derivation-weights` | `def:surreal-standard-part-functor` | only a pointer |
| `def:reeb-epsilon` | `rem:calculus-up-to-epsilon` | listed in `uses` but never cited in the text |
| `prop:vacuum-restriction-braided` | `rem:glossary-braided-monoidal-category` | points to the glossary |
| `prop:demazure-fiber-principal-specialisation` | `prop:macdonald-hook-content-telescope` | listed in `uses` but never cited in the text |
| `prf:demazure-fiber-principal-specialisation` | `prop:macdonald-hook-content-telescope` | listed in `uses` but never cited in the text |
| `prop:formal-group-law-comultiplication` | `prop:matrix-coefficient-coproducts` | only a pointer |
| `prop:colour-ladder-massive-kenyon-chain` | `def:electrical-network` | listed in `uses` but never cited in the text |
| `prop:colour-ladder-massive-kenyon-chain` | `prop:kron-reduction` | listed in `uses` but never cited in the text |
| `prop:braid-prime-tests-are-frobenius-tests` | `prop:stern-brocot-located-cuts` | listed in `uses` but never cited in the text |
| `prf:hecke-groebner-shirshov-basis` | `prop:shell-closure-normal-form` | small lemma missing (see below) |
| `prop:tl-loop-weight-cocycle` | `rem:glossary-temperley-lieb-algebra` | points to the glossary |
| `thm:hurwitz-dart-walk-and-chevalley-weil-a5` | `rem:fivefold-symmetry` | listed in `uses` but never cited in the text |
| `thm:hecke-folded-walk-spectral-collapse` | `lem:feynman-markov-identification` | listed in `uses` but never cited in the text |
| `prf:hecke-folded-walk-spectral-collapse` | `lem:feynman-markov-identification` | listed in `uses` but never cited in the text |
| `prop:even-braid-v21-eigenvalues` | `prop:borromean-markov-trace-closed-form` | listed in `uses` but never cited in the text |
| `thm:hecke-folded-walk-spectral-collapse` | `prop:feynman-categorical-trace` | listed in `uses` but never cited in the text |
| `thm:hecke-folded-walk-spectral-collapse` | `prop:h3-markov-wenzl-weights` | listed in `uses` but never cited in the text |
| `prf:hecke-folded-walk-spectral-collapse` | `prop:h3-markov-wenzl-weights` | listed in `uses` but never cited in the text |
| `prop:x5-z5-automorphism` | `rem:lagrange-resolvents` | listed in `uses` but never cited in the text |
| `prop:huygens-q-geodesic-caustic-and-belt-folding` | `prop:electrical-network-constructive-strata` | only a pointer |
| `prf:huygens-q-geodesic-caustic-and-belt-folding` | `prop:electrical-network-constructive-strata` | only a pointer |
| `prf:garoufalidis-wheeler-pochhammer-monodromy` | `thm:mtower-jacobi-triple-product-rothe` | small lemma missing (see below) |
| `prop:habiro-tail-star-identity` | `def:ecalle-borel-resummation` | listed in `uses` but never cited in the text |
| `prop:quaternion-conjugation-orientation` | `prop:complex-volume-sign-placement` | listed in `uses` but never cited in the text |
| `prop:quaternion-conjugation-orientation` | `prop:hypercharge-sign-is-bring-orientation` | listed in `uses` but never cited in the text |
| `prop:bring-cone-2i-action` | `prop:hypercharge-sign-is-bring-orientation` | listed in `uses` but never cited in the text |
| `thm:lattice-weight-cut` | `prop:qou-flat-d4-operator-exhaustion` | only a pointer |
| `def:knot-operator-energy` | `def:stable-atom` | only a pointer |
| `lem:jones-mobius-diagonal` | `rem:mobius-surreal-renormalization` | listed in `uses` but never cited in the text |
| `prop:hecke-crossing-stochastic-tick` | `rem:glossary-hecke-algebra` | points to the glossary |
| `def:atom-word` | `def:confinement-level` | listed in `uses` but never cited in the text |
| `def:down-quark` | `def:coulomb-charge` | listed in `uses` but never cited in the text |
| `def:categorical-meson` | `def:quark-antiquark-production` | listed in `uses` but never cited in the text |
| `def:w-boson` | `ident:electroweak-higgs-torus-link-triplet` | only a pointer |
| `def:z-boson` | `ident:electroweak-higgs-torus-link-triplet` | only a pointer |
| `def:higgs-boson` | `ident:electroweak-higgs-torus-link-triplet` | only a pointer |
| `def:higgs-boson` | `prop:higgs-doublet-one-strand` | only a pointer |
| `def:electron-knot` | `rem:knot-particle-dictionary` | only a pointer |
| `def:higgs-field` | `rem:knot-particle-dictionary` | only a pointer |
| `def:categorical-meson` | `prop:meson-octet-decomposition` | only a pointer |
| `prop:lepton-connector-monodromy` | `rem:vol41-from-connector` | only a pointer |
| `prop:muon-lepton-relation-pre-archimedean` | `rem:vol41-from-connector` | listed in `uses` but never cited in the text |
| `prop:muon-cone-bloch-mass` | `rem:vol41-from-connector` | listed in `uses` but never cited in the text |
| `def:stable-nucleus` | `prop:beta-stability` | listed in `uses` but never cited in the text |
| `def:neutrino-knot` | `prop:neutral-lepton-fixes-charges` | listed in `uses` but never cited in the text |
| `def:neutrino-knot` | `rem:lepton-word-gauge-ledger` | only a pointer |
| `def:charged-lepton-braids` | `rem:lepton-word-gauge-ledger` | only a pointer |
| `prf:antiparticle-crossing-reversal` | `def:vacuum-volume-scale` | listed in `uses` but never cited in the text |
| `def:knot-particle-generation` | `prop:skein-generation` | listed in `uses` but never cited in the text |
| `prop:proton-borromean-assembly-pre-archimedean` | `rem:calibration-inputs` | only a pointer |
| `def:atomic-mass-gb-nf` | `prop:alpha-shift-torus-knot` | listed in `uses` but never cited in the text |
| `prop:branch-mean-volume-linearity` | `prop:per-nucleon-shift-additive-linearity` | only a pointer |
| `def:confinement-category` | `prop:level-sufficiency` | listed in `uses` but never cited in the text |
| `def:crossing-energy` | `prop:nuclear-groebner-reduction` | listed in `uses` but never cited in the text |
| `thm:ew-triplet-charge-spin-from-involution` | `prop:vdw-pskew-isolation` | listed in `uses` but never cited in the text |
| `def:three-calibration-discipline` | `rem:cal2-higgs-knot-coupling` | only a pointer |
| `prop:antiparticle-crossing-reversal` | `rem:lepton-word-gauge-ledger` | listed in `uses` but never cited in the text |
| `prop:pairwise-interaction-decomposition` | `rem:glossary-braided-monoidal-category` | points to the glossary |
| `prf:bar-apply-transfer` | `prop:bar-t-duality-aether` | only a pointer |
| `prop:bar-apply-transfer` | `prop:bar-t-duality-aether` | only a pointer |
| `prop:calibration-lengths` | `rem:energy-scale-planck` | listed in `uses` but never cited in the text |
| `prop:no-free-scale` | `rem:energy-scale-planck` | listed in `uses` but never cited in the text |
| `def:categorical-transfer-matrix` | `rem:jet-planck-steps` | listed in `uses` but never cited in the text |
| `def:categorical-transfer-matrix` | `rem:observation-braid` | listed in `uses` but never cited in the text |
| `prf:shell-closure-normal-form` | `prop:nuclear-groebner-reduction` | only a pointer |
| `prop:hecke-1d-irrep-closed-form-character` | `prop:q-beta-cos-resummation` | listed in `uses` but never cited in the text |
| `prop:bar-self-dual-confinement-band` | `rem:deconfinement-golden-threshold` | listed in `uses` but never cited in the text |
| `prf:shell-closure-normal-form` | `thm:groebner-shirshov-energy` | only a pointer |
| `prop:knot-operator-transition` | `def:per-nucleon-channel-decomposition` | listed in `uses` but never cited in the text |
| `thm:hecke-level-one-klr` | `rem:glossary-hecke-algebra` | points to the glossary |
| `def:observable-subcategory` | `rem:bundle-category` | listed in `uses` but never cited in the text |
</details>

### 2e. Found on the way, for the owner

- **Two different lists of basic torus knots.** `prop:torus-knot-generators` (1.3) takes genus at most 4: it has T(2,9) and not T(4,5). `def:knot-particle-generation` (2.7) takes m + n at most 9: it has T(4,5) and not T(2,9), and its table shows neither. Not changed here.
- **One move touches an earlier ruling.** On 2026-12-29 the owner left `def:fixed-strand-q-ilp` in Volume 0, because 46 blocks were counted as depending on it. Counting direct use by definitions, statements and proofs only, 4 propositions of Volume 0 depend on it, all about active pairs, and 2 definitions of Volume 2. So the 5 pages could move together.
- **Broken tool.** `computations/forward_ref_classifier.py` stops with an error since the split into five folders: it looks for the old path.

### 2f. Already ruled, and kept

| Date | Ruling |
|---|---|
| 2026-12-29 | Five papers: 0 Foundations, 1 Geometry and Mass, 2 The Standard Model and Matter, 3 Empirics, Annexes. The chapter lists of Volumes 0 and 1 |
| 2026-12-29 | "Mix: pointers stay, dependencies move" |
| 2026-12-18 | Volume 2 opens with definitions; no other volume cites Empirics; one move per request, each after the owner's tap |
| 2026-12-23 | The passage to real numbers (2.11) stays in Volume 2 |
| 2027-01-01 | Theorems promoted from annexes are moved, not copied |
