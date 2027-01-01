# Chapter "Knots, particles, confinement": a proposal for each block

Status: accepted by the owner as the plan on 2027-01-01 (*"A Accept (Recommended)"*, relayed by the swarm manager). No page is moved, changed or retired by this document. Before a block leaves, its full proof and its users are read, and the owner sees the shortened texts.

| | Now | After |
|---|---|---|
| Blocks, with their proofs | 321 | 145 |
| Propositions, theorems and lemmas | 76 | 33 |
| Words | 91,684 | about 28,000 |

**What stays:** the two-strand crossings and their energy, proton, neutron and nuclides, the Borromean rings, the dictionary of particle words with the three leptons, the confinement level, the electroweak links, the atom word, and the calibrations.

**What leaves:** the torus-knot generators (#22610), the collision energies, the cemetery group, the graviton, the magic-number counts, the 3, 5, 7 reading of the generations, and general algebra.

| Proposal | Blocks | Proofs with them | Words now | Words after |
|---|---|---|---|---|
| Keep | 68 | 20 | 17,276 | 17,276 |
| Shorten | 48 | 9 | 28,570 | 8,770 |
| Merge | 46 | 11 | 10,832 | 1,585 |
| MathlibContrib | 16 | 12 | 8,085 | 160 |
| Speculations | 62 | 14 | 23,559 | 0 |
| Recycle Bin | 15 | 0 | 3,362 | 0 |
| **All** | 255 | 66 | 91,684 | 27,791 |

## How to read the table

- *Words* counts a block with its proof. *After* is a target, not a finished text. For a merge it is what the other page gains.
- *Used by* counts the definitions, results and conjectures anywhere in the paper that use or link the block. "Needed" are those that the 35 claims or the five themes need.
- A proof goes where its result goes. For *Keep*, the proof is unchanged.
- *Speculations* is `folio/speculative-open-problems`. *MathlibContrib* is the package of general Lean results; a proposal for it says what fits there, not that the Lean is ready.
- I read the opening statement of each block, and not the full proofs. Accuracy played no role.

## What must be settled with other chapters

- **Conjectures.** `conj:four-term-pair-nucleon` and `conj:orbital-fourier-decomposition` would go to the speculative volume and stay open there, each with its bean. The other two stay.
- **Inter-nucleon colour weights.** Five pages of two other chapters use `def:inter-nucleon-channel-color-tube`, so its move waits for them. The same holds for `def:confinement-category` and `def:dressed-particle`, which are kept for now.
- **Torus knots.** These follow the decision in #22610. Two of them, `rem:unmapped-torus-knots` and `rem:torus-knot-prime-powers`, are listed as dependencies by pages that stay; those entries can be dropped.
- **Links to change** in pages that stay:
  - `def:knot-particle-generation`, used by `prop:antiparticle-crossing-reversal`
  - `def:graviton`, used by `thm:generic-qou-supertrace-diophantine-and-veltman`
  - `rem:fermion-boson-weight`, used by `prop:nuclear-spin-parity`, `conj:higgs-t28`
  - `prop:confinement-level-exists`, used by `prop:graded-markov-trace-from-gs-filtration`, `prop:confinement-level-all-braids`
  - `def:cemetery-group`, used by `conj:tilting-module-rigidity`
  - `prop:even-twist-action-convexity`, used by `prop:least-action-principle`
  - `prop:trace-fixing-symmetric-group-action`, used by `conj:n-v-leading-order-derivation`
  - `prop:higgs-singlet-adjoint-channels`, used by `prop:higgs-frobenius-nakayama`
  - `def:collision-transition`, used by `alg:collision-height-sdp-certificate`
  - `prop:collision-no-metastability`, used by `alg:collision-height-sdp-certificate`
  - `def:breit-wheeler-pair-production`, used by `prop:gamma-gamma-generates-particles`, `prop:knot-operator-selection`
  - `rem:shell-transition-knot-interpretation`, used by `conj:hook-weight-derivation`

## The proposals

### Interactions are pairwise

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:knotted-particles-history`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knotted-particles-history.md) | 909 | Shorten | 250 | none | Outside history stays, in one paragraph |
| [`prose:knots-particles-confinement-chapter-thread`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knots-particles-confinement-chapter-thread.md) | 377 | Shorten | 200 | none | Rewritten for the shorter chapter |
| [`sec:interactions-are-pairwise-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/interactions-are-pairwise-intro.md) | 256 | Keep | 256 | none | Section opening |
| [`prop:pairwise-interaction-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/pairwise-interaction-decomposition.md) | 676 | Keep | 676 | 3 (2 needed) | Claims 29, 30, 32, 33, 34, 35 need it |
| [`prop:crossing-energy-pair-cancellation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/crossing-energy-pair-cancellation.md) | 201 | Merge | 40 | none | into [`prop:crossing-energy-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/crossing-energy-decomposition.md); it is the sum of the two parts there, and its Lean is in MathlibContrib |

### Nucleon derivation from pair production

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:nucleon-derivation-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-derivation-intro.md) | 305 | Shorten | 150 | none | Shorter section |
| [`def:crossing-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/crossing-energy.md) | 207 | Keep | 207 | 16 (6 needed) | Claims 29, 30, 32, 33, 34, 35 need it; 16 users |
| [`rem:crossing-energy-crossing-sum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/crossing-energy-crossing-sum.md) | 311 | Merge | 40 | 1 (1 needed) | into [`def:crossing-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/crossing-energy.md); one sentence with its citation |
| [`rem:unit-circle-photonic-sector`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/unit-circle-photonic-sector.md) | 204 | Speculations | 0 | none | A reading of q on the unit circle that nothing uses |
| [`prop:antiparticle-crossing-reversal`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/antiparticle-crossing-reversal.md) | 802 | Shorten | 100 | none | Which reversal makes the antiparticle; the proof repeats the braid mirror in Volume 0 |
| [`prop:crossing-energy-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/crossing-energy-decomposition.md) | 754 | Keep | 754 | 3 (2 needed) | Claims 32, 34, 35 need it |
| [`prop:skein-crossing-asymmetry`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/skein-crossing-asymmetry-prop.md) | 444 | Keep | 444 | none | Claim 32 needs it |
| [`rem:skein-crossing-asymmetry`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/skein-crossing-asymmetry.md) | 279 | Keep | 279 | 2 (1 needed) | Claim 32 needs it |
| [`prop:coulomb-strong-ratio-q-rational`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/coulomb-strong-ratio-q-rational.md) | 495 | Merge | 40 | 2 (1 needed) | into [`prop:crossing-energy-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/crossing-energy-decomposition.md); the ratio of its two parts, tanh(ln q) |
| [`def:hopf-diquark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hopf-diquark.md) | 61 | Keep | 61 | 1 (1 needed) | Claims 32, 34, 35 need it |
| [`def:quark-antiquark-production`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/quark-antiquark-production.md) | 50 | Keep | 50 | 4 (2 needed) | Claims 33, 34, 35 need it |
| [`prop:nucleon-word-characters`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-word-characters.md) | 275 | Keep | 275 | 1 | The characters of proton and neutron |
| [`conj:four-term-pair-nucleon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/four-term-pair-nucleon.md) | 359 | Speculations | 0 | none | A conjecture that no claim needs; its bean goes with it |
| [`tbl:four-term-pair-nucleon-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/four-term-pair-nucleon-table2-data.md) | 57 | Speculations | 0 | 1 | Table of that conjecture |
| [`tbl:four-term-pair-nucleon-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/four-term-pair-nucleon-table3-data.md) | 57 | Speculations | 0 | 1 | Table of that conjecture |
| [`rem:confinement-universality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-universality.md) | 326 | Keep | 326 | none | Theme C needs it |
| [`def:derived-atom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/derived-atom.md) | 183 | Keep | 183 | 4 (1 needed) | Claims 33, 35 need it |
| [`rem:confinement-layer-operator-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-layer-operator-selection.md) | 217 | Keep | 217 | 2 (1 needed) | Theme C needs it |
| [`rem:nucleon-from-photons-summary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-from-photons-summary.md) | 190 | Merge | 0 | none | into [`def:derived-atom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/derived-atom.md); it repeats the six steps |
| [`prop:knot-operator-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-operator-selection.md) | 592 | Merge | 60 | none | into [`prop:photons-cannot-hear-tl-kernel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/photons-cannot-hear-tl-kernel.md); the same degenerate line of the same trace |

### Hadron Algebra and Knot Factorisation

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:hadron-algebra-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-algebra-intro.md) | 286 | Shorten | 150 | none | Shorter section |
| [`rem:categorical-proton-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/categorical-proton-properties.md) | 483 | Shorten | 150 | none | A walk through the proton definition; what is not in def:categorical-proton stays |
| [`prop:hadron-exists`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-exists.md) | 923 | Merge | 0 | 1 | into [`def:hadron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/hadron.md), which already gives the Hopf link as its example |
| [`prop:hadron-unique`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-unique.md) | 368 | Merge | 40 | 2 | into [`def:hadron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/hadron.md); equal elements have equal traces |
| [`def:localized-hadron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/localized-hadron.md) | 49 | Keep | 49 | 2 (1 needed) | Claims 29, 30, 32, 33, 34, 35 need it |
| [`def:hadron-fibre-embedding`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-fibre-embedding.md) | 96 | Keep | 96 | 1 (1 needed) | Claims 29, 30, 32, 33, 34, 35 need it |
| [`thm:su3-goldstone-cloud-and-unit-tetrahedron-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/su3-goldstone-cloud-and-unit-tetrahedron-weight.md) | 1560 | Speculations | 0 | none | A meson cloud for baryon masses; nothing uses it |
| [`thm:strong-cp-real-q-orientation-and-edm-bounds`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/strong-cp-real-q-orientation-and-edm-bounds.md) | 1004 | Speculations | 0 | none | The strong CP question; nothing uses it |

### Skein Generation and Particle Correspondence

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:skein-particle-generation-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/skein-particle-generation-intro.md) | 276 | Shorten | 150 | none | Half of its section leaves |
| [`def:atomic-braid`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atomic-braid.md) | 245 | Keep | 245 | 21 (6 needed) | Main result of theme C; 21 users; claims 33, 35 need it |
| [`rem:atomic-braid-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atomic-braid-scope.md) | 536 | Shorten | 150 | 1 (1 needed) | The cost and the order of the strands stay, the discussion goes |
| [`tbl:atomic-braid-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atomic-braid-table1-data.md) | 110 | Keep | 110 | 1 (1 needed) | Part of the definition |
| [`lem:pn-crossing-trace-average`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/pn-crossing-trace-average.md) | 324 | Keep | 324 | 1 (1 needed) | Justifies the averaged crossing in the atom word; theme C needs it |
| [`def:knot-particle-generation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation.md) | 133 | Speculations | 0 | 2 | Torus-knot generators (#22610) |
| [`def:linking-operations`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/linking-operations.md) | 32 | Speculations | 0 | 1 | Torus-knot generators (#22610) |
| [`tbl:knot-particle-generation-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation-table-data.md) | 133 | Speculations | 0 | 1 | Torus-knot generators (#22610) |
| [`rem:knot-operator-energy-consumers`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-operator-energy-consumers.md) | 19 | Recycle Bin | 0 | none | One sentence of cross-reference |
| [`conj:orbital-fourier-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/orbital-fourier-decomposition.md) | 686 | Speculations | 0 | none | A conjecture that nothing uses; its bean goes with it |

### Skein Generation and Particle Correspondence / Prime-Knot Particle Dictionary and Schur–Weyl Correspondence

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:skein-particle-generation-knot-particle-generation-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/skein-particle-generation-knot-particle-generation-intro.md) | 134 | Merge | 0 | none | into the section opening |
| [`prop:knot-particle-correspondence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-correspondence.md) | 667 | Merge | 40 | none | into [`rem:knot-particle-dictionary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary.md); Schur-Weyl is claim 19 already |
| [`rem:knot-particle-dictionary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary.md) | 625 | Shorten | 350 | 6 (1 needed) | Claim 29; the torus-knot rows follow #22610; claims 29, 30, 32, 33, 34, 35 need it |
| [`tbl:knot-particle-dictionary-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary-table1-data.md) | 388 | Keep | 388 | 1 (1 needed) | The dictionary of claim 29; claims 29, 30, 32, 33, 34, 35 need it |
| [`tbl:knot-particle-dictionary-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary-table2-data.md) | 144 | Keep | 144 | none | The dictionary of claim 29 |
| [`tbl:knot-particle-dictionary-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary-table3-data.md) | 94 | Keep | 94 | none | The dictionary of claim 29 |
| [`tbl:knot-particle-dictionary-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-dictionary-table4-data.md) | 187 | Keep | 187 | 2 (2 needed) | The quark words; up and down quark use it |
| [`fig:linking-number-ladder`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/linking-number-ladder-figure.md) | 74 | Keep | 74 | none | Figure for the three leptons |

### Skein Generation and Particle Correspondence / Electroweak Carriers, Light Baryonic Composites, and the Lepton Braid Ladder

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:electroweak-nuclear-carriers-lepton-ladder-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-nuclear-carriers-lepton-ladder-intro.md) | 345 | Shorten | 150 | none | Shorter section |
| [`def:nuclide`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nuclide.md) | 112 | Keep | 112 | 4 | Claim 32 speaks of nuclei of this kind |
| [`def:deuteron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/deuteron.md) | 41 | Merge | 20 | none | into [`def:nuclide`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nuclide.md), as an example |
| [`def:triton`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/triton.md) | 22 | Merge | 15 | none | into [`def:nuclide`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nuclide.md), as an example |
| [`def:helion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/helion.md) | 35 | Merge | 15 | none | into [`def:nuclide`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nuclide.md), as an example |
| [`def:alpha-particle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/alpha-particle.md) | 23 | Merge | 15 | none | into [`def:nuclide`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nuclide.md), as an example |
| [`def:graviton`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/graviton.md) | 163 | Speculations | 0 | 1 | Only asks for an object that is not constructed; the gravity theme does not use it |
| [`prop:lepton-ladder-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-ladder-relation.md) | 772 | Shorten | 150 | 1 | The relation between the lepton words stays |
| [`prop:electron-higgs-conjugation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electron-higgs-conjugation.md) | 628 | Shorten | 100 | none | The electron word turns the photon vertex round; the other items go |
| [`fig:muon-braid-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/muon-braid-closure-figure.md) | 35 | Keep | 35 | none | Figure for the dictionary |
| [`fig:figure-eight-braid-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/figure-eight-braid-closure-figure.md) | 24 | Keep | 24 | none | Figure for the dictionary |
| [`fig:tau-candidates-braid-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/tau-candidates-braid-closure-figure.md) | 374 | Shorten | 60 | none | Only the chosen tau word is shown |
| [`fig:tau-excluded-braid-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/tau-excluded-braid-closure-figure.md) | 254 | Recycle Bin | 0 | none | Shows the words that were not chosen |
| [`def:interaction-sector-taxonomy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/interaction-sector-taxonomy.md) | 180 | Speculations | 0 | 1 | A second definition of the three sectors, by bar parity; def:standard-model has the first |
| [`rem:interaction-sector-em-parity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/interaction-sector-em-parity.md) | 248 | Speculations | 0 | 1 | Proof that the electromagnetic cell of that table is mixed |
| [`def:fusion-process`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/fusion-process.md) | 208 | Merge | 40 | 1 | into [`def:nuclide`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nuclide.md); a reaction regroups the blocks |
| [`prop:framed-q-integer-torus-alexander`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/framed-q-integer-torus-alexander.md) | 528 | MathlibContrib | 0 | none | General identity; nothing uses it |
| [`prop:lepton-ladder-burau-alexander`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-ladder-burau-alexander.md) | 580 | MathlibContrib | 40 | none | General Burau computation; one sentence with the three polynomials stays |
| [`prop:lepton-ladder-confinement-chirality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-ladder-confinement-chirality.md) | 303 | Shorten | 80 | none | The characters of the three lepton words and of their mirrors |
| [`rem:cohomological-embedding-hadron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/cohomological-embedding-hadron-remark.md) | 65 | Speculations | 0 | none | Torus-knot generators (#22610) |
| [`rem:torus-knot-generators-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/torus-knot-generators-interpretation.md) | 298 | Speculations | 0 | none | Torus-knot generators (#22610) |
| [`prop:weak-vertex-left-projector`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/weak-vertex-left-projector.md) | 640 | Shorten | 150 | none | Left-handedness from the crossing; its reference to T(3,5) goes |

### Borromean Baryons and Reidemeister Invariance

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:borromean-reidemeister-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/borromean-reidemeister-intro.md) | 390 | Shorten | 150 | none | Shorter section |
| [`rem:borromean-topological-confinement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/borromean-topological-confinement.md) | 104 | Keep | 104 | none | What the Borromean rings say about a baryon |
| [`def:typed-crossing-operator`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/typed-crossing-operator.md) | 100 | Keep | 100 | 11 | 11 users, most of them in the nuclear chapter |
| [`def:nucleon-hecke-element`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-hecke-element.md) | 94 | Keep | 94 | 2 | The nucleon as an element of the algebra |
| [`prop:colour-factor-nucleon-blind`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/colour-factor-nucleon-blind.md) | 499 | Shorten | 120 | 2 | Statement stays for two nuclear results |
| [`prop:nucleon-block-spectral-coordinates`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-block-spectral-coordinates.md) | 1027 | Speculations | 0 | none | A way to compute block traces; nothing uses it |
| [`prop:fermion-boson-knot-link`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/fermion-boson-knot-link.md) | 131 | Keep | 131 | 5 | Theme D needs it; five users |
| [`prop:closure-winding-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/closure-winding-weight.md) | 395 | Speculations | 0 | none | Statistics from winding; only a remark uses it |
| [`prop:winding-eigenforms`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/winding-eigenforms.md) | 509 | Speculations | 0 | none | Goes with closure-winding-weight |
| [`rem:fermion-boson-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/fermion-boson-weight.md) | 296 | Speculations | 0 | 2 | Goes with closure-winding-weight |
| [`prop:nuclear-spin-parity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nuclear-spin-parity.md) | 502 | Keep | 502 | none | Short fact on the spin of nuclei |
| [`tbl:fermion-boson-knot-link-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/fermion-boson-knot-link-table-data.md) | 216 | Shorten | 80 | none | The torus-knot rows go |
| [`prop:shell-transition-knot`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/shell-transition-knot.md) | 289 | Speculations | 0 | none | Magic numbers by counting, with a threshold put in by hand |
| [`tbl:shell-transition-knot-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/shell-transition-knot-table1-data.md) | 59 | Speculations | 0 | 1 | Table of that count |
| [`tbl:shell-transition-knot-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/shell-transition-knot-table2-data.md) | 175 | Speculations | 0 | 1 | Table of that count |
| [`tbl:shell-transition-knot-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/shell-transition-knot-table3-data.md) | 58 | Speculations | 0 | 1 | Table of that count |
| [`conj:proton-borromean-assembly`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/proton-borromean-assembly.md) | 288 | Keep | 288 | 12 (2 needed) | The relation behind the second calibration; 12 users |
| [`rem:proton-normaliser-colour-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/proton-normaliser-colour-closure.md) | 314 | Merge | 60 | 1 | into [`prop:three-scalings-of-the-singlet`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/three-scalings-of-the-singlet.md) |
| [`prop:three-scalings-of-the-singlet`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/three-scalings-of-the-singlet.md) | 624 | Shorten | 120 | 4 | Lean is in MathlibContrib; the statement stays for three pages in Volume 3 |
| [`prop:colour-factor-per-baryon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/colour-factor-per-baryon.md) | 537 | MathlibContrib | 0 | none | General; nothing uses it |
| [`prop:proton-borromean-assembly-pre-archimedean`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/proton-borromean-assembly-pre-archimedean.md) | 770 | Merge | 80 | none | into [`conj:proton-borromean-assembly`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/proton-borromean-assembly.md); the same relation written in the ring |

### Confinement level and the cemetery group

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-confinement-level`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/intro-confinement-level.md) | 370 | Shorten | 150 | none | Shorter section |
| [`def:confinement-level`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-level.md) | 429 | Keep | 429 | 12 (2 needed) | Claims 29, 30, 32, 33, 34, 35 need it |
| [`prop:confinement-local-constancy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-local-constancy.md) | 647 | MathlibContrib | 0 | none | General |
| [`prop:confinement-level-exists`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-level-exists.md) | 242 | MathlibContrib | 30 | 3 | General; one sentence stays in def:confinement-level |
| [`prop:confinement-level-unique`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-level-unique.md) | 119 | MathlibContrib | 0 | none | General; true by the definition |
| [`prop:confinement-level-all-braids`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-level-all-braids.md) | 339 | Shorten | 80 | 1 (1 needed) | All braids on n strands have the same level; a reader must know this. Lean is in MathlibContrib |
| [`def:cemetery-group`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/cemetery-group.md) | 178 | Speculations | 0 | 2 | Objects the trace cannot see; used by one speculative page |
| [`prop:cemetery-group-emergence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/cemetery-group-emergence.md) | 453 | Speculations | 0 | none | Goes with cemetery-group |

### Lepton–meson structural parallel

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:lepton-meson-parallel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-meson-parallel.md) | 316 | Shorten | 80 | none | Only the kaon ratio is left here |
| [`def:lepton-meson-torus-knot-dictionary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-meson-torus-knot-dictionary.md) | 386 | Recycle Bin | 0 | 1 | Orders the generations by the windings 3, 5, 7, which are superseded (point 1 of two-ways-told.md) |
| [`rem:lepton-meson-torus-knot-dictionary-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-meson-torus-knot-dictionary-comparison.md) | 72 | Recycle Bin | 0 | none | Table of that order |
| [`prop:c-equals-bar-iff-all-1dim`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/c-equals-bar-iff-all-1dim.md) | 707 | MathlibContrib | 40 | none | General; one sentence on mirror and bar stays |
| [`rem:frobenius-lepton-meson-bridge-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/frobenius-lepton-meson-bridge-interpretation.md) | 151 | Speculations | 0 | none | A reading that no claim needs |
| [`rem:hoefsmit-binding-amplitude-pion-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hoefsmit-binding-amplitude-pion-reading.md) | 77 | Speculations | 0 | none | A reading that no claim needs |
| [`rem:meson-qcg-fusion-identity-mass-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/meson-qcg-fusion-identity-mass-reading.md) | 48 | Merge | 0 | none | into [`rem:meson-em-sinh-ratio-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/meson-em-sinh-ratio-reading.md) |
| [`rem:meson-em-sinh-ratio-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/meson-em-sinh-ratio-reading.md) | 404 | Shorten | 150 | none | The kaon ratio, marked as a fitted channel |
| [`rem:figure-eight-muon-anchor-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/figure-eight-muon-anchor-reading.md) | 78 | Merge | 0 | none | into [`def:three-calibration-discipline`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/three-calibration-discipline.md), which already says it |

### Spin Involution, Far-Commuting Torus Links, and Hoefsmit Electroweak Content

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:electroweak-higgs-torus-link-triplet-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-higgs-torus-link-triplet-intro.md) | 543 | Shorten | 200 | none | Shorter section |
| [`def:spin-involution`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/spin-involution.md) | 113 | Keep | 113 | 4 (2 needed) | The electroweak identification needs it |
| [`rem:spin-involution-isospin`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/spin-involution-isospin.md) | 75 | Merge | 30 | none | into [`def:spin-involution`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/spin-involution.md) |
| [`prop:electroweak-triplet-bring-embedding`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-triplet-bring-embedding.md) | 423 | Keep | 423 | 2 (2 needed) | The electroweak identification needs it |
| [`thm:ew-triplet-far-commuting-minimal`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-triplet-far-commuting-minimal.md) | 252 | Keep | 252 | 2 (1 needed) | The electroweak identification needs it |
| [`rem:ew-triplet-far-commuting-minimal-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-triplet-far-commuting-minimal-scope.md) | 42 | Keep | 42 | none | Says what the theorem does not prove |
| [`prop:even-twist-action-convexity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/even-twist-action-convexity.md) | 708 | MathlibContrib | 50 | 1 | General; the statement stays in one sentence for the least-action page |
| [`rem:even-twist-action-convexity-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/even-twist-action-convexity-reading.md) | 250 | Shorten | 80 | none | What least action can and cannot decide |
| [`prop:torus-knot-genus-four-unique`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/torus-knot-genus-four-unique.md) | 212 | Keep | 212 | 2 (2 needed) | The strong coupling and the electroweak links need it |
| [`prop:force-carrier-bring-uniqueness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/force-carrier-bring-uniqueness.md) | 315 | Keep | 315 | 6 (1 needed) | The alpha result needs it; the assumption gets a name (#22610) |
| [`prop:trace-fixing-symmetric-group-action`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/trace-fixing-symmetric-group-action.md) | 531 | MathlibContrib | 0 | 1 | General averaging over a group; one page in Volume 3 links to it |
| [`ident:electroweak-higgs-torus-link-triplet`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-higgs-torus-link-triplet.md) | 2260 | Shorten | 800 | 9 (2 needed) | The identification and its table of steps stay; what the other pages prove goes; claims 32, 34, 35 need it |
| [`prop:three-generations-even-ladder`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/three-generations-even-ladder.md) | 383 | Keep | 383 | none | The reason for claim 28; claim 26 needs it |
| [`rem:colour-invariant-h1-vanishes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/rem-colour-invariant-h1-vanishes.md) | 162 | Keep | 162 | none | Supports a premise of the page before it |
| [`rem:lepton-boson-strand-label`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-boson-strand-label.md) | 163 | Keep | 163 | none | Tells the muon from the W, which close to the same link |
| [`rem:hoefsmit-ew-cell-content-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hoefsmit-ew-cell-content-context.md) | 483 | Shorten | 150 | 2 (2 needed) | A needed page links to it |
| [`tbl:hoefsmit-ew-cell-content-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hoefsmit-ew-cell-content-table1-data.md) | 109 | Speculations | 0 | none | A column of candidate meanings |
| [`prop:self-dual-higgs-real-volume`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/self-dual-higgs-real-volume.md) | 749 | Keep | 749 | 1 (1 needed) | The electroweak assignment needs it |
| [`rem:self-dual-higgs-real-volume-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/self-dual-higgs-real-volume-reading.md) | 77 | Merge | 30 | 1 (1 needed) | into [`prop:self-dual-higgs-real-volume`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/self-dual-higgs-real-volume.md) |

### Electroweak Charge-Spin Assignment, Slot Obstructions, and Vacuum Idempotents

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:ew-charge-involution-vacuum-idempotent-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/ew-charge-involution-vacuum-idempotent-intro.md) | 336 | Shorten | 150 | none | Shorter section |
| [`thm:ew-triplet-charge-spin-from-involution`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-triplet-charge-spin-from-involution.md) | 1176 | Keep | 1176 | 3 (2 needed) | Charge and spin of W, Z and Higgs; claims 32, 34, 35 need it |
| [`rem:ew-triplet-charge-spin-slot-assignment`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-triplet-charge-spin-from-involution-slot.md) | 465 | Shorten | 150 | none | The assignment itself |
| [`prop:ew-slot-far-commutation-obstruction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/ew-slot-far-commutation-obstruction.md) | 231 | Keep | 231 | 1 (1 needed) | A limit of the assignment; a needed conjecture uses it |
| [`rem:ew-slot-far-commutation-obstruction-constraints`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/ew-slot-far-commutation-obstruction-constraints.md) | 97 | Merge | 30 | none | into [`prop:ew-slot-far-commutation-obstruction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/ew-slot-far-commutation-obstruction.md) |
| [`tbl:electroweak-higgs-torus-link-triplet-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-higgs-torus-link-triplet-table1-data.md) | 106 | Keep | 106 | none | Table of the identification |
| [`tbl:electroweak-higgs-torus-link-triplet-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-higgs-torus-link-triplet-table2-data.md) | 197 | Keep | 197 | none | Table of the identification |
| [`tbl:electroweak-higgs-torus-link-triplet-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-higgs-torus-link-triplet-table3-data.md) | 154 | Keep | 154 | none | Table of the identification |
| [`rem:electroweak-triplet-carrier-details`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/electroweak-triplet-carrier-details.md) | 980 | Shorten | 250 | none | Repeats what four other pages prove |
| [`prop:higgs-vacuum-residual-idempotent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-vacuum-residual-idempotent.md) | 956 | Shorten | 350 | 4 (2 needed) | The statement stays; its general algebra can go to MathlibContrib; claims 32, 34, 35 need it |
| [`def:higgs-bidoublet-vacuum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-bidoublet-vacuum.md) | 627 | Keep | 627 | 4 (1 needed) | Claim 29, the Higgs boson; claims 32, 34, 35 need it |
| [`prop:higgs-doublet-one-strand`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-doublet-one-strand.md) | 388 | Keep | 388 | 2 (1 needed) | Claim 29, the Higgs boson; claims 32, 34, 35 need it |
| [`prop:higgs-singlet-adjoint-channels`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-singlet-adjoint-channels.md) | 512 | MathlibContrib | 0 | 2 | General |
| [`prop:higgs-frobenius-nakayama`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-frobenius-nakayama.md) | 415 | Keep | 415 | 1 (1 needed) | Claim 22 links to it |
| [`prop:higgs-chiral-difference`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-chiral-difference.md) | 387 | MathlibContrib | 0 | 1 | General |
| [`rem:higgs-field-boson-frobenius-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-field-boson-frobenius-reading.md) | 377 | Shorten | 120 | none | One short reading stays |
| [`prop:ew-trace-ladder-order`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/ew-trace-ladder-order.md) | 290 | MathlibContrib | 0 | none | General; nothing uses it |
| [`conj:g-action-on-aether`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/g-action-on-substrate.md) | 1801 | Shorten | 900 | 2 (2 needed) | The conjecture stays, its discussion is cut; claims 32, 34, 35 need it |
| [`rem:higgs-vacuum-residual-graviton`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/higgs-vacuum-residual-graviton.md) | 756 | Speculations | 0 | 1 | Goes with the graviton |
| [`tbl:g-action-on-aether-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/g-action-on-substrate-table1-data.md) | 111 | Keep | 111 | 1 (1 needed) | Table of the conjecture |
| [`tbl:g-action-on-aether-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/g-action-on-substrate-table2-data.md) | 114 | Keep | 114 | 1 (1 needed) | Table of the conjecture |
| [`rem:unmapped-torus-knots`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/unmapped-torus-knots.md) | 1021 | Speculations | 0 | none | Torus-knot generators (#22610); claims 32, 34, 35 need it |
| [`thm:qem-cartan-line-projection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/qem-cartan-line-projection.md) | 660 | Merge | 60 | none | into [`prop:sm-charge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/sm-forces-and-charges/sm-charge.md), which has the same charges |

### Confined Particles, Collision Gaps, and Dirichlet Separation

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-confined-particles-shells`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/intro-confined-particles-shells.md) | 265 | Shorten | 120 | none | Shorter section |
| [`def:confined-particle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confined-particle.md) | 1108 | Shorten | 500 | 19 (2 needed) | 19 users; the format and the test stay, the discussion goes; claims 29, 30, 32, 33, 34, 35 need it |
| [`ex:confined-particle-examples`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confined-particle-examples.md) | 342 | Shorten | 120 | none | Two examples are enough |
| [`def:collision-transition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/collision-transition.md) | 189 | Speculations | 0 | 6 | Collision energies between words; no claim needs them |
| [`prop:collision-gap-threshold`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/collision-gap-threshold.md) | 415 | Speculations | 0 | 3 | Goes with the collisions |
| [`prop:collision-no-metastability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/collision-no-metastability.md) | 530 | Speculations | 0 | 2 | Goes with the collisions |
| [`rem:collision-lagrangian-height`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/collision-lagrangian-height.md) | 850 | Speculations | 0 | 1 | Goes with the collisions |
| [`prop:collision-augmented-dirichlet-separation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/collision-augmented-dirichlet-separation.md) | 652 | Speculations | 0 | none | Goes with the collisions |
| [`rem:collision-augmented-dirichlet-numerics`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/collision-augmented-dirichlet-numerics.md) | 126 | Speculations | 0 | none | Goes with the collisions |
| [`prop:collision-fusion-bond-gaps`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/collision-fusion-bond-gaps.md) | 609 | Speculations | 0 | 1 | Goes with the collisions |
| [`prop:tait-cap-upper-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/tait-cap-upper-bound.md) | 643 | MathlibContrib | 0 | none | A theorem on coloured graphs |

### The Confinement Category, Shell-Dressed Atoms, and Photon-Pair $q$-Normals

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:confinement-category-shell-dressing-qnormal-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category-shell-dressing-qnormal-intro.md) | 246 | Shorten | 100 | none | Shorter section |
| [`def:confinement-category`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category.md) | 107 | Keep | 107 | 5 | Four pages of the nuclear chapter use it; decided again with that chapter |
| [`rem:confinement-category-invertibility`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category-invertibility.md) | 38 | Merge | 20 | none | into [`def:confinement-category`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category.md) |
| [`rem:confinement-category-markov-functor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category-markov-functor.md) | 57 | Merge | 30 | none | into [`def:confinement-category`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category.md) |
| [`ex:confinement-category-atomic-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category-atomic-chain.md) | 39 | Merge | 20 | none | into [`def:confinement-category`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-category.md) |
| [`def:dressed-particle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/dressed-particle.md) | 89 | Keep | 89 | 1 | One nuclear result uses it; decided again with that chapter |
| [`ex:dressed-particle-examples`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/dressed-particle-examples.md) | 32 | Merge | 20 | none | into [`def:dressed-particle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/dressed-particle.md) |
| [`rem:dressed-particle-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/dressed-particle-properties.md) | 193 | Merge | 60 | none | into [`def:dressed-particle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/dressed-particle.md) |
| [`def:photon-pair-transfer`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/photon-pair-transfer.md) | 156 | Keep | 156 | 1 | Needed for the cubic |
| [`prop:photon-pair-cubic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/photon-pair-cubic.md) | 733 | Keep | 733 | 3 | The cubic of the photon vertex, close to claim 30; three users |
| [`def:q-normal`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/q-normal.md) | 61 | Speculations | 0 | 1 | A direction normal to the cubic; only its own page uses it |
| [`prop:q-normal-perpendicular`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/q-normal-perpendicular.md) | 154 | Speculations | 0 | none | Goes with q-normal |
| [`rem:photon-pair-polygon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/photon-pair-polygon.md) | 464 | Speculations | 0 | none | Goes with q-normal |

### Atom and isotope words

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-atom-isotope-words`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/intro-atom-isotope-words.md) | 305 | Shorten | 100 | none | Shorter section |
| [`rem:atom-word-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atom-word-remark.md) | 120 | Merge | 40 | none | into [`def:atom-word`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/atom-word.md) |
| [`prop:atom-word-exists`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atom-word-exists.md) | 524 | Keep | 524 | 3 | The atom word is well defined; three users |
| [`def:inter-nucleon-channel-color-tube`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/inter-nucleon-channel-color-tube.md) | 492 | Speculations | 0 | 5 | A choice with free weights; the paper computes with the simple case only. Five users, so it waits for the nuclear chapter |
| [`rem:inter-nucleon-channel-color-tube-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/inter-nucleon-channel-color-tube-reading.md) | 839 | Speculations | 0 | 1 | Goes with it |
| [`prop:atom-word-unique`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atom-word-unique.md) | 399 | Merge | 30 | none | into [`prop:atom-word-exists`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atom-word-exists.md) |
| [`rem:isotope-word-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/isotope-word-properties.md) | 126 | Merge | 40 | none | into [`def:atom-word`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/atom-word.md) |
| [`prop:isotope-word-equivalence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/isotope-word-equivalence.md) | 259 | Merge | 20 | none | into [`def:atom-word`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/atom-word.md) |
| [`def:atomic-mass-gb-nf`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atomic-mass-gb-nf.md) | 168 | Keep | 168 | 1 | Claim 33 needs it |
| [`prop:branch-mean-volume-linearity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/jsj-decomposition-linearity.md) | 557 | Speculations | 0 | none | Volumes of atom words, and a volume is not a mass (claim 23) |
| [`rem:stable-atom-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/stable-atom-properties.md) | 112 | Merge | 40 | none | into [`def:stable-atom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/stable-atom.md) |
| [`prop:stable-atom-decidable`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/stable-atom-decidable.md) | 264 | Merge | 40 | none | into [`def:stable-atom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/stable-atom.md) |
| [`def:unstable-atom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/unstable-atom.md) | 42 | Merge | 30 | 1 | into [`def:stable-atom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/stable-atom.md) |

### Magic shells and the $\kappa$ coupling

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-magic-shells`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/intro-magic-shells.md) | 249 | Recycle Bin | 0 | none | Almost nothing is left of this section |
| [`rem:ilp-solution-count-unwrap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/ilp-solution-count-unwrap.md) | 385 | Merge | 0 | none | into [`rem:gluon-stabiliser-ledger`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/gluon-stabiliser-ledger.md); the same count of words |
| [`prop:shell-schur-weyl-self-duality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/shell-schur-weyl-self-duality.md) | 1051 | Shorten | 80 | 1 (1 needed) | Theme C needs it, through the filling of shells; the proof is general and can go to MathlibContrib |
| [`rem:shell-schur-weyl-self-duality-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/shell-schur-weyl-self-duality-interpretation.md) | 111 | Recycle Bin | 0 | none | Reading of that identity |
| [`rem:compound-beta-shell-calibration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/compound-beta-shell-calibration.md) | 406 | Speculations | 0 | none | A rule for decays across magic numbers, under two assumptions; nothing uses it |
| [`rem:compound-beta-shell-calibration-key-distinction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/compound-beta-shell-calibration-key-distinction.md) | 44 | Speculations | 0 | none | Goes with it |
| [`def:three-calibration-discipline`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/three-calibration-discipline.md) | 590 | Keep | 590 | 7 (1 needed) | The calibrations themselves; claims 34, 35 need it |
| [`rem:compound-beta-shell-calibration-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/compound-beta-shell-calibration-interpretation.md) | 119 | Speculations | 0 | none | Goes with it |
| [`tbl:compound-beta-shell-calibration-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/compound-beta-shell-calibration-table3-data.md) | 77 | Speculations | 0 | none | Goes with it |
| [`tbl:compound-beta-shell-calibration-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/compound-beta-shell-calibration-table2-data.md) | 81 | Speculations | 0 | none | Goes with it |
| [`tbl:compound-beta-shell-calibration-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/compound-beta-shell-calibration-table1-data.md) | 54 | Speculations | 0 | none | Goes with it |
| [`def:magic-shell-coupling-kappa`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/magic-shell-coupling-kappa.md) | 50 | Recycle Bin | 0 | none | The page says that it claims no physical quantity |
| [`rem:magic-shell-coupling-kappa-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/magic-shell-coupling-kappa-remark.md) | 586 | Recycle Bin | 0 | none | Tells how the claim was withdrawn |
| [`tbl:magic-shell-coupling-kappa-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/magic-shell-coupling-kappa-table-data.md) | 56 | Recycle Bin | 0 | none | Goes with it |

### Categorical neutron and meson

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:categorical-hadrons-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/categorical-hadrons-intro.md) | 289 | Shorten | 120 | none | Shorter section |
| [`def:lepton-number-categorical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-number-categorical.md) | 48 | Keep | 48 | 2 (1 needed) | Claim 29, the antineutrino |
| [`rem:gluon-stabiliser-ledger`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/gluon-stabiliser-ledger.md) | 523 | Shorten | 150 | 3 | No word is excluded in advance; two pages in Volume 0 link to it |
| [`prop:gluon-candidate-trace-order`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/gluon-candidate-trace-order.md) | 465 | Merge | 60 | none | into [`rem:gluon-stabiliser-ledger`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/gluon-stabiliser-ledger.md) |
| [`rem:categorical-neutron-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/categorical-neutron-properties.md) | 538 | Shorten | 150 | none | A walk through the neutron definition |
| [`rem:half-writhe-not-electric-charge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/half-writhe-not-electric-charge.md) | 145 | Keep | 145 | none | A negative worth keeping |
| [`prop:meson-scale-independence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/meson-scale-independence.md) | 434 | Keep | 434 | 2 (1 needed) | Why the pion mass is a calibration; claims 34, 35 need it |
| [`rem:meson-scale-independence-calibration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/meson-scale-independence-calibration.md) | 221 | Merge | 60 | none | into [`prop:meson-scale-independence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/meson-scale-independence.md) |
| [`rem:pion-mass-hyperbolic-threshold`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/pion-mass-hyperbolic-threshold.md) | 528 | Speculations | 0 | none | Where the pion sits on a ladder of volumes; nothing uses it |
| [`prop:gamma-gamma-endpoint-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/gamma-gamma-endpoint-selection.md) | 1734 | Speculations | 0 | 2 | Goes with the collisions |
| [`prop:live-blocks-audible`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/live-blocks-audible.md) | 635 | MathlibContrib | 0 | 1 | General; Lean is in MathlibContrib |
| [`prop:twist-block-constraints`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/twist-block-constraints.md) | 614 | MathlibContrib | 0 | 1 | General |
| [`prop:classical-closure-order`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/classical-closure-order.md) | 405 | MathlibContrib | 0 | none | General |

### Torus Links, Crossing Coefficients, and Composite Stability

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`def:chebyshev-torus-coefficients`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/chebyshev-torus-coefficients.md) | 146 | Keep | 146 | 5 (2 needed) | The crossing coefficients of the atomic braid; five users |
| [`prop:torus-hopf-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/torus-hopf-stability.md) | 370 | Shorten | 80 | 1 | One line of algebra; the statement stays |
| [`thm:two-component-seifert-orbital-and-spin-stats`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/two-component-seifert-orbital-and-spin-stats.md) | 1575 | Shorten | 200 | 1 | What the hydrogen shells use stays |
| [`tbl:forces-as-double-braid-channels-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/forces-as-double-braid-channels-table-data.md) | 466 | Speculations | 0 | none | A reading of the forces (#22610) |

### Задачи: Hecke elements and normal form of the proton and neutron

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:kpc-zadachi-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/kpc-zadachi-intro.md) | 58 | Keep | 58 | none | Exercises |
| [`ex:nucleon-hecke-element-examples`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-hecke-element-examples.md) | 72 | Keep | 72 | none | Exercise |
| [`ex:nucleon-hecke-element-normal-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-hecke-element-normal-form.md) | 167 | Keep | 167 | none | Exercise |
| [`ex:hadron-proton`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-proton-example.md) | 426 | Shorten | 150 | none | Exercise; repeats the proton page |

### Notes et remarques: quarks, hadrons and binding knots

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:kpc-complements-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/kpc-complements-intro.md) | 235 | Shorten | 80 | none | Most of its section leaves |
| [`rem:two-particle-sufficiency`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/two-particle-sufficiency.md) | 354 | Merge | 60 | none | into [`prop:pairwise-interaction-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/pairwise-interaction-decomposition.md) |
| [`rem:up-quark-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/up-quark-properties.md) | 308 | Merge | 80 | none | into [`def:up-quark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/up-quark.md) |
| [`rem:down-quark-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/down-quark-properties.md) | 203 | Merge | 60 | none | into [`def:down-quark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/down-quark.md) |
| [`def:breit-wheeler-pair-production`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/breit-wheeler-pair-production.md) | 142 | Speculations | 0 | 2 | Its one user outside this list is a speculative page |
| [`rem:breit-wheeler-positron-amplitude`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/breit-wheeler-positron-amplitude.md) | 222 | Speculations | 0 | 1 | Goes with it |
| [`rem:quark-antiquark-production-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/quark-antiquark-production-reduction.md) | 265 | Merge | 60 | none | into [`def:quark-antiquark-production`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/quark-antiquark-production.md) |
| [`rem:derived-atom-normal-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/derived-atom-normal-form.md) | 88 | Merge | 30 | none | into [`def:derived-atom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/derived-atom.md) |
| [`rem:hadron-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-interpretation.md) | 130 | Merge | 30 | none | into [`def:hadron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/hadron.md) |
| [`rem:hadron-operations`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-operations.md) | 125 | Keep | 125 | 1 (1 needed) | Claims 29, 30, 32, 33, 34, 35 need it |
| [`rem:knot-factorization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-factorization.md) | 123 | Keep | 123 | 2 | Two pages on mass link to it |
| [`rem:hadron-fibre-embedding-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-fibre-embedding-remark.md) | 67 | Merge | 20 | none | into [`def:hadron-fibre-embedding`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/hadron-fibre-embedding.md) |
| [`rem:knot-particle-generation-consequences`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation-consequences.md) | 190 | Speculations | 0 | none | Torus-knot generators (#22610) |
| [`rem:knot-particle-generation-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-generation-interpretation.md) | 351 | Speculations | 0 | none | Torus-knot generators (#22610) |
| [`rem:knot-particle-correspondence-hadron-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/knot-particle-correspondence-hadron-reading.md) | 43 | Recycle Bin | 0 | none | Reading of a page that is merged |
| [`rem:binding-knots-visual-inventory`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/binding-knots-visual-inventory.md) | 866 | Recycle Bin | 0 | none | Pictures of knots that other pages show |
| [`tbl:binding-knots-visual-inventory-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/binding-knots-visual-inventory-table2-data.md) | 46 | Recycle Bin | 0 | none | Goes with it |
| [`tbl:binding-knots-visual-inventory-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/binding-knots-visual-inventory-table1-data.md) | 317 | Recycle Bin | 0 | none | Goes with it |
| [`rem:typed-crossing-operator-motivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/typed-crossing-operator-motivation.md) | 96 | Merge | 30 | none | into [`def:typed-crossing-operator`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/typed-crossing-operator.md) |
| [`rem:colour-factor-nucleon-blind`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/colour-factor-nucleon-blind-remark.md) | 251 | Recycle Bin | 0 | none | Repeats the proposition |
| [`rem:nucleon-block-spectral-coordinates`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/nucleon-block-spectral-coordinates-remark.md) | 339 | Speculations | 0 | none | Goes with the proposition |
| [`rem:shell-transition-knot-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/shell-transition-knot-interpretation.md) | 389 | Speculations | 0 | 2 | Goes with the count of shells |
| [`rem:confinement-level-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-level-properties.md) | 240 | Merge | 50 | none | into [`def:confinement-level`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-level.md) |
| [`rem:confinement-level-unique-local-constancy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confinement-level-unique-local-constancy.md) | 56 | Recycle Bin | 0 | none | Repeats two general statements |
| [`rem:cemetery-group-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/cemetery-group-remark.md) | 82 | Speculations | 0 | none | Goes with cemetery-group |
| [`thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.md) | 744 | Speculations | 0 | none | A third way to three generations, by the windings 3, 5, 7 |
| [`thm:borromean-pure-braid-uniqueness-and-neutron-orientation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/borromean-pure-braid-uniqueness-and-neutron-orientation.md) | 837 | Shorten | 150 | none | Why the Borromean word: up to six letters no other word joins three strands without linking two. Worth a place in the main text |
| [`rem:ontological-agnosticism`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/ontological-agnosticism.md) | 222 | Speculations | 0 | none | A mechanism that nothing uses |
| [`rem:torus-knot-prime-powers`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/torus-knot-prime-powers.md) | 699 | Speculations | 0 | none | Torus-knot generators (#22610); claims 32, 34, 35 need it |
| [`rem:force-knot-identification`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/force-knot-identification.md) | 1190 | Shorten | 250 | 2 | Only the part on electromagnetism stays (#22610); claims 32, 34, 35 need it |

## Literature checked

Not applicable. This is an editorial assessment and derives nothing.
