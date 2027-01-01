# Chapter "Physical Observations": a proposal for each block

Status: proposal for the owner. No page is moved, changed or retired by this document.

| | Now | After |
|---|---|---|
| Blocks, with their proofs | 430 | 56 |
| Propositions, theorems and lemmas | 35 | 9 |
| Words | 138,595 | about 11,000 |

Most of this chapter is not results but remarks and tables: 166 remarks and 69 tables against 35 results, of which 4 are needed by the claims. Claim 35, that the predictions are compared with experiment and the misses are shown, needs a short chapter and the accuracy table, not both at this length.

**What stays:** what the three calibrations are; the muon relation with what the law of masses gives and leaves open; the open gap between the muon and the proton value of q; the tau relation; the sign of q; the fine-structure constant, the electroweak scale and the life of the neutron with the conjectures they rest on; the line of stable nuclei; the energy of beta decay; and one model of nuclear binding against measurement.

**The negatives stay, in a short form:** the law of masses fixes neither the dressing of the muon nor its word; the symmetry of three generations cannot give the tau relation; two forms of the fine-structure formula exclude one another; one ribbon twist cannot give the magic numbers.

**What leaves for the speculations:** 32 conjectures, each still open; the long comparison remarks, each with the theorem it evaluates; gravity, cosmology, strange stars, crystals and the double slit as readings. **What leaves for the Recycle Bin:** lists of data sets, older tables of masses, and the openings of sections that go.

| Proposal | Blocks | Proofs with them | Words now | Words after |
|---|---|---|---|---|
| Keep | 2 | 0 | 538 | 538 |
| Shorten | 45 | 9 | 19,396 | 8,750 |
| Merge | 25 | 3 | 6,499 | 1,580 |
| MathlibContrib | 9 | 9 | 5,206 | 0 |
| Speculations | 231 | 14 | 91,095 | 0 |
| Recycle Bin | 83 | 0 | 15,861 | 0 |
| **All** | 395 | 35 | 138,595 | 10,868 |

The table counts a proof with its result.

## The model of nuclear binding

**Finding.** The paper has no single model of nuclear binding. `ACCURACY.md` names one baseline, the row `tetrahedral_3d_simplicial`, and lists its premises. Many of the other binding rows are variants of it. The median error that the table gives first, for 2548 nuclei, does not belong to this baseline. It comes from a later configuration (`lipkin-nogami-shared-core-qbeta-qalpha`, called the production arm), whose long theorem the accepted plan for the nuclear chapter sends to the speculations.

These are the premises of the baseline that I found on a page of the paper:

| Premise | Page | Chapter |
|---|---|---|
| How many strands a nucleon gives to its bonds | `conj:three-strand-port-cap` | Nuclear interactions |
| The unit of energy of a pair | `def:linear-spectral-measure` | Nuclear interactions |
| The share of a bond is one half | `conj:bond-share-is-contact-count` | this one |
| The energy of the shells | `conj:folded-yukawa-shell-term` | this one |
| The strong part is the same for a nucleus and its mirror | `conj:strong-charge-symmetric` | Nuclear interactions |
| Where the charge sits | `def:site-packed-charge` | Nuclear interactions |

The table lists three more: how the isospin energy is read, the Casimir operator of four states, and the sign for odd-odd nuclei with equal numbers.

**The share of a bond is given by at least six rules** in this chapter and the nuclear one: one half; one half inside and the Markov weight at the surface; the same with 1/[2] inside; 1/[2]² ; 2/[2]²; and a power of the Markov weight. A budget of three per nucleon gives one more. In addition the introduction names its own choice, N44, where each neighbouring cell multiplies the share; that is not the rule of the baseline.

**Proposal.** One page, "The model of nuclear binding", in the nuclear chapter. It states the baseline with its premises, says that each is a choice or an open conjecture, and names the other rules in one table. The other rules and their propositions go to the speculations.

This corrects two places of the accepted plan for the nuclear chapter. `def:one-cell-edge-share-rule` and `def:one-nuclear-density` are not premises of the baseline; they would go with the other rules. `conj:strong-charge-symmetric` is one; it would get a line on the page.

## The identifications that rest on long theorems

Six of the long theorems of the nuclear chapter were waiting for this one. Four carry an identification here (the unitarity triangle, the Higgs pole, the split of the diquark, the Cabibbo angle) and two carry a conjecture (the split of neutron and proton, the radiative shift of beta decay). No claim needs them. I propose that each goes to the speculations together with its theorem. The electroweak scale stays, because it needs no such theorem.

Some rows of the accuracy table rest on them. Those rows stay in the table, and their links change to the speculative volume.

## How to read the table

- *Words* counts a block with its proof. *After* is a target, not a finished text. For a merge it is what the other page gains.
- *Used by* counts the definitions, results and conjectures anywhere in the paper that use or link the block. "Needed" are those that the 35 claims or the five themes need.
- A proof goes where its result goes. For *Keep*, the proof is unchanged.
- *Speculations* is `folio/speculative-open-problems`. *MathlibContrib* is the package of general Lean results; a proposal for it says what fits there, not that the Lean is ready.
- I read the opening statement of each block, most of the pages on binding in full, and not the full proofs. Accuracy played no role.

## What must be settled before anything moves

- **Conjectures.** `conj:higgs-t28`, `conj:layer-spacing-law`, `conj:edge-share-markov-power-uncapped`, `conj:closed-edge-carries-turnback`, `conj:bond-share-is-projector-trace`, `conj:bond-energy-counts-both-ends`, `conj:quartet-bonds-close-loop`, `conj:closes-only-on-zero-weight`, `conj:coulomb-cell-fibre-steps`, `conj:heavy-quark-yukawa-boundary-locks`, `conj:chiral-light-quark-mass-laws`, `conj:nine-strand-saddle-factorises`, `conj:weyl-balanced-finite-qdilog-scale`, `conj:nine-strand-electron-anchor`, `conj:per-nucleon-port-budget`, `conj:hbar-derivative-reading`, `conj:weak-amplitude-weight-trace`, `conj:gibbs-vertex-state`, `conj:cottingham-np-split`, `conj:baryon-number-superselection`, `conj:ruled-trace-deuteron-bond`, `conj:deuteron-counit-skein-binding`, `conj:seifert-gram-jacobian`, `conj:beta-transfer-matrix-per-quark-scale`, `conj:fcc-gamow-teller-halflife-selection`, `conj:inner-gamma-w-radiative-box-beta-shift`, `conj:lamb-self-energy-real-state`, `conj:lamb-higher-order-terms`, `conj:substrate-parameter-locality`, `conj:n-v-leading-order-derivation`, `conj:magic-numbers-from-q`, `conj:q-plancherel-asymptotic-skeleton` would go to the speculative volume and stay open there. I have not checked that each has its bean.
- **The electron on the hydrogen page.** `ex:hydrogen-knot-structure` draws the electron as the trefoil. The owner's ruling is the word σ₀σ₁σ₀, whose closure is the Hopf link. The shortened text has to use it.
- **Words that claim too much.** `rem:feynman-qou-comparison` says that binding is derived without a fitted parameter, while the accuracy table marks the binding rows as selected. `rem:aether-consistency-window` says that three measurements "point to the same q"; its table gives the three values and their errors, and the text should say how well they agree.
- **Comparisons whose chapter I have not read.** The remarks that compare a theorem of another chapter go where that theorem goes.
- **New on main since I made the list:** `prop:weak-axial-cabibbo-consequences` (shorten, with its conjecture, which stays), `prop:beta-step-scale-additivity` and `prop:weyl-balanced-mode-bar-even` (each goes with its conjecture). They are not in the counts above. Other pages of this chapter were edited on main as well; nothing moves before they are read again.
- **Links to change** in pages that stay, or whose chapter I have not read yet:
  - `conj:higgs-t28`, used by `def:wz-carrier-fibre-surface-mass`
  - `conj:edge-share-markov-power-uncapped`, used by `prop:edge-share-closed-tetrahedron`
  - `prop:normaliser-at-the-two-roots`, used by `prop:normaliser-power-from-mass-relations`
  - `rem:hbar-square-cone-jackson`, used by `prop:muon-cone-bloch-mass`
  - `rem:cone-nonabelian-stokes`, used by `def:vacuum-volume-scale`
  - `ident:borromean-diquark-quadrupole-split`, used by `thm:post-landing-sm-class-discharges`
  - `rem:local-aether-q-comparison`, used by `prop:local-aether-q`
  - `rem:pair-creation-energy`, used by `prop:crossing-energy-pair-cancellation`
  - `rem:algebraic-gns-completion`, used by `prop:algebraic-gns-embedding`
  - `tbl:centered-hecke-variance-positive-table-data`, used by `prop:centered-hecke-variance-positive`
  - `rem:brane-tower-q-laplacian-decay-comparison`, used by `prop:brane-tower-q-laplacian-decay`
  - `rem:core-valence-koszul-hybridization-and-bond-angles-comparison`, used by `conj:h2s-angle-s3-braid-holonomy`

## The proposals

### The Aether Consistency Window

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:observations-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/observations-intro.md) | 315 | Shorten | 200 | none | One opening for the shorter chapter |
| [`prose:observations-chapter-thread`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/observations-chapter-thread.md) | 212 | Merge | 40 | none | into [`sec:observations-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/observations-intro.md); the order of the sections |
| [`sec:aether-consistency-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/aether-consistency-intro.md) | 359 | Shorten | 100 | none | Section opening |
| [`rem:einstein-aether`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/einstein-ether-substrate.md) | 515 | Shorten | 120 | none | What Einstein meant by the relativistic ether, as external history |
| [`rem:aether-consistency-window`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-consistency-window.md) | 133 | Shorten | 100 | none | Several measurements each give a range for q; the text should say how well they agree, and not only that they overlap |
| [`rem:aether-consistency-window-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-consistency-window-interpretation.md) | 205 | Merge | 60 | none | into [`rem:aether-consistency-window`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-consistency-window.md); what the comparison tests, without the part on cosmology |
| [`tbl:substrate-consistency-window-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-consistency-window-table4-data.md) | 42 | Recycle Bin | 0 | none | Table of numbers; its rows are in the accuracy table or in the table that stays |
| [`tbl:substrate-consistency-window-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-consistency-window-table3-data.md) | 282 | Recycle Bin | 0 | none | Table of numbers; its rows are in the accuracy table or in the table that stays |
| [`tbl:substrate-consistency-window-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-consistency-window-table2-data.md) | 160 | Recycle Bin | 0 | none | Table of numbers; its rows are in the accuracy table or in the table that stays |
| [`tbl:substrate-consistency-window-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-consistency-window-table1-data.md) | 169 | Shorten | 130 | none | The values of q from each measurement, one table instead of four |
| [`rem:three-calibration-discipline`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/three-calibration-discipline-remark.md) | 368 | Merge | 60 | none | into [`rem:epistemic-status-of-calibrations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/epistemic-status-of-calibrations.md); that each step is homogeneous in the three inputs |
| [`rem:three-calibration-discipline-discussion`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/three-calibration-discipline-discussion.md) | 654 | Merge | 60 | none | into [`rem:epistemic-status-of-calibrations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/epistemic-status-of-calibrations.md); that each step is homogeneous in the three inputs |

### Particle Identification Conjectures

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:particle-conjectures-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/particle-conjectures-intro.md) | 152 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`conj:higgs-t28`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/higgs-t28.md) | 1051 | Speculations | 0 | 1 | Conjecture, stays open there |

### Double-slit experiment

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:double-slit-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/double-slit-intro.md) | 161 | Speculations | 0 | none | The double slit: a reading and its pictures, which no result uses |
| [`rem:double-slit-massive-pattern`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/double-slit-massive-pattern.md) | 305 | Speculations | 0 | none | The double slit: a reading and its pictures, which no result uses |
| [`fig:q-double-slit-pattern`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-double-slit-pattern-figure.md) | 75 | Speculations | 0 | none | The double slit: a reading and its pictures, which no result uses |
| [`sim:q-double-slit-pattern`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-double-slit-pattern-sim.md) | 96 | Speculations | 0 | none | The double slit: a reading and its pictures, which no result uses |
| [`rem:double-slit-two-modes`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/double-slit-two-modes.md) | 250 | Speculations | 0 | none | The double slit: a reading and its pictures, which no result uses |
| [`rem:q-deformed-double-slit`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-deformed-double-slit.md) | 252 | Speculations | 0 | none | The double slit: a reading and its pictures, which no result uses |

### Aether Deformation Parameter from Lepton Masses

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:substrate-from-leptons-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-from-leptons-intro.md) | 191 | Shorten | 100 | none | Section opening |
| [`rem:epistemic-status-of-calibrations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/epistemic-status-of-calibrations.md) | 1013 | Shorten | 450 | none | Claims 34, 35 need it; what each calibration is, and what it is not |
| [`rem:mu-p-residual-two-readings`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mu-p-residual-two-readings.md) | 1830 | Shorten | 600 | none | The gap between the muon and the proton value of q, kept as an open miss |
| [`rem:skein-mass-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/skein-mass-relation.md) | 254 | Merge | 40 | none | into [`rem:epistemic-status-of-calibrations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/epistemic-status-of-calibrations.md); the relation behind both |
| [`rem:knot-volumes-verification`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/knot-volumes-verification.md) | 165 | Recycle Bin | 0 | none | A numerical check of known volumes |
| [`tbl:knot-volumes-verification-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/knot-volumes-verification-table2-data.md) | 74 | Recycle Bin | 0 | none | A numerical check of known volumes |
| [`tbl:knot-volumes-verification-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/knot-volumes-verification-table1-data.md) | 155 | Recycle Bin | 0 | none | A numerical check of known volumes |
| [`rem:building-block-knots`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots.md) | 536 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |
| [`tbl:building-block-knots-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots-table1-data.md) | 399 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |
| [`tbl:building-block-knots-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots-table2-data.md) | 58 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |
| [`tbl:building-block-knots-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots-table3-data.md) | 177 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |
| [`tbl:building-block-knots-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots-table4-data.md) | 146 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |
| [`tbl:building-block-knots-table5-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots-table5-data.md) | 44 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |
| [`tbl:building-block-knots-table6-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots-table6-data.md) | 53 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |
| [`tbl:building-block-knots-table7-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/building-block-knots-table7-data.md) | 240 | Recycle Bin | 0 | none | Repeats the dictionary of particle words, which has its own chapter |

### Mass predictions: methodology and validation

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:mass-predictions-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-predictions-intro.md) | 197 | Shorten | 120 | none | Section opening: how a prediction is compared |
| [`rem:neutron-prediction-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-prediction-comparison.md) | 225 | Shorten | 150 | none | The line of stable nuclei against the observed one, with its misses |
| [`rem:elliptic-stability-locus`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/elliptic-stability-locus.md) | 1441 | Speculations | 0 | none | The line of stability as an elliptic curve; a reading without a user |
| [`rem:neutron-prediction-comparison-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-prediction-comparison-interpretation.md) | 72 | Merge | 40 | none | into [`rem:neutron-prediction-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-prediction-comparison.md); where it misses |
| [`tbl:neutron-prediction-comparison-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-prediction-comparison-table-data.md) | 149 | Merge | 60 | none | into [`rem:neutron-prediction-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-prediction-comparison.md); the count of elements by size of the miss |
| [`rem:stability-cubic-plot`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/stability-cubic-plot.md) | 166 | Speculations | 0 | none | Pictures and ranges of the stability line that no result uses |
| [`tbl:stability-cubic-plot-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/stability-cubic-plot-table-data.md) | 197 | Speculations | 0 | none | Pictures and ranges of the stability line that no result uses |
| [`rem:q-stability-ranges`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-stability-ranges.md) | 127 | Speculations | 0 | none | Pictures and ranges of the stability line that no result uses |
| [`tbl:q-stability-ranges-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-stability-ranges-table-data.md) | 118 | Speculations | 0 | none | Pictures and ranges of the stability line that no result uses |
| [`rem:mass-ratio-predictions`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-ratio-predictions.md) | 56 | Recycle Bin | 0 | none | Repeats the mass identity |
| [`sec:mass-predictions-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-predictions-data.md) | 109 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`rem:mass-comparison-table`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-comparison-table.md) | 924 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-comparison-table-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-comparison-table-table4-data.md) | 124 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-comparison-table-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-comparison-table-table3-data.md) | 151 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-comparison-table-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-comparison-table-table2-data.md) | 162 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-comparison-table-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-comparison-table-table1-data.md) | 151 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`rem:atom-mass-full-hecke`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/atom-mass-full-hecke.md) | 384 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:atom-mass-full-hecke-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/atom-mass-full-hecke-table-data.md) | 215 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |

### Conditional hypotheses: Pauli fold ladder and FCC Coulomb geometry

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:conditional-hypotheses-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/conditional-hypotheses-intro.md) | 240 | Shorten | 200 | none | Opens the one page on the model of nuclear binding: its choices, and which rows use them |
| [`conj:layer-spacing-law`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/layer-spacing-law.md) | 495 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`rem:fold-level-ladder-how-it-fits`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fold-level-ladder-how-it-fits.md) | 484 | Speculations | 0 | none | Goes with the conjecture on the spacing of layers |
| [`conj:edge-share-markov-power-uncapped`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/edge-share-markov-power-uncapped.md) | 136 | Speculations | 0 | 1 | Conjecture on the share of a bond, stays open there |
| [`conj:closed-edge-carries-turnback`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/closed-edge-carries-turnback.md) | 202 | Speculations | 0 | 1 | Conjecture on the share of a bond, stays open there |
| [`conj:bond-share-is-projector-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bond-share-is-projector-trace.md) | 188 | Speculations | 0 | 3 | Conjecture on the share of a bond, stays open there |
| [`prop:projector-share-port-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/projector-share-port-bound.md) | 291 | Speculations | 0 | 2 | Goes with its conjecture on the share of a bond |
| [`conj:bond-energy-counts-both-ends`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bond-energy-counts-both-ends.md) | 168 | Speculations | 0 | 3 | Conjecture on the share of a bond, stays open there |
| [`prop:two-ended-share-half`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/two-ended-share-half.md) | 241 | Speculations | 0 | 1 | Goes with its conjecture on the share of a bond |
| [`prop:quartet-weight-not-port-share`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/quartet-weight-not-port-share.md) | 435 | Speculations | 0 | 1 | Goes with its conjecture on the share of a bond |
| [`def:quartet-cell-term`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/quartet-cell-term.md) | 214 | Speculations | 0 | 3 | Goes with its conjecture on the share of a bond |
| [`conj:quartet-bonds-close-loop`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/quartet-bonds-close-loop.md) | 161 | Speculations | 0 | 3 | Conjecture on the share of a bond, stays open there |
| [`prop:quartet-loop-half`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/quartet-loop-half.md) | 251 | Speculations | 0 | 2 | Goes with its conjecture on the share of a bond |
| [`prop:invariant-cell-empty-or-full`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/invariant-cell-empty-or-full.md) | 191 | MathlibContrib | 0 | 1 | An invariant of the exterior algebra lives in the empty or the full cell; general algebra |
| [`conj:closes-only-on-zero-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/closes-only-on-zero-weight.md) | 154 | Speculations | 0 | 1 | Conjecture on the share of a bond, stays open there |
| [`prop:modular-level-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/modular-level-weight.md) | 250 | Speculations | 0 | none | Levels weighted by the modular operator; no result uses it |
| [`prop:folded-density-radius-law`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/folded-density-radius-law.md) | 448 | MathlibContrib | 0 | 3 | Second moments of folded densities; general, and its use stays as a citation |
| [`prop:yukawa-profile-second-moment`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/yukawa-profile-second-moment.md) | 170 | MathlibContrib | 0 | none | Second moments of folded densities; general, and its use stays as a citation |
| [`def:coulomb-radius-law-h`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/coulomb-radius-law-h.md) | 118 | Speculations | 0 | 1 | Two laws for the charge radius that exclude one another; neither is chosen |
| [`def:coulomb-radius-law-l2`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/coulomb-radius-law-l2.md) | 110 | Speculations | 0 | none | Two laws for the charge radius that exclude one another; neither is chosen |
| [`conj:folded-yukawa-shell-term`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/folded-yukawa-shell-term.md) | 384 | Shorten | 180 | 3 | A choice of the binding model in use, still a conjecture: the energy of its shells |
| [`prop:folded-yukawa-well-volume-and-matching`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/folded-yukawa-well-volume-and-matching.md) | 738 | MathlibContrib | 0 | none | Second moments of folded densities; general, and its use stays as a citation |
| [`prop:bond-fall-off-along-a-line`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bond-fall-off-along-a-line.md) | 782 | MathlibContrib | 0 | 1 | Response of an operator on a finite set of sites; general linear algebra |
| [`prop:bond-layer-and-point-response`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bond-layer-and-point-response.md) | 701 | MathlibContrib | 0 | 1 | Response of an operator on a finite set of sites; general linear algebra |
| [`conj:coulomb-cell-fibre-steps`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/coulomb-cell-fibre-steps.md) | 102 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:fcc-site-sum-ball-limit-conjectures`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fcc-site-sum-ball-limit-conjectures.md) | 260 | Speculations | 0 | none | The lattice sum for the charge energy and its readings |
| [`prop:fcc-charge-pair-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fcc-charge-pair-energy.md) | 715 | MathlibContrib | 0 | none | The lattice Green function between two charges on the face-centred cubic lattice; general |
| [`rem:watson-fcc-thomson-blob-coulomb`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/watson-fcc-thomson-blob-coulomb.md) | 249 | Speculations | 0 | 1 | The lattice sum for the charge energy and its readings |
| [`rem:fcc-discrete-poisson-coulomb`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fcc-discrete-poisson-coulomb.md) | 230 | Speculations | 0 | 1 | The lattice sum for the charge energy and its readings |
| [`prop:mirror-coulomb-error-cancellation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mirror-coulomb-error-cancellation.md) | 519 | MathlibContrib | 0 | 1 | How errors cancel between two mirror systems; inequalities in an ordered ring |

### Conditional hypotheses: electroweak fixed points and nine-strand BBN saddles

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:conditional-hypotheses-ew-nine-strand-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/conditional-hypotheses-ew-nine-strand-intro.md) | 228 | Shorten | 120 | none | Section opening: electroweak numbers and the conjectures behind them |
| [`conj:alpha-em-two-loop-bloch-schwinger`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/alpha-em-two-loop-bloch-schwinger.md) | 194 | Shorten | 190 | 4 | Claim 35 needs it; the two-loop form of the fine-structure constant, still a conjecture |
| [`ident:electroweak-vev-fixed-point`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/electroweak-vev-fixed-point.md) | 224 | Shorten | 150 | 6 | An identification that rows of the accuracy table rest on: the electroweak scale |
| [`rem:electroweak-vev-tree-factor-pointer`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/electroweak-vev-tree-factor-pointer.md) | 224 | Merge | 30 | none | into [`ident:electroweak-vev-fixed-point`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/electroweak-vev-fixed-point.md); that the factor in its first term is a choice |
| [`ident:electroweak-unitarity-triangle-and-weinberg-rg`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/electroweak-unitarity-triangle-conjecture.md) | 337 | Speculations | 0 | none | An identification that rests on a long theorem proposed for the speculations; goes with it |
| [`conj:weak-axial-cabibbo-cayley`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/weak-axial-cabibbo-cayley.md) | 144 | Shorten | 130 | 3 | Conjecture that several rows of the accuracy table rest on; stays open |
| [`conj:heavy-quark-yukawa-boundary-locks`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/heavy-quark-yukawa-boundary-locks.md) | 213 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:heavy-quark-q-clebsch-quantum-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/heavy-quark-q-clebsch-quantum-trace.md) | 257 | Speculations | 0 | none | Goes with its conjecture |
| [`conj:chiral-light-quark-mass-laws`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/chiral-light-quark-mass-laws.md) | 186 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`prop:chiral-mass-laws-content`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/chiral-mass-laws-content.md) | 628 | Speculations | 0 | none | Goes with its conjecture |
| [`conj:neutron-lifetime-weak-bridge`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-lifetime-weak-bridge.md) | 113 | Shorten | 110 | 1 | Conjecture that rows of the accuracy table rest on; stays open |
| [`conj:nine-strand-saddle-factorises`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nine-strand-saddle-factorises.md) | 133 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:nine-strand-hopf-quantum`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nine-strand-hopf-quantum.md) | 173 | Speculations | 0 | none | Goes with its conjecture |
| [`conj:weyl-balanced-finite-qdilog-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/weyl-balanced-finite-qdilog-scale.md) | 56 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:tritium-mirror-coulomb-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/tritium-mirror-coulomb-closure.md) | 403 | Speculations | 0 | none | Tritium and helium-3 under mirror symmetry; a reading and its algebra |
| [`rem:tritium-charge-symmetry-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/tritium-charge-symmetry-reading.md) | 270 | Speculations | 0 | none | Tritium and helium-3 under mirror symmetry; a reading and its algebra |
| [`conj:nine-strand-electron-anchor`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nine-strand-electron-anchor.md) | 64 | Speculations | 0 | none | Conjecture, stays open there |

### Conditional hypotheses: port budgets, weak $\beta$-functionals, and lepton relations

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:conditional-hypotheses-ports-beta-leptons-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/conditional-hypotheses-ports-beta-leptons-intro.md) | 446 | Shorten | 120 | none | Section opening: the lepton relation and the sign of q |
| [`prop:min-rule-largest-local-budget`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/min-rule-largest-local-budget.md) | 232 | Speculations | 0 | 1 | Goes with its conjecture on the share of a bond |
| [`conj:per-nucleon-port-budget`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/per-nucleon-port-budget.md) | 150 | Speculations | 0 | none | Conjecture on the share of a bond, stays open there |
| [`conj:bond-share-is-contact-count`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bond-share-is-contact-count.md) | 421 | Shorten | 130 | none | A choice of the binding model in use: the share of a bond |
| [`conj:hbar-derivative-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hbar-derivative-reading.md) | 262 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:np-split-galois-pairing`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/np-split-galois-pairing.md) | 507 | Speculations | 0 | none | Readings of the split between proton and neutron that no result uses |
| [`rem:np-bound-electron-linking`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/np-bound-electron-linking.md) | 565 | Speculations | 0 | none | Readings of the split between proton and neutron that no result uses |
| [`conj:weak-amplitude-weight-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/weak-amplitude-weight-trace.md) | 257 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:gibbs-vertex-state`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/gibbs-vertex-state.md) | 762 | Speculations | 0 | none | Conjecture, stays open there |
| [`def:em-coupling-form-b-additive`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/em-coupling-form-b-additive.md) | 213 | Shorten | 90 | 1 | The shorter form with one term dropped, a named choice used by a row of the accuracy table |
| [`prop:form-b-two-loop-exclusive`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/form-b-two-loop-exclusive.md) | 262 | Shorten | 200 | 1 | The two forms have no common solution, so they cannot both be right |
| [`def:muon-lepton-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-lepton-relation.md) | 392 | Keep | 392 | 14 (3 needed) | Claim 35 needs it; the muon relation, a choice of the model |
| [`rem:muon-lepton-relation-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-lepton-relation-comparison.md) | 367 | Shorten | 150 | 1 (1 needed) | The miss of the muon relation |
| [`prop:muon-law-and-its-unit`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-law-and-its-unit.md) | 602 | Shorten | 350 | 1 (1 needed) | Claim 35 needs it; what the law of masses gives and what it leaves open |
| [`prop:muon-dressing-not-fixed`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-dressing-not-fixed.md) | 730 | Shorten | 350 | 1 (1 needed) | Claim 35 needs it; a negative: the law does not fix the dressing |
| [`prop:muon-word-and-step-independent`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-word-and-step-independent.md) | 596 | Shorten | 300 | 1 (1 needed) | Claim 35 needs it; a negative: word and step are independent |
| [`prop:muon-law-form-fixes-letters`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-law-form-fixes-letters.md) | 585 | Shorten | 300 | 1 (1 needed) | Claim 35 needs it; the form of the law fixes the number of letters |
| [`def:lepton-equipartition`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lepton-equipartition.md) | 146 | Keep | 146 | 2 | The tau mass, a choice of the model that the accuracy table marks as selected |
| [`prop:equipartition-chooses-the-tau`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/equipartition-chooses-the-tau.md) | 683 | Shorten | 300 | 2 (1 needed) | The choice determines the tau mass, and nothing else limits it |
| [`prop:equipartition-not-from-symmetry`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/equipartition-not-from-symmetry.md) | 411 | Shorten | 220 | 1 | A negative: the symmetry of three generations cannot give the choice |
| [`prop:sign-of-q-from-lepton-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sign-of-q-from-lepton-relation.md) | 619 | Shorten | 280 | 1 | Which sign and size of q the relations allow |
| [`prop:q-above-one-from-mass-relations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-above-one-from-mass-relations.md) | 628 | Merge | 120 | 1 | into [`prop:sign-of-q-from-lepton-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sign-of-q-from-lepton-relation.md); q is above one |
| [`prop:real-q-from-lepton-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/real-q-from-lepton-relation.md) | 361 | Merge | 90 | 2 | into [`prop:sign-of-q-from-lepton-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sign-of-q-from-lepton-relation.md); q is real |
| [`prop:normaliser-power-from-mass-relations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/normaliser-power-from-mass-relations.md) | 579 | Merge | 80 | 2 | into [`prop:sign-of-q-from-lepton-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sign-of-q-from-lepton-relation.md); the mass relations exclude one power of the normalising factor and tie the other two to the size of q |
| [`prop:normaliser-at-the-two-roots`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/normaliser-at-the-two-roots.md) | 558 | Speculations | 0 | 2 | How the normalising factor of the singlet enters; no claim needs it |
| [`prop:singlet-sum-over-orderings`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/singlet-sum-over-orderings.md) | 932 | Speculations | 0 | none | How the normalising factor of the singlet enters; no claim needs it |
| [`rem:hbar-square-cone-jackson`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/rem-hbar-square-cone-jackson.md) | 593 | Speculations | 0 | 1 | Readings of the muon relation as areas and curvature |
| [`rem:cone-nonabelian-stokes`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/rem-cone-nonabelian-stokes.md) | 388 | Speculations | 0 | 1 (1 needed) | Readings of the muon relation as areas and curvature |

### Conditional hypotheses: nucleon isospin splitting, deuteron bonds, and radiative shifts

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:conditional-hypotheses-isospin-deuteron-radiative-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/conditional-hypotheses-isospin-deuteron-radiative-intro.md) | 215 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`ident:type-b-higgs-pole-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/type-b-higgs-pole-split-conjecture.md) | 270 | Speculations | 0 | none | An identification that rests on a long theorem proposed for the speculations; goes with it |
| [`ident:borromean-diquark-quadrupole-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/borromean-diquark-quadrupole-split-conjecture.md) | 286 | Speculations | 0 | 1 | An identification that rests on a long theorem proposed for the speculations; goes with it |
| [`ident:cabibbo-flavor-breaking-and-exchange-moment`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cabibbo-flavor-breaking-and-exchange-moment-conjecture.md) | 337 | Speculations | 0 | none | An identification that rests on a long theorem proposed for the speculations; goes with it |
| [`conj:cottingham-np-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cottingham-np-split-conjecture.md) | 292 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:baryon-number-superselection`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/baryon-number-superselection.md) | 149 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:ruled-trace-deuteron-bond`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/ruled-trace-deuteron-bond.md) | 173 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:deuteron-counit-skein-binding`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/deuteron-counit-skein-binding.md) | 253 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`conj:seifert-gram-jacobian`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/seifert-gram-jacobian.md) | 152 | Speculations | 0 | none | Conjecture, stays open there |
| [`def:alpha-preformation-unity`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/alpha-preformation-unity.md) | 60 | Speculations | 0 | 1 | Alpha decay with the cluster taken as formed; a choice with its bound and its reading |
| [`prop:alpha-width-below-wkb`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/alpha-width-below-wkb.md) | 86 | Speculations | 0 | none | Alpha decay with the cluster taken as formed; a choice with its bound and its reading |
| [`rem:alpha-preformation-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/alpha-preformation-reading.md) | 138 | Speculations | 0 | none | Alpha decay with the cluster taken as formed; a choice with its bound and its reading |
| [`rem:neutron-outer-radiative-dressing`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-outer-radiative-dressing.md) | 195 | Speculations | 0 | 1 | The radiative correction of neutron decay from the literature, and how it is used |
| [`prop:sirlin-outer-dressing-endpoint`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sirlin-outer-dressing-endpoint.md) | 352 | Speculations | 0 | none | The radiative correction of neutron decay from the literature, and how it is used |
| [`conj:beta-transfer-matrix-per-quark-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/beta-transfer-matrix-per-quark-scale.md) | 192 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:fcc-gamow-teller-halflife-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fcc-gamow-teller-halflife-selection.md) | 148 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`conj:inner-gamma-w-radiative-box-beta-shift`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/inner-gamma-w-radiative-box-beta-shift-conjecture.md) | 359 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:lamb-literature-cut-moment`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lamb-literature-cut-moment.md) | 555 | Speculations | 0 | 1 | Goes with the conjecture on the Lamb shift |
| [`conj:lamb-self-energy-real-state`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lamb-self-energy-real-state.md) | 514 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`conj:lamb-higher-order-terms`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lamb-higher-order-terms.md) | 272 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:substrate-parameter-locality`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-parameter-locality.md) | 352 | Speculations | 0 | none | Conjecture, stays open there |

### Mass predictions vs Feynman amplitudes

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:mass-predictions-method-feynman-qou-comparison-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-predictions-method-feynman-qou-comparison-intro.md) | 150 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:feynman-qou-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/feynman-qou-comparison.md) | 339 | Shorten | 120 | none | The classical mass formula term by term; a pairing and not a derivation, as the page says of the Coulomb term |
| [`tbl:feynman-qou-comparison-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/feynman-qou-comparison-table2-data.md) | 232 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:feynman-qou-comparison-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/feynman-qou-comparison-table1-data.md) | 115 | Merge | 80 | none | into [`rem:feynman-qou-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/feynman-qou-comparison.md); the terms side by side |
| [`rem:neutron-proton-mass-splitting-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-proton-mass-splitting-comparison.md) | 669 | Shorten | 200 | 1 | The neutron and proton masses compared, with the misses of both model values |
| [`rem:mass-formula-validation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation.md) | 768 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table1-data.md) | 122 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table2-data.md) | 49 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table3-data.md) | 34 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table4-data.md) | 65 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table6-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table6-data.md) | 79 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table7-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table7-data.md) | 46 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table8-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table8-data.md) | 46 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:mass-formula-validation-table9-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-formula-validation-table9-data.md) | 49 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |

### Mass predictions: per-particle derivations

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:mass-predictions-derivations-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-predictions-derivations-intro.md) | 173 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:dressed-quark-numerology-at-q0`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/dressed-quark-numerology-at-q0.md) | 244 | Recycle Bin | 0 | none | Numerical coincidences at one value of q |
| [`rem:m-tau-knot-prediction`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/m-tau-knot-prediction.md) | 248 | Speculations | 0 | none | A second way to the tau mass, from a knot |
| [`def:pion-exchange-magnetic-shift`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/pion-exchange-magnetic-shift.md) | 272 | Speculations | 0 | 1 | Choices that turn network numbers into lengths and energies; several values each, none chosen |
| [`def:second-doublet-threshold`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/second-doublet-threshold.md) | 244 | Speculations | 0 | none | Choices that turn network numbers into lengths and energies; several values each, none chosen |
| [`def:pion-length-scale-maps`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/pion-length-scale-maps.md) | 347 | Speculations | 0 | none | Choices that turn network numbers into lengths and energies; several values each, none chosen |
| [`rem:miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison.md) | 549 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:coupled-qou-beyond-sm-predictive-system-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/coupled-qou-beyond-sm-predictive-system-comparison.md) | 916 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:nonabelian-koszul-and-generic-strand-pullback-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nonabelian-koszul-and-generic-strand-pullback-comparison.md) | 491 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Terminal resolution

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:mass-predictions-derivations-terminal-resolution-proof-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/mass-predictions-derivations-terminal-resolution-proof-intro.md) | 73 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`ex:terminal-resolution-cz`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/terminal-resolution-cz.md) | 317 | Speculations | 0 | none | The charged leptons worked out through one fibre; a worked case that no result uses |

### Beta decay as $\operatorname{Im}\mathfrak{V}$: $Q$-values, half-life, and tritium

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:beta-decay-observations-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/beta-decay-observations-intro.md) | 149 | Shorten | 100 | none | Section opening: beta decay against measurement |
| [`rem:qvalue-observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/qvalue-observation.md) | 332 | Shorten | 150 | none | Claim x in numbers: the energy of a decay, with its misses |
| [`tbl:qvalue-observation-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/qvalue-observation-table-data.md) | 159 | Merge | 80 | none | into [`rem:qvalue-observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/qvalue-observation.md); the values |
| [`ex:hadron-half-life-verification`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification.md) | 603 | Speculations | 0 | 1 | Half-lives from the decay formula, with their tables and uncertainties |
| [`tbl:hadron-half-life-verification-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification-table1-data.md) | 117 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`tbl:hadron-half-life-verification-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification-table2-data.md) | 109 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`tbl:hadron-half-life-verification-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification-table3-data.md) | 109 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`tbl:hadron-half-life-verification-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification-table4-data.md) | 102 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`tbl:hadron-half-life-verification-table5-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification-table5-data.md) | 119 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`tbl:hadron-half-life-verification-table6-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification-table6-data.md) | 98 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |

### Half-life regimes and the $N_V$ tower

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:beta-decay-mechanism-hadron-half-life-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/beta-decay-mechanism-hadron-half-life-intro.md) | 161 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`tbl:hadron-half-life-verification-table7-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-verification-table7-data.md) | 57 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`rem:hadron-half-life-regimes`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hadron-half-life-regimes.md) | 176 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`def:n-v-tower-depth-ninety`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/n-v-tower-depth-ninety.md) | 182 | Speculations | 0 | 1 | A depth of ninety picked by its residual, and the conjecture that uses it; stays open there |
| [`conj:n-v-leading-order-derivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/n-v-leading-order-derivation.md) | 270 | Speculations | 0 | 1 | A depth of ninety picked by its residual, and the conjecture that uses it; stays open there |
| [`ex:half-life-shell-worked`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/half-life-shell-worked.md) | 206 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`tbl:half-life-shell-worked-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/half-life-shell-worked-table-data.md) | 114 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`rem:half-life-as-q-probe`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/half-life-as-q-probe.md) | 138 | Speculations | 0 | none | Half-lives from the decay formula, with their tables and uncertainties |
| [`ex:tritium-decay-knot-equation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/tritium-decay-knot-equation.md) | 142 | Merge | 60 | none | into [`rem:qvalue-observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/qvalue-observation.md); tritium written as a braid, in one line |

### Beta decay: magic-shell structure and complex-volume consequences

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:beta-decay-magic-shells-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/beta-decay-magic-shells-intro.md) | 75 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`ex:nitrogen-14-threading`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nitrogen-14-threading.md) | 437 | Speculations | 0 | none | Nitrogen and carbon of mass fourteen, and ratios of traces |
| [`rem:trace-ratio-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/trace-ratio-interpretation.md) | 166 | Speculations | 0 | none | Nitrogen and carbon of mass fourteen, and ratios of traces |
| [`tbl:trace-ratio-interpretation-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/trace-ratio-interpretation-table-data.md) | 74 | Speculations | 0 | none | Nitrogen and carbon of mass fourteen, and ratios of traces |

### Magic numbers and the $k=12$ barrier

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:beta-decay-magic-shells-k12-barrier-bypass-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/beta-decay-magic-shells-k12-barrier-bypass-intro.md) | 179 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`conj:magic-numbers-from-q`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/magic-numbers-from-q.md) | 490 | Speculations | 0 | none | Conjecture, stays open there; the computation goes with it |
| [`rem:magic-numbers-from-q-computation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/magic-numbers-from-q-computation.md) | 847 | Speculations | 0 | none | Conjecture, stays open there; the computation goes with it |
| [`prop:spin-orbit-ladder-ribbon-exclusion`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/spin-orbit-ladder-ribbon-exclusion.md) | 615 | Shorten | 350 | none | A negative: one ribbon twist cannot give the measured magic numbers |
| [`rem:k12-barrier-bypass`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/k12-barrier-bypass.md) | 346 | Speculations | 0 | none | Readings of shell structure that no claim needs |
| [`rem:q-deformed-nuclear-models-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-deformed-nuclear-models-comparison.md) | 893 | Speculations | 0 | none | Readings of shell structure that no claim needs |
| [`rem:shell-threading-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/shell-threading-conjecture.md) | 855 | Speculations | 0 | none | Readings of shell structure that no claim needs |
| [`rem:bw-mass-decomposition-dictionary`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bw-mass-decomposition-dictionary.md) | 537 | Merge | 40 | none | into [`rem:feynman-qou-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/feynman-qou-comparison.md); the same dictionary |
| [`tbl:bw-mass-decomposition-dictionary-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bw-mass-decomposition-dictionary-table-data.md) | 139 | Merge | 40 | none | into [`rem:feynman-qou-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/feynman-qou-comparison.md); the same dictionary |
| [`rem:strutinsky-from-graded-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strutinsky-from-graded-trace.md) | 283 | Speculations | 0 | none | Readings of shell structure that no claim needs |

### Large-Scale Observations

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:large-scale-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/large-scale-intro.md) | 449 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`sec:cmb-torsion-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cmb-torsion-data.md) | 247 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`rem:gravity-emergent`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/gravity-emergent.md) | 73 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`rem:gravity-spectral-prefactor-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/gravity-spectral-prefactor-interpretation.md) | 142 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`sec:gravity-emergent-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/gravity-emergent-data.md) | 108 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`rem:topological-defects`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/topological-defects.md) | 153 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`sec:topological-defects-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/topological-defects-data.md) | 96 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |

### Nuclear Stability

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:nuclear-stability-observations-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nuclear-stability-observations-intro.md) | 179 | Recycle Bin | 0 | none | Section opening; joined to the page on the line of stable nuclei |
| [`rem:valley-table`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/valley-table.md) | 201 | Merge | 80 | none | into [`rem:neutron-prediction-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-prediction-comparison.md); a few elements across the table |
| [`tbl:valley-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/valley-table-data.md) | 136 | Merge | 80 | none | into [`rem:neutron-prediction-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-prediction-comparison.md); a few elements across the table |
| [`ex:hydrogen-knot-structure`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hydrogen-knot-structure.md) | 520 | Shorten | 200 | none | The simplest atom, worked out; the page still draws the electron as a trefoil, and the text has to use its word σ₀σ₁σ₀ |
| [`tbl:hydrogen-knot-structure-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hydrogen-knot-structure-table1-data.md) | 101 | Merge | 40 | none | into [`ex:hydrogen-knot-structure`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hydrogen-knot-structure.md); its parts and masses |
| [`tbl:hydrogen-knot-structure-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hydrogen-knot-structure-table2-data.md) | 92 | Merge | 40 | none | into [`ex:hydrogen-knot-structure`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hydrogen-knot-structure.md); its parts and masses |
| [`tbl:hydrogen-knot-structure-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hydrogen-knot-structure-table3-data.md) | 64 | Recycle Bin | 0 | none | Table of known spectral lines |
| [`rem:sdp-regime-switch`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sdp-regime-switch.md) | 219 | Speculations | 0 | none | The semidefinite program and its signs; no claim needs them |
| [`tbl:sdp-regime-switch-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sdp-regime-switch-table-data.md) | 200 | Speculations | 0 | none | The semidefinite program and its signs; no claim needs them |
| [`rem:sdp-regime-switch-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/sdp-regime-switch-interpretation.md) | 265 | Speculations | 0 | none | The semidefinite program and its signs; no claim needs them |
| [`rem:alpha-decay-gamow-tunneling`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/alpha-decay-gamow-tunneling.md) | 870 | Speculations | 0 | none | Alpha decay with the cluster taken as formed; a choice with its bound and its reading |
| [`rem:row2-coulson-bent-and-bcs-alpha-preformation-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/row2-coulson-bent-and-bcs-alpha-preformation-comparison.md) | 811 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`def:surface-skin-exchange-quartet-terms`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/surface-skin-exchange-quartet-terms.md) | 441 | Speculations | 0 | 1 | Four changes to the binding energy, none of them chosen |
| [`prop:exchange-and-skin-lower-mirror-splitting`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/exchange-and-skin-lower-mirror-splitting.md) | 510 | Speculations | 0 | 1 | Four changes to the binding energy, none of them chosen |
| [`rem:surface-symmetry-skin-and-alpha-quartet-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/surface-symmetry-skin-and-alpha-quartet-comparison.md) | 716 | Speculations | 0 | 1 | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Strangelet crossing energy and Hopf-diquark deconfinement

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:strangelet-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-intro.md) | 169 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:strangelet-quark-charges`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-quark-charges.md) | 239 | Merge | 40 | 1 (1 needed) | into [`prop:strangelet-crossing-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/strangelet-crossing-energy.md); how the charges of its quarks are read |
| [`rem:strangelet-witten-stability`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-witten-stability.md) | 738 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |
| [`rem:hopf-diquark-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hopf-diquark-remark.md) | 54 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |
| [`rem:hopf-diquark-physical`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hopf-diquark-physical.md) | 87 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |
| [`ex:hopf-diquark-crossing-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/hopf-diquark-crossing-energy.md) | 61 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |

### Strangelets in neutron-star mergers

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:strangelet-cfl-eos-signatures-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-cfl-eos-signatures-intro.md) | 119 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:strangelet-merger-signature`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-merger-signature.md) | 464 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |
| [`rem:strangelet-double-beta`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-double-beta.md) | 184 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |
| [`rem:strangelet-double-beta-minimal-path`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-double-beta-minimal-path.md) | 63 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |
| [`rem:strangelet-double-beta-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strangelet-double-beta-interpretation.md) | 381 | Speculations | 0 | none | Strange matter in stars and its decay; readings without a user |

### Precision Tests

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:precision-tests-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/precision-tests-intro.md) | 153 | Shorten | 100 | none | Section opening: precision tests |
| [`sec:photonic-hall-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/photonic-hall-data.md) | 104 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`rem:fine-structure-observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fine-structure-observation.md) | 740 | Shorten | 250 | none | The fine-structure constant against measurement, with its miss |
| [`tbl:fine-structure-observation-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fine-structure-observation-table2-data.md) | 61 | Recycle Bin | 0 | none | Table of sensitivities that repeats the accuracy table |
| [`tbl:fine-structure-observation-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fine-structure-observation-table1-data.md) | 208 | Merge | 90 | none | into [`rem:fine-structure-observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fine-structure-observation.md); the values |
| [`sec:fine-structure-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fine-structure-data.md) | 911 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`rem:color-confinement-observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/color-confinement-observation.md) | 610 | Speculations | 0 | none | Colour vision compared with colour charge |
| [`tbl:color-confinement-observation-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/color-confinement-observation-table-data.md) | 108 | Speculations | 0 | none | Colour vision compared with colour charge |
| [`rem:physics-names-knot-operations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/physics-names-knot-operations.md) | 418 | Merge | 120 | none | into [`sec:observations-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/observations-intro.md); that physics names are labels for classes of braids, in a few lines |
| [`tbl:physics-names-knot-operations-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/physics-names-knot-operations-table-data.md) | 364 | Recycle Bin | 0 | none | Long table of names; the glossary has them |
| [`rem:lepton-discrepancies`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lepton-discrepancies.md) | 152 | Speculations | 0 | none | Lepton anomalies as readings |
| [`sec:lepton-anomalies-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lepton-anomalies-data.md) | 83 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |

### Proton Radius, Gravity Tests and the $W$-Boson Mass

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:proton-gravity-tests-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/proton-gravity-tests-intro.md) | 153 | Speculations | 0 | none | The radius of the proton in two measurements |
| [`rem:proton-radius-puzzle`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/proton-radius-puzzle.md) | 246 | Speculations | 0 | none | The radius of the proton in two measurements |
| [`rem:charge-radius-routes-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/charge-radius-routes-scope.md) | 372 | Speculations | 0 | none | The radius of the proton in two measurements |
| [`sec:proton-radius-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/proton-radius-data.md) | 117 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`rem:entropic-gravity`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/entropic-gravity.md) | 188 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`sec:entropic-gravity-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/entropic-gravity-data.md) | 175 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`rem:local-aether-q-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/local-aether-q-comparison.md) | 262 | Speculations | 0 | 1 | Gravity, cosmology and local q as readings; no claim needs them |
| [`rem:w-boson-mass-discrepancy`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy.md) | 386 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`tbl:w-boson-mass-discrepancy-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy-table1-data.md) | 56 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`tbl:w-boson-mass-discrepancy-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy-table2-data.md) | 92 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`tbl:w-boson-mass-discrepancy-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy-table3-data.md) | 192 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`tbl:w-boson-mass-discrepancy-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy-table4-data.md) | 81 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`tbl:w-boson-mass-discrepancy-table5-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy-table5-data.md) | 107 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`tbl:w-boson-mass-discrepancy-table6-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy-table6-data.md) | 59 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |
| [`tbl:w-boson-mass-discrepancy-table7-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/w-boson-mass-discrepancy-table7-data.md) | 135 | Speculations | 0 | none | Gravity, cosmology and local q as readings; no claim needs them |

### Crystal Resonance Experiments

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:crystal-resonance-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/crystal-resonance-intro.md) | 180 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`prop:fcc-bragg-reflection`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fcc-bragg-reflection.md) | 942 | MathlibContrib | 0 | none | Bragg reflection on the face-centred cubic lattice; known mathematics |
| [`rem:crystal-probe-q`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/crystal-probe-q.md) | 110 | Speculations | 0 | none | Experiments with crystals, condensates and vortices, existing or proposed |
| [`rem:aether-telescope`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/substrate-telescope.md) | 94 | Speculations | 0 | none | Experiments with crystals, condensates and vortices, existing or proposed |
| [`rem:lattice-layout`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lattice-layout.md) | 211 | Speculations | 0 | 1 | Experiments with crystals, condensates and vortices, existing or proposed |
| [`rem:magnetic-friction`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/magnetic-friction.md) | 169 | Speculations | 0 | none | Experiments with crystals, condensates and vortices, existing or proposed |
| [`sec:crystal-resonance-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/crystal-resonance-data.md) | 396 | Recycle Bin | 0 | none | List of data sets; the sources are in the bibliography and in the accuracy table |
| [`sec:crystal-resonance-planned`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/crystal-resonance-planned.md) | 78 | Speculations | 0 | none | Experiments with crystals, condensates and vortices, existing or proposed |
| [`sec:crystal-resonance-experiments`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/crystal-resonance-experiments.md) | 92 | Speculations | 0 | none | Experiments with crystals, condensates and vortices, existing or proposed |
| [`rem:bec-vortex-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bec-vortex-data.md) | 389 | Speculations | 0 | none | Experiments with crystals, condensates and vortices, existing or proposed |
| [`rem:ns-blowup-physical-evidence`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/ns-blowup-physical-evidence.md) | 612 | Speculations | 0 | none | Experiments with crystals, condensates and vortices, existing or proposed |

### Breit--Wheeler Pair Creation

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:breit-wheeler-pair-creation-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/breit-wheeler-pair-creation-intro.md) | 182 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:pair-creation-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/pair-creation-energy.md) | 851 | Speculations | 0 | 1 | Pair creation: three meanings of the cost of turning a particle round |

### Complexity and Interpretation

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:complexity-interpretation-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/complexity-interpretation-intro.md) | 160 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:fermion-boson-chart-localization`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fermion-boson-chart-localization.md) | 273 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |
| [`rem:crossing-energy-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/crossing-energy-interpretation.md) | 376 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |
| [`rem:einstein-nonsymmetric-metric-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/einstein-nonsymmetric-metric-comparison.md) | 466 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |
| [`rem:time-reversal-energy-barrier`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/time-reversal-energy-barrier.md) | 835 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |
| [`rem:virtual-subword-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/virtual-subword-remark.md) | 702 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |
| [`rem:vacuum-polarization-virtual-pairs`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/vacuum-polarization-virtual-pairs.md) | 263 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |
| [`tbl:vacuum-polarization-virtual-pairs-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/vacuum-polarization-virtual-pairs-table-data.md) | 82 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |
| [`sec:cp-violation-evidence`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cp-violation-evidence.md) | 620 | Speculations | 0 | none | Readings of the crossing energy and of time reversal |

### Markov-trace GNS subfactor and centred Hecke variance

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:non-comm-probability-q-clt-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/non-comm-probability-intro.md) | 259 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:algebraic-gns-completion`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/algebraic-gns-completion.md) | 703 | Speculations | 0 | 1 | The trace seen as probability: completion, dictionary, variance and limits |
| [`rem:algebraic-gns-embedding-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/algebraic-gns-embedding-interpretation.md) | 31 | Speculations | 0 | none | The trace seen as probability: completion, dictionary, variance and limits |
| [`tbl:non-commutative-probability-dictionary-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/non-commutative-probability-dictionary-table-data.md) | 235 | Speculations | 0 | none | The trace seen as probability: completion, dictionary, variance and limits |
| [`conj:q-plancherel-asymptotic-skeleton`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-plancherel-asymptotic-skeleton.md) | 621 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:centered-hecke-variance-positive-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/centered-hecke-variance-positive-interpretation.md) | 132 | Speculations | 0 | none | The trace seen as probability: completion, dictionary, variance and limits |
| [`tbl:centered-hecke-variance-positive-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/centered-hecke-variance-positive-table-data.md) | 71 | Speculations | 0 | 1 | The trace seen as probability: completion, dictionary, variance and limits |
| [`rem:centered-hecke-variance-positive-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/centered-hecke-variance-positive-comparison.md) | 68 | Speculations | 0 | none | The trace seen as probability: completion, dictionary, variance and limits |

### Macroscopic Gaussian wash-out, brane-tower decay, and transcendence signatures

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:macroscopic-washout-transcendence-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/macroscopic-washout-transcendence-intro.md) | 130 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:archimedean-macroscopic-washout`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/archimedean-macroscopic-washout.md) | 311 | Speculations | 0 | none | The trace seen as probability: completion, dictionary, variance and limits |
| [`rem:brane-tower-q-laplacian-decay-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/brane-tower-q-laplacian-decay-interpretation.md) | 125 | Speculations | 0 | none | The trace seen as probability: completion, dictionary, variance and limits |
| [`rem:brane-tower-q-laplacian-decay-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/brane-tower-q-laplacian-decay-comparison.md) | 229 | Speculations | 0 | 1 | The trace seen as probability: completion, dictionary, variance and limits |
| [`rem:cfs-comparison-summary`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cfs-comparison-summary.md) | 325 | Shorten | 150 | none | How the approach differs from causal fermion systems, a neighbouring theory |
| [`sec:transcendence-signatures-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/transcendence-signatures-intro.md) | 79 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:observables-algebraic-independence`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/observables-algebraic-independence.md) | 181 | Speculations | 0 | none | The trace seen as probability: completion, dictionary, variance and limits |

### Interactive Simulations

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:simulations-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/simulations-intro.md) | 101 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`sim:q-double-slit`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-double-slit.md) | 114 | Speculations | 0 | none | Interactive pictures that go with pages that leave |
| [`sim:double-slit-analytical`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/double-slit-analytical.md) | 394 | Speculations | 0 | none | Interactive pictures that go with pages that leave |
| [`sim:brings-surface`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/brings-surface-simulator.md) | 93 | Shorten | 60 | none | Picture of the surface of claim 24; its home is the chapter on that surface |
| [`sim:quantum-brings-surface`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/quantum-brings-surface.md) | 65 | Recycle Bin | 0 | none | A second version of the same picture |
| [`sim:beta-decay-halflife`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/beta-decay-simulator.md) | 153 | Speculations | 0 | none | Interactive pictures that go with pages that leave |
| [`tbl:beta-decay-simulator-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/beta-decay-simulator-table-data.md) | 71 | Speculations | 0 | none | Interactive pictures that go with pages that leave |
| [`prose:outro-observations`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/outro-observations.md) | 89 | Shorten | 80 | none | Closing of the chapter |

### Comparisons: Quantum Networks and Entanglement

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-quantum-networks-and-entanglement-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-quantum-networks-and-entanglement-intro.md) | 105 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:tetrahedral-electrical-stokes-binding-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/tetrahedral-electrical-stokes-binding-benchmark.md) | 1409 | Shorten | 450 | none | The tetrahedral model against measurement, with all its misses; its numbers go to the accuracy table |
| [`rem:tetrahedron-loop-routing-numerical-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/tetrahedron-loop-routing-numerical-comparison.md) | 475 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Comparisons: Bring's Surface

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-brings-surface-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-brings-surface-intro.md) | 114 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:bring-s5-isotropy-and-lattice-greens-pole-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/bring-s5-isotropy-and-lattice-greens-pole-comparison.md) | 324 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:generalized-bring-tower-and-n5-uniqueness-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/generalized-bring-tower-and-n5-uniqueness-comparison.md) | 622 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Comparisons: The Mass Endomorphism

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-mass-endomorphism-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-mass-endomorphism-intro.md) | 181 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:recomputed-low-isotope-mass-table`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/recomputed-low-isotope-mass-table.md) | 831 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:recomputed-low-isotope-mass-table-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/recomputed-low-isotope-mass-table-table1-data.md) | 181 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:recomputed-low-isotope-mass-table-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/recomputed-low-isotope-mass-table-table2-data.md) | 265 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:recomputed-low-isotope-mass-table-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/recomputed-low-isotope-mass-table-table3-data.md) | 142 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`tbl:recomputed-low-isotope-mass-table-table4-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/recomputed-low-isotope-mass-table-table4-data.md) | 165 | Recycle Bin | 0 | none | Older tables of masses, now replaced by the accuracy table |
| [`rem:categorical-mass-markov-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/categorical-mass-markov-comparison.md) | 207 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Comparisons: Knots, Particles, and Confinement

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-knots-particles-confinement-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-knots-particles-confinement-intro.md) | 169 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:lepton-seifert-cutoff-and-boson-bar-plancherel-order-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lepton-seifert-cutoff-and-boson-bar-plancherel-order-comparison.md) | 241 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:borromean-pure-braid-uniqueness-and-neutron-orientation-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/borromean-pure-braid-uniqueness-and-neutron-orientation-comparison.md) | 211 | Merge | 40 | none | into [`thm:borromean-pure-braid-uniqueness-and-neutron-orientation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/borromean-pure-braid-uniqueness-and-neutron-orientation.md); that the census was complete |
| [`rem:su3-goldstone-cloud-and-unit-tetrahedron-weight-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/su3-goldstone-cloud-and-unit-tetrahedron-weight-comparison.md) | 444 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |

### Comparisons: The Eightfold Way and Flavor Structure

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-eightfold-way-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-eightfold-way-intro.md) | 170 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:strange-fusion-pair-selection-and-dashen-shift-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/strange-fusion-pair-selection-and-dashen-shift-comparison.md) | 667 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:cottingham-charge-sq-and-jucys-murphy-hyperfine-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cottingham-charge-sq-and-jucys-murphy-hyperfine-comparison.md) | 501 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:cottingham-inelastic-breit-darwin-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cottingham-inelastic-breit-darwin-comparison.md) | 728 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:kuperberg-a2-spider-coend-and-qcd-scale-bridge-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/kuperberg-a2-spider-coend-and-qcd-scale-bridge-comparison.md) | 282 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:nonet-annular-singlet-and-borromean-discharge-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nonet-annular-singlet-and-borromean-discharge-comparison.md) | 550 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:chiral-quark-b3-slots-and-jarlskog-cp-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/chiral-quark-b3-slots-and-jarlskog-cp-comparison.md) | 275 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Comparisons: Mass Analysis

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-mass-theory-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-mass-theory-intro.md) | 167 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:proton-muon-stokes-ahat-and-factor-two-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/proton-muon-stokes-ahat-and-factor-two-comparison.md) | 722 | Shorten | 250 | none | The proton relation against measurement, with its fitted number named |
| [`rem:flavor-split-aether-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/flavor-split-substrate-comparison.md) | 682 | Speculations | 0 | none | The split of the two light quarks compared with measurement |
| [`rem:flavor-split-aether-codata-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/flavor-split-substrate-codata-comparison.md) | 270 | Speculations | 0 | 1 | The split of the two light quarks compared with measurement |
| [`rem:derived-mass-formula-light-isotopes-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/derived-mass-formula-light-isotopes-comparison.md) | 325 | Shorten | 120 | 1 (1 needed) | The masses of the lightest atoms against measurement |
| [`tbl:derived-mass-formula-light-isotopes-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/derived-mass-formula-light-isotopes-table1-data.md) | 95 | Merge | 70 | none | into [`rem:derived-mass-formula-light-isotopes-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/derived-mass-formula-light-isotopes-comparison.md); the values |
| [`rem:unified-iterative-correction-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/unified-iterative-correction-comparison.md) | 231 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:atomic-q-reeb-mirror-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/atomic-q-reeb-mirror-comparison.md) | 312 | Speculations | 0 | 1 | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:type-b-muon-equipartition-discharge-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/type-b-muon-equipartition-discharge-comparison.md) | 520 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:muon-n5-connector-and-frechet-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-n5-connector-and-frechet-comparison.md) | 768 | Speculations | 0 | none | Details of the lepton connector next to measurement |
| [`rem:binding-error-amplification-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/binding-error-amplification-comparison.md) | 308 | Shorten | 150 | none | Why a small error of a binding energy is a large error of a decay energy |
| [`rem:tower-pair-equality-fixed-level-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/tower-pair-equality-fixed-level-comparison.md) | 160 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |

### Comparisons: Nuclear Interactions and Binding

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-nuclear-interactions-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-nuclear-interactions-intro.md) | 199 | Shorten | 80 | none | Section opening: the nuclear model against measurement |
| [`rem:inner-gamma-w-radiative-box-beta-shift-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/inner-gamma-w-radiative-box-beta-shift-comparison.md) | 972 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:cabibbo-flavor-breaking-and-exchange-moment-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cabibbo-flavor-breaking-and-exchange-moment-comparison.md) | 980 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:fcc-gamow-teller-halflife-benchmarks`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fcc-gamow-teller-halflife-benchmarks.md) | 584 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:electroweak-unitarity-triangle-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/electroweak-unitarity-triangle-comparison.md) | 1053 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:borromean-diquark-quadrupole-split-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/borromean-diquark-quadrupole-split-comparison.md) | 560 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:cottingham-np-split-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/cottingham-np-split-comparison.md) | 1190 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:neutron-proton-cottingham-kms-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/neutron-proton-cottingham-kms-comparison.md) | 899 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:type-b-higgs-pole-split-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/type-b-higgs-pole-split-comparison.md) | 1034 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:qbeta-counit-descending-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/qbeta-counit-descending-comparison.md) | 443 | Recycle Bin | 0 | 1 | Comparison of an identity that goes to the Recycle Bin |
| [`rem:few-body-tensor-hall-post-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/few-body-tensor-hall-post-comparison.md) | 950 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:yukawa-resolvent-formfactor-a3-coulomb-shape-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/yukawa-resolvent-formfactor-a3-coulomb-shape-comparison.md) | 514 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:triton-axial-mec-and-zerofit-h2o-lvap-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md) | 994 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:fujita-miyazawa-3n-bbn-qvalues-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fujita-miyazawa-3n-bbn-qvalues-comparison.md) | 1383 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:alpha-cluster-dumbbell-and-halo-geometry-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/alpha-cluster-dumbbell-and-halo-geometry-comparison.md) | 884 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:simplicial-jm4-topological-regime-splice-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/simplicial-jm4-topological-regime-splice-comparison.md) | 975 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:color-tube-extensive-channel-and-spectral-pair-weight-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/color-tube-extensive-channel-and-spectral-pair-weight-comparison.md) | 981 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:fcc-simplicial-dihedral-closure-and-geometric-ratios-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/fcc-simplicial-dihedral-closure-and-geometric-ratios-comparison.md) | 552 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/kashiwara-crystal-a3-d3-and-watson-fcc-coulomb-benchmark.md) | 520 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:unified-2548-nuclide-topological-atlas-weld-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/unified-2548-nuclide-topological-atlas-weld-comparison.md) | 1206 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:unified-bstarstar-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/unified-bstarstar-comparison.md) | 897 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:jucys-murphy-four-row-wigner-cusp-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/jucys-murphy-four-row-wigner-cusp-benchmark.md) | 766 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:framing-spin-orbit-shell-and-yukawa-mirror-coulomb-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/framing-spin-orbit-shell-and-yukawa-mirror-coulomb-comparison.md) | 952 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:nilsson-deformed-shell-and-oddodd-pairing-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/nilsson-deformed-shell-and-oddodd-pairing-comparison.md) | 910 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:otsuka-monopole-tensor-iron-peak-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/otsuka-monopole-tensor-iron-peak-comparison.md) | 556 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:level-3a-two-row-isobaric-parabola-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/level-3a-two-row-isobaric-parabola-benchmark.md) | 677 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:isobaric-perturbation-wigner-and-atomic-rearrangement-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md) | 969 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:lipkin-nogami-shared-core-qbeta-qalpha-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/lipkin-nogami-shared-core-qbeta-qalpha-comparison.md) | 800 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:droplet-isobaric-and-davies-nix-slope-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/droplet-isobaric-and-davies-nix-slope-comparison.md) | 746 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:seniority-alpha-preformation-and-qalpha-split-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/seniority-alpha-preformation-and-qalpha-split-benchmark.md) | 535 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:radial-star-self-consistent-qalpha-and-prolate-wkb-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/radial-star-self-consistent-qalpha-and-prolate-wkb-benchmark.md) | 799 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:shared-cluster-octupole-alpha-and-spin-projected-beta-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/shared-cluster-octupole-alpha-and-spin-projected-beta-comparison.md) | 977 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:composite-beta-shape-and-benchmark-upgrade-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/composite-beta-shape-and-benchmark-upgrade-comparison.md) | 1317 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |

### Comparisons: Molecular Construction from Nucleon Braids

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-molecular-construction-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-molecular-construction-intro.md) | 47 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:kutzelnigg-hybridization-and-zero-fit-lvap-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/kutzelnigg-hybridization-and-zero-fit-lvap-comparison.md) | 569 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:core-valence-koszul-hybridization-and-bond-angles-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/core-valence-koszul-hybridization-and-bond-angles-comparison.md) | 571 | Speculations | 0 | 1 | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Comparisons: Organic Chemistry from Hopf Chains

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-organic-chemistry-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-organic-chemistry-intro.md) | 92 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`tbl:chain-ring-comparison-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/chain-ring-comparison-table1-data.md) | 105 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`tbl:chain-ring-comparison-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/chain-ring-comparison-table2-data.md) | 111 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:chain-ring-comparison-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/chain-ring-comparison-interpretation.md) | 208 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |
| [`rem:organic-gb-confinement-toolbox-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/organic-gb-confinement-toolbox-comparison.md) | 731 | Speculations | 0 | none | Comparison of a long theorem; goes where its theorem goes, and its chapter is not read yet |

### Comparisons: Mechanics of the Aether

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-mechanics-of-the-aether-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-mechanics-of-the-aether-intro.md) | 142 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`sec:planck-computation-at-q0`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/planck-computation-at-q0.md) | 62 | Recycle Bin | 0 | none | One number at one value of q |
| [`rem:q-heat-kernel-computational-fallback`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/q-heat-kernel-computational-fallback.md) | 364 | Speculations | 0 | none | How the heat kernel is computed at the physical value |

### Comparisons: Fluid Dynamics of the Brane

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:comparisons-fluid-dynamics-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/comparisons-fluid-dynamics-intro.md) | 68 | Recycle Bin | 0 | none | Section opening; the section goes or is joined to another |
| [`rem:equatorial-polar-kinetic-and-simplicial-hodge-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/equatorial-polar-kinetic-and-simplicial-hodge-benchmark.md) | 974 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |
| [`rem:half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark.md) | 564 | Speculations | 0 | none | Comparison of a long theorem that goes to the speculations; goes with it |

## Literature checked

Not applicable. This is an editorial assessment and derives nothing.
