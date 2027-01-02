# Chapter "Habiro completion and Plancherel measure": a proposal for each block

Status: accepted by the owner as the plan on 2027-01-01 (*"A Accept all three (Recommended)"*, relayed by the swarm manager). No page is moved, changed or retired by this document. Before a block leaves, its full proof and its users are read, and the owner sees the shortened texts.

| | Now | After |
|---|---|---|
| Blocks, with their proofs | 309 | 58 |
| Propositions, theorems and lemmas | 81 | 18 |
| Words | 101,909 | about 13,000 |

This is a much deeper cut than in the first chapter. Only 8 of its 81 results are needed by the 35 claims or the five themes, and 33 are used by no other definition, result or conjecture.

**What stays:** the selection program with its dual, the confinement level, the poles of the trace, the two-row blocks, the average of a crossing and its inverse, the depth of a block and its weight, the pole of a torus braid, the three free numbers of Bring's surface, the inversion of q, and the eight projectors of three pairs of strands.

**What leaves for MathlibContrib:** the Habiro ring and the coloured Jones polynomials (eight results), the Springer fibres (three), the pentagon identities (three), Faddeev's function, and duality for linear programs. These are good general mathematics that the narrative does not use.

**What leaves for the speculations:** the body-order series of nuclear binding with everything built on it, the brane-tower sum, the recursion of the decay ladder, and 12 conjectures, each still open (I have not checked that each has its bean; that comes before any move).

With about 13,000 words left, the chapter would be better as sections of its neighbours: the trace results in *The Mass Endomorphism*, the pole and weight results in *Mass Analysis*. That is a question for the order of the exposition (#22560), not decided here.

| Proposal | Blocks | Proofs with them | Words now | Words after |
|---|---|---|---|---|
| Keep | 9 | 3 | 2,937 | 2,937 |
| Shorten | 32 | 14 | 20,333 | 8,420 |
| Merge | 22 | 5 | 6,359 | 1,400 |
| MathlibContrib | 26 | 22 | 21,102 | 0 |
| Speculations | 113 | 29 | 47,546 | 0 |
| Recycle Bin | 34 | 3 | 6,092 | 0 |
| **All** | 236 | 76 | 104,369 | 12,757 |

The table counts four proofs that lie in the folder of the next chapter but belong to results of this one. So its total is a little higher than the folder's.

## How to read the table

- *Words* counts a block with its proof. *After* is a target, not a finished text. For a merge it is what the other page gains.
- *Used by* counts the definitions, results and conjectures anywhere in the paper that use or link the block. "Needed" are those that the 35 claims or the five themes need.
- A proof goes where its result goes. For *Keep*, the proof is unchanged.
- *Speculations* is `folio/speculative-open-problems`. *MathlibContrib* is the package of general Lean results; a proposal for it says what fits there, not that the Lean is ready.
- I read the opening statement of each block, and not the full proofs. Accuracy played no role.

## What must be settled with other chapters

- **Conjectures.** `conj:brane-tower-z-habiro`, `conj:gs-residue-at-root-existence`, `conj:gs-spectral-decomposition-existence`, `conj:active-set-trace-concentration`, `conj:averaging-resonance-rule`, `conj:binding-manybody-eq-jet-filtration`, `conj:cyclotomic-boundary-at-keystone`, `conj:c1-ggm-bar-parity-faces`, `conj:calibration-cohomology-alignment`, `conj:bar-parity-split`, `conj:confinement-nf-structure-forcing`, `conj:e-infinity-page-identifications` would go to the speculative volume and stay open there.
- **The old rule for a proton next to a neutron.** Four blocks go to the Recycle Bin because the corrected flavour rule removes their basis: `prop:q-beta-over-e0-classical-vanishing` with its reading, `prop:q-beta-c-2-eq-neg-one-structural`, and `rem:hoefsmit-V21-cos-ansatz`. This follows the flavour audit (bean qou-flv1).
- **Links to change** in pages that stay, or whose chapter I have not read yet:
  - `prop:quantum-dilog-convergence`, used by `prop:tetrahedron-edge-q-weyl-bridge`
  - `conj:brane-tower-z-habiro`, used by `prop:rigid-monoidal-structural-gap-invariance`, `conj:canonical-knot-id-sdp`
  - `conj:gs-residue-at-root-existence`, used by `prop:residue-at-root`, `prop:gb-residue-spectral-sum`
  - `def:gs-quotient-ideals-I8-I9`, used by `thm:optimal-normal-form-valley`
  - `prop:pn-weight-least-action`, used by `prop:pn-averaging-uniqueness`
  - `prop:bring-resolvent-not-average-weight`, used by `prop:pn-averaging-uniqueness`
  - `def:jet-prefix-block-idempotent`, used by `alg:q-beta-chirality-jet-evaluation`
  - `conj:calibration-cohomology-alignment`, used by `def:three-calibration-discipline`
  - `prop:hecke-1d-irrep-closed-form-character`, used by `prop:hoefsmit-V21-cos-symmetrization`, `conj:tau-M-asymptotic-rep-theory`
  - `rem:hoefsmit-V21-cos-ansatz`, used by `prop:hoefsmit-V21-cos-symmetrization`
  - `prop:q-beta-over-e0-classical-vanishing`, used by `prop:qbeta-delta-tau-canonical-conditional-q2-minus-1-factor`
  - `rem:q-beta-c-k-recursion-from-habiro-q-difference`, used by `conj:tau-M-asymptotic-rep-theory`
  - `prop:q-beta-bar-even-kernel-invariant`, used by `def:mass-side-kernel-formalize-first-gates`
  - `prop:pachner-pentagon-borromean`, used by `conj:dim-master-pentagon`
  - `prop:per-nucleon-shift-additive-linearity`, used by `prop:branch-mean-volume-linearity`
  - `prop:exterior-square-borromean`, used by `conj:em-coupling-bring-zero-mode`
  - `thm:frobenius-codim-universal`, used by `prop:h3-frobenius-casimir-markov-trace`

## The proposals

### Hoefsmit Convergence and the $z$-Habiro Completion

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-hoefsmit-convergence-atomic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/intro-hoefsmit-convergence-atomic.md) | 255 | Shorten | 150 | none | One opening for the shorter chapter, in place of a dozen |
| [`prop:operator-selection-lp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/operator-selection-lp.md) | 812 | Shorten | 420 | 10 (2 needed) | Claim 33 needs it; the program and its dual stay, the numerical case leaves |
| [`rem:operator-selection-lp-degeneracy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/operator-selection-lp-degeneracy.md) | 1045 | Shorten | 250 | 1 (1 needed) | It says the program does not select anything, which the reader must know |
| [`prop:confinement-sdp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-sdp.md) | 871 | Shorten | 450 | 6 | The program behind the confinement level; six results use it |
| [`rem:confinement-sdp-remarks`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-sdp-remarks.md) | 180 | Merge | 40 | none | into [`prop:confinement-sdp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-sdp.md); the source of the duality theorem |
| [`prop:eigenvalue-product-expansion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/eigenvalue-product-expansion.md) | 535 | Speculations | 0 | none | A product formula for one channel of a nuclear braid; no result uses it |
| [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md) | 904 | Shorten | 450 | 6 | Where the trace has poles; five results on masses use it |
| [`cor:habiro-expansion-atomic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-expansion-atomic.md) | 977 | Merge | 120 | 2 | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); the expansion of the same cleared trace |
| [`def:z-habiro-ring`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/z-habiro-ring.md) | 47 | Speculations | 0 | 2 | A second completion, used only by the brane-tower sum |
| [`prop:quantum-dilog-convergence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/quantum-dilog-convergence.md) | 316 | MathlibContrib | 0 | 1 | Convergence of an infinite product for real q; one page uses it |
| [`conj:brane-tower-z-habiro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brane-tower-z-habiro.md) | 232 | Speculations | 0 | 3 | Conjecture, stays open there |
| [`rem:brane-tower-level-selection-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brane-tower-level-selection-reading.md) | 452 | Speculations | 0 | 1 | Goes with its conjecture |
| [`tbl:brane-tower-z-habiro-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brane-tower-z-habiro-table1-data.md) | 70 | Speculations | 0 | none | Goes with its conjecture |

### Brane-tower ideals and light-nuclide tables

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:hoefsmit-convergence-construction-per-partition-k-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hoefsmit-convergence-construction-per-partition-k-intro.md) | 112 | Recycle Bin | 0 | none | Introduces only the three tables below |
| [`tbl:brane-tower-z-habiro-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brane-tower-z-habiro-table2-data.md) | 42 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:brane-tower-z-habiro-table7-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brane-tower-z-habiro-table7-data.md) | 130 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:brane-tower-z-habiro-table8-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brane-tower-z-habiro-table8-data.md) | 83 | Speculations | 0 | none | Goes with its conjecture |

### Gröbner–Shirshov Axiomatic Backing

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-gs-axiomatic-backing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/intro-gs-axiomatic-backing.md) | 188 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`conj:gs-residue-at-root-existence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/gs-residue-at-root-existence.md) | 348 | Speculations | 0 | 3 | Conjecture, stays open there; two results on residues link it |
| [`conj:gs-spectral-decomposition-existence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/gs-spectral-decomposition-existence.md) | 263 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:shell-closure-normal-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/shell-closure-normal-form.md) | 1256 | Shorten | 550 | 7 | Six results use it: words that a normal form can absorb |
| [`def:gs-quotient-ideals-I8-I9`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/gs-quotient-ideals-i8-i9.md) | 123 | Speculations | 0 | 1 | Used only by the normal-form valley, which fits the speculations too |
| [`thm:koszul-uv-cutoff-and-all-six-unwanted-terms`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/koszul-uv-cutoff-and-all-six-unwanted-terms.md) | 743 | Speculations | 0 | none | Alternating binomial sums read as a cutoff; no result uses it |

### Two-Row Wedderburn Dominance and Markov-Trace Frobenius Selection

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:hoefsmit-convergence-magic-shells-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hoefsmit-convergence-magic-shells-intro.md) | 262 | Shorten | 100 | none | Section opening |
| [`tbl:y-lambda-closed-form-wenzl-bridge-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/y-lambda-closed-form-wenzl-bridge-table2-data.md) | 165 | Recycle Bin | 0 | none | Numerical check of a proved formula |
| [`rem:y-lambda-closed-form-agreement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/y-lambda-closed-form-agreement.md) | 43 | Recycle Bin | 0 | none | Numerical check of a proved formula |
| [`tbl:y-lambda-closed-form-wenzl-bridge-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/y-lambda-closed-form-wenzl-bridge-table1-data.md) | 58 | Merge | 50 | none | into [`rem:two-row-stratum-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/two-row-stratum-scope.md); how our crossing and Wenzl's are related |
| [`tbl:y-lambda-closed-form-wenzl-bridge-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/y-lambda-closed-form-wenzl-bridge-table3-data.md) | 106 | Recycle Bin | 0 | none | Computing times |
| [`def:two-row-stratum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/two-row-stratum.md) | 96 | Keep | 96 | 3 | The blocks on which the Markov trace lives |
| [`rem:two-row-stratum-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/two-row-stratum-scope.md) | 393 | Shorten | 200 | 1 | Why no other block contributes |
| [`def:two-row-projection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/two-row-projection.md) | 30 | Merge | 20 | none | into [`def:two-row-stratum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/two-row-stratum.md); the projection onto it |
| [`prop:he4-two-row-dominance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/he4-two-row-dominance.md) | 737 | Shorten | 350 | 1 | The trace on twelve strands, block by block; the plain example of the two-row statement |
| [`conj:active-set-trace-concentration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/active-set-trace-concentration.md) | 523 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:trace-ledger`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/trace-ledger.md) | 633 | Shorten | 350 | none | Which of the four operations called a trace is meant where |
| [`rem:categorical-trace-is-the-markov-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/categorical-trace-is-the-markov-trace.md) | 509 | Keep | 509 | 2 | The quantum trace on strands is the Markov trace; the mass chapter uses it |
| [`prop:diagonal-insertion-trace-expansion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/diagonal-insertion-trace-expansion.md) | 875 | Speculations | 0 | none | An expansion of the trace that no result uses |

### Interface averaging and the Bring resolvent

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:frobenius-norm-collapse-magic-shell-resolvent-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/frobenius-norm-collapse-magic-shell-resolvent-intro.md) | 276 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:pn-averaging-uniqueness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/pn-averaging-uniqueness.md) | 997 | Shorten | 350 | 2 | Why one half is the average that treats q and its inverse alike; it supports the corrected rule for a proton next to a neutron |
| [`prop:pn-weight-least-action`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/pn-weight-least-action.md) | 654 | MathlibContrib | 0 | 1 | The least square with fixed sum, over an ordered ring |
| [`conj:averaging-resonance-rule`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/averaging-resonance-rule.md) | 193 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:meson-color-tube-uniqueness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/meson-color-tube-uniqueness.md) | 118 | Speculations | 0 | none | A reading of the kaon ratio, without a user |
| [`def:bring-resolvent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bring-residue-resolvent.md) | 221 | Speculations | 0 | 1 | A geometric series in q, used only by the two pages after it |
| [`prop:bring-resolvent-not-average-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bring-resolvent-not-average-weight.md) | 441 | Speculations | 0 | 1 | Goes with the Bring resolvent |
| [`rem:bring-residue-resolvent-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bring-residue-resolvent-context.md) | 278 | Speculations | 0 | 1 | Goes with the Bring resolvent |
| [`rem:magic-A-binding-formula`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula.md) | 293 | Speculations | 0 | 1 | A reading whose prefactor is set by hand |
| [`rem:magic-A-binding-formula-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula-context.md) | 301 | Speculations | 0 | 1 | Goes with that reading |

### Jet-Order Binding Filtration and Hypertranscendental $q$-Difference Recurrence

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:hoefsmit-binding-genfun-closure-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hoefsmit-binding-genfun-closure-intro.md) | 246 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`def:jet-prefix-block-idempotent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/jet-prefix-gb-filtration.md) | 232 | Speculations | 0 | 2 | One algorithm of an annex uses it and can name it there |
| [`def:cluster-n-body-term`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/cluster-n-body-term.md) | 240 | Speculations | 0 | none | The terms of the body-order series; goes with its conjecture |
| [`prop:binding-series-one-body-order`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-series-one-body-order.md) | 387 | Speculations | 0 | 1 | Goes with the body-order conjecture |
| [`conj:binding-manybody-eq-jet-filtration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-manybody-jet-filtration.md) | 951 | Speculations | 0 | 5 | Conjecture, stays open there; the whole binding series hangs on it |
| [`prop:binding-genfun-qdifference`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-genfun-qdifference.md) | 1321 | Speculations | 0 | 5 | Starts from an assumed equation for the body-order series |
| [`prop:binding-lift-series-at-infinity-degree`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-lift-series-at-infinity-degree.md) | 351 | Speculations | 0 | none | Goes with that equation |
| [`prop:q-difference-rational-obstruction-and-hypertranscendence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-difference-rational-obstruction-and-hypertranscendence.md) | 1558 | MathlibContrib | 0 | none | When a first-order q-difference equation has no rational solution |

### Keystone Cyclotomic Tail Boundary and Extensive Brane-Tower Growth

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:habiro-tail-keystone-extensive-tower-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-tail-keystone-extensive-tower-intro.md) | 227 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:habiro-tail-cyclotomic-iff-n-le-5`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-tail-cyclotomic-iff-n-le-5.md) | 214 | Speculations | 0 | 1 | Goes with the conjecture after it |
| [`conj:cyclotomic-boundary-at-keystone`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/cyclotomic-boundary-at-keystone.md) | 3191 | Speculations | 0 | none | Conjecture, stays open there; 3,191 words for one statement |
| [`prop:brunnian-binding-channel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brunnian-binding-channel.md) | 1629 | Shorten | 350 | none | Binding when no two bodies are linked; this is the Borromean idea for nuclei |
| [`prop:jet-filtration-binding-extensive`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/jet-filtration-binding-extensive.md) | 903 | Speculations | 0 | 1 | Goes with the body-order conjecture |

### Linear-chain bond count and binding closure

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:linear-chain-bond-count-palindromic-closure-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/linear-chain-bond-count-palindromic-closure-intro.md) | 214 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:linear-chain-bond-count`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/linear-chain-bond-count.md) | 773 | Speculations | 0 | none | Goes with the body-order conjecture |
| [`prop:alpha-cluster-activation-gate`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-cluster-activation-gate.md) | 1035 | Speculations | 0 | none | No result uses it; the Milnor number it needs is in Volume 0 |
| [`thm:binding-closure-conditional`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-closure-conditional.md) | 311 | Speculations | 0 | none | Goes with the body-order conjecture |
| [`prose:hoefsmit-qdifference-prolongation-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hoefsmit-qdifference-prolongation-intro.md) | 227 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`conj:c1-ggm-bar-parity-faces`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/c1-ggm-bar-parity-faces.md) | 697 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:c1-theta-zero-locus-and-pole-divisor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/c1-theta-zero-locus-and-pole-divisor.md) | 793 | Speculations | 0 | none | Goes with that conjecture |
| [`prop:prolonged-periods-fixed-depth`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/prolonged-periods-fixed-depth.md) | 339 | Speculations | 0 | 2 | Goes with the period recurrence |
| [`prop:binding-terms-not-prolonged-periods`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-terms-not-prolonged-periods.md) | 704 | Speculations | 0 | 1 | The periods are not the binding terms; worth a short home |
| [`prop:sl2-prolongation-recurrence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/sl2-prolongation-recurrence.md) | 943 | Speculations | 0 | 4 | Starts from an assumed recurrence of periods |
| [`prop:sl2-period-conserved-quantity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/sl2-period-conserved-quantity.md) | 597 | Speculations | 0 | none | Goes with the period recurrence |

### Aether Cohomology and Three-Parameter Hodge Moduli

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:aether-cohomology-calibration-story`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/substrate-cohomology-calibration-story.md) | 276 | Shorten | 120 | none | Section opening for the three parameters |
| [`prop:electron-period-base`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/electron-period-base.md) | 295 | Speculations | 0 | 1 | Goes with the period recurrence |
| [`def:equivariant-polarised-hodge-datum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/equivariant-polarised-hodge-datum.md) | 182 | Keep | 182 | 2 | What is counted in the next theorem |
| [`thm:equivariant-hodge-moduli-three-parameters`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/equivariant-hodge-moduli-three-parameters.md) | 354 | Keep | 354 | 1 | The symmetric geometry of Bring's surface leaves three free numbers |
| [`conj:calibration-cohomology-alignment`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/calibration-cohomology-alignment.md) | 545 | Speculations | 0 | 2 (1 needed) | Conjecture, stays open there: that the three numbers are the three calibrations |
| [`rem:equivariant-hodge-moduli-calibration-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/equivariant-hodge-moduli-calibration-reading.md) | 433 | Shorten | 150 | 2 (1 needed) | What the count of three does and does not say about calibrations; the calibrations link it |
| [`conj:bar-parity-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bar-parity-split.md) | 382 | Speculations | 0 | none | Conjecture, stays open there |
| [`def:wenzl-A-operator`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/wenzl-A-operator.md) | 69 | Speculations | 0 | none | A definition that no page uses |
| [`prop:hecke-1d-irrep-closed-form-character`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hecke-1d-irrep-closed-form-character.md) | 598 | Speculations | 0 | 2 | Used by one conjecture that leaves too |
| [`prop:hoefsmit-V21-cos-symmetrization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hoefsmit-V21-cos-symmetrization.md) | 405 | Shorten | 200 | 1 | The average of a crossing and its inverse on the two-dimensional block |
| [`rem:hoefsmit-V21-cos-ansatz`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hoefsmit-V21-cos-ansatz.md) | 252 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`prop:moduli-symmetry-d4`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/moduli-symmetry-d4.md) | 752 | Speculations | 0 | none | No result uses it; symmetries of the line of q |
| [`prop:golden-quartet-galois`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/golden-quartet-galois.md) | 568 | Speculations | 0 | 1 | Goes with the page before it |
| [`sec:complex-volume-ladder-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/complex-volume-ladder-intro.md) | 154 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:phi-b-unitary-bar-odd`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/phi-b-unitary-bar-odd.md) | 590 | Speculations | 0 | none | A phase is odd under inversion; no result uses it |
| [`prop:qbeta-toroidal-harmonics-basis`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qbeta-toroidal-harmonics-basis.md) | 221 | Speculations | 0 | none | Goes with its reading |
| [`rem:qbeta-toroidal-harmonics-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qbeta-toroidal-harmonics-reading.md) | 172 | Speculations | 0 | 1 | A reading whose objects are not defined |

### Toroidal Harmonics, Classical Shadow Vanishing, and $q$-Holonomic $c_k$ Recursion

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:qbeta-toroidal-classical-vanishing-silver-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qbeta-toroidal-classical-vanishing-silver-intro.md) | 216 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:toroidal-harmonics-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/toroidal-harmonics-comparison.md) | 399 | Speculations | 0 | none | Goes with its reading |
| [`prop:q-beta-over-e0-classical-vanishing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-beta-over-e0-classical-vanishing.md) | 289 | Recycle Bin | 0 | 2 | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:q-beta-over-e0-classical-vanishing-ladder-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-beta-over-e0-classical-vanishing-ladder-reading.md) | 263 | Recycle Bin | 0 | 1 | Goes with the page before it |
| [`prop:habiro-cyclotomic-series`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-cyclotomic-series.md) | 938 | MathlibContrib | 0 | 4 | Every element of the Habiro ring is a series; a general theorem, and the base of the next seven pages |
| [`prop:habiro-bar-involution`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-bar-involution.md) | 728 | MathlibContrib | 0 | none | General theorem on the Habiro ring |
| [`prop:habiro-ohtsuki-expansion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-ohtsuki-expansion.md) | 611 | MathlibContrib | 0 | none | General theorem on the Habiro ring |
| [`prop:habiro-coloured-jones-root-value`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-coloured-jones-root-value.md) | 621 | MathlibContrib | 0 | 2 | General theorem on coloured Jones polynomials |
| [`prop:habiro-double-twist-kashaev`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-double-twist-kashaev.md) | 618 | MathlibContrib | 0 | none | General theorem on coloured Jones polynomials |
| [`prop:habiro-trefoil-cyclotomic-expansion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/habiro-trefoil-cyclotomic-expansion.md) | 1243 | MathlibContrib | 0 | none | General theorem on coloured Jones polynomials |
| [`prop:masbaum-twist-coefficients`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/masbaum-twist-coefficients.md) | 1483 | MathlibContrib | 0 | none | General theorem on twist knots |
| [`prop:cyclotomic-expansion-criterion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/cyclotomic-expansion-criterion.md) | 1578 | MathlibContrib | 0 | none | General theorem on coloured Jones polynomials |
| [`rem:q-beta-c-k-recursion-from-habiro-q-difference`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-beta-c-k-recursion-from-habiro-q-difference.md) | 754 | Speculations | 0 | 1 | A reading about a series that is not defined |
| [`prose:q-bessel-contiguity-faddeev-uniqueness-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-bessel-contiguity-faddeev-uniqueness-intro.md) | 220 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:q-bessel-c-k-recurrence-cfinite`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-bessel-c-k-recurrence-cfinite.md) | 741 | Speculations | 0 | 1 | Goes with the recursion reading |
| [`lem:hahn-exton-second-order-qdifference`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hahn-exton-second-order-qdifference.md) | 719 | MathlibContrib | 0 | none | The equation of a q-Bessel function |
| [`rem:pair-determines-dispersion-lit`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/pair-determines-dispersion-lit.md) | 948 | Speculations | 0 | none | A literature note without a user |
| [`prop:qbeta-z-recursion-to-ck-recursion-bridge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qbeta-z-recursion-to-ck-recursion-bridge.md) | 486 | Speculations | 0 | none | Goes with the recursion reading |
| [`prop:faddeev-phib-uniqueness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/faddeev-phib-uniqueness.md) | 1330 | MathlibContrib | 0 | none | When the shift equations determine Faddeev's function |
| [`lem:faddeev-phi-elliptic-freedom`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/faddeev-phi-elliptic-freedom.md) | 509 | MathlibContrib | 0 | none | What the shift equations leave free |
| [`prop:q-beta-c-2-eq-neg-one-structural`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-beta-c-2-eq-neg-one-structural.md) | 372 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |

### Bar-Even Kernel Invariance and Magnitude Screens

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:qbeta-bar-even-kernel-magnitude-gates-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qbeta-bar-even-kernel-magnitude-gates-intro.md) | 158 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:q-beta-bar-even-kernel-invariant`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-beta-bar-even-kernel-invariant.md) | 463 | Speculations | 0 | 2 | A ladder of corrections that no definition needs |
| [`prop:bar-even-ladder-variable`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bar-even-ladder-variable.md) | 629 | Speculations | 0 | 1 | Goes with that ladder |
| [`prop:order-of-magnitude-screen`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/order-of-magnitude-screen.md) | 371 | Recycle Bin | 0 | 1 | A rule of thumb for rejecting candidates; it names no mathematics of the model |
| [`prop:infinite-ladder-screen`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/infinite-ladder-screen.md) | 328 | MathlibContrib | 0 | 1 | Bounds for an infinite product |
| [`sec:qbeta-formalize-first-gates-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qbeta-formalize-first-gates-intro.md) | 239 | Recycle Bin | 0 | none | Section opening; the section goes |

### Kashiwara–Jones Crystal Bridge and the Quantum Dilogarithm

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-kashiwara-jones-quantum-dilog`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/intro-kashiwara-jones-quantum-dilog.md) | 279 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`def:canonical-braid-interface-composition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/canonical-braid-interface-composition.md) | 225 | Shorten | 180 | 5 | Which neighbours meet in the atom word; five results use it, and it needs the corrected rule (flavour audit) |
| [`tbl:canonical-braid-interface-composition-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/canonical-braid-interface-composition-table3-data.md) | 40 | Merge | 20 | none | into [`def:canonical-braid-interface-composition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/canonical-braid-interface-composition.md); one example line |
| [`tbl:canonical-braid-interface-composition-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/canonical-braid-interface-composition-table2-data.md) | 161 | Merge | 30 | 1 | into [`def:canonical-braid-interface-composition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/canonical-braid-interface-composition.md); three nuclei are enough |
| [`tbl:canonical-braid-interface-composition-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/canonical-braid-interface-composition-table1-data.md) | 47 | Shorten | 40 | 1 | The three cases, with the corrected rule |
| [`prop:cell-depth-truncation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/cell-depth-truncation.md) | 584 | Keep | 584 | 3 (2 needed) | Cutting the Hecke algebra by depth; claim 33 needs it |
| [`prop:dilogarithm-truncation-fails`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/dilogarithm-truncation-fails.md) | 365 | Merge | 80 | 1 | into [`prop:cell-depth-truncation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/cell-depth-truncation.md); the product for the quantum dilogarithm cannot be cut in the same way |
| [`def:qz-bicompletion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qz-bicompletion.md) | 39 | Speculations | 0 | none | Goes with the brane-tower sum |
| [`def:q-pochhammer-partial-product`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-pochhammer-partial-product.md) | 25 | Merge | 25 | 2 | into [`prop:cell-depth-truncation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/cell-depth-truncation.md); two results of the next chapter use the notation |
| [`prop:faddeev-kashaev-pentagon-quantum-plane`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/faddeev-kashaev-pentagon-quantum-plane.md) | 512 | MathlibContrib | 0 | 2 | The pentagon identity as formal power series |
| [`prop:quantum-pentagon-one-parameter`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/quantum-pentagon-one-parameter.md) | 530 | MathlibContrib | 0 | none | Which series satisfy a pentagon identity |
| [`prop:q-rogers-pentagon-archimedean`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-rogers-pentagon-archimedean.md) | 640 | MathlibContrib | 0 | 1 | A pentagon identity for real q |
| [`prop:pachner-pentagon-borromean`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/pachner-pentagon-borromean.md) | 193 | Speculations | 0 | 1 | One conjecture uses it, which leaves too |

### The $q$-dimension decoration of torus knots

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-spectral-sequence-chirality-confinement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/intro-spectral-sequence-chirality-confinement.md) | 225 | Shorten | 120 | none | Section opening |
| [`def:delta-q-decoration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/delta-q-decoration.md) | 84 | Keep | 84 | 3 (1 needed) | The list of characters of a braid; claim 33 needs it |
| [`def:q-dimension-layer`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-dimension-layer.md) | 32 | Merge | 15 | none | into [`def:delta-q-decoration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/delta-q-decoration.md); the name of its target |
| [`def:torus-knot-top-channel-decoration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/torus-knot-top-channel-decoration.md) | 82 | Shorten | 70 | 3 | The one-dimensional channel; the coupling formula uses it |
| [`prop:alpha-basis-knot-delta-q`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-basis-knot-delta-q.md) | 424 | Merge | 30 | 1 | into [`prop:torus-knot-delta-q-writhe`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/torus-knot-delta-q-writhe.md); its case of two strands |
| [`prop:torus-knot-delta-q-writhe`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/torus-knot-delta-q-writhe.md) | 704 | Shorten | 250 | none | In one channel a torus knot only counts its crossings; the coupling formula rests on this |
| [`rem:force-carrier-channels-generic-q`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/force-carrier-intertwining-correspondence.md) | 223 | Shorten | 120 | none | A torus knot does not select one channel, which limits the coupling formula |
| [`prop:alpha-shift-torus-knot`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-shift-torus-knot.md) | 695 | Shorten | 450 | 8 (1 needed) | The order of the pole of a torus braid; claim 33 needs it |
| [`tbl:alpha-shift-torus-knot-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-shift-torus-knot-table-data.md) | 83 | Merge | 30 | 1 (1 needed) | into [`prop:alpha-shift-torus-knot`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-shift-torus-knot.md); two rows as an example |
| [`prop:positive-word-pole-order`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/positive-word-pole-order.md) | 435 | Merge | 150 | none | into [`prop:alpha-shift-torus-knot`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-shift-torus-knot.md); the same bound for every positive word, so the general statement comes first |
| [`prop:crystal-r-matrix-sub-lemma`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/crystal-r-matrix-sub-lemma.md) | 997 | Merge | 200 | none | into [`prop:alpha-shift-torus-knot`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-shift-torus-knot.md); the lemma about orders of matrix entries |
| [`prop:operator-valued-combiner-convergence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/operator-valued-combiner-convergence.md) | 500 | Speculations | 0 | none | A product over nucleons that no result uses |

### Confinement Normal-Form Forcing and the Per-Nucleon Shift

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:spectral-sequence-chirality-confinement-per-nucleon-shift-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/spectral-sequence-chirality-confinement-per-nucleon-shift-intro.md) | 280 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:per-nucleon-shift-additive-linearity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/per-nucleon-shift-additive-linearity.md) | 840 | Speculations | 0 | 2 | One result on volumes uses it |
| [`conj:confinement-nf-structure-forcing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-nf-structure-forcing.md) | 127 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`def:lp-duality-hypothesis-class`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/lp-duality-hypothesis-class.md) | 199 | MathlibContrib | 0 | 2 | Linear programs with equal primal and dual value |
| [`prop:lp-duality-hypothesis-iff-bounded`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/lp-duality-hypothesis-iff-bounded.md) | 811 | MathlibContrib | 0 | 1 | When that equality holds; general duality for linear programs |
| [`prop:confinement-nf-partial-proof`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-nf-partial-proof.md) | 1846 | Speculations | 0 | none | Partial proof of that conjecture |
| [`prop:confinement-categorical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-categorical.md) | 654 | Shorten | 250 | 1 | Only central elements survive; the algebraic side of confinement |
| [`rem:eigenbasis-structural-lemmas`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/eigenbasis-structural-lemmas.md) | 384 | Merge | 80 | none | into [`prop:confinement-categorical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-categorical.md); the trace as a sum over blocks |
| [`prop:exterior-square-borromean`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/exterior-square-borromean.md) | 1158 | Speculations | 0 | 1 | The number 45 read as pairs; one conjecture uses it |
| [`rem:alpha-em-categorical-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-em-categorical-trace.md) | 130 | Merge | 40 | none | into [`prop:torus-knot-delta-q-writhe`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/torus-knot-delta-q-writhe.md); the same formula for the coupling |
| [`rem:borromean-baryon-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/borromean-baryon-interpretation.md) | 87 | Recycle Bin | 0 | 1 | Repeats the definition of a baryon |
| [`rem:exterior-square-borromean-remarks`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/exterior-square-borromean-remarks.md) | 119 | Speculations | 0 | none | Goes with the number 45 |

### Plancherel Measure Boundedness and Spectral-Sequence Collapse

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-plancherel-alpha-ribbon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/intro-plancherel-alpha-ribbon.md) | 317 | Shorten | 120 | none | Section opening |
| [`prop:molien-weight-probability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/molien-weight-probability.md) | 488 | Keep | 488 | 4 (2 needed) | The weights of the blocks add up to one; claim 33 needs it |
| [`def:deep-block-trace-mass`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/deep-block-trace-mass.md) | 407 | Keep | 407 | 3 (2 needed) | The part of the trace in deep blocks; claim 33 needs it |
| [`prop:plancherel-term-7-rescaling`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/plancherel-term-7-rescaling.md) | 980 | Shorten | 500 | 3 (2 needed) | How that part changes with the scale; claim 33 needs it |
| [`tbl:unified-curvature-rank-mass-formula-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/unified-curvature-rank-mass-formula-table-data.md) | 112 | Speculations | 0 | none | Table of a mass formula with free coefficients |
| [`rem:curvature-rank-mass-free-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/curvature-rank-mass-free-data.md) | 268 | Speculations | 0 | none | Says that the formula can give any number; worth a short home with the table |
| [`tbl:plancherel-weight-boundedness-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/plancherel-weight-boundedness-table-data.md) | 103 | Merge | 40 | none | into [`prop:molien-weight-probability`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/molien-weight-probability.md); the case of three strands as its example |
| [`prose:hochschild-e-infinity-chirality-lp-selection-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hochschild-e-infinity-chirality-lp-selection-intro.md) | 141 | Shorten | 80 | none | Section opening |
| [`conj:e-infinity-page-identifications`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/e-infinity-page-identifications.md) | 84 | Speculations | 0 | none | Conjecture, stays open there |
| [`thm:frobenius-codim-universal`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/frobenius-codim-universal.md) | 1539 | MathlibContrib | 0 | 1 | General, for a Frobenius algebra; for the trace of the model its hypothesis fails from three strands on |
| [`tbl:e-infinity-page-identifications-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/e-infinity-page-identifications-table-data.md) | 109 | Speculations | 0 | none | Goes with its conjecture |
| [`prop:bar-self-dual-confinement-band`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bar-self-dual-confinement-band.md) | 233 | Keep | 233 | 1 (1 needed) | The values of q between the two golden limits; claims 32, 34, 35 need it |
| [`prop:bar-t-duality-aether`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bar-t-duality-substrate.md) | 894 | Shorten | 350 | 3 (1 needed) | Inverting q on the elliptic curves of the Descartes family; claims 32, 34, 35 need it |
| [`prop:weak-spectral-completeness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/weak-spectral-completeness.md) | 1396 | Shorten | 650 | 2 (1 needed) | The eight joint projectors of three separate pairs of strands; claims 32, 34, 35 need it |
| [`rem:weak-spectral-completeness-ranks`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/weak-spectral-completeness-ranks.md) | 1046 | Shorten | 250 | none | Their ranks |
| [`def:weak-symmetric-normalization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/weak-symmetric-normalization.md) | 41 | Speculations | 0 | none | A polynomial that no result uses |
| [`prop:knot-operator-lp-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/knot-operator-lp-selection.md) | 1150 | Speculations | 0 | none | A second selection program; no result uses it |

### Compléments sur l'anneau de Habiro: Complements on the Habiro Ring

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mass-complements-habiro-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/mass-complements-habiro-intro.md) | 197 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:adelic-base-ring-integration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/adelic-substrate-integration.md) | 227 | Speculations | 0 | none | An outlook without a statement |
| [`rem:motivic-base-ring-canonicity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/motivic-substrate-canonicity.md) | 227 | Speculations | 0 | none | An outlook without a statement |
| [`rem:q-clt-jsj-mass-scaling`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-clt-jsj-mass-scaling.md) | 522 | Speculations | 0 | none | A proposal for heavy atoms |
| [`rem:waist-pairing-bridge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/waist-pairing-bridge.md) | 740 | Merge | 120 | none | into [`rem:trace-ledger`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/trace-ledger.md); the pairing of two halves of a closed braid |
| [`rem:operator-selection-lp-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/operator-selection-lp-interpretation.md) | 420 | Merge | 80 | none | into [`rem:operator-selection-lp-degeneracy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/operator-selection-lp-degeneracy.md); the case of three strands |
| [`rem:color-superconductivity-borromean`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/color-superconductivity-borromean.md) | 871 | Speculations | 0 | none | Marked as a reading, not a theorem |
| [`rem:sdp-degeneracy-at-metallic-coincidence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/sdp-degeneracy-at-metallic-coincidence.md) | 478 | Speculations | 0 | none | Numerical observation |
| [`rem:universal-braid-branching-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/universal-braid-branching-comparison.md) | 145 | Recycle Bin | 0 | none | Numbers at one value of q |
| [`rem:hecke-convergence-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hecke-convergence-bound.md) | 119 | Recycle Bin | 0 | none | An estimate stated without a proof |
| [`rem:volume-perturbation-formula`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/volume-perturbation-formula.md) | 91 | Speculations | 0 | none | A proposed formula without a source or a user |
| [`rem:z-habiro-ring-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/z-habiro-ring-remark.md) | 91 | Speculations | 0 | none | Goes with the second completion |
| [`rem:two-row-projection-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/two-row-projection-remark.md) | 42 | Recycle Bin | 0 | none | Says that a projection is a projection |
| [`rem:he4-channel-active-set`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/he4-channel-active-set.md) | 445 | Speculations | 0 | none | Goes with the conjecture on active blocks |
| [`rem:diagonal-insertion-cycle-factorization-convergence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/diagonal-insertion-cycle-factorization-convergence.md) | 463 | Speculations | 0 | none | Goes with the expansion of the trace |
| [`rem:jet-prefix-gb-filtration-evidence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/jet-prefix-gb-filtration-evidence.md) | 56 | Speculations | 0 | none | Goes with the body-order series |
| [`rem:nuclear-body-order-tjon-band-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/nuclear-body-order-tjon-band-prior-art.md) | 182 | Speculations | 0 | none | Sources for the body-order series |
| [`rem:q-difference-hypertranscendence-galois-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-difference-hypertranscendence-galois-remark.md) | 561 | Speculations | 0 | none | Sources for the theorem on q-difference equations |
| [`rem:springer-fibre-convention-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/springer-fibre-convention-scope.md) | 308 | MathlibContrib | 0 | none | Goes with the theorems on Springer fibres |
| [`prop:nilpotent-jordan-form-over-a-ring`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/nilpotent-jordan-form-over-a-ring.md) | 668 | MathlibContrib | 0 | none | Jordan form over any ring; no page uses it |
| [`thm:specht-module-recognition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/specht-module-recognition.md) | 647 | MathlibContrib | 0 | 1 | How to recognise a Specht module; general |
| [`rem:springer-from-point-counts-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/springer-from-point-counts-scope.md) | 119 | MathlibContrib | 0 | none | Goes with the theorems on Springer fibres |
| [`thm:garsia-procesi-springer`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/garsia-procesi-springer.md) | 1895 | MathlibContrib | 0 | none | The Springer representation over any ring; general |
| [`rem:bring-curve-weyl-e8-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bring-curve-weyl-e8-prior-art.md) | 116 | Speculations | 0 | none | A source on tritangent planes; belongs with Bring's surface or nowhere |
| [`rem:milnor-triple-linking-seifert-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/milnor-triple-linking-seifert-prior-art.md) | 176 | Merge | 50 | none | into [`prop:brunnian-binding-channel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/brunnian-binding-channel.md); its source |
| [`rem:braid-third-order-winding-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/braid-third-order-winding-scope.md) | 207 | Speculations | 0 | none | A source for a third-order winding that is not used |
| [`rem:alpha-cluster-model-g-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/alpha-cluster-model-g-closure.md) | 495 | Speculations | 0 | none | A cluster model with measured inputs |
| [`rem:bk-coordination-multiplicity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bk-coordination-multiplicity.md) | 921 | Speculations | 0 | none | Goes with the body-order series |
| [`rem:binding-period-statistic-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-period-statistic-reading.md) | 252 | Speculations | 0 | none | Goes with the body-order series |
| [`rem:ramanujan-equation-connection-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/ramanujan-equation-connection-prior-art.md) | 291 | Speculations | 0 | none | Sources for the q-difference equation |
| [`rem:birkhoff-qdifference-riemann-problem-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/birkhoff-qdifference-riemann-problem-prior-art.md) | 264 | Speculations | 0 | none | Sources for the q-difference equation |
| [`rem:square-series-multisummability-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/square-series-multisummability-prior-art.md) | 344 | Speculations | 0 | none | Sources for the q-difference equation |
| [`rem:electron-period-base-cohomology`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/electron-period-base-cohomology.md) | 43 | Speculations | 0 | none | Goes with the period recurrence |
| [`rem:wenzl-A-operator-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/wenzl-A-operator-remark.md) | 64 | Speculations | 0 | none | Goes with its definition |

### Compléments sur les pièces du dilogarithme: Complements on Dilogarithms

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mass-complements-dilogarithm-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/mass-complements-dilogarithm-intro.md) | 135 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:phi-b-bar-parity-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/phi-b-bar-parity-interpretation.md) | 166 | Speculations | 0 | none | Goes with the page on phases |
| [`rem:q-beta-c-k-recursion-from-habiro-q-difference-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-beta-c-k-recursion-from-habiro-q-difference-interpretation.md) | 57 | Speculations | 0 | none | Goes with the recursion reading |
| [`rem:hahn-exton-connection-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hahn-exton-connection-prior-art.md) | 233 | Speculations | 0 | none | Sources for the q-Bessel equation |
| [`rem:reeb-exceptional-divisor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/reeb-exceptional-divisor.md) | 285 | Speculations | 0 | none | A picture of the Reeb flow; nothing here uses it |
| [`rem:vertex-operator-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/vertex-operator-remark.md) | 105 | Speculations | 0 | none | The same picture for vertex operators |
| [`rem:hecke-charge-mass-duality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hecke-charge-mass-duality.md) | 394 | Speculations | 0 | none | No page uses it |
| [`rem:q-reeb-flow-on-color-coords-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-reeb-flow-on-color-coords-remark.md) | 95 | Speculations | 0 | none | Goes with the picture of the Reeb flow |
| [`rem:breit-wheeler-vertex-literature`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/breit-wheeler-vertex-literature.md) | 250 | Speculations | 0 | none | Sources on photons and knotted light; belongs with pair production |
| [`rem:categorical-transfer-matrix-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/categorical-transfer-matrix-properties.md) | 723 | Speculations | 0 | none | No page uses it |
| [`rem:hecke-markov-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hecke-markov-interpretation.md) | 491 | Shorten | 150 | none | The Hecke algebra as a Markov chain, a useful picture |
| [`tbl:hecke-markov-interpretation-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hecke-markov-interpretation-table-data.md) | 155 | Merge | 60 | none | into [`rem:hecke-markov-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/hecke-markov-interpretation.md); its dictionary |
| [`rem:markov-lambda-knot-operations`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/markov-lambda-knot-operations.md) | 156 | Speculations | 0 | none | No page uses it |
| [`rem:q-gaussian-obstruction-at-q0-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-gaussian-obstruction-at-q0-comparison.md) | 56 | Recycle Bin | 0 | none | Numbers at one value of q |
| [`rem:feynman-classical-limit-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/feynman-classical-limit-interpretation.md) | 306 | Shorten | 150 | none | What the trace becomes at q = 1 |
| [`rem:qz-bicompletion-properties`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/qz-bicompletion-properties.md) | 135 | Speculations | 0 | none | Goes with the brane-tower sum |
| [`rem:q-pochhammer-partial-product-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-pochhammer-partial-product-remark.md) | 63 | Recycle Bin | 0 | none | Repeats the definition |

### Compléments sur la mesure de Plancherel: Complements on Spectral Bounds

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mass-complements-plancherel-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/mass-complements-plancherel-intro.md) | 187 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:chirality-from-frobenius-self-pairing-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/chirality-from-frobenius-self-pairing-scope.md) | 79 | Speculations | 0 | none | About a statement of another chapter; nothing here uses it |
| [`rem:ks-finiteness-via-diamond-lemma`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/ks-finiteness-via-diamond-lemma.md) | 51 | Speculations | 0 | none | A source note without a user |
| [`rem:q-dimension-layer-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/q-dimension-layer-remark.md) | 46 | Recycle Bin | 0 | none | Repeats the definition |
| [`rem:torus-knot-top-channel-decoration-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/torus-knot-top-channel-decoration-remark.md) | 141 | Merge | 40 | none | into [`def:torus-knot-top-channel-decoration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/torus-knot-top-channel-decoration.md); why the smaller number of strands is taken |
| [`rem:binding-alpha-shift-extension`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-alpha-shift-extension.md) | 175 | Speculations | 0 | none | A proposed formula for light nuclei |
| [`rem:binding-alpha-shift-extension-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/binding-alpha-shift-extension-context.md) | 820 | Speculations | 0 | none | Goes with that formula |
| [`rem:bound-state-frobenius-self-dual-channel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/bound-state-frobenius-self-dual-channel.md) | 88 | Speculations | 0 | none | A proposal for the hydrogen molecule |
| [`rem:exterior-square-borromean-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/exterior-square-borromean-comparison.md) | 55 | Speculations | 0 | none | Goes with the number 45 |
| [`rem:plancherel-weight-boundedness-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/plancherel-weight-boundedness-comparison.md) | 59 | Recycle Bin | 0 | none | Numbers for small cases |
| [`rem:plancherel-weight-boundedness-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/plancherel-weight-boundedness-interpretation.md) | 59 | Recycle Bin | 0 | none | Numbers for small cases |
| [`rem:spectral-sequence-collapse-centre-projection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/spectral-sequence-collapse-centre-projection.md) | 303 | Merge | 80 | none | into [`prop:confinement-categorical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-categorical.md); the mass is a sum over the centre |
| [`rem:spectral-sequence-collapse-strata`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/spectral-sequence-collapse-strata.md) | 361 | Speculations | 0 | none | A duality that fails on the centre; worth a short home |
| [`rem:confinement-curvature-rank`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/confinement-curvature-rank.md) | 435 | Speculations | 0 | none | Goes with the mass formula with free coefficients |
| [`rem:chirality-residue-mass-term-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/chirality-residue-mass-term-interpretation.md) | 34 | Speculations | 0 | none | The term is in another chapter |
| [`rem:gram-matrix-spectral-connection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/gram-matrix-spectral-connection.md) | 999 | Shorten | 250 | none | Where the trace form is degenerate and where it is not |
| [`rem:knot-factor-amphicheiral-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/knot-factor-amphicheiral-comparison.md) | 147 | Speculations | 0 | none | Numbers for one knot |

## Literature checked

Not applicable. This is an editorial assessment and derives nothing.
