# Chapter "Nuclear Interactions and Binding": a proposal for each block

Status: accepted by the owner as the plan on 2027-01-01 (*"A Accept all three (Recommended)"*, relayed by the swarm manager). The model of binding in use is decided with the chapter *Observations*. No page is moved, changed or retired by this document. Before a block leaves, its full proof and its users are read, and the owner sees the shortened texts.

| | Now | After |
|---|---|---|
| Blocks, with their proofs | 547 | 119 |
| Propositions, theorems and lemmas | 178 | 44 |
| Words | 190,326 | about 20,000 |

This chapter has the most words, and 178 results, of which 6 are needed by the claims and the themes. 75 are used by no other definition, result or conjecture.

**What stays:** the normal form of a nucleus; which braid is confined, as a linear program; two nucleons and the logarithm; spin and isospin; bonds in trees and in loops; the tetrahedral network; the energy of a decay; the binding energy and the line of stable nuclei; and what the construction fixes about proton and neutron before any scale is chosen.

**The negatives stay, in a short form:** binding cannot depend only on which nucleons meet; no Hecke trace tells a nucleus from its mirror; a chain has no surface energy; an electric phase on a crossing breaks the braid relation; counting pairs misses a term that real nuclei have. They tell the reader what this approach cannot do.

**What leaves for MathlibContrib:** counting on the face-centred cubic lattice, contents of Young diagrams, the Casimir operator of quantum SU(2) on many strands, pairing and seniority, the q-Hankel transform, Cauchy's equation.

**What leaves for the speculations:** the long theorems that each collect many algebraic identities behind one term of the nuclear mass formula or of beta decay, and 24 conjectures, each still open. I have not checked that each has its bean; that is to be done before any move.

| Proposal | Blocks | Proofs with them | Words now | Words after |
|---|---|---|---|---|
| Keep | 3 | 0 | 110 | 110 |
| Shorten | 73 | 43 | 41,441 | 17,080 |
| Merge | 45 | 18 | 18,109 | 2,470 |
| MathlibContrib | 35 | 35 | 20,549 | 0 |
| Speculations | 156 | 76 | 94,282 | 0 |
| Recycle Bin | 58 | 5 | 15,835 | 0 |
| **All** | 370 | 177 | 190,326 | 19,660 |

The table counts a proof with its result.

## How to read the table

- *Words* counts a block with its proof. *After* is a target, not a finished text. For a merge it is what the other page gains.
- *Used by* counts the definitions, results and conjectures anywhere in the paper that use or link the block. "Needed" are those that the 35 claims or the five themes need.
- A proof goes where its result goes. For *Keep*, the proof is unchanged.
- *Speculations* is `folio/speculative-open-problems`. *MathlibContrib* is the package of general Lean results; a proposal for it says what fits there, not that the Lean is ready.
- I read the opening statement of each block, and not the full proofs. Accuracy played no role.

## What must be settled with other chapters

- **Conjectures.** `conj:confinement-phase-boundaries`, `conj:q-beta-transfer-eigenphase`, `conj:strong-charge-symmetric`, `conj:framing-spin-orbit-and-yukawa-mirror-coulomb`, `conj:star-homogenized-one-cell-kinetic-binding`, `conj:pauli-ladder-fermi-spacing`, `conj:t1-interface-pairing`, `conj:tfcg-half-twist-k2-pion-sphere-unification`, `conj:qbeta-trace-counit-convergence`, `conj:qbeta-cvc-ward-reading`, `conj:archimedean-remainder-exponential-decay`, `conj:composite-beta-fns-and-3d-benchmark-qbeta`, `conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`, `conj:c-from-color-flavor-swap`, `conj:lipkin-nogami-shared-core-qbeta-qalpha`, `conj:deformed-level-pairing-shell`, `conj:prolate-fcc-quadrupole-wkb`, `conj:droplet-isobaric-and-davies-nix-slope`, `conj:unified-2548-nuclide-topological-atlas-weld`, `conj:hecke-anyonic-aether`, `conj:inter-nucleon-color-tube`, `conj:isobaric-qbeta-wigner-tfs`, `conj:shared-cluster-octupole-alpha-and-gm-qbeta`, `conj:q-zero-stokes-region-identification` would go to the speculative volume and stay open there.
- **The old rule for a proton next to a neutron.** Most of the 58 blocks for the Recycle Bin that are not section openings or tables of numbers go there on the advice of the flavour audit (bean qou-flv1), because the corrected rule removes their basis. The audit proposes the same for `conj:qbeta-trace-counit-convergence`, for `rem:periodic-table-demand`, which states a conjecture, and for `prop:q-beta-cos-resummation`, on which a conjecture depends. I propose the speculations for these three, because a conjecture is not dropped without the owner.
- **The production binding model.** Its choices are spread over this chapter and *Observations*. I keep seven of them here, shortened: the charge of a nucleus, its one density, the sharing of an edge, the strands a nucleon gives to its bonds, the unit of current, the elements of proton and neutron, and the scale of the nucleon mass split. They should end up in one place. Which place, and whether more of the model must stay, depends on the reading of *Observations*.
- **Identifications in *Observations*** rest on six of the long theorems proposed for the speculations. They have to be judged together with that chapter; until then those six do not move.
- **Links to change** in pages that stay, or whose chapter I have not read yet:
  - `prop:separated-support-count`, used by `prop:inductive-gb-reduction`
  - `prop:level-sufficiency`, used by `def:confinement-category`
  - `prop:nuclear-chamber-groebner-basis`, used by `alg:confinement-tower-chamber-gs`, `alg:rationalized-dual-slack-certificate`
  - `tbl:lp-dual-stability-table-data`, used by `prop:lp-dual-stability`
  - `prop:cauchy-log-uniqueness`, used by `prop:binding-functional-is-the-log`
  - `prop:jucys-murphy-four-row-wigner-cusp`, used by `prop:pair-counts-miss-supermultiplet-term`
  - `prop:uqsu4-casimir-from-full-twist`, used by `prop:full-twist-two-row-isospin`
  - `prop:isospin-zero-pairs-exchange-count`, used by `prop:pair-counts-miss-supermultiplet-term`
  - `prop:two-row-content-spin-casimir`, used by `prop:jucys-murphy-sum-is-casimir`
  - `thm:electroweak-unitarity-triangle-and-weinberg-rg`, used by `ident:electroweak-unitarity-triangle-and-weinberg-rg`
  - `prop:kirchhoff-tellegen-ckm-light-binding`, used by `thm:gqou-multiindex-transfer-and-quantum-pressure-unification`
  - `prop:framing-spin-orbit-belt-scale`, used by `prop:ribbon-twist-spin-orbit-eigenvalue`
  - `prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb`, used by `def:site-packed-charge`
  - `conj:strong-charge-symmetric`, used by `prop:hecke-weight-trace-charge-symmetric`
  - `conj:pauli-ladder-fermi-spacing`, used by `def:one-nuclear-density`, `conj:layer-spacing-law`
  - `prop:neutron-qvalue-symbolic`, used by `prop:delta-pre-archimedean`
  - `prop:qbeta-counit-closed-form`, used by `prop:calibration-lengths`
  - `prop:type-b-higgs-pole-split`, used by `ident:type-b-higgs-pole-split`, `conj:cottingham-np-split`
  - `prop:borromean-diquark-quadrupole-split`, used by `ident:borromean-diquark-quadrupole-split`, `conj:cottingham-np-split`
  - `prop:inner-gamma-w-radiative-box-beta-shift`, used by `conj:inner-gamma-w-radiative-box-beta-shift`
  - `prop:cabibbo-flavor-breaking-and-exchange-moment`, used by `ident:cabibbo-flavor-breaking-and-exchange-moment`
  - `prop:cottingham-np-split`, used by `conj:cottingham-np-split`
  - `prop:binding-per-nucleon-single-maximum`, used by `prop:chain-cumulants-no-surface-term`
  - `rem:root-of-unity-anyon-reading`, used by `prop:root-of-unity-mtc-truncation`

## The proposals

### The Gröbner–Shirshov Reduction Engine

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:nuclear-interactions-chapter-thread`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-interactions-chapter-thread.md) | 355 | Shorten | 200 | none | One opening for the shorter chapter |
| [`sec:particle-interactions-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/particle-interactions-intro.md) | 283 | Shorten | 100 | none | Section opening |
| [`prop:nuclear-groebner-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-groebner-reduction.md) | 831 | Shorten | 450 | 7 (1 needed) | Claims 29, 30, 32, 33, 34, 35 need it; the normal form of a nuclear braid |
| [`rem:crossing-energy-categorical-origin`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/crossing-energy-categorical-origin.md) | 276 | Merge | 60 | none | into [`prop:nuclear-groebner-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-groebner-reduction.md); where the weights of a crossing come from, and over which ring |
| [`rem:nuclear-groebner-reduction-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-groebner-reduction-scope.md) | 88 | Merge | 60 | 1 (1 needed) | into [`prop:nuclear-groebner-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-groebner-reduction.md); where the weights of a crossing come from, and over which ring |
| [`thm:groebner-shirshov-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/groebner-shirshov-energy.md) | 1476 | Shorten | 350 | 1 | The trace and the length of the normal form do not depend on the order of reduction |
| [`rem:groebner-shirshov-energy-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/groebner-shirshov-energy-scope.md) | 138 | Merge | 40 | 1 | into [`thm:groebner-shirshov-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/groebner-shirshov-energy.md); what the length is and is not |
| [`rem:groebner-shirshov-energy-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/groebner-shirshov-energy-interpretation.md) | 286 | Merge | 40 | none | into [`thm:groebner-shirshov-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/groebner-shirshov-energy.md); what the length is and is not |
| [`prop:inductive-gb-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/inductive-gb-reduction.md) | 743 | Merge | 120 | 1 | into [`prop:nuclear-groebner-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-groebner-reduction.md); it can be computed nucleon by nucleon |
| [`rem:inductive-gb-reduction-separation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/inductive-gb-reduction-separation.md) | 287 | Merge | 30 | 1 | into [`prop:nuclear-groebner-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-groebner-reduction.md); when no term splits |
| [`prop:separated-support-count`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/separated-support-count.md) | 1039 | MathlibContrib | 0 | 1 | Counting terms of products with separate supports; general |
| [`prop:nucleon-ordering-factorization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-ordering-factorization.md) | 741 | Shorten | 300 | none | The trace of a nuclear word factorises over its nucleons |
| [`rem:nucleon-ordering-factorization-channels`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-ordering-factorization-channels.md) | 413 | Merge | 60 | 1 | into [`prop:nucleon-ordering-factorization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-ordering-factorization.md); the three channels |
| [`rem:symmetry-preserving-leptons`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/symmetry-preserving-leptons.md) | 444 | Speculations | 0 | none | A reading without a user |
| [`rem:cosmological-chirality-flip`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/cosmological-chirality-flip.md) | 489 | Speculations | 0 | none | A reading without a user |
| [`rem:cmb-q-torsion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/cmb-q-torsion.md) | 70 | Speculations | 0 | none | A reading without a user |
| [`rem:electron-immortality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/electron-immortality.md) | 306 | Speculations | 0 | none | A reading without a user |
| [`rem:box-braid-irreducibility-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/box-braid-irreducibility-interpretation.md) | 531 | Speculations | 0 | none | A reading without a user |
| [`rem:generator-volume-decomposition-jet-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/generator-volume-decomposition-jet-reading.md) | 234 | Speculations | 0 | none | A reading without a user |

### Confinement Operator Selection

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:confinement-selection-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-selection-intro.md) | 428 | Shorten | 100 | none | Section opening |

### Operator selection by linear programming

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:confinement-selection-lp-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-selection-lp-intro.md) | 232 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:confinement-lp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-lp.md) | 891 | Shorten | 450 | 4 (1 needed) | Claim 33 needs it; which braid is confined, as a linear program |
| [`rem:confinement-lp-dual`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-lp-dual.md) | 358 | Merge | 60 | 1 (1 needed) | into [`prop:confinement-lp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-lp.md); its dual and its quadratic form |
| [`rem:confinement-lp-quadratic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-lp-quadratic.md) | 187 | Merge | 60 | 1 (1 needed) | into [`prop:confinement-lp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-lp.md); its dual and its quadratic form |
| [`rem:confinement-nucleon-unit`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-nucleon-unit.md) | 276 | Merge | 30 | 1 | into [`prop:confinement-lp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-lp.md); a nucleon as one unit |
| [`prop:confinement-operator-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection.md) | 587 | Shorten | 350 | 4 (1 needed) | Claim 33 needs it; what singles out the Borromean word |
| [`rem:confinement-operator-selection-topological`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection-topological.md) | 589 | Merge | 60 | 1 (1 needed) | into [`prop:confinement-operator-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection.md); how the model uses it |
| [`rem:confinement-operator-selection-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection-comparison.md) | 126 | Merge | 20 | none | into [`prop:confinement-operator-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection.md); its comparison, with the corrected flavour rule |
| [`rem:confinement-operator-selection-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection-interpretation.md) | 531 | Merge | 60 | none | into [`prop:confinement-operator-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection.md); how the model uses it |
| [`tbl:confinement-operator-selection-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection-table2-data.md) | 48 | Recycle Bin | 0 | none | Table of numbers for candidates |
| [`tbl:confinement-operator-selection-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-operator-selection-table1-data.md) | 100 | Recycle Bin | 0 | none | Table of numbers for candidates |
| [`prop:gram-inverse-active-pairing-under-stationarity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gram-inverse-active-pairing-under-stationarity.md) | 330 | Speculations | 0 | 1 | Goes with the reading of bound states through the inverse of the trace matrix |
| [`ident:confinement-frobenius-reciprocity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-frobenius-reciprocity.md) | 291 | Speculations | 0 | 1 | Goes with the reading of bound states through the inverse of the trace matrix |
| [`rem:confinement-frobenius-reciprocity-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-frobenius-reciprocity-interpretation.md) | 566 | Speculations | 0 | none | Goes with the reading of bound states through the inverse of the trace matrix |
| [`rem:confinement-sdp-spectral-gap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-sdp-spectral-gap.md) | 121 | Speculations | 0 | none | A note on the semidefinite program that no result uses |
| [`rem:confinement-sdp-multi-operator`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-sdp-multi-operator.md) | 133 | Speculations | 0 | none | A note on the semidefinite program that no result uses |

### Semidefinite selection, shell closure, and level sufficiency

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:confinement-selection-confinement-sdp-vs-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-selection-confinement-sdp-vs-intro.md) | 205 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:confinement-sdp-vs-lp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-sdp-vs-lp.md) | 94 | Speculations | 0 | none | A note on the semidefinite program that no result uses |
| [`rem:confinement-misdp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-misdp.md) | 65 | Speculations | 0 | none | A note on the semidefinite program that no result uses |
| [`prop:confinement-topological`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-topological.md) | 571 | Shorten | 250 | 4 | Two strands of length two do not commute, which confinement needs |
| [`rem:confinement-topological-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-topological-interpretation.md) | 377 | Merge | 40 | none | into [`prop:confinement-topological`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-topological.md); its meaning |
| [`prop:shell-closure-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/shell-closure-stability.md) | 988 | Speculations | 0 | 2 | Shells as chains of dressings; no claim needs them |
| [`rem:shell-closure-tight-blocks`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/shell-closure-tight-blocks.md) | 266 | Speculations | 0 | 1 | Shells as chains of dressings; no claim needs them |
| [`rem:shell-closure-stability-interprets`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/shell-closure-stability-interprets.md) | 357 | Speculations | 0 | none | Shells as chains of dressings; no claim needs them |
| [`prop:level-sufficiency`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/level-sufficiency.md) | 580 | Speculations | 0 | 2 | Shells as chains of dressings; no claim needs them |
| [`rem:level-sufficiency-interprets`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/level-sufficiency-interprets.md) | 377 | Speculations | 0 | none | Shells as chains of dressings; no claim needs them |

### Phase stratification, physical cluster chambers, and LP duality

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:confinement-phase-chamber-duality-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-phase-chamber-duality-intro.md) | 411 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:confinement-phase-stratification`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-phase-stratification.md) | 398 | Speculations | 0 | 1 | The region of q in which a particle is confined; goes with its conjecture |
| [`rem:confinement-phase-stratification-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-phase-stratification-interpretation.md) | 199 | Speculations | 0 | none | The region of q in which a particle is confined; goes with its conjecture |
| [`rem:q-chromaticity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-chromaticity.md) | 788 | Shorten | 300 | none | Claims 32, 34, 35 need it; the three colour tubes |
| [`prop:strangelet-crossing-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/strangelet-crossing-energy.md) | 367 | Shorten | 200 | none | Claims 32, 34, 35 need it; strange matter as the same word |
| [`rem:deconfinement-golden-threshold`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/deconfinement-golden-threshold.md) | 677 | Shorten | 250 | 2 (1 needed) | Claims 32, 34, 35 need it; where confinement ends |
| [`conj:confinement-phase-boundaries`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-phase-boundaries.md) | 355 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:phase-scoped-applicability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/phase-scoped-applicability.md) | 269 | Speculations | 0 | none | The region of q in which a particle is confined; goes with its conjecture |
| [`def:lp-stable`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lp-stable.md) | 31 | Keep | 31 | 5 (1 needed) | Theme C needs it; the test for a stable element |
| [`def:lp-confined`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lp-confined.md) | 17 | Keep | 17 | 2 | The same with no stable part |
| [`prop:nuclear-chamber-groebner-basis`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-chamber-groebner-basis.md) | 1868 | Speculations | 0 | 3 | Cluster chambers of the lightest nuclei; an annex uses them |
| [`prop:nuclear-chamber-graver-enumeration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-chamber-graver-enumeration.md) | 1622 | Speculations | 0 | 1 | Cluster chambers of the lightest nuclei; an annex uses them |
| [`rem:nuclear-chamber-groebner-basis-aether-location`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-chamber-groebner-basis-aether-location.md) | 57 | Speculations | 0 | none | Cluster chambers of the lightest nuclei; an annex uses them |
| [`prop:lp-dual-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lp-dual-stability.md) | 620 | Shorten | 250 | 1 | What the prices of the dual say about stability |
| [`rem:lp-dual-stability-confinement-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lp-dual-stability-confinement-reading.md) | 364 | Merge | 40 | none | into [`prop:lp-dual-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lp-dual-stability.md); on three strands |
| [`tbl:lp-dual-stability-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lp-dual-stability-table-data.md) | 135 | Recycle Bin | 0 | 1 | Table of numbers for candidates |

### Algebraic primality and two-row Markov bar parity

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:algebraic-primality-qbeta-parity-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/algebraic-primality-qbeta-parity-intro.md) | 172 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`def:algebraic-primality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/algebraic-primality.md) | 77 | Speculations | 0 | 1 | A surrogate for magic numbers that no result uses |
| [`rem:algebraic-primality-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/algebraic-primality-remark.md) | 80 | Speculations | 0 | none | A surrogate for magic numbers that no result uses |
| [`prop:n-equals-1-vacuous-magic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/n-equals-1-vacuous-magic.md) | 175 | Speculations | 0 | none | A surrogate for magic numbers that no result uses |
| [`prop:q-beta-cos-resummation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-beta-cos-resummation.md) | 588 | Speculations | 0 | 4 | Goes with its conjecture on the operator of beta decay; the flavour audit proposes the Recycle Bin for the identity |
| [`prop:q-beta-eigenphase-hecke-obstruction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-beta-eigenphase-hecke-obstruction.md) | 586 | Speculations | 0 | 2 | Goes with its conjecture on the operator of beta decay |
| [`conj:q-beta-transfer-eigenphase`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-beta-transfer-eigenphase.md) | 113 | Speculations | 0 | 1 | Conjecture, stays open there |

### Two-Nucleon Isospin Selection and Cauchy Logarithmic Binding

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:nn-isospin-interface-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nn-isospin-interface-intro.md) | 231 | Shorten | 150 | none | Section opening: two nucleons |
| [`prop:isospin-singlet-binds-more`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-singlet-binds-more.md) | 578 | Shorten | 350 | 6 | Two nucleons bind more in the isospin singlet; the plainest result on binding here |
| [`prop:content-keyed-interface-refuted`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/content-keyed-interface-refuted.md) | 556 | Shorten | 200 | 1 | Binding cannot depend only on which nucleons meet; a negative worth keeping |
| [`rem:content-keyed-interface-boundness-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/content-keyed-interface-boundness-data.md) | 59 | Recycle Bin | 0 | none | A datum for one line of a proof |
| [`rem:isospin-singlet-binds-more-two-nucleon-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-singlet-binds-more-two-nucleon-reading.md) | 276 | Merge | 40 | 1 | into [`prop:isospin-singlet-binds-more`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-singlet-binds-more.md); its reading |
| [`prop:markov-stabilisation-needs-a-fresh-generator`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/markov-stabilisation-needs-a-fresh-generator.md) | 770 | Shorten | 250 | 3 | A new bond needs a new strand |
| [`prop:cauchy-log-uniqueness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/cauchy-log-uniqueness.md) | 124 | MathlibContrib | 0 | 1 | Cauchy's functional equation |
| [`prop:binding-functional-is-the-log`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/binding-functional-is-the-log.md) | 806 | Shorten | 300 | 1 | A binding energy that adds up is a logarithm of the trace |

### The Interface Band, Wigner $\mathrm{SU}(4)$ Supermultiplets, and $A_3 \cong D_3$ Crystal Geometry

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:isospin-interface-wigner-crystal-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-interface-wigner-crystal-intro.md) | 264 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`def:nucleon-pair-isospin-channel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-pair-isospin-channel.md) | 468 | Shorten | 200 | none | The isospin channels of a pair |
| [`rem:isospin-selection-class-inhabited`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-selection-class-inhabited.md) | 214 | Merge | 30 | none | into [`def:nucleon-pair-isospin-channel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-pair-isospin-channel.md); that the rule can be met |
| [`prop:interface-band-between-isospin-weights`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/interface-band-between-isospin-weights.md) | 854 | Merge | 80 | none | into [`prop:isospin-singlet-binds-more`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-singlet-binds-more.md); the same for every admissible bond |
| [`rem:colour-tube-floor-overshoots-deuteron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/colour-tube-floor-overshoots-deuteron.md) | 521 | Speculations | 0 | none | A candidate that does not fit |
| [`prop:spin-not-from-so3-frame`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/spin-from-so3-fiber.md) | 614 | Shorten | 180 | none | Spin does not come from the frame of colours; a negative worth keeping |
| [`prop:wigner-spin-isospin-singlet`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/wigner-spin-isospin-singlet.md) | 166 | Merge | 40 | 2 | into [`prop:spin-isospin-group-in-su4`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/spin-isospin-group-in-su4.md); the filled shell |
| [`prop:spin-isospin-group-in-su4`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/spin-isospin-group-in-su4.md) | 471 | Shorten | 250 | 3 | Spin and isospin together: four states fill one shell |
| [`rem:alpha-wigner-supermultiplet-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/alpha-wigner-supermultiplet-context.md) | 136 | Merge | 40 | none | into [`prop:spin-isospin-group-in-su4`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/spin-isospin-group-in-su4.md); the filled shell |
| [`prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/kashiwara-crystal-a3-d3-and-watson-fcc-coulomb.md) | 925 | Speculations | 0 | 5 | Many algebraic identities for one nuclear mass formula; no claim needs them |

### Four-Row Jucys–Murphy Wigner Cusps, Monopole Drift, and Electroweak Running

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:wigner-cusp-monopole-electroweak-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/wigner-cusp-monopole-electroweak-intro.md) | 251 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:jucys-murphy-four-row-wigner-cusp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/jucys-murphy-four-row-wigner-cusp.md) | 2056 | Speculations | 0 | 7 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:young-content-asymmetry-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/young-content-asymmetry-energy.md) | 449 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`prop:spin-isospin-edge-channel-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/spin-isospin-edge-channel-split.md) | 849 | Speculations | 0 | 2 | One term of a nuclear mass formula; no claim needs it |
| [`prop:two-weight-pair-sum-casimir`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/two-weight-pair-sum-casimir.md) | 419 | MathlibContrib | 0 | none | Pairs, seniority and Casimir operators over any ring; general |
| [`prop:wigner-coefficient-from-channel-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/wigner-coefficient-from-channel-split.md) | 1074 | Speculations | 0 | 2 | One term of a nuclear mass formula; no claim needs it |
| [`prop:uqsu4-casimir-from-full-twist`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/uqsu4-casimir-from-full-twist.md) | 875 | MathlibContrib | 0 | 3 | Contents of Young diagrams and their sums; general |
| [`prop:full-twist-two-row-isospin`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/full-twist-two-row-isospin.md) | 495 | Shorten | 300 | 5 | The full turn of all strands measures isospin; the plainest link between braids and isospin |
| [`prop:isospin-zero-pairs-exchange-count`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-zero-pairs-exchange-count.md) | 535 | MathlibContrib | 0 | 1 | Pairs, seniority and Casimir operators over any ring; general |
| [`prop:two-row-content-spin-casimir`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/two-row-content-spin-casimir.md) | 496 | MathlibContrib | 0 | 5 | Contents of Young diagrams and their sums; general |
| [`prop:raising-a-box-raises-the-content-sum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/raising-a-box-raises-the-content-sum.md) | 319 | MathlibContrib | 0 | none | Contents of Young diagrams and their sums; general |
| [`prop:q-content-sum-shifted-rows`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-content-sum-shifted-rows.md) | 287 | MathlibContrib | 0 | none | Contents of Young diagrams and their sums; general |
| [`prop:four-row-plancherel-hankel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/four-row-plancherel-hankel.md) | 643 | MathlibContrib | 0 | none | Contents of Young diagrams and their sums; general |
| [`prop:pair-counts-miss-supermultiplet-term`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/pair-counts-miss-supermultiplet-term.md) | 503 | Shorten | 200 | none | Counting pairs misses a term that real nuclei have; a negative worth keeping |
| [`prop:otsuka-monopole-tensor-iron-peak`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/otsuka-monopole-tensor-iron-peak.md) | 1242 | Speculations | 0 | none | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:weinberg-angle-categorical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/weinberg-angle-categorical.md) | 595 | Shorten | 350 | 4 (1 needed) | Claim 32 needs it; the weak mixing angle as a ratio of traces |
| [`thm:electroweak-unitarity-triangle-and-weinberg-rg`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/electroweak-unitarity-triangle-and-weinberg-rg.md) | 1070 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |

### The Isospin Casimir on n Strands

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-casimir-on-n-strands`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-casimir-on-n-strands.md) | 225 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:jucys-murphy-sum-is-casimir`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/jucys-murphy-sum-is-casimir.md) | 824 | Shorten | 350 | 3 | The sum of the Jucys–Murphy elements is the Casimir operator of isospin |
| [`prop:casimir-quadratic-one-more-strand`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/casimir-quadratic-one-more-strand.md) | 573 | MathlibContrib | 0 | 1 | The Casimir operator of quantum SU(2) on many strands; general |
| [`prop:casimir-polynomial-n-strands`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/casimir-polynomial-n-strands.md) | 878 | MathlibContrib | 0 | 2 | The Casimir operator of quantum SU(2) on many strands; general |
| [`prop:lowering-inverse-opposite-weights`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lowering-inverse-opposite-weights.md) | 639 | MathlibContrib | 0 | none | The Casimir operator of quantum SU(2) on many strands; general |
| [`prop:bond-sum-trace-isospin`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bond-sum-trace-isospin.md) | 639 | Merge | 80 | none | into [`prop:jucys-murphy-sum-is-casimir`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/jucys-murphy-sum-is-casimir.md); the trace of all bonds |

### Kirchhoff–Tellegen Port Reduction and Few-Body Primordial Binding

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:kirchhoff-port-few-body-bbn-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/kirchhoff-port-few-body-bbn-intro.md) | 209 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:light-nuclei-v3-bond-deficit`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/light-nuclei-v3-bond-deficit.md) | 1135 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:kirchhoff-tellegen-ckm-light-binding`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/kirchhoff-tellegen-ckm-light-binding.md) | 855 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`rem:kirchhoff-tellegen-port-reduction-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/kirchhoff-tellegen-port-reduction-reading.md) | 146 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`rem:kirchhoff-tellegen-light-binding-signs`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/kirchhoff-tellegen-light-binding-signs.md) | 466 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:deuteron-and-hall-post-three-body`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/deuteron-and-hall-post-three-body.md) | 1662 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:fujita-miyazawa-3n-bbn-qvalues`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fujita-miyazawa-3n-bbn-qvalues.md) | 740 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |

### Nuclear Binding Regimes and Magic Numbers

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:nuclear-binding-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-binding-intro.md) | 241 | Shorten | 120 | none | Section opening |
| [`def:demand-profile`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/demand-profile.md) | 43 | Shorten | 40 | 3 | Used by the chapter on particles |
| [`prop:demand-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/demand-stability.md) | 591 | Recycle Bin | 0 | 3 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:demand-stability-beta-scaling`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/demand-stability-beta-scaling.md) | 555 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:nuclear-operator-regimes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-operator-regimes.md) | 271 | Shorten | 150 | none | Three regimes of binding; corrected rule needed (flavour audit) |
| [`rem:nuclear-operator-regimes-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-operator-regimes-interpretation.md) | 105 | Merge | 30 | none | into [`rem:nuclear-operator-regimes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-operator-regimes.md); their reading |
| [`rem:nuclear-regimes-shadow-price-kinks-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-regimes-shadow-price-kinks-prior-art.md) | 600 | Speculations | 0 | none | Earlier work on such transitions |
| [`rem:periodic-table-demand`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/periodic-table-demand-conjecture.md) | 536 | Speculations | 0 | 1 | Conjecture; the flavour audit proposes the Recycle Bin, but a conjecture is not dropped without the owner |
| [`prop:framing-spin-orbit-belt-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/framing-spin-orbit-belt-scale.md) | 1004 | Speculations | 0 | 8 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/framing-spin-orbit-shell-and-yukawa-mirror-coulomb.md) | 1463 | Speculations | 0 | 5 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:equal-occupation-mirror-law`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/equal-occupation-mirror-law.md) | 496 | Shorten | 250 | 1 | Mirror nuclei under any pair energy |
| [`def:site-packed-charge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/site-packed-charge.md) | 286 | Shorten | 180 | 5 | A choice of the production model: the charge of a nucleus |
| [`conj:strong-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/strong-charge-symmetric.md) | 391 | Speculations | 0 | 3 | Conjecture, stays open there |
| [`prop:hecke-weight-trace-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-weight-trace-charge-symmetric.md) | 786 | Shorten | 350 | 3 | No Hecke trace tells a nucleus from its mirror; a negative worth keeping |
| [`conj:framing-spin-orbit-and-yukawa-mirror-coulomb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/framing-spin-orbit-and-yukawa-mirror-coulomb-conjecture.md) | 167 | Speculations | 0 | none | Conjecture, stays open there |
| [`thm:yukawa-resolvent-formfactor-a3-coulomb-shape`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/yukawa-resolvent-formfactor-a3-coulomb-shape.md) | 1899 | Speculations | 0 | none | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`thm:nilsson-deformed-shell-and-oddodd-pairing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nilsson-deformed-shell-and-oddodd-pairing.md) | 1050 | Speculations | 0 | 4 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`rem:nuclear-cell-catalogue`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-cell-catalogue.md) | 1239 | Shorten | 450 | none | The production model compared cell by cell with the trace; the honest summary of what it is |
| [`def:inter-shell-operator`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/inter-shell-operator.md) | 51 | Speculations | 0 | none | Shells as chains of dressings; no claim needs them |
| [`prop:bond-factor-tree-vs-cycle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bond-factor-tree-vs-cycle.md) | 959 | Shorten | 350 | 3 | A bond in a tree multiplies the trace; a bond that closes a loop does not |
| [`prop:bond-share-closed-strands`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bond-share-closed-strands.md) | 576 | Shorten | 200 | 1 | The share of a bond among closed strands |
| [`prop:bonded-tree-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bonded-tree-trace.md) | 683 | Merge | 100 | 2 | into [`prop:bond-factor-tree-vs-cycle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bond-factor-tree-vs-cycle.md); the trace of a whole tree |
| [`prop:closed-bond-cycle-negative-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/closed-bond-cycle-negative-trace.md) | 502 | Merge | 80 | none | into [`prop:bond-factor-tree-vs-cycle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bond-factor-tree-vs-cycle.md); a closed loop can have a negative trace |
| [`prop:bond-network-trace-lower-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bond-network-trace-lower-bound.md) | 1093 | Shorten | 250 | none | A network of bonds has a least trace |
| [`prop:no-positive-basis-for-bond-letter`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/no-positive-basis-for-bond-letter.md) | 501 | Speculations | 0 | none | A limit of the bond letter that no claim needs |
| [`prop:strand-merges-of-bond-words`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/strand-merges-of-bond-words.md) | 437 | MathlibContrib | 0 | none | Cycles of permutations and mergers of strands; general |
| [`prop:fixed-occupation-no-hopping`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fixed-occupation-no-hopping.md) | 474 | Shorten | 150 | none | A network with one nucleon on each site has no motion; a negative worth keeping |
| [`prop:fcc-site-sum-ball-limit`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fcc-site-sum-ball-limit.md) | 1057 | MathlibContrib | 0 | 1 | The face-centred cubic lattice: counts, holes, layers and sums; general |

### Derived Light-Atom Normal Forms

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:derived-atoms-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/derived-atoms-intro.md) | 135 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`ex:hydrogen-derived-nf`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hydrogen-derived-nf.md) | 309 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`tbl:hydrogen-derived-nf-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hydrogen-derived-nf-table1-data.md) | 73 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`tbl:hydrogen-derived-nf-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hydrogen-derived-nf-table2-data.md) | 91 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:helium-hopf-diagram`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/helium-hopf-diagram.md) | 325 | Shorten | 200 | none | Theme C needs it; the two electrons of helium as a Hopf link |
| [`ex:helium4-derived-nf`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/helium4-derived-nf.md) | 259 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`ex:li6-derived-nf`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/li6-derived-nf.md) | 255 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`tbl:li6-derived-nf-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/li6-derived-nf-table-data.md) | 105 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`ex:o16-derived-nf`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/o16-derived-nf.md) | 342 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |

### Typed Garside Element and Gram-Weighted $\mathcal{Q}_q$-Value

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:garside-gram-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/garside-gram-intro.md) | 161 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`def:typed-garside-element`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/typed-garside-element.md) | 148 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:typed-garside-element-adjacent-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/typed-garside-element-adjacent-comparison.md) | 51 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:gram-weighted-qvalue`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gram-weighted-qvalue.md) | 408 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:gram-weight-eigenstructure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gram-weight-eigenstructure.md) | 260 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`def:tau-decay-q-value`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tau-decay-q-value.md) | 219 | Speculations | 0 | none | The energy of the decay of a tau as a difference of actions; no claim needs it |

### $q$-Hydrodynamic models of nuclear matter

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`thm:equatorial-polar-kinetic-and-simplicial-hodge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/equatorial-polar-kinetic-and-simplicial-hodge.md) | 1480 | Speculations | 0 | 4 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`rem:equatorial-polar-simplicial-hodge-trace-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/equatorial-polar-simplicial-hodge-trace-reading.md) | 191 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`def:linear-spectral-measure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/linear-spectral-measure.md) | 501 | Shorten | 200 | 2 | A choice of the production model: its unit of current |
| [`conj:three-strand-port-cap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/three-strand-port-cap.md) | 1104 | Shorten | 180 | 4 | A choice of the production model, still a conjecture: how many strands a nucleon gives to its bonds |
| [`conj:star-homogenized-one-cell-kinetic-binding`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/star-homogenized-one-cell-kinetic-binding.md) | 289 | Speculations | 0 | 3 | Conjecture, stays open there |
| [`def:one-cell-edge-share-rule`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/one-cell-edge-share-rule.md) | 163 | Shorten | 130 | 4 | A choice of the production model: how an edge is shared |
| [`prop:edge-share-closed-tetrahedron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/edge-share-closed-tetrahedron.md) | 504 | Merge | 60 | 1 | into [`def:one-cell-edge-share-rule`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/one-cell-edge-share-rule.md); where the share comes from |
| [`thm:half-twist-dihedral-framing-and-pion-sphere-ladder`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/half-twist-dihedral-framing-and-pion-sphere-ladder.md) | 1305 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:pauli-ladder-fermi-spacing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/pauli-ladder-fermi-spacing.md) | 219 | Speculations | 0 | 7 | Conjecture, stays open there |
| [`def:one-nuclear-density`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/one-nuclear-density.md) | 191 | Shorten | 150 | 3 | A choice of the production model: one density |
| [`rem:one-nuclear-density-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/one-nuclear-density-reading.md) | 175 | Merge | 40 | none | into [`def:one-nuclear-density`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/one-nuclear-density.md); why one |
| [`def:decay-energy-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/decay-energy-scale.md) | 282 | Shorten | 150 | 7 | A choice of the production model that rows of the accuracy table rest on: the scale of the nucleon mass split |
| [`prop:nucleon-split-readings-exclusive`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-split-readings-exclusive.md) | 184 | Merge | 60 | 1 | into [`def:decay-energy-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/decay-energy-scale.md); two readings exclude each other |
| [`conj:t1-interface-pairing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/t1-interface-pairing.md) | 291 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`conj:tfcg-half-twist-k2-pion-sphere-unification`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tfcg-half-twist-k2-pion-sphere-unification.md) | 208 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:fold-level-ladder-scaling`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fold-level-ladder-scaling.md) | 733 | Speculations | 0 | none | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`rem:unimodular-td-cometric-viscosity-reconciliation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/unimodular-td-cometric-viscosity-reconciliation.md) | 404 | Speculations | 0 | none | A reading without a user |

### Transfer Matrices, Symbolic Neutron $Q$-Values, and Counit Reduction

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:transfer-beta-decay-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/transfer-beta-decay-intro.md) | 226 | Shorten | 120 | none | Section opening |
| [`tbl:ground-state-ordering-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/ground-state-ordering-table2-data.md) | 348 | Recycle Bin | 0 | none | Table of numbers for candidates |
| [`rem:energy-scale-planck`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/energy-scale-planck.md) | 964 | Merge | 80 | 4 | into [`prose:nuclear-interactions-chapter-thread`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-interactions-chapter-thread.md); the candidate scales, named as candidates |
| [`prop:neutron-qvalue-symbolic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/neutron-qvalue-symbolic.md) | 1051 | Recycle Bin | 0 | 5 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:neutron-qvalue-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/neutron-qvalue-comparison.md) | 636 | Merge | 30 | none | into [`def:decay-energy-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/decay-energy-scale.md); the comparison, with the corrected rule |
| [`rem:categorical-chain-convergence-mechanisms-neutron-truncation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/categorical-chain-convergence-mechanisms-neutron-truncation.md) | 43 | Speculations | 0 | none | A note on the depth of the tower |
| [`prop:deuteron-binding-dressing-proton-net`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/deuteron-binding-dressing-proton-net.md) | 576 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`prop:qbeta-counit-closed-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/qbeta-counit-closed-form.md) | 1112 | Recycle Bin | 0 | 2 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`conj:qbeta-trace-counit-convergence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/qbeta-trace-counit-convergence.md) | 176 | Speculations | 0 | none | Conjecture; the flavour audit proposes the Recycle Bin, but a conjecture is not dropped without the owner |
| [`prop:delta-pre-archimedean`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/delta-pre-archimedean.md) | 553 | Merge | 40 | none | into [`def:Q-value-transition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-value-transition.md); the scalar fold does not change a difference |
| [`def:hadron-half-life`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hadron-half-life.md) | 288 | Shorten | 180 | 3 | How long a nucleus lives, as a definition of the model |
| [`def:hadron-q-self-correction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hadron-q-self-correction.md) | 281 | Speculations | 0 | 1 | A hadron that changes q around itself; no claim needs it |
| [`prop:hadron-q-self-correction-sign`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hadron-q-self-correction-sign.md) | 314 | Speculations | 0 | none | A hadron that changes q around itself; no claim needs it |
| [`def:nucleon-elements-gamma-gamma-base`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-elements-gamma-gamma-base.md) | 88 | Shorten | 70 | 1 | A choice of the production model: the elements of proton and neutron |
| [`conj:qbeta-cvc-ward-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/qbeta-cvc-ward-reading.md) | 228 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:lowering-operator-pivotal-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lowering-operator-pivotal-weight.md) | 358 | Shorten | 180 | none | What the lowering operator does to the weight; the scale of beta decay must carry it |
| [`prop:reversal-forces-bar-invariant-factor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/reversal-forces-bar-invariant-factor.md) | 378 | Merge | 50 | none | into [`prop:lowering-operator-pivotal-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lowering-operator-pivotal-weight.md); what reversal allows |

### Deeper Brane-Tower Terms and Deficit Observability

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:transfer-beta-decay-q-beta-spectral-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/transfer-beta-decay-q-beta-spectral-intro.md) | 101 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`conj:archimedean-remainder-exponential-decay`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/archimedean-remainder-exponential-decay.md) | 204 | Speculations | 0 | none | Conjecture, stays open there |
| [`tbl:q-beta-form-a-n1-symbolic-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-beta-form-a-n1-symbolic-table-data.md) | 92 | Recycle Bin | 0 | none | Table of numbers for candidates |
| [`def:Q-value-transition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-value-transition.md) | 275 | Shorten | 200 | 4 | Claim 33 needs it; the energy of a decay |
| [`rem:beta-decay-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/beta-decay-interpretation.md) | 349 | Merge | 40 | none | into [`def:Q-value-transition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-value-transition.md); corrected reading (flavour audit) |
| [`rem:nucleon-nf-observability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-nf-observability.md) | 395 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:beta-decay-energy-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/beta-decay-energy-scale.md) | 468 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:negative-debt-confinement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/negative-debt-confinement.md) | 154 | Speculations | 0 | none | A reading without a user |

### Gamow–Teller Selection, Type-B Boundary Poles, and Radiative Box Shifts

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:gamow-teller-typeb-radiative-splits-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gamow-teller-typeb-radiative-splits-intro.md) | 407 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:neutron-proton-isospin-two-row-em-bridge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/neutron-proton-isospin-two-row-em-bridge.md) | 1553 | Speculations | 0 | 2 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:fcc-gamow-teller-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fcc-gamow-teller-selection.md) | 1549 | Speculations | 0 | 3 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:tensor-operator-triangle-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tensor-operator-triangle-selection.md) | 1054 | MathlibContrib | 0 | none | Pairs, seniority and Casimir operators over any ring; general |
| [`prop:type-b-higgs-pole-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/type-b-higgs-pole-split.md) | 1600 | Speculations | 0 | 3 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:borromean-diquark-quadrupole-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/borromean-diquark-quadrupole-split.md) | 1419 | Speculations | 0 | 7 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:inner-gamma-w-radiative-box-beta-shift`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/inner-gamma-w-radiative-box-beta-shift.md) | 1573 | Speculations | 0 | 2 | Many algebraic identities for one nuclear mass formula; no claim needs them |

### Cabibbo Exchange Moments, Behrens–Bühring Shape Factors, and Axial Meson-Exchange Currents

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:cabibbo-shape-cottingham-mec-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/cabibbo-shape-cottingham-mec-intro.md) | 363 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:cabibbo-flavor-breaking-and-exchange-moment`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/cabibbo-flavor-breaking-and-exchange-moment.md) | 1549 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`thm:composite-beta-shape-and-benchmark-upgrade`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/composite-beta-shape-and-benchmark-upgrade.md) | 1478 | Speculations | 0 | 3 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:composite-beta-fns-and-3d-benchmark-qbeta`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/composite-beta-fns-and-3d-benchmark-qbeta.md) | 173 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:cottingham-np-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/cottingham-np-split.md) | 958 | Speculations | 0 | 6 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`thm:triton-axial-mec-and-zerofit-h2o-lvap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/triton-axial-mec-and-zerofit-h2o-lvap.md) | 1212 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/triton-axial-mec-and-zerofit-h2o-lvap-conjecture.md) | 221 | Speculations | 0 | none | Conjecture, stays open there |
| [`sim:beta-decay-braid`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/beta-decay-braid-visualizer.md) | 163 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`prop:weak-kms-passivity-and-neutron-lifetime`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/weak-kms-passivity-and-neutron-lifetime.md) | 892 | Speculations | 0 | none | Many algebraic identities for one nuclear mass formula; no claim needs them |

### What the Construction Fixes in the Neutron–Proton Split

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:neutron-proton-split-exact-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/neutron-proton-split-exact-intro.md) | 217 | Shorten | 120 | none | Section opening |
| [`prop:markov-property-forces-strand-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/markov-property-forces-strand-weight.md) | 469 | Shorten | 220 | none | The two quark weights have the ratio q squared; the Markov condition forces it |
| [`prop:nucleon-word-sector-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-word-sector-trace.md) | 404 | Shorten | 200 | 5 | The nucleon word has the same trace on proton and neutron |
| [`prop:nucleon-split-sign-is-label`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-split-sign-is-label.md) | 370 | Shorten | 200 | none | Which nucleon is heavier is decided by a label, and not by the word |
| [`prop:vertex-words-carry-no-strand-sign`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/vertex-words-carry-no-strand-sign.md) | 408 | Shorten | 200 | 3 | Words of photon vertices have no net sign |
| [`prop:nucleon-charge-sums-sector`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-charge-sums-sector.md) | 299 | Shorten | 180 | 3 | The electric part of the split |
| [`prop:magnetic-term-opposes-coulomb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/magnetic-term-opposes-coulomb.md) | 352 | Merge | 60 | none | into [`prop:nucleon-charge-sums-sector`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-charge-sums-sector.md); the magnetic part has the other sign |
| [`prop:nucleon-split-one-or-two-scales`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-split-one-or-two-scales.md) | 299 | Merge | 50 | none | into [`prop:nucleon-charge-sums-sector`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-charge-sums-sector.md); one scale or two |

### Composite Atomic Braid and Wedderburn Binding Foundations

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:atomic-braid-mass-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/atomic-braid-mass-intro.md) | 189 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:atomic-lp-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/atomic-lp-stability.md) | 578 | Merge | 100 | none | into [`prop:confinement-lp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/confinement-lp.md); on two strands |
| [`rem:atomic-lp-stability-dressing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/atomic-lp-stability-dressing.md) | 75 | Speculations | 0 | none | A note that goes with the numerical atoms |
| [`prop:gram-matrix-h3-symbolic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gram-matrix-h3-symbolic.md) | 788 | Shorten | 300 | none | The matrix of traces on three strands, on which the programs rest |
| [`rem:color-pairing-binding`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/color-pairing-binding.md) | 142 | Speculations | 0 | none | A reading without a user |
| [`rem:atomic-nf-witness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/atomic-nf-witness.md) | 53 | Speculations | 0 | none | A note that goes with the numerical atoms |

### Atomic Braid Mass: Discrete Symmetries and CPT Closure

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:atomic-braid-mass-crossing-locality-cpt-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/atomic-braid-mass-crossing-locality-cpt-intro.md) | 243 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`conj:c-from-color-flavor-swap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/c-from-color-flavor-swap.md) | 809 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:type-b-fold-not-parity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/type-b-fold-not-parity.md) | 703 | Shorten | 180 | none | Folding the strands is not parity; a negative worth keeping |
| [`prop:bar-involution-plancherel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bar-involution-plancherel.md) | 319 | Merge | 40 | none | into [`prop:hecke-weight-trace-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-weight-trace-charge-symmetric.md); q and its inverse give the same block weights |
| [`prop:mirror-baseline-cancellation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/mirror-baseline-cancellation.md) | 453 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`prop:isovector-chiral-residue`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isovector-chiral-residue.md) | 386 | Speculations | 0 | none | The isovector part of binding, under an identification |
| [`rem:soft-confinement-at-q0`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/soft-confinement-at-q0.md) | 131 | Speculations | 0 | none | A reading without a user |
| [`tbl:soft-confinement-at-q0-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/soft-confinement-at-q0-table-data.md) | 80 | Speculations | 0 | none | A reading without a user |

### Per-Nucleon Channel Decomposition, Spectator Normalisation, and Parity Dispatch

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:branching-qvalue-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/branching-qvalue-intro.md) | 207 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`def:per-nucleon-channel-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/per-nucleon-channel-decomposition.md) | 71 | Speculations | 0 | 3 | The decay energy as a product over channels, and which of three formulas is used |
| [`ex:per-nucleon-channel-decomposition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/per-nucleon-channel-decomposition-example.md) | 282 | Speculations | 0 | none | The decay energy as a product over channels, and which of three formulas is used |
| [`rem:per-nucleon-channel-decomposition-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/per-nucleon-channel-decomposition-remark.md) | 91 | Speculations | 0 | none | The decay energy as a product over channels, and which of three formulas is used |
| [`def:spectator-normalization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/spectator-normalization.md) | 79 | Speculations | 0 | 1 | The decay energy as a product over channels, and which of three formulas is used |
| [`rem:spectator-normalization-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/spectator-normalization-remark.md) | 77 | Speculations | 0 | none | The decay energy as a product over channels, and which of three formulas is used |
| [`thm:parity-regime-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/parity-regime-selection.md) | 395 | Speculations | 0 | 2 | The decay energy as a product over channels, and which of three formulas is used |
| [`rem:parity-regime-dispatch`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/parity-regime-dispatch.md) | 350 | Speculations | 0 | none | The decay energy as a product over channels, and which of three formulas is used |
| [`lem:quasi-spin-seniority-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/quasi-spin-seniority-energy.md) | 513 | MathlibContrib | 0 | 3 | Pairs, seniority and Casimir operators over any ring; general |
| [`prop:quasi-spin-pairing-gap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/quasi-spin-pairing-gap.md) | 464 | MathlibContrib | 0 | 3 | Pairs, seniority and Casimir operators over any ring; general |
| [`thm:lipkin-nogami-shared-core-qbeta-qalpha`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha.md) | 1075 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:lipkin-nogami-shared-core-qbeta-qalpha`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md) | 308 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`conj:deformed-level-pairing-shell`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/deformed-level-pairing-shell-conjecture.md) | 579 | Speculations | 0 | none | Conjecture, stays open there |

### Level Filling, Isovector Pairs, and Isospin Counting

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-level-filling-pairs-isospin`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-level-filling-pairs-isospin.md) | 194 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:level-filling-symmetry-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/level-filling-symmetry-energy.md) | 508 | Speculations | 0 | 1 | One term of a nuclear mass formula; no claim needs it |
| [`prop:wigner-term-range-active-orbitals`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/wigner-term-range-active-orbitals.md) | 576 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`prop:isovector-pairing-isospin-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isovector-pairing-isospin-energy.md) | 564 | MathlibContrib | 0 | 1 | Pairs, seniority and Casimir operators over any ring; general |
| [`prop:most-frequent-isospin`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/most-frequent-isospin.md) | 430 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`prop:log-count-of-isospin-states`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/log-count-of-isospin-states.md) | 356 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`thm:nuclear-pairing-odd-even-staggering-and-bcs-gap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-pairing-odd-even-staggering-and-bcs-gap.md) | 1199 | Speculations | 0 | none | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`rem:nuclear-pairing-odd-even-staggering-and-bcs-gap-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-pairing-odd-even-staggering-and-bcs-gap-comparison.md) | 455 | Recycle Bin | 0 | none | Numerical comparison of a statement that leaves |

### Mean Crossings, Mirror Traces and Colour

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-crossings-mirrors-and-colour`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-crossings-mirrors-and-colour.md) | 151 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:averaged-crossing-is-not-a-braid`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/averaged-crossing-is-not-a-braid.md) | 473 | Shorten | 200 | none | The mean of a crossing and its inverse is no braid; a negative worth keeping |
| [`prop:two-nucleon-trace-mirror`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/two-nucleon-trace-mirror.md) | 951 | Shorten | 300 | none | Two nucleons, and the mirror that exchanges protons with neutrons |
| [`prop:colour-factor-of-borromean-core`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/colour-factor-of-borromean-core.md) | 670 | Shorten | 250 | none | Colour multiplies proton and neutron by the same number |

### What Braids and Chains Allow in the Nuclear Energy

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-limits-from-braids-and-chains`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-limits-from-braids-and-chains.md) | 144 | Shorten | 120 | none | Section opening |
| [`prop:charge-phase-breaks-braid-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/charge-phase-breaks-braid-relation.md) | 587 | Shorten | 200 | none | An electric phase on a crossing breaks the braid relation; a negative worth keeping |
| [`prop:chain-cumulants-no-surface-term`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/chain-cumulants-no-surface-term.md) | 991 | Shorten | 300 | none | A chain of crossings has no surface energy; a negative worth keeping |
| [`prop:odd-even-difference-misses-parity-term`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/odd-even-difference-misses-parity-term.md) | 569 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`prop:symmetric-antisymmetric-weight-gap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/symmetric-antisymmetric-weight-gap.md) | 423 | MathlibContrib | 0 | none | An identity for the block weights on three strands; general |

### Words of Photon Vertices and the Spin of One Strand

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-words-of-photon-vertices`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-words-of-photon-vertices.md) | 153 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:lepton-pair-word-reduces-to-four-crossings`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lepton-pair-word-reduces-to-four-crossings.md) | 547 | Speculations | 0 | none | A word for a pair of leptons |
| [`prop:block-determinants-see-only-the-writhe`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/block-determinants-see-only-the-writhe.md) | 594 | Shorten | 250 | none | The determinant of a block sees only the sum of the signs |
| [`prop:junction-words-order-the-isospin-channels`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/junction-words-order-the-isospin-channels.md) | 846 | Shorten | 280 | none | Which isospin a word on six strands prefers |
| [`prop:strand-spin-on-the-mixed-block`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/strand-spin-on-the-mixed-block.md) | 792 | Speculations | 0 | none | A statement on sectors that no claim needs |

### The Nucleon Sectors: Added Strands, Isospin, and Counting

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-nucleon-sectors-strands-and-counting`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-nucleon-sectors-strands-and-counting.md) | 132 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:added-strand-keeps-the-sector-ratio`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/added-strand-keeps-the-sector-ratio.md) | 720 | Speculations | 0 | 1 | A statement on sectors that no claim needs |
| [`prop:isospin-loop-on-the-nucleon-sectors`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isospin-loop-on-the-nucleon-sectors.md) | 739 | Speculations | 0 | none | A statement on sectors that no claim needs |
| [`prop:twelve-quarks-fill-the-lowest-level`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/twelve-quarks-fill-the-lowest-level.md) | 486 | Shorten | 200 | none | Twelve quarks, which are four nucleons, fill the lowest level |

### Coulomb Energy, Mirror Nuclei, and the Tensor Force

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-coulomb-isospin-tensor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-coulomb-isospin-tensor.md) | 177 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:quark-charge-pairs-isobaric-line`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/quark-charge-pairs-isobaric-line.md) | 564 | Speculations | 0 | 1 | Electrostatic identities for nuclei; no claim needs them |
| [`prop:mirror-splitting-of-a-pair-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/mirror-splitting-of-a-pair-energy.md) | 561 | Speculations | 0 | none | Electrostatic identities for nuclei; no claim needs them |
| [`prop:charged-shells-shape-factor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/charged-shells-shape-factor.md) | 376 | Speculations | 0 | none | Electrostatic identities for nuclei; no claim needs them |
| [`prop:tensor-force-misses-spin-singlet`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tensor-force-misses-spin-singlet.md) | 451 | Shorten | 130 | none | The tensor force vanishes in the spin singlet |

### Traces of Braid Operators and Isospin

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-traces-and-isospin-weights`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-traces-and-isospin-weights.md) | 183 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:jucys-murphy-power-sums-casimir`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/jucys-murphy-power-sums-casimir.md) | 476 | MathlibContrib | 0 | none | Contents of Young diagrams and their sums; general |
| [`prop:tower-trace-weights-quantum-dimensions`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tower-trace-weights-quantum-dimensions.md) | 718 | MathlibContrib | 0 | none | Weights of a trace on a tower; general |
| [`prop:two-block-full-twist-mirror`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/two-block-full-twist-mirror.md) | 1052 | Merge | 80 | 1 | into [`prop:two-nucleon-trace-mirror`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/two-nucleon-trace-mirror.md); with the full turn of each |

### The q-Hankel Transform on a Lattice

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-q-hankel-lattice-transform`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-q-hankel-lattice-transform.md) | 201 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:lattice-jacobi-window-identity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/lattice-jacobi-window-identity.md) | 273 | MathlibContrib | 0 | 1 | The q-Hankel transform; general |
| [`prop:q-hankel-kernel-orthogonality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-hankel-kernel-orthogonality.md) | 1006 | MathlibContrib | 0 | 1 | The q-Hankel transform; general |
| [`prop:q-hankel-inversion-plancherel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-hankel-inversion-plancherel.md) | 358 | MathlibContrib | 0 | none | The q-Hankel transform; general |

### Frobenius Positivity Filtering, Seniority Preformation, and Prolate $Q_\alpha$ Tunneling

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:frobenius-positivity-seniority-qalpha-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/frobenius-positivity-seniority-qalpha-intro.md) | 358 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:frobenius-positivity-filter`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/frobenius-positivity-filter.md) | 379 | Speculations | 0 | none | The decay energy as a product over channels, and which of three formulas is used |
| [`rem:frobenius-positivity-filter-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/frobenius-positivity-filter-context.md) | 101 | Speculations | 0 | none | The decay energy as a product over channels, and which of three formulas is used |
| [`rem:categorical-quantity-map`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/categorical-quantity-map.md) | 104 | Speculations | 0 | none | A reading without a user |
| [`rem:b3-local-minimum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/b3-local-minimum.md) | 175 | Speculations | 0 | none | A note on the semidefinite program that no result uses |
| [`prop:seniority-alpha-preformation-and-qalpha-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/seniority-alpha-preformation-and-qalpha-split.md) | 949 | Speculations | 0 | 6 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:coherent-pair-overlap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/coherent-pair-overlap.md) | 406 | MathlibContrib | 0 | none | Pairs, seniority and Casimir operators over any ring; general |
| [`prop:alpha-q-value-isospin-blind`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/alpha-q-value-isospin-blind.md) | 294 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`thm:radial-star-self-consistent-qalpha-and-prolate-wkb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/radial-star-self-consistent-qalpha-and-prolate-wkb.md) | 1722 | Speculations | 0 | 6 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:prolate-fcc-quadrupole-wkb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/prolate-fcc-quadrupole-wkb.md) | 130 | Speculations | 0 | 2 | Conjecture, stays open there |

### Few-Body Halo Geometry, Simplicial Regime Boundaries, and Davies–Nix Droplet Slopes

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:alpha-halo-simplicial-droplet-slopes-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/alpha-halo-simplicial-droplet-slopes-intro.md) | 441 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:alpha-cluster-dumbbell-and-halo-geometry`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/alpha-cluster-dumbbell-and-halo-geometry.md) | 1711 | Speculations | 0 | 3 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:tetrahedral-simplicial-network-saturation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tetrahedral-simplicial-network-saturation.md) | 2026 | Shorten | 700 | 5 | Claim 32 needs it; the bonds of a nucleus as a tetrahedral network |
| [`prop:fcc-tetrahedron-two-proton-sites`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fcc-tetrahedron-two-proton-sites.md) | 268 | MathlibContrib | 0 | 1 | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`prop:four-states-on-every-close-packing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/four-states-on-every-close-packing.md) | 424 | MathlibContrib | 0 | 1 | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`prop:straight-contacts-force-fcc`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/straight-contacts-force-fcc.md) | 775 | MathlibContrib | 0 | 1 | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`prop:borromean-point-reflection-fcc`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/borromean-point-reflection-fcc.md) | 626 | MathlibContrib | 0 | none | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`prop:simplicial-jm4-topological-regime-boundary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/simplicial-jm4-topological-regime-boundary.md) | 1330 | Speculations | 0 | 3 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`thm:droplet-isobaric-and-davies-nix-slope-laws`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/droplet-isobaric-and-davies-nix-slope-laws.md) | 1406 | Speculations | 0 | 2 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:droplet-isobaric-and-davies-nix-slope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/droplet-isobaric-and-davies-nix-slope.md) | 135 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:binding-per-nucleon-single-maximum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/binding-per-nucleon-single-maximum.md) | 284 | Speculations | 0 | 1 | One term of a nuclear mass formula; no claim needs it |
| [`prop:isobaric-line-with-wigner-term`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isobaric-line-with-wigner-term.md) | 407 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`prop:polar-cap-hexadecapole-sign`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/polar-cap-hexadecapole-sign.md) | 261 | Speculations | 0 | none | One term of a nuclear mass formula; no claim needs it |
| [`thm:unified-2548-nuclide-topological-atlas-weld`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/unified-2548-nuclide-topological-atlas-weld.md) | 1505 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:unified-2548-nuclide-topological-atlas-weld`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/unified-2548-nuclide-topological-atlas-weld-conjecture.md) | 406 | Speculations | 0 | none | Conjecture, stays open there |

### Counting Cells and Shells of the FCC Lattice

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-fcc-cells-and-shells`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-fcc-cells-and-shells.md) | 337 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:fcc-up-tetrahedra-count`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fcc-up-tetrahedra-count.md) | 350 | MathlibContrib | 0 | 1 | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`prop:fcc-octahedral-holes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fcc-octahedral-holes.md) | 494 | MathlibContrib | 0 | 1 | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`prop:closed-layer-edge-classes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/closed-layer-edge-classes.md) | 1073 | MathlibContrib | 0 | none | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`prop:closed-shell-mean-index`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/closed-shell-mean-index.md) | 360 | MathlibContrib | 0 | none | The face-centred cubic lattice: counts, holes, layers and sums; general |
| [`def:uniform-sphere-fcc-charge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/uniform-sphere-fcc-charge.md) | 181 | Speculations | 0 | 1 | A second model of the charge, for comparison |
| [`prop:uniform-ball-against-separated-charges`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/uniform-ball-against-separated-charges.md) | 300 | Speculations | 0 | none | A second model of the charge, for comparison |

### Pair Production and Anyon Collapse

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-pair-production-anyon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-pair-production-anyon.md) | 252 | Shorten | 120 | none | Section opening |
| [`prop:gamma-gamma-two-nucleon-tower-vertex`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gamma-gamma-two-nucleon-tower-vertex.md) | 1062 | Shorten | 350 | 1 | What pairs of photons can make on many strands |
| [`rem:gamma-gamma-two-nucleon-tower-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gamma-gamma-two-nucleon-tower-scope.md) | 598 | Merge | 80 | none | into [`prop:gamma-gamma-two-nucleon-tower-vertex`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/gamma-gamma-two-nucleon-tower-vertex.md); what it leaves open |
| [`prop:nine-strand-conditional-discharge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nine-strand-conditional-discharge.md) | 2519 | Speculations | 0 | none | A discharge of conditions on nine strands; no claim needs it |
| [`rem:nine-strand-conditional-discharge-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nine-strand-conditional-discharge-comparison.md) | 135 | Recycle Bin | 0 | 1 | Numerical comparison of a statement that leaves |
| [`prop:hecke-braid-generators-generate`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-braid-generators-generate.md) | 240 | MathlibContrib | 0 | 1 | The crossings generate the Hecke algebra; general |
| [`conj:hecke-anyonic-aether`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-anyonic-substrate.md) | 220 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:root-of-unity-mtc-truncation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/root-of-unity-mtc-truncation.md) | 462 | Shorten | 200 | none | At a root of unity only finitely many blocks remain |
| [`rem:root-of-unity-anyon-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/root-of-unity-anyon-reading.md) | 130 | Speculations | 0 | 1 | Goes with its conjecture on anyons |
| [`rem:anyon-observation-collapse`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/anyon-observation-collapse.md) | 214 | Speculations | 0 | none | Goes with its conjecture on anyons |

### The Canonical Binding Lagrangian, Tetrahedral Mirror Framing, and Two-Row Isobaric Parabolas

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-beta-stability-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/intro-beta-stability-closure.md) | 254 | Shorten | 120 | none | Section opening |
| [`def:skein-binding-lagrangian`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/skein-binding-lagrangian.md) | 583 | Shorten | 350 | 3 (2 needed) | Claim 32 needs it; the binding energy |
| [`rem:skein-binding-lagrangian-derivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/skein-binding-lagrangian-derivation.md) | 276 | Merge | 40 | none | into [`def:skein-binding-lagrangian`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/skein-binding-lagrangian.md); its link to the action |
| [`prop:beta-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/beta-stability.md) | 928 | Shorten | 450 | 5 (1 needed) | Claim 32 needs it; the line of stable nuclei, under an assumed shape |
| [`rem:beta-stability-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/beta-stability-interpretation.md) | 224 | Merge | 40 | none | into [`prop:beta-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/beta-stability.md); its reading |
| [`prop:coulomb-asymmetry-factors-not-hook-products`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/coulomb-asymmetry-factors-not-hook-products.md) | 446 | Speculations | 0 | 1 | How sensitive the line of stability is to q |
| [`prop:neutron-excess-raises-q-sensitivity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/neutron-excess-raises-q-sensitivity.md) | 647 | Speculations | 0 | none | How sensitive the line of stability is to q |
| [`prop:chiral-holonomy-charge-symmetry`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/chiral-holonomy-charge-symmetry.md) | 516 | Merge | 60 | 1 | into [`prop:hecke-weight-trace-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-weight-trace-charge-symmetric.md); the same for three strands and for averaged crossings |
| [`prop:colour-averaged-crossing-is-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/colour-averaged-crossing-is-charge-symmetric.md) | 470 | Merge | 60 | none | into [`prop:hecke-weight-trace-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-weight-trace-charge-symmetric.md); the same for three strands and for averaged crossings |
| [`rem:nucleon-charm-and-virial-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nucleon-charm-and-virial-scope.md) | 235 | Merge | 20 | none | into [`prop:hecke-weight-trace-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-weight-trace-charge-symmetric.md); its reading |
| [`rem:chiral-holonomy-charge-symmetry`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/chiral-holonomy-charge-symmetry-remark.md) | 163 | Merge | 20 | none | into [`prop:hecke-weight-trace-charge-symmetric`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hecke-weight-trace-charge-symmetric.md); its reading |
| [`prop:level-3a-two-row-isobaric-parabola`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/level-3a-two-row-isobaric-parabola.md) | 1581 | Speculations | 0 | 7 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`prop:integer-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/integer-stability.md) | 670 | Merge | 120 | 1 | into [`prop:beta-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/beta-stability.md); in whole numbers |

### Extensive Color-Tube Channels, Exact $B^{**}$ Difference Laws, and Isobaric Rearrangement

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:color-tube-bstarstar-isobaric-rearrangement-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/color-tube-bstarstar-isobaric-rearrangement-intro.md) | 198 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`thm:color-tube-extensive-channel-and-spectral-pair-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/color-tube-extensive-channel-and-spectral-pair-weight.md) | 1597 | Speculations | 0 | 1 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:inter-nucleon-color-tube`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/inter-nucleon-color-tube.md) | 191 | Speculations | 0 | none | Conjecture, stays open there |
| [`thm:bstarstar-exact-difference-laws`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bstarstar-exact-difference-laws.md) | 1692 | Speculations | 0 | none | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`thm:isobaric-perturbation-wigner-and-atomic-rearrangement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isobaric-perturbation-wigner-and-atomic-rearrangement.md) | 1508 | Speculations | 0 | 2 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:isobaric-qbeta-wigner-tfs`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/isobaric-qbeta-wigner-tfs-conjecture.md) | 252 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/shared-cluster-octupole-alpha-and-spin-projected-beta.md) | 1417 | Speculations | 0 | 2 | Many algebraic identities for one nuclear mass formula; no claim needs them |
| [`conj:shared-cluster-octupole-alpha-and-gm-qbeta`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/shared-cluster-octupole-alpha-and-gm-qbeta-conjecture.md) | 348 | Speculations | 0 | none | Conjecture, stays open there |
| [`def:nuclear-length-unit`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-length-unit.md) | 62 | Keep | 62 | none | The unit of length of the production model |
| [`thm:fcc-simplicial-dihedral-closure-and-geometric-ratios`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/fcc-simplicial-dihedral-closure-and-geometric-ratios.md) | 551 | Speculations | 0 | none | Many algebraic identities for one nuclear mass formula; no claim needs them |

### Varying Euler Characteristic, Mirror Bundle, and Geometric Universality

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:varying-euler`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/varying-euler-intro.md) | 207 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:hyperelliptic-z5-classification-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/hyperelliptic-z5-classification-interpretation.md) | 294 | Speculations | 0 | none | A note on covers of Bring's surface without a user here |
| [`rem:bring-z5-descent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/bring-z5-descent.md) | 137 | Speculations | 0 | none | A note on covers of Bring's surface without a user here |
| [`rem:x5-bring-prym-jacobian`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/x5-bring-prym-jacobian.md) | 176 | Speculations | 0 | none | A note on covers of Bring's surface without a user here |
| [`rem:u1-phase-tube`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/u1-phase-tube.md) | 232 | Shorten | 80 | 1 (1 needed) | A phase and the three tubes; a page that theme A needs links it |
| [`rem:branch-phase-mass-tower-witness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/branch-phase-mass-tower-witness.md) | 225 | Speculations | 0 | none | A note on covers of Bring's surface without a user here |
| [`tbl:commutative-crossing-energy-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/commutative-crossing-energy-table2-data.md) | 48 | Recycle Bin | 0 | none | Table of numbers for candidates |
| [`rem:weight-identification-consequences`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/weight-identification-consequences.md) | 265 | Speculations | 0 | none | A note on covers of Bring's surface without a user here |
| [`rem:e-minus-one`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/e-minus-one.md) | 87 | Speculations | 0 | none | A note on covers of Bring's surface without a user here |
| [`conj:q-zero-stokes-region-identification`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-zero-stokes-region-identification.md) | 236 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:tetrahedron-edge-q-weyl-bridge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tetrahedron-edge-q-weyl-bridge.md) | 1363 | MathlibContrib | 0 | none | Quantum gluing of tetrahedra; general |
| [`rem:tetrahedron-compact-vs-noncompact-duality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tetrahedron-compact-vs-noncompact-duality.md) | 452 | Speculations | 0 | none | A note on covers of Bring's surface without a user here |
| [`prose:outro-particle-interactions`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/outro-particle-interactions.md) | 243 | Recycle Bin | 0 | none | Chapter closing; the opening says it |

## Literature checked

Not applicable. This is an editorial assessment and derives nothing.
