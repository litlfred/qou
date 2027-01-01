# Chapter "Post-Wall Archimedean Period and Three-Calibration Realisation": a proposal for each block

Status: accepted by the owner as the plan on 2027-01-01 (*"A Accept all three (Recommended)"*, relayed by the swarm manager). No page is moved, changed or retired by this document. Before a block leaves, its full proof and its users are read, and the owner sees the shortened texts.

| | Now | After |
|---|---|---|
| Blocks, with their proofs | 548 | 80 |
| Propositions, theorems and lemmas | 129 | 29 |
| Words | 172,446 | about 18,000 |

This chapter has the most blocks, and the cut is the deepest. Only 4 of its 129 results are needed by the claims and the themes, and 55 are used by no other definition, result or conjecture.

**What stays:** the mass chart built from slots, with its assumptions; what a trace can see, and the weight of each block; the Borromean complement and the volume conjecture, by which a volume enters; the closed atom word as a chain of nucleons; the photon's action on blocks; Koide's relation; the step from the electron to the muon; the inversion of q; and the relation for the proton mass.

**What leaves for MathlibContrib:** the coloured Jones and volume theorems, polylogarithms at roots of unity, families of elliptic curves, quiver Hecke algebras, Demazure characters, the one-loop torsion of knots, the Jacobi triple product and the Verma cube. Good general mathematics that the narrative does not use.

**What leaves for the speculations:** the mass as a tower of logarithms and the six-term formula built on it, the brane tower, dressed quark masses, the lepton tower, the crystal reading, and 28 conjectures, each still open. I have not checked that each has its bean; that is to be done before any move.

The chapter would then be about one coherent subject: how a braid gets a mass. Where it stands in the order of the chapters is a question for #22560.

| Proposal | Blocks | Proofs with them | Words now | Words after |
|---|---|---|---|---|
| Keep | 6 | 1 | 1,331 | 1,331 |
| Shorten | 48 | 25 | 31,470 | 13,740 |
| Merge | 46 | 15 | 15,484 | 2,970 |
| MathlibContrib | 43 | 29 | 28,103 | 0 |
| Speculations | 228 | 51 | 81,884 | 0 |
| Recycle Bin | 49 | 2 | 11,051 | 0 |
| **All** | 420 | 123 | 169,323 | 18,041 |

The table counts a proof with its result. Five proofs in this folder belong to results of other chapters, so its total is a little lower than the folder's.

## How to read the table

- *Words* counts a block with its proof. *After* is a target, not a finished text. For a merge it is what the other page gains.
- *Used by* counts the definitions, results and conjectures anywhere in the paper that use or link the block. "Needed" are those that the 35 claims or the five themes need.
- A proof goes where its result goes. For *Keep*, the proof is unchanged.
- *Speculations* is `folio/speculative-open-problems`. *MathlibContrib* is the package of general Lean results; a proposal for it says what fits there, not that the Lean is ready.
- I read the opening statement of each block, and not the full proofs. Accuracy played no role.

## What must be settled with other chapters

- **Conjectures.** `conj:gb-depth-period-correspondence`, `conj:bring-figure-eight-depth-2-witness`, `conj:archimedean-realisation-volume-compatibility`, `conj:hecke-monodromy-step-two`, `conj:bridge-a-factorizable-action`, `conj:categorical-higgs-mechanism`, `conj:borromean-bloch-group-element`, `conj:per-braid-mass-tower`, `conj:stokes-dt-bps-bridge`, `conj:jet-tower-uniform-delta-max`, `conj:homological-shell-condensation`, `conj:tau-M-asymptotic-rep-theory`, `conj:cyclotomic-depth3-dimension-synthesis`, `conj:cyclotomic-dimension-synthesis-all-depths`, `conj:canonical-closure-torus-chain`, `conj:reeb-linking-cwf-normalization`, `conj:knot-factor-frobenius-pairing`, `conj:hook-weight-derivation`, `conj:joint-tower-sdp-confinement`, `conj:dim-master-pentagon`, `conj:terms-2-6-higher-operations`, `conj:canonical-knot-id-sdp`, `conj:rho-k-pair-gen-canonical-form`, `conj:mass-formula-regime-switching`, `conj:six-term-per-derivation-weights`, `conj:isospin-from-canonical-bowtie`, `conj:atomic-q-reeb-universal-rho`, `conj:crystal-basis-resolves-mass-tower-open-problems` would go to the speculative volume and stay open there.
- **The old rule for a proton next to a neutron.** Five blocks go to the Recycle Bin on the advice of the flavour audit (bean qou-flv1): `prop:chi-lambda-w0-sign-weighting` with its comparison, `rem:delta-skein-aether-identity`, `cor:spectral-decomposition-qvalue` and `rem:pn-bond-cannot-be-extremal`. The audit proposes the same for `conj:isospin-from-canonical-bowtie`; I propose the speculations, because a conjecture is not dropped without the owner.
- **A theorem that loses a link.** `thm:frobenius-codim-universal`, which the previous chapter sends to MathlibContrib, links the six-term formula; that link goes.
- **Two results in the chapter on q-geometry,** one of them needed by the claims, use the volume conjecture for the knot 5₂. The theorem would be cited there from MathlibContrib.
- **Links to change** in pages that stay, or whose chapter I have not read yet:
  - `ident:mass-endomorphism-tower`, used by `prop:topological-mass-formula-algebraic`
  - `thm:volume-conjecture-five-two`, used by `prop:five-two-volume-constant`, `conj:kashaev-volume-conjecture`, `thm:five-two-ohtsuki-growth-rate`
  - `thm:volume-conjecture-well-posed`, used by `conj:kashaev-volume-conjecture`, `prop:vol-through-tau`
  - `thm:coloured-jones-connected-sum-volume`, used by `conj:kashaev-volume-conjecture`
  - `rem:kashaev-volume-density`, used by `cor:habiro-expansion-atomic`
  - `rem:dilog-saddle-regime`, used by `conj:q-zero-stokes-region-identification`
  - `conj:gb-depth-period-correspondence`, used by `prop:b1-torus-knot-rows-theorem`, `conj:b1-hyperbolic-rows-theorem`
  - `thm:mtower-jacobi-triple-product-rothe`, used by `prop:garoufalidis-wheeler-pochhammer-monodromy`
  - `prop:short-smoothings-volume-zero`, used by `conj:kashaev-volume-conjecture`
  - `lem:tower-pair-equality-fixed-level`, used by `prop:topological-mass-formula-algebraic`
  - `prop:graded-trace-residue-split`, used by `conj:gs-spectral-decomposition-existence`
  - `prop:cyclotomic-cl3-orbit-sum-general`, used by `def:two-filtration-bridge-general`
  - `rem:wigner-np-pairing`, used by `def:derived-mass-formula-light-isotopes`
  - `conj:knot-factor-frobenius-pairing`, used by `thm:frobenius-codim-universal`
  - `thm:graded-hecke-energy-degree-bound`, used by `ident:borromean-baryon-mass-formula`
  - `conj:canonical-knot-id-sdp`, used by `def:recursive-atom-atlas`
  - `def:six-term-mass-expression`, used by `thm:frobenius-codim-universal`
  - `prop:h3-frobenius-casimir-markov-trace`, used by `prop:proton-residual-not-partition-sum`
  - `rem:conway-kt-vol-injectivity-test`, used by `def:qou-infra-discharges-goncharov-zeta5`

## The proposals

### Post-Wall Archimedean Period and Three-Calibration Realisation

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-archimedean-realization-kashaev`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-archimedean-realization-kashaev.md) | 252 | Shorten | 200 | none | One opening for the shorter chapter |
| [`rem:pre-tau-vs-post-tau`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pre-tau-vs-post-tau.md) | 171 | Shorten | 120 | none | Which statements are algebra and which use real numbers; the reader needs this once |
| [`rem:vol-as-motivic-period`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vol-as-motivic-period.md) | 183 | Merge | 40 | 1 | into [`conj:kashaev-volume-conjecture`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/kashaev-volume-conjecture.md); the volume as a period, in one sentence |
| [`rem:kashaev-as-archimedean-realization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/kashaev-as-archimedean-realization.md) | 136 | Merge | 40 | 3 (1 needed) | into [`conj:kashaev-volume-conjecture`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/kashaev-volume-conjecture.md); one needed page links it, and can link the conjecture |
| [`rem:phi-q-tower-algebraic-stratification`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/phi-q-tower-algebraic-stratification.md) | 617 | Speculations | 0 | 1 | Goes with the tower of logarithms |
| [`rem:photon-channel-wedderburn-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/photon-channel-wedderburn-chain.md) | 141 | Speculations | 0 | 1 | A reading of the colour cubic |
| [`ident:mass-endomorphism-tower`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-endomorphism-tower.md) | 192 | Speculations | 0 | 4 | A model of the mass as a tower of logarithms; the claims use the slot cost instead |
| [`rem:mass-endomorphism-tower-phi-q-history`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-endomorphism-tower-phi-q-history.md) | 62 | Speculations | 0 | 1 | Goes with the tower of logarithms |
| [`rem:quantum-dilog-convergence-scope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/quantum-dilog-convergence-scope.md) | 83 | MathlibContrib | 0 | none | Goes with the convergence of the infinite product |
| [`conj:kashaev-volume-conjecture`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/kashaev-volume-conjecture.md) | 806 | Shorten | 350 | 5 | The conjecture that links coloured Jones polynomials to volume; cited, and named wherever a volume is used |
| [`thm:volume-conjecture-five-two`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/volume-conjecture-five-two.md) | 800 | MathlibContrib | 0 | 4 (1 needed) | The volume conjecture for one knot; general, and needed in the chapter on q-geometry through its citation |
| [`thm:volume-conjecture-well-posed`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/volume-conjecture-well-posed.md) | 513 | MathlibContrib | 0 | 2 | General theorem on links and their volumes |
| [`thm:coloured-jones-five-two-braid`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/coloured-jones-five-two-braid.md) | 643 | MathlibContrib | 0 | 1 | General theorem on links and their volumes |
| [`thm:coloured-jones-connected-sum-volume`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/coloured-jones-connected-sum-volume.md) | 597 | MathlibContrib | 0 | 1 | General theorem on links and their volumes |
| [`rem:kashaev-volume-density`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/kashaev-volume-density.md) | 251 | Recycle Bin | 0 | 1 | Marked as superseded on the page itself |
| [`rem:two-tier-scaling-pq`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/two-tier-scaling-pq.md) | 553 | Shorten | 200 | none | What is scale and what is topology in a mass |
| [`prose:archimedean-period-factorisation-borromean-trace-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/archimedean-period-factorisation-borromean-trace-intro.md) | 213 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:vol-through-tau`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vol-through-tau.md) | 749 | Shorten | 300 | 1 | How a volume enters through the last step, under the volume conjecture |
| [`rem:vol-through-tau-exclusivity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vol-through-tau-exclusivity.md) | 194 | Merge | 60 | 1 | into [`prop:vol-through-tau`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vol-through-tau.md); that this is the only way is not proved |
| [`rem:dilog-saddle-regime`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/dilog-saddle-regime.md) | 105 | Speculations | 0 | 1 | A picture of the saddle point; one page links it |
| [`rem:figure-8-archimedean-illustration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/figure-8-archimedean-illustration.md) | 439 | Shorten | 200 | 2 | The plainest example: the figure-eight knot |
| [`conj:gb-depth-period-correspondence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/gb-depth-period-correspondence.md) | 823 | Speculations | 0 | 3 | Conjecture, stays open there |
| [`rem:cl3-zeta5-geometric-realization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cl3-zeta5-geometric-realization.md) | 648 | Speculations | 0 | none | Values of the trilogarithm read as masses; no claim needs them |
| [`conj:bring-figure-eight-depth-2-witness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/bring-figure-eight-depth-2-witness.md) | 493 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:crossed-module-euler-characteristic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crossed-module-euler-characteristic.md) | 460 | Merge | 60 | 1 | into [`thm:borromean-complement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-complement.md); the sum of the six crossings |
| [`rem:geom-bridge-status`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/geom-bridge-status.md) | 143 | Speculations | 0 | none | The status of a conjectured bridge |
| [`prop:borromean-trace-convolution`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-trace-convolution.md) | 597 | Merge | 60 | none | into [`thm:borromean-complement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-complement.md); the sum of the six crossings |
| [`prop:quantum-integer-excess`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/quantum-integer-excess.md) | 285 | Speculations | 0 | none | An inequality for quantum integers that no result uses |

### Markov-Tower Slot Ratios, Jackson Trace Logarithms, and Bilateral Rothe Identities

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mtower-slot-ratio-rothe-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-slot-ratio-rothe-intro.md) | 185 | Shorten | 100 | none | Section opening |
| [`def:mtower-slot-ratio`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-slot-ratio.md) | 138 | Keep | 138 | 5 (1 needed) | The ratio from which the cost of a slot is made; claim 31 needs it |
| [`prop:mtower-pairing-telescope`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-pairing-telescope.md) | 329 | Shorten | 180 | none | The product of all ratios is the trace itself |
| [`prop:mtower-q-base`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-q-base.md) | 98 | Keep | 98 | 2 (2 needed) | The weights of the slots as a geometric series; claim 31 needs it |
| [`rem:mtower-q-base-product-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rem-mtower-q-base-product-form.md) | 71 | Merge | 30 | none | into [`prop:mtower-q-base`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-q-base.md); the same as a product |
| [`prop:mtower-radial-trace-log`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-radial-trace-log.md) | 441 | Shorten | 300 | 4 (3 needed) | The cost as the logarithm of a trace; claim 31 needs it |
| [`prop:mtower-verma-bar-and-framing-selection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-verma-bar-and-framing-selection.md) | 688 | Shorten | 400 | 2 (2 needed) | Inversion of q and framing select the form of that logarithm; claim 31 needs it |
| [`rem:mtower-jackson-nodes-and-dot-action`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rem-mtower-jackson-nodes-and-dot-action.md) | 78 | Merge | 30 | 1 (1 needed) | into [`prop:mtower-radial-trace-log`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-radial-trace-log.md); where its nodes lie |
| [`rem:mtower-radial-trace-log-premise`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rem-mtower-radial-trace-log-premise.md) | 489 | Shorten | 200 | 1 (1 needed) | What those identities prove about mass and what is assumed |
| [`thm:mtower-jacobi-triple-product-rothe`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-jacobi-triple-product-rothe.md) | 872 | MathlibContrib | 0 | 2 | The finite Jacobi triple product over any ring |
| [`prop:mtower-verma-origin`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-verma-origin.md) | 288 | Keep | 288 | 2 (1 needed) | The slot as a Verma module; claim 31 needs it |
| [`rem:mtower-verma-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-verma-reading.md) | 244 | Shorten | 120 | 1 | What one more assumption would fix |
| [`prop:verma-cube-lambda-minus-one`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/verma-cube-lambda-minus-one.md) | 1316 | MathlibContrib | 0 | 1 | An exterior cube of a Verma module; general |
| [`rem:verma-cube-fixed-q-exceptions`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/verma-cube-fixed-q-exceptions.md) | 300 | MathlibContrib | 0 | 2 | An exterior cube of a Verma module; general |
| [`prop:verma-cube-bad-q-algebraic-units`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/verma-cube-bad-q-algebraic-units.md) | 997 | MathlibContrib | 0 | none | An exterior cube of a Verma module; general |

### Framed Colour-Tower Invariance and $K_0$-Valued Mass States

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mtower-framed-colour-k0-states-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-framed-colour-k0-states-intro.md) | 195 | Shorten | 100 | none | Section opening |
| [`prop:mtower-markov-moves`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-markov-moves.md) | 514 | Shorten | 250 | none | The ratios do not change under the two moves of braids, which a mass needs |
| [`cor:mtower-two-slot-cumulant-vanishes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-two-slot-cumulant-vanishes.md) | 144 | Merge | 40 | none | into [`prop:mtower-markov-moves`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-markov-moves.md); two neighbouring slots are independent |
| [`lem:ursell-pair-regrouping`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/ursell-pair-regrouping.md) | 341 | Speculations | 0 | none | Goes with the tower of logarithms |
| [`rem:mtower-markov-moves-failures`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-markov-moves-failures.md) | 123 | Merge | 40 | none | into [`prop:mtower-markov-moves`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-markov-moves.md); what fails |
| [`prop:mtower-framed-colour-tower`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-framed-colour-tower.md) | 609 | Shorten | 300 | 1 | The same for every colour |
| [`rem:mtower-network-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-network-reading.md) | 254 | Speculations | 0 | none | A reading without a user |
| [`rem:mtower-ladder-log-det`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-ladder-log-det.md) | 184 | Speculations | 0 | 1 | A reading without a user |
| [`prop:mtower-nucleon-colour-recurrence-and-jtp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-nucleon-colour-recurrence-and-jtp.md) | 1160 | Speculations | 0 | none | Recurrences and data for one word |
| [`rem:mtower-nucleon-colour-symbolic-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rem-mtower-nucleon-colour-symbolic-data.md) | 510 | Speculations | 0 | 1 | Recurrences and data for one word |
| [`def:mass-tower-colour-fidelity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-colour-fidelity.md) | 1794 | Shorten | 900 | 3 (1 needed) | The chart that turns a braid word into a mass; claim 31 needs it |
| [`rem:nucleon-colour-trace-habiro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/nucleon-colour-trace-habiro.md) | 247 | Speculations | 0 | none | A reading without a user |
| [`def:slot-cost`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/slot-cost.md) | 138 | Keep | 138 | none | The cost of one slot, the heart of the mass; claim 31 needs it |
| [`rem:mtower-assumed-principles`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-assumed-principles.md) | 1901 | Shorten | 900 | 4 (2 needed) | The assumptions of the mass; 1,900 words now; claim 31 needs it |
| [`def:mass-tower-su-q2-valued`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-su-q2-valued.md) | 284 | Keep | 284 | none | The mass with values in the representations |
| [`prop:mass-states-classification`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-states-classification.md) | 385 | Keep | 385 | none | Which readings of that value are possible |
| [`rem:slot-fock-trace-factorises`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rem-slot-fock-trace-factorises.md) | 219 | Speculations | 0 | none | A reading without a user |

### Ideal-Tetrahedron Gluing, Shape Fields, and Rivin Concavity

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`conj:archimedean-realisation-volume-compatibility`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/archimedean-realisation-volume-compatibility.md) | 110 | Speculations | 0 | none | Conjecture, stays open there |
| [`thm:finite-volume-relative-simplicial-volume`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/finite-volume-relative-simplicial-volume.md) | 2746 | MathlibContrib | 0 | 1 | General theorem on links and their volumes |
| [`thm:hyperbolic-volume-topological-invariant`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hyperbolic-volume-topological-invariant.md) | 877 | MathlibContrib | 0 | 1 | General theorem on links and their volumes |
| [`thm:borromean-complement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-complement.md) | 1936 | Shorten | 700 | 4 | The two octahedra of the Borromean rings; the volume of the nucleon rests on this |
| [`rem:generic-qou-discrete-symmetry-cpt-exhaustion-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/generic-qou-discrete-symmetry-cpt-exhaustion-comparison.md) | 265 | Recycle Bin | 0 | none | Numerical check, not a statement |

### Rogers–Abel Five-Term Identities, State-Integral Residues, and Poly-Jets

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:rogers-abel-state-integral-polyjets-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rogers-abel-state-integral-polyjets-intro.md) | 225 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:state-integral-lattice-finite-rank`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/state-integral-lattice-finite-rank.md) | 539 | MathlibContrib | 0 | none | General theorem; no page of the narrative uses it |
| [`prop:cl2-pentagon-and-faddeev-partial`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cl2-pentagon-and-faddeev-partial.md) | 328 | MathlibContrib | 0 | none | General theorem; no page of the narrative uses it |

### Crossings, monodromy and cocentre descent

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:reeb-complement-cocentre-descent-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/reeb-complement-cocentre-descent-intro.md) | 223 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:no-crossing-graded-mass`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/no-crossing-graded-mass.md) | 570 | Shorten | 250 | none | A mass has no pole at q = 1, so no crossing can multiply it by a term with one |
| [`conj:hecke-monodromy-step-two`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hecke-monodromy-step-two.md) | 967 | Speculations | 0 | 2 | Conjecture, stays open there |
| [`prop:hecke-burau-cusp-elliptic-monodromy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hecke-burau-cusp-elliptic-monodromy.md) | 497 | Speculations | 0 | 1 | Goes with its conjecture |
| [`prop:twisted-legendre-picard-fuchs`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/twisted-legendre-picard-fuchs.md) | 560 | MathlibContrib | 0 | 1 | Classical families of elliptic curves, over any ring |
| [`prop:weierstrass-gauss-manin-connection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/weierstrass-gauss-manin-connection.md) | 488 | MathlibContrib | 0 | 1 | Classical families of elliptic curves, over any ring |
| [`prop:tate-curve-cusp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/tate-curve-cusp.md) | 644 | MathlibContrib | 0 | none | Classical families of elliptic curves, over any ring |
| [`conj:bridge-a-factorizable-action`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/bridge-a-factorizable-action.md) | 678 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:vertex-operator-dictionary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vertex-operator-dictionary.md) | 156 | Speculations | 0 | none | A dictionary to vertex algebras without a user |
| [`tbl:vertex-operator-dictionary-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vertex-operator-dictionary-table-data.md) | 281 | Speculations | 0 | none | A dictionary to vertex algebras without a user |
| [`thm:centre-cocentre-descent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/centre-cocentre-descent.md) | 909 | Shorten | 350 | 1 | A trace only sees the centre; general, and the reason why a mass is a trace |
| [`prop:mass-categorical-descent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-categorical-descent.md) | 660 | Merge | 120 | 1 | into [`thm:centre-cocentre-descent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/centre-cocentre-descent.md); the same for a mass |
| [`prop:atom-word-additive-readout`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/atom-word-additive-readout.md) | 793 | Merge | 80 | 1 | into [`thm:centre-cocentre-descent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/centre-cocentre-descent.md); a product over nucleons gives a sum |
| [`rem:wedderburn-trace-identity-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-trace-identity-context.md) | 278 | Merge | 40 | none | into [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md); the normalisation of its weights |
| [`prop:descended-counted-once`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/descended-counted-once.md) | 222 | Speculations | 0 | 1 | Goes with the brane tower |
| [`prop:descended-level-zero`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/descended-level-zero.md) | 998 | Speculations | 0 | 1 | Goes with the brane tower |
| [`rem:descended-level-zero-commutative-model`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/descended-level-zero-commutative-model.md) | 684 | Speculations | 0 | 1 | Goes with the brane tower |

### Jet-Tower Tail Bounds, Traced Pair Commutation, and Uniform Residuals

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:jet-tower-tail-bound-pair-commutation-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jet-tower-tail-bound-pair-commutation-intro.md) | 206 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:jet-tower-convergence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jet-tower-convergence.md) | 407 | Speculations | 0 | 2 | Goes with the brane tower |
| [`lem:vhat-pair-commutation-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vhat-pair-commutation-trace.md) | 379 | Speculations | 0 | 1 | Goes with the brane tower |
| [`prop:markov-pair-z2`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/markov-pair-z2.md) | 1336 | Shorten | 400 | 4 | The trace of two strands, and what it forces |
| [`def:jet-degree-operator`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jet-degree-operator.md) | 139 | Speculations | 0 | none | Goes with the brane tower |
| [`rem:pentagon-uv-commutation-significance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pentagon-uv-commutation-significance.md) | 125 | Speculations | 0 | none | Goes with the brane tower |
| [`prop:delta-max-uniform-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/delta-max-uniform-bound.md) | 919 | Speculations | 0 | 1 | Goes with the brane tower |
| [`rem:mass-tower-syt-cells`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-syt-cells.md) | 789 | Speculations | 0 | none | Goes with the brane tower |

### Knot-Indexed Convolution Grid and Non-Commutative Fourier Inversion

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-mutant-jones-bloch-group`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-mutant-jones-bloch-group.md) | 216 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:knot-indexed-convolution-grid`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-indexed-convolution-grid.md) | 635 | Speculations | 0 | 1 | A table of operations by depth; no result uses it |
| [`prop:knot-indexed-convolution-grid-hoefsmit`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-indexed-convolution-grid-hoefsmit.md) | 707 | Speculations | 0 | 1 | A table of operations by depth; no result uses it |
| [`rem:knot-indexed-convolution-grid-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-indexed-convolution-grid-context.md) | 92 | Speculations | 0 | 1 | A table of operations by depth; no result uses it |
| [`tbl:knot-indexed-convolution-grid-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-indexed-convolution-grid-table2-data.md) | 117 | Speculations | 0 | none | A table of operations by depth; no result uses it |
| [`conj:categorical-higgs-mechanism`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/categorical-higgs-mechanism.md) | 511 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:categorical-linking-operation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/categorical-linking-operation.md) | 676 | Speculations | 0 | none | Goes with its conjecture |
| [`rem:categorical-linking-operation-ewsb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/categorical-linking-operation-ewsb.md) | 40 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:knot-indexed-convolution-grid-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-indexed-convolution-grid-table1-data.md) | 238 | Speculations | 0 | none | A table of operations by depth; no result uses it |
| [`rem:wedderburn-as-noncomm-fourier-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-as-noncomm-fourier-context.md) | 65 | Merge | 40 | 1 | into [`thm:centre-cocentre-descent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/centre-cocentre-descent.md); the trace as a sum over blocks |

### Pieri Photon Shifts, Dilogarithm Limits, and Borromean Bloch Closure

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:pieri-photon-shift-borromean-bloch-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pieri-photon-shift-borromean-bloch-intro.md) | 289 | Shorten | 100 | none | Section opening |
| [`lem:degree-one-braid-trivial-volume`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/degree-one-braid-trivial-volume.md) | 1174 | Shorten | 400 | 2 | A braid that uses every crossing once has no volume |
| [`rem:closed-braid-simplicial-volume-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/closed-braid-simplicial-volume-remark.md) | 43 | Merge | 20 | none | into [`lem:hyperbolic-volume-not-linear`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hyperbolic-volume-not-linear.md); which volume is meant |
| [`prop:short-smoothings-volume-zero`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/short-smoothings-volume-zero.md) | 932 | Speculations | 0 | 1 | Goes with the brane tower |
| [`lem:hyperbolic-volume-not-linear`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hyperbolic-volume-not-linear.md) | 392 | Shorten | 200 | 1 | Volume is not a linear function of the braid |
| [`prop:pieri-photon-shift`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pieri-photon-shift.md) | 774 | Shorten | 300 | 2 | Which blocks a photon can reach |
| [`prop:q-product-zeros-not-cusps`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/q-product-zeros-not-cusps.md) | 393 | MathlibContrib | 0 | none | General theorem; no page of the narrative uses it |
| [`rem:faddeev-function-decay-phase`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/faddeev-function-decay-phase.md) | 738 | Speculations | 0 | none | A proposal for the phase of a decay |
| [`def:degree-two-baryon-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/degree-two-baryon-weight.md) | 146 | Speculations | 0 | 1 | A coefficient chosen for a mass formula |
| [`conj:borromean-bloch-group-element`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-bloch-group-element.md) | 563 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`rem:borromean-bloch-group-element-significance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-bloch-group-element-significance.md) | 495 | Speculations | 0 | none | Goes with its conjecture |
| [`prop:link-complement-first-homology`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/link-complement-first-homology.md) | 503 | MathlibContrib | 0 | none | General theorem; no page of the narrative uses it |

### Markov-Trace Ratio Resummation and Recursive Ascent

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-phi-q-markov-schur-weyl-tower`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-phi-q-markov-schur-weyl-tower.md) | 172 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`def:markov-axiom-recursive-ascent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/markov-axiom-recursive-ascent.md) | 75 | Speculations | 0 | none | A definition or note that goes with the recursive trace |
| [`conj:per-braid-mass-tower`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/per-braid-mass-tower.md) | 64 | Speculations | 0 | 2 | Conjecture, stays open there |
| [`thm:qcd-running-alpha-s-cks-and-r-ratio`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/qcd-running-alpha-s-cks-and-r-ratio.md) | 638 | Speculations | 0 | none | Polynomials of perturbation theory read as definitions; no claim needs them |
| [`rem:qcd-running-alpha-s-cks-and-r-ratio-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/qcd-running-alpha-s-cks-and-r-ratio-comparison.md) | 376 | Recycle Bin | 0 | none | Numerical check, not a statement |

### Koide Fibre Weights, the Lepton Mass Tower, and Donaldson–Thomas Parity

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:phi-q-lepton-mass-tower-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/phi-q-lepton-mass-tower-intro.md) | 276 | Shorten | 100 | none | Section opening |
| [`prop:koide-fibre-generation-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight.md) | 555 | Shorten | 350 | 2 | Koide's relation is the equal split of a vector over two blocks |
| [`rem:koide-fibre-generation-weight-layers`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight-layers.md) | 164 | Merge | 60 | none | into [`prop:koide-fibre-generation-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight.md); where its weights come from |
| [`rem:koide-fibre-generation-weight-readings`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight-readings.md) | 529 | Merge | 60 | 1 | into [`prop:koide-fibre-generation-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight.md); where its weights come from |
| [`rem:koide-fibre-generation-weight-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/koide-fibre-generation-weight-comparison.md) | 160 | Shorten | 100 | 1 | The comparison with the three measured masses |
| [`ident:lepton-mass-tower-canonical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/lepton-mass-tower-canonical.md) | 416 | Speculations | 0 | none | The lepton masses as a tower of volumes; the claims use the period relation instead |
| [`prop:h3-character-sum-of-sigma-power`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/h3-character-sum-of-sigma-power.md) | 545 | Speculations | 0 | 1 | The lepton masses as a tower of volumes; the claims use the period relation instead |
| [`ident:lepton-bring-surface-h3-3channel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/lepton-bring-surface-h3-3channel.md) | 212 | Speculations | 0 | none | The lepton masses as a tower of volumes; the claims use the period relation instead |
| [`ident:lepton-tower-h-n-plus-1-branching`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/conj-lepton-tower-h-n-plus-1-branching.md) | 132 | Speculations | 0 | 1 | The lepton masses as a tower of volumes; the claims use the period relation instead |
| [`prop:atom-braid-word-commutative`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/conj-atom-braid-exterior-algebra.md) | 532 | Speculations | 0 | none | Commuting crossings give a truncated polynomial algebra, not an exterior one; no claim needs it |
| [`def:dominant-blocks`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/dominant-blocks.md) | 430 | Speculations | 0 | 1 | Which block of a nuclear braid is largest; no claim needs it |
| [`prop:psd-trace-orthogonality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/conj-psd-trace-orthogonality.md) | 979 | Speculations | 0 | none | Which block of a nuclear braid is largest; no claim needs it |
| [`prop:three-halves-structural-factor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/three-halves-structural-factor.md) | 742 | Speculations | 0 | 1 | The lepton masses as a tower of volumes; the claims use the period relation instead |
| [`rem:three-halves-structural-factor-role`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/three-halves-structural-factor-role.md) | 138 | Speculations | 0 | none | The lepton masses as a tower of volumes; the claims use the period relation instead |
| [`rem:im-q-vs-p-skew`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rem-im-q-vs-p-skew.md) | 570 | Shorten | 250 | 1 (1 needed) | Two ways of losing information, which the reader should not confuse; claims 32, 34, 35 need it |
| [`rem:im-q-physical-role`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/conj-im-q-physical-role.md) | 1833 | Speculations | 0 | 2 | A proposal for the phase of a decay |
| [`prop:one-loop-prefactor-provenance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/one-loop-prefactor-provenance.md) | 757 | MathlibContrib | 0 | none | The one-loop term of the volume conjecture; general |
| [`rem:one-loop-prefactor-provenance-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/one-loop-prefactor-provenance-context.md) | 1700 | MathlibContrib | 0 | 1 | The one-loop term of the volume conjecture; general |
| [`prop:two-bridge-one-loop-torsion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/two-bridge-one-loop-torsion.md) | 1004 | MathlibContrib | 0 | 1 | The one-loop term of the volume conjecture; general |
| [`prop:figure-eight-one-loop-asymptotics`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/figure-eight-one-loop-asymptotics.md) | 521 | MathlibContrib | 0 | 1 | The one-loop term of the volume conjecture; general |
| [`conj:stokes-dt-bps-bridge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/stokes-dt-bps-bridge.md) | 1134 | Speculations | 0 | 2 | Conjecture, stays open there |
| [`thm:aomega-fourone-dt-count`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/aomega-fourone-dt-count.md) | 867 | Speculations | 0 | none | Goes with its conjecture |
| [`prop:dt-spectrum-bar-eigenspace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/dt-spectrum-bar-eigenspace.md) | 1020 | Speculations | 0 | none | Goes with its conjecture |

### Schur–Weyl Mass Positivity and Cyclotomic Residue Sums

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:phi-q-schur-weyl-positivity-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/phi-q-schur-weyl-positivity-intro.md) | 203 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:categorical-mass-positivity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/categorical-mass-positivity.md) | 71 | Speculations | 0 | none | A reading of masses as graded dimensions |
| [`rem:mass-spectrum-generating-function`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-spectrum-generating-function.md) | 126 | Speculations | 0 | 1 | A reading of masses as graded dimensions |
| [`prop:graded-markov-trace-from-gs-filtration`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/graded-markov-trace-from-gs-filtration.md) | 445 | Speculations | 0 | 1 | The trace sorted by the steps of a normal form |
| [`prop:residue-at-root`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/residue-at-root.md) | 404 | Speculations | 0 | 1 | The trace sorted by the steps of a normal form |
| [`def:cyclotomic-principal-part`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-principal-part.md) | 275 | Merge | 150 | 1 | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); the trace as a sum over its poles |
| [`prop:gb-residue-spectral-sum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/gb-residue-spectral-sum.md) | 1059 | Merge | 150 | 1 | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); the trace as a sum over its poles |
| [`sec:phi-q-markov-residue-habiro-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/phi-q-markov-residue-habiro-intro.md) | 272 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`lem:tower-pair-equality-fixed-level`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/tower-pair-equality-fixed-level.md) | 494 | Speculations | 0 | 2 | Goes with the brane tower |
| [`conj:jet-tower-uniform-delta-max`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jet-tower-uniform-delta-max.md) | 137 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:jet-tower-convergence-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jet-tower-convergence-context.md) | 305 | Speculations | 0 | 1 | Goes with the brane tower |
| [`rem:full-pole-structure-no-global-continuation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/full-pole-structure-no-global-continuation.md) | 166 | Merge | 40 | none | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); what the sum does not say |
| [`prop:topological-mass-formula-algebraic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/topological-mass-formula-algebraic.md) | 643 | Merge | 60 | none | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); the algebraic part of a mass |
| [`prop:graded-trace-residue-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/graded-trace-residue-split.md) | 864 | Speculations | 0 | 2 | The trace sorted by the steps of a normal form |
| [`conj:homological-shell-condensation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/homological-shell-condensation.md) | 193 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:homological-shell-condensation-motivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/homological-shell-condensation-motivation.md) | 60 | Speculations | 0 | none | Goes with its conjecture |
| [`rem:homological-shell-condensation-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/homological-shell-condensation-interpretation.md) | 524 | Speculations | 0 | none | Goes with its conjecture |

### Habiro–Residue Equivalence, Borromean $h^4$ Factorisation, and Pochhammer Bridges

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:habiro-residue-equivalence-pochhammer-bridge-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/habiro-residue-equivalence-pochhammer-bridge-intro.md) | 211 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:habiro-residue-sum-equivalence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/habiro-residue-sum-equivalence.md) | 978 | Merge | 150 | 1 | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); the trace as a sum over its poles |
| [`prop:borromean-h4-categorical-derivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-h4-categorical-derivation.md) | 788 | Shorten | 250 | none | One coefficient of the trace of the Borromean rings, with both its factors explained |
| [`rem:borromean-h4-categorical-derivation-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-h4-categorical-derivation-context.md) | 465 | Merge | 40 | 1 | into [`prop:borromean-h4-categorical-derivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-h4-categorical-derivation.md); its two factors |
| [`prop:habiro-precision-ladder-equivalence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/habiro-precision-ladder-equivalence.md) | 960 | Speculations | 0 | 2 | An expansion of the trace compared with a ladder |
| [`conj:tau-M-asymptotic-rep-theory`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/tau-M-asymptotic-rep-theory.md) | 504 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:tau-M-asymptotic-rep-theory-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/tau-M-asymptotic-rep-theory-interpretation.md) | 637 | Speculations | 0 | none | Goes with its conjecture |
| [`rem:habiro-precision-ladder-equivalence-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/habiro-precision-ladder-equivalence-context.md) | 465 | Speculations | 0 | 1 | An expansion of the trace compared with a ladder |
| [`prop:habiro-pochhammer-bridge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/habiro-pochhammer-bridge.md) | 300 | Speculations | 0 | 1 | An expansion of the trace compared with a ladder |

### Cyclotomic Trilogarithm Imaginary Parts and Clausen Orbit Sums

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-cyclotomic-depth-3-trilog`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-cyclotomic-depth-3-trilog.md) | 135 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:bring-trilog-imaginary-tate-rational`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/bring-trilog-imaginary-tate-rational.md) | 414 | MathlibContrib | 0 | 2 | Values of polylogarithms at roots of unity; general number theory |
| [`prop:cl3-zeta5-orbit-sum-identity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cl3-zeta5-orbit-sum-identity.md) | 381 | MathlibContrib | 0 | none | Values of polylogarithms at roots of unity; general number theory |
| [`prop:cl3-zeta5-pslq-independence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cl3-zeta5-pslq-independence.md) | 685 | MathlibContrib | 0 | 1 | Values of polylogarithms at roots of unity; general number theory |
| [`prop:cyclotomic-trilog-imaginary-closed-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-trilog-imaginary-closed-form.md) | 387 | MathlibContrib | 0 | 2 | Values of polylogarithms at roots of unity; general number theory |
| [`tbl:cyclotomic-trilog-imaginary-closed-form-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-trilog-imaginary-closed-form-table-data.md) | 133 | MathlibContrib | 0 | 1 | Values of polylogarithms at roots of unity; general number theory |
| [`prop:cyclotomic-cl3-orbit-sum-general`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-cl3-orbit-sum-general.md) | 600 | MathlibContrib | 0 | 3 | Values of polylogarithms at roots of unity; general number theory |
| [`tbl:cyclotomic-cl3-orbit-sum-general-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-cl3-orbit-sum-general-table-data.md) | 96 | MathlibContrib | 0 | 1 | Values of polylogarithms at roots of unity; general number theory |

### Jonquière Tate-Rationality and All-Depth Cyclotomic Dimension Synthesis

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:jonquiere-tate-rationality-all-depth-orbits-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jonquiere-tate-rationality-all-depth-orbits-intro.md) | 164 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:cyclotomic-dimension-upper-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-dimension-upper-bound.md) | 354 | MathlibContrib | 0 | 2 | Values of polylogarithms at roots of unity; general number theory |
| [`conj:cyclotomic-depth3-dimension-synthesis`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-depth3-dimension-synthesis.md) | 629 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`tbl:cyclotomic-depth3-dimension-synthesis-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-depth3-dimension-synthesis-table1-data.md) | 47 | Speculations | 0 | 1 | Goes with its conjecture |
| [`tbl:cyclotomic-depth3-dimension-synthesis-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-depth3-dimension-synthesis-table2-data.md) | 62 | Speculations | 0 | 1 | Goes with its conjecture |
| [`prop:cyclotomic-orbit-sum-all-depths`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-orbit-sum-all-depths.md) | 500 | MathlibContrib | 0 | 2 | Values of polylogarithms at roots of unity; general number theory |
| [`tbl:cyclotomic-orbit-sum-all-depths-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-orbit-sum-all-depths-table1-data.md) | 75 | MathlibContrib | 0 | 1 | Values of polylogarithms at roots of unity; general number theory |
| [`tbl:cyclotomic-orbit-sum-all-depths-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-orbit-sum-all-depths-table2-data.md) | 55 | MathlibContrib | 0 | none | Values of polylogarithms at roots of unity; general number theory |
| [`conj:cyclotomic-dimension-synthesis-all-depths`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-dimension-synthesis-all-depths.md) | 793 | Speculations | 0 | none | Conjecture, stays open there |
| [`prose:cyclotomic-strand-doubling-verlinde-zeta8-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-strand-doubling-verlinde-zeta8-intro.md) | 111 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:cyclotomic-strand-doubling`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-strand-doubling.md) | 196 | Speculations | 0 | 1 | An observation about coefficients of one trace |
| [`rem:cyclotomic-strand-doubling-habiro-observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-strand-doubling-habiro-observation.md) | 91 | Speculations | 0 | 1 | An observation about coefficients of one trace |
| [`prop:a-8-partition-function-identity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/a8-partition-function-identity.md) | 537 | Speculations | 0 | none | An observation about coefficients of one trace |
| [`rem:a8-partition-function-identity-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/a8-partition-function-identity-interpretation.md) | 210 | Speculations | 0 | none | An observation about coefficients of one trace |

### Aether Binding Setup, Trefoil Insertion, and Canonical Torus-Chain Closures

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:nuclear-binding-beta-stability-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/nuclear-binding-beta-stability-intro.md) | 258 | Shorten | 100 | none | Section opening for the atom word and its closure |
| [`prop:molecular-bond-binding-from-trefoil-insertion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/molecular-bond-binding-from-trefoil-insertion.md) | 536 | Speculations | 0 | none | A model of the chemical bond that no claim needs |
| [`prop:canonical-nuclear-word-components`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/canonical-nuclear-word-components.md) | 534 | Shorten | 250 | none | The components of the closed atom word |
| [`prop:canonical-closure-nucleon-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/canonical-closure-nucleon-chain.md) | 1132 | Shorten | 450 | 1 | The closed atom word is a chain of its nucleons; the plainest statement about nuclei here |
| [`conj:canonical-closure-torus-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/canonical-closure-torus-chain.md) | 692 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:torus-knot-seifert-alexander`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/torus-knot-seifert-alexander.md) | 411 | MathlibContrib | 0 | none | General theorem; no page of the narrative uses it |
| [`rem:torus-chain-pages-on-bring`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/torus-chain-pages-on-bring.md) | 363 | Speculations | 0 | none | Goes with its conjecture |
| [`prop:torus-knot-inflections`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/torus-knot-inflections.md) | 669 | MathlibContrib | 0 | none | General theorem; no page of the narrative uses it |
| [`rem:frenet-framing-is-not-an-invariant`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frenet-framing-is-not-an-invariant.md) | 551 | Speculations | 0 | none | Goes with its conjecture |

### Jet-Filtered Knot Factors, Wigner Pairing, and Light-Isotope Mass Comparisons

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:light-isotope-mass-formula-wigner-pairing-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/light-isotope-mass-formula-wigner-pairing-intro.md) | 233 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:wigner-np-pairing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wigner-np-pairing.md) | 193 | Speculations | 0 | 2 (1 needed) | A reading of one block as the pairing energy |
| [`rem:wigner-np-pairing-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wigner-np-pairing-comparison.md) | 95 | Speculations | 0 | none | A reading of one block as the pairing energy |
| [`def:derived-mass-formula-light-isotopes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes.md) | 183 | Shorten | 120 | none | Claim 35 needs it; the mass formula for light nuclei |
| [`tbl:derived-mass-formula-light-isotopes-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes-table2-data.md) | 68 | Merge | 40 | none | into [`def:derived-mass-formula-light-isotopes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes.md); its four values |
| [`rem:derived-mass-formula-light-isotopes-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes-context.md) | 100 | Merge | 40 | 1 (1 needed) | into [`def:derived-mass-formula-light-isotopes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes.md); its four values |
| [`rem:markov-chain-fluctuations`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/markov-chain-fluctuations.md) | 102 | Speculations | 0 | none | Error bounds for a sampling that is not used |

### Deformed Exchange Criticality and Frobenius LP-Dual Extraction

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:exchange-criticality-frobenius-lp-duality-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/exchange-criticality-frobenius-lp-duality-intro.md) | 251 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:reeb-pn-magnitude-criticality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/reeb-pn-magnitude-criticality.md) | 833 | Speculations | 0 | 1 | An exchange model for two neighbouring nucleons |
| [`conj:reeb-linking-cwf-normalization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/reeb-linking-cwf-normalization.md) | 302 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:knot-factor-frobenius-pairing`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-frobenius-pairing.md) | 85 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`conj:hook-weight-derivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hook-weight-derivation.md) | 330 | Speculations | 0 | none | Conjecture, stays open there |
| [`conj:q-integer-mass-formula`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/q-integer-mass-formula.md) | 138 | Shorten | 130 | 3 (1 needed) | Claim 33 needs it; the five coefficients of the liquid drop as quantum integers |
| [`prop:partition-shadow-prices`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/partition-shadow-prices.md) | 744 | Shorten | 300 | 1 | The dual of the selection program, block by block |
| [`prop:unstable-atom-decay-channel`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/unstable-atom-decay-channel.md) | 323 | Speculations | 0 | none | Which way an unstable word decays, under a selection hypothesis |
| [`prop:markov-quotient-frobenius-self-duality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/markov-quotient-frobenius-self-duality.md) | 860 | Shorten | 350 | 1 | The trace is a perfect pairing once its radical is divided out |
| [`prop:frobenius-self-duality-forces-lp-dual-extraction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-self-duality-forces-lp-dual-extraction.md) | 1106 | Speculations | 0 | none | The dual price read off the trace; no claim needs it |

### Canonical Link Closures and Subset Cumulant Recursion

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:canonical-closure-as-link-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/canonical-closure-as-link-intro.md) | 94 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:subset-cumulant-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/subset-cumulant-recursion.md) | 1059 | Shorten | 350 | 1 | What is genuinely due to several nucleons together |
| [`thm:operator-multipole-and-port-completeness`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/operator-multipole-and-port-completeness.md) | 1055 | Speculations | 0 | none | Goes with the list of operators by order |
| [`rem:operator-multipole-and-port-completeness-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/operator-multipole-and-port-completeness-context.md) | 662 | Speculations | 0 | none | Goes with the list of operators by order |

### LP-Dual Invariance and Jucys–Murphy Central Elements

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-lp-dual-jucys-murphy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-lp-dual-jucys-murphy.md) | 146 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:spin-involution-lp-dual-invariance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/spin-involution-lp-dual-invariance.md) | 1023 | Speculations | 0 | 1 | The dual price read off the trace; no claim needs it |
| [`prop:wigner-2-coefficient`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wigner-2-coefficient.md) | 492 | Speculations | 0 | none | The trace of one crossing in a self-conjugate block |
| [`rem:spin-involution-lp-dual-invariance-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/spin-involution-lp-dual-invariance-comparison.md) | 265 | Speculations | 0 | none | A reading of one block as the pairing energy |
| [`prop:rigid-monoidal-structural-gap-invariance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/prop-rigid-monoidal-structural-gap-invariance.md) | 823 | Speculations | 0 | none | The dual price read off the trace; no claim needs it |
| [`rem:spin-involution-lp-dual-invariance-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/spin-involution-lp-dual-invariance-interpretation.md) | 137 | Speculations | 0 | none | A reading of one block as the pairing energy |
| [`rem:wigner-2-coefficient-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wigner-2-coefficient-interpretation.md) | 77 | Speculations | 0 | none | A reading of one block as the pairing energy |
| [`rem:jucys-murphy-central-elements-qou-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jucys-murphy-central-elements-qou-comparison.md) | 205 | Speculations | 0 | none | Jucys–Murphy elements as shell corrections |
| [`rem:lp-dual-scaling-conjecture`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/lp-dual-scaling-conjecture.md) | 93 | Speculations | 0 | none | The dual price read off the trace; no claim needs it |
| [`rem:jucys-murphy-central-elements-qou-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jucys-murphy-central-elements-qou-interpretation.md) | 258 | Speculations | 0 | none | Jucys–Murphy elements as shell corrections |
| [`rem:rigid-monoidal-structural-gap-invariance-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/prop-rigid-monoidal-structural-gap-invariance-comparison.md) | 139 | Speculations | 0 | none | The dual price read off the trace; no claim needs it |

### Plancherel Knot-Factor and Mass-Tower Closure

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:plancherel-knot-factor-mass-tower-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/plancherel-knot-factor-mass-tower-intro.md) | 180 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`cor:knot-factor-shell-closed`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-shell-closed.md) | 378 | Speculations | 0 | none | A factor for each knot fitted into a mass formula |
| [`prop:pauli-factor-wedderburn`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pauli-factor-wedderburn.md) | 480 | Speculations | 0 | none | A factor for each knot fitted into a mass formula |
| [`tbl:mass-tower-coefficient-stratification-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-coefficient-stratification-table2-data.md) | 100 | Speculations | 0 | none | A factor for each knot fitted into a mass formula |
| [`tbl:mass-tower-coefficient-stratification-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-coefficient-stratification-table1-data.md) | 164 | Speculations | 0 | none | A factor for each knot fitted into a mass formula |
| [`def:flavor-dressing-functor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/flavor-dressing-functor.md) | 199 | Speculations | 0 | 1 | Dressed quark masses; conditional, and the masses are chosen |
| [`prop:s4-s3-half-symmetric-projection`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/s4-s3-half-symmetric-projection.md) | 271 | Speculations | 0 | none | A factor for each knot fitted into a mass formula |
| [`rem:knot-factor-spectral-summary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-factor-spectral-summary.md) | 130 | Speculations | 0 | none | A factor for each knot fitted into a mass formula |
| [`rem:mass-tower-coefficient-stratification-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-coefficient-stratification-comparison.md) | 102 | Speculations | 0 | none | A factor for each knot fitted into a mass formula |
| [`prose:intro-alpha-k-procedure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-alpha-k-procedure.md) | 182 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:flavor-dressed-mass-from-aether-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/flavor-dressed-mass-from-substrate-split.md) | 832 | Speculations | 0 | 1 | Dressed quark masses; conditional, and the masses are chosen |
| [`thm:flavor-mass-splitting-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/flavor-mass-splitting-bound.md) | 373 | Speculations | 0 | none | Dressed quark masses; conditional, and the masses are chosen |
| [`prop:jones-markov-weights-unique`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jones-markov-weights-unique.md) | 1224 | Merge | 150 | 1 | into [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md); the weights are the only solution |
| [`prop:markov-prefactor-resummation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/markov-prefactor-resummation.md) | 695 | Merge | 80 | none | into [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md); the weights from the trace of one crossing |
| [`prop:chi-lambda-w0-sign-weighting`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/chi-lambda-w0-sign-weighting.md) | 519 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:chi-lambda-w0-sign-weighting-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/chi-lambda-w0-sign-weighting-comparison.md) | 180 | Recycle Bin | 0 | 1 | Rests on the old rule for a proton next to a neutron (flavour audit) |

### Joint-tower confinement and nucleon addition

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:alpha-k-procedure-atom-word-mass-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/alpha-k-procedure-atom-word-mass-intro.md) | 172 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`conj:joint-tower-sdp-confinement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/joint-tower-sdp-confinement.md) | 209 | Speculations | 0 | none | Conjecture, stays open there |
| [`tbl:joint-tower-sdp-confinement-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/joint-tower-sdp-confinement-table2-data.md) | 91 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:joint-tower-sdp-confinement-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/joint-tower-sdp-confinement-table1-data.md) | 83 | Speculations | 0 | none | Goes with its conjecture |
| [`prop:rho-k-h3a-refinement`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rho-k-h3a-refinement.md) | 773 | Speculations | 0 | none | Goes with the tower of logarithms |
| [`prop:knot-operator-transition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-operator-transition.md) | 791 | Speculations | 0 | none | Operators that add a nucleon; no claim needs them |
| [`rem:knot-operator-transition-closures`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-operator-transition-closures.md) | 437 | Speculations | 0 | 1 | Operators that add a nucleon; no claim needs them |
| [`prose:intro-wenzl-bridge-cyclotomic`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-wenzl-bridge-cyclotomic.md) | 339 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:y-lambda-cyclotomic-factorization`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/y-lambda-cyclotomic-factorization.md) | 379 | Merge | 80 | none | into [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md); the same weights, factorised |
| [`prop:markov-weight-vanishing-order`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/markov-weight-vanishing-order.md) | 353 | Merge | 80 | 1 | into [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md); the same weights, factorised |
| [`prop:staircase-shell-weight`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/staircase-shell-weight.md) | 398 | Speculations | 0 | none | The weight of staircase shapes |
| [`thm:hecke-level-one-klr`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hecke-level-one-klr.md) | 1242 | MathlibContrib | 0 | 1 | Quiver Hecke algebras over any ring; general |
| [`thm:graded-hecke-energy-degree-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/graded-hecke-energy-truncation-bound.md) | 471 | Speculations | 0 | 1 | A bound on degrees that goes with the graded reading |
| [`sim:descent-rate-probe`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/descent-rate-probe-sim.md) | 0 | Speculations | 0 | none | Goes with its conjecture |
| [`sim:multi-level-jet-sum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/multi-level-jet-sum-sim.md) | 0 | Speculations | 0 | none | Goes with its conjecture |
| [`conj:dim-master-pentagon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/dim-master-pentagon.md) | 17 | Speculations | 0 | none | Conjecture, stays open there |
| [`prop:demazure-standard-columns`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/demazure-standard-columns.md) | 920 | MathlibContrib | 0 | 1 | Demazure characters; general |
| [`prop:demazure-character-formula`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/demazure-character-formula.md) | 1910 | MathlibContrib | 0 | none | Demazure characters; general |
| [`rem:demazure-fiber-share`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/demazure-fiber-share.md) | 227 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`prop:wenzl-bridge-jimbo-model`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wenzl-bridge-jimbo-model.md) | 615 | MathlibContrib | 0 | 1 | A trace in any ribbon category, and its matrix model |
| [`prop:wenzl-bridge-ribbon-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wenzl-bridge-ribbon-trace.md) | 999 | MathlibContrib | 0 | none | A trace in any ribbon category, and its matrix model |
| [`rem:operator-valued-magnitude-budget`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/operator-valued-magnitude-budget.md) | 236 | Speculations | 0 | none | A size estimate for one interface |

### The Littlewood–Richardson Tensor Character Bridge

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:wenzl-bridge-cyclotomic-lr-tensor-character-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wenzl-bridge-cyclotomic-lr-tensor-character-intro.md) | 206 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:wenzl-qmn-synergy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wenzl-qmn-synergy.md) | 695 | Merge | 60 | none | into [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md); the trace from the characters |
| [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md) | 781 | Shorten | 350 | none | The weight of each block: zero from three rows on, a quotient of quantum integers on two |
| [`conj:terms-2-6-higher-operations`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/terms-2-6-higher-operations.md) | 96 | Speculations | 0 | 1 | Conjecture, stays open there |
| [`tbl:terms-2-6-higher-operations-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/terms-2-6-higher-operations-table2-data.md) | 90 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:terms-2-6-higher-operations-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/terms-2-6-higher-operations-table1-data.md) | 83 | Speculations | 0 | none | Goes with its conjecture |

### Pre-Archimedean Mass and Binding Derivation Synthesis

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:derivation-audit-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derivation-audit-intro.md) | 151 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prose:pre-archimedean-derivation-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pre-archimedean-derivation-chain.md) | 501 | Shorten | 250 | none | The steps from the action to a mass, in one place |
| [`tbl:pre-archimedean-derivation-chain-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pre-archimedean-derivation-chain-table2-data.md) | 89 | Speculations | 0 | none | Goes with the chain of steps |
| [`tbl:pre-archimedean-derivation-chain-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pre-archimedean-derivation-chain-table1-data.md) | 75 | Merge | 30 | none | into [`prose:pre-archimedean-derivation-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pre-archimedean-derivation-chain.md); the three calibrations |
| [`conj:canonical-knot-id-sdp`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/conj-canonical-knot-id-sdp.md) | 115 | Speculations | 0 | 1 | Conjecture, stays open there |

### Parity Classification, Atomic Atlas, and Discrepancy Resolution

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-parity-classification-discrepancy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-parity-classification-discrepancy.md) | 187 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:rho-k-graded-expansion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rho-k-graded-expansion.md) | 592 | Speculations | 0 | 2 | A graded expansion of the nuclear mass and its tables |
| [`tbl:rho-k-graded-expansion-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rho-k-graded-expansion-table2-data.md) | 127 | Speculations | 0 | none | A graded expansion of the nuclear mass and its tables |
| [`tbl:rho-k-graded-expansion-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rho-k-graded-expansion-table1-data.md) | 606 | Speculations | 0 | none | A graded expansion of the nuclear mass and its tables |
| [`rem:rho-k-graded-expansion-accuracy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rho-k-graded-expansion-accuracy.md) | 299 | Speculations | 0 | none | A graded expansion of the nuclear mass and its tables |
| [`conj:rho-k-pair-gen-canonical-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/conj-rho-k-pair-gen-canonical-form.md) | 551 | Speculations | 0 | none | Conjecture, stays open there |
| [`def:six-term-mass-expression`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-mass-formula-complete.md) | 122 | Speculations | 0 | 4 | A mass as six terms; the claims use the slot cost instead |
| [`tbl:six-term-mass-formula-complete-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-mass-formula-complete-table-data.md) | 114 | Speculations | 0 | none | Goes with the mass as six terms |
| [`prop:content-scaling-correspondence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/content-scaling-correspondence.md) | 760 | Shorten | 300 | 1 | The place of a box in a diagram is an eigenvalue of a Jucys–Murphy element; one nuclear result uses it |

### The Partition-Sum Proton Residual and Pair-Graph Regimes

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:parity-classification-discrepancy-partition-sum-proton-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/parity-classification-discrepancy-partition-sum-proton-intro.md) | 213 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:h3-frobenius-casimir-markov-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/h3-frobenius-casimir-markov-trace.md) | 665 | Speculations | 0 | 1 | A sum of inverse dimensions on three strands |
| [`tbl:partition-sum-proton-residual-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/partition-sum-proton-residual-table2-data.md) | 40 | Speculations | 0 | none | A sum of inverse dimensions on three strands |
| [`tbl:partition-sum-proton-residual-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/partition-sum-proton-residual-table3-data.md) | 49 | Speculations | 0 | none | A sum of inverse dimensions on three strands |
| [`prop:proton-residual-not-partition-sum`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-residual-not-partition-sum.md) | 308 | Merge | 80 | none | into [`prop:proton-identity-second-mass-functional`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-identity-second-mass-functional.md); the 12 is not that sum |
| [`rem:proton-residual-constant-fitted`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-residual-constant-fitted.md) | 289 | Merge | 80 | none | into [`prop:proton-identity-second-mass-functional`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-identity-second-mass-functional.md); that the 12 is fitted |
| [`rem:np-discrepancy-resolution`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/np-discrepancy-resolution.md) | 232 | Speculations | 0 | 1 | An explanation of the neutron mass by a pole; the flavour audit asks for a shorter, corrected text |
| [`prop:pair-graph-regime-trichotomy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pair-graph-regime-trichotomy.md) | 269 | Speculations | 0 | 1 | Goes with its conjecture |
| [`conj:mass-formula-regime-switching`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-formula-regime-switching.md) | 331 | Speculations | 0 | none | Conjecture, stays open there |
| [`tbl:mass-formula-regime-switching-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-formula-regime-switching-table2-data.md) | 66 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:mass-formula-regime-switching-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-formula-regime-switching-table1-data.md) | 113 | Speculations | 0 | none | Goes with its conjecture |

### Six-Term Mass Formula, Crystal Isospin, and Antipode Duality

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:intro-six-term-crystal-isospin-chirality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-six-term-crystal-isospin-chirality.md) | 221 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`conj:six-term-per-derivation-weights`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-per-derivation-weights.md) | 153 | Speculations | 0 | none | Conjecture, stays open there |
| [`tbl:six-term-per-derivation-weights-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-per-derivation-weights-table3-data.md) | 175 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:chirality-dual-space-derivation-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/chirality-dual-space-derivation-table3-data.md) | 64 | Speculations | 0 | none | Goes with the mass as six terms |
| [`tbl:chirality-dual-space-derivation-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/chirality-dual-space-derivation-table2-data.md) | 63 | Speculations | 0 | none | Goes with the mass as six terms |
| [`tbl:six-term-per-derivation-weights-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-per-derivation-weights-table1-data.md) | 118 | Speculations | 0 | none | Goes with its conjecture |
| [`tbl:six-term-per-derivation-weights-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-per-derivation-weights-table2-data.md) | 177 | Speculations | 0 | none | Goes with its conjecture |
| [`prop:crystal-isospin-degeneracy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-isospin-degeneracy.md) | 456 | Shorten | 250 | 1 | A block and its conjugate under the exchange of the two signs of a crossing |
| [`tbl:crystal-isospin-degeneracy-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-isospin-degeneracy-table-data.md) | 52 | Recycle Bin | 0 | none | Numbers for two-row fractions |
| [`conj:isospin-from-canonical-bowtie`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/isospin-from-canonical-bowtie.md) | 85 | Speculations | 0 | none | Conjecture about a proton next to a neutron; the flavour audit proposes the Recycle Bin, but a conjecture is not dropped without the owner, so it goes here with a note that its rule was corrected |
| [`sec:six-term-crystal-isospin-chirality-option-e-isospin-preamble`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-crystal-isospin-chirality-option-e-isospin-intro.md) | 104 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`prop:kl-bar-hecke-anti-involution`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/kl-bar-hecke-anti-involution.md) | 1042 | Shorten | 450 | 1 | Inverting every crossing and q together |
| [`ident:frobenius-antipode-unifies-chirality-and-tower`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-antipode-unifies-chirality-and-tower.md) | 130 | Speculations | 0 | none | Goes with the mass as six terms |
| [`sec:mass-physical-face-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-physical-face-intro.md) | 291 | Shorten | 120 | none | Section opening for the proton |
| [`ident:flavor-split-habiro-derivation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/flavor-split-habiro-derivation.md) | 507 | Speculations | 0 | none | Dressed quark masses; conditional, and the masses are chosen |
| [`ident:borromean-baryon-mass-formula`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-baryon-mass-formula.md) | 137 | Shorten | 100 | 1 | The common scale of all baryons, an identification; the Hopf term goes (#22664) |
| [`rem:delta-skein-aether-identity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/delta-skein-substrate-identity.md) | 479 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`prop:lambda-scale-aether-form`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/lambda-scale-substrate-form.md) | 217 | Merge | 40 | none | into [`ident:borromean-baryon-mass-formula`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/borromean-baryon-mass-formula.md); the exact form of its scale |
| [`ex:topological-mass-trefoil`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/topological-mass-trefoil.md) | 264 | Merge | 80 | 1 | into [`lem:degree-one-braid-trivial-volume`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/degree-one-braid-trivial-volume.md); the trefoil as the example: no volume, so no mass from volume |
| [`ex:crossing-energy-trefoil`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crossing-energy-trefoil.md) | 410 | Speculations | 0 | none | One example of crossing energy; the chapter on particles has others |
| [`cor:spectral-decomposition-qvalue`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/spectral-decomposition-qvalue.md) | 1339 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`prop:proton-identity-second-mass-functional`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-identity-second-mass-functional.md) | 522 | Shorten | 300 | 2 | The pole term and the 12 are two different kinds of number; the proton relation says so openly |
| [`rem:proton-twelve-weight-zero-search`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-twelve-weight-zero-search.md) | 364 | Merge | 80 | 1 | into [`prop:proton-identity-second-mass-functional`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-identity-second-mass-functional.md); that the 12 is fitted |
| [`thm:proton-twelve-koszul-augmentation-and-cusp-neutrality`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/proton-twelve-koszul-augmentation-and-cusp-neutrality.md) | 1705 | Speculations | 0 | none | A route to the 12 that does not close |

### Hecke–Seifert Meson Ratios and the Artin $B_3$ Muon–Electron Connector

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:meson-seifert-ratios-muon-connector-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/meson-seifert-ratios-muon-connector-intro.md) | 167 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`thm:muon-n5-connector-and-frechet`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/muon-n5-connector-and-frechet.md) | 857 | Shorten | 350 | 1 | The braid that leads from the electron to the muon |
| [`thm:type-b-muon-equipartition-discharge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/type-b-muon-equipartition-discharge.md) | 1535 | Speculations | 0 | none | Equal shares as a condition on the muon; no claim needs it |

### Three-Channel Brane-Tower Binding and the $Z = 1$–$20$ Mass Atlas

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:three-channel-binding-atomic-mass-atlas-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/three-channel-binding-atomic-mass-atlas-intro.md) | 108 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:tower-binding-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/tower-binding-energy.md) | 102 | Speculations | 0 | none | A mass table of the tower of logarithms |
| [`tbl:tower-binding-energy-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/tower-binding-energy-table-data.md) | 108 | Speculations | 0 | none | A mass table of the tower of logarithms |
| [`rem:mass-table-z1-20`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-table-z1-20.md) | 432 | Speculations | 0 | none | A mass table of the tower of logarithms |
| [`tbl:mass-table-z1-20-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-table-z1-20-table-data.md) | 719 | Speculations | 0 | none | A mass table of the tower of logarithms |
| [`conj:atomic-q-reeb-universal-rho`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/atomic-q-reeb-universal-rho.md) | 161 | Speculations | 0 | none | Conjecture, stays open there |

### Open Problems: Mass-Tower Structure and Crystal Basis

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`sec:mass-open-problems-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-open-problems-intro.md) | 117 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:mass-from-generators`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-from-generators.md) | 170 | Merge | 40 | none | into [`lem:degree-one-braid-trivial-volume`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/degree-one-braid-trivial-volume.md); a bare torus knot has no volume |
| [`rem:mass-tower-open-problems-classes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-open-problems-classes.md) | 157 | Merge | 60 | none | into [`prose:intro-archimedean-realization-kashaev`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/intro-archimedean-realization-kashaev.md); the open questions of the chapter |
| [`conj:crystal-basis-resolves-mass-tower-open-problems`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-basis-resolves-mass-tower-open-problems.md) | 36 | Speculations | 0 | none | Conjecture, stays open there |
| [`rem:crystal-basis-resolves-mass-tower-open-problems-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-basis-resolves-mass-tower-open-problems-context.md) | 106 | Speculations | 0 | 1 | Goes with its conjecture |
| [`rem:chern-simons-as-knot-invariant`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/chern-simons-as-knot-invariant.md) | 192 | Speculations | 0 | none | A comparison with Chern–Simons theory |
| [`prose:outro-mass-theory`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/outro-mass-theory.md) | 82 | Recycle Bin | 0 | none | Section opening; the section goes |

### Compléments sur la filtration de Vassiliev: Complements on Mass Towers

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mass-complements-vassiliev-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-complements-vassiliev-intro.md) | 181 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:q-rogers-pentagon-archimedean-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/q-rogers-pentagon-archimedean-comparison.md) | 154 | Recycle Bin | 0 | none | Numerical check, not a statement |
| [`rem:archimedean-image-table`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/archimedean-image-table.md) | 578 | Speculations | 0 | none | A table of correspondences without a user |
| [`tbl:archimedean-image-table-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/archimedean-image-table-table2-data.md) | 65 | Speculations | 0 | none | A table of correspondences without a user |
| [`tbl:archimedean-image-table-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/archimedean-image-table-table1-data.md) | 726 | Speculations | 0 | none | A table of correspondences without a user |
| [`rem:mass-endomorphism-tower-sketch`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-endomorphism-tower-sketch.md) | 432 | Speculations | 0 | none | Goes with the tower of logarithms |
| [`rem:mass-tower-exact-chain-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-exact-chain-trace.md) | 146 | Merge | 40 | none | into [`thm:centre-cocentre-descent`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/centre-cocentre-descent.md); the trace of a product along a chain |
| [`rem:motivic-mass-rationale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/motivic-mass-rationale.md) | 239 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:archimedean-functor-uniqueness-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/archimedean-functor-uniqueness-context.md) | 785 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:vc-as-depth-2-instance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vc-as-depth-2-instance.md) | 409 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:hecke-baer-star-generic-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hecke-baer-star-generic-interpretation.md) | 223 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:mtower-gamma-gamma-bond`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-gamma-gamma-bond.md) | 111 | Speculations | 0 | none | A reading without a user |
| [`rem:mass-roles-as-states`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-roles-as-states.md) | 229 | Merge | 80 | none | into [`prop:mass-states-classification`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-states-classification.md); the three traces of a mass |
| [`rem:mtower-derivation-gap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mtower-derivation-gap.md) | 657 | Speculations | 0 | none | Goes with the tower of logarithms |
| [`rem:hyperbolic-knot-positive-volume-via-reeb`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hyperbolic-knot-positive-volume-via-reeb.md) | 212 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:hyperbolic-volume-degeneracy-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hyperbolic-volume-degeneracy-prior-art.md) | 179 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:frobenius-packing-density`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-packing-density.md) | 296 | Recycle Bin | 0 | none | Marked as superseded on the page itself |
| [`rem:delta-max-uniform-bound-context`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/delta-max-uniform-bound-context.md) | 83 | Speculations | 0 | none | Goes with the brane tower |
| [`rem:categorical-linking-operation-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/categorical-linking-operation-interpretation.md) | 55 | Speculations | 0 | none | Goes with its conjecture |
| [`rem:conway-kt-vol-injectivity-test`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/conway-kt-vol-injectivity-test.md) | 158 | Speculations | 0 | 1 | A test that a conditional statement of an annex uses |
| [`rem:jones-faithfulness-crossing-8`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/jones-faithfulness-crossing-8.md) | 145 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:pieri-photon-shift-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pieri-photon-shift-interpretation.md) | 71 | Merge | 30 | none | into [`prop:pieri-photon-shift`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pieri-photon-shift.md); its picture |
| [`rem:degree-two-baryon-weight-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/degree-two-baryon-weight-comparison.md) | 36 | Speculations | 0 | none | A coefficient chosen for a mass formula |
| [`rem:ks-multiplicativity-via-markov`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/ks-multiplicativity-via-markov.md) | 102 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:vassiliev-filtration-mass-tower`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/vassiliev-filtration-mass-tower.md) | 126 | Speculations | 0 | none | Goes with the brane tower |
| [`rem:hecke-quandle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/hecke-quandle.md) | 142 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:knot-operator-bring-action`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/knot-operator-bring-action.md) | 147 | Speculations | 0 | none | Operators that add a nucleon; no claim needs them |

### Compléments sur les éléments de Jucys-Murphy: Complements on LP Duals

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mass-complements-jucys-murphy-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-complements-jucys-murphy-intro.md) | 201 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:phi-q-resums-trace-series`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/phi-q-resums-trace-series.md) | 81 | Speculations | 0 | none | Goes with the tower of logarithms |
| [`tbl:phi-q-resums-trace-series-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/phi-q-resums-trace-series-table-data.md) | 63 | Speculations | 0 | none | Goes with the tower of logarithms |
| [`rem:markov-axiom-recursive-ascent-remark`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/markov-axiom-recursive-ascent-remark.md) | 29 | Speculations | 0 | none | A definition or note that goes with the recursive trace |
| [`rem:ohtsuki-tower-bar-parity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rem-ohtsuki-tower-bar-parity.md) | 691 | Speculations | 0 | none | A proposal for the phase of a decay |
| [`rem:adjoint-torsion-derivative-duality-prior-art`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/adjoint-torsion-derivative-duality-prior-art.md) | 310 | MathlibContrib | 0 | none | The one-loop term of the volume conjecture; general |
| [`rem:full-pole-structure-mass-trace-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/full-pole-structure-mass-trace-interpretation.md) | 131 | Merge | 40 | none | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); what the sum does not say |
| [`rem:habiro-expansion-atomic-numerical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/habiro-expansion-atomic-numerical.md) | 51 | Recycle Bin | 0 | none | Numerical check of a proved identity |
| [`rem:residue-as-braid-holonomy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/residue-as-braid-holonomy.md) | 110 | Speculations | 0 | none | The trace sorted by the steps of a normal form |
| [`rem:graded-trace-strutinsky-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/graded-trace-strutinsky-interpretation.md) | 50 | Speculations | 0 | none | The trace sorted by the steps of a normal form |
| [`rem:term6-binding-density`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/term6-binding-density.md) | 88 | Speculations | 0 | none | Goes with the mass as six terms |
| [`tbl:term6-binding-density-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/term6-binding-density-table2-data.md) | 67 | Speculations | 0 | none | Goes with the mass as six terms |
| [`tbl:term6-binding-density-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/term6-binding-density-table1-data.md) | 39 | Speculations | 0 | none | Goes with the mass as six terms |
| [`rem:delta-lambda-value-vs-magnitude`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/delta-lambda-value-vs-magnitude.md) | 399 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:tjon-universality-external`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/tjon-universality-external.md) | 639 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:habiro-residue-sum-equivalence-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/habiro-residue-sum-equivalence-interpretation.md) | 138 | Merge | 40 | none | into [`prop:full-pole-structure-mass-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-habiro-plancherel/full-pole-structure-mass-trace.md); what the sum does not say |
| [`rem:cl3-zeta5-orbit-sum-identity-numerical`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cl3-zeta5-orbit-sum-identity-numerical.md) | 54 | Recycle Bin | 0 | none | Numerical check of a proved identity |
| [`rem:cyclotomic-dimension-upper-bound-open`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-dimension-upper-bound-open.md) | 49 | MathlibContrib | 0 | none | Values of polylogarithms at roots of unity; general number theory |
| [`rem:cyclotomic-orbit-sum-all-depths-dimension`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/cyclotomic-orbit-sum-all-depths-dimension-remark.md) | 117 | MathlibContrib | 0 | none | Values of polylogarithms at roots of unity; general number theory |
| [`rem:zeta8-level2-verlinde-reading`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/zeta8-level2-verlinde-reading.md) | 344 | Speculations | 0 | none | An observation about coefficients of one trace |
| [`rem:derived-mass-formula-light-isotopes-provenance`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes-proof.md) | 151 | Merge | 40 | none | into [`def:derived-mass-formula-light-isotopes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes.md); its four values |
| [`rem:unstable-atom-decay-phase`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/unstable-atom-decay-phase.md) | 309 | Speculations | 0 | none | Which way an unstable word decays, under a selection hypothesis |
| [`rem:unified-iterative-correction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/unified-iterative-correction.md) | 758 | Speculations | 0 | none | Goes with the mass as six terms |
| [`rem:frobenius-self-duality-forces-lp-dual-extraction-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-self-duality-forces-lp-dual-extraction-interpretation.md) | 45 | Speculations | 0 | none | The dual price read off the trace; no claim needs it |
| [`rem:body-number-expansion-classical-floor`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/body-number-expansion-classical-floor.md) | 610 | Speculations | 0 | none | Goes with the list of operators by order |
| [`rem:canonical-trace-factorises-over-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/canonical-trace-factorises-over-chain.md) | 788 | Merge | 150 | none | into [`prop:canonical-closure-nucleon-chain`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/canonical-closure-nucleon-chain.md); the trace factorises in the same way |
| [`rem:pn-bond-cannot-be-extremal`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/pn-bond-cannot-be-extremal.md) | 670 | Recycle Bin | 0 | none | Rests on the old rule for a proton next to a neutron (flavour audit) |
| [`rem:bond-log-ratio-is-a-free-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/bond-log-ratio-is-a-free-energy.md) | 1127 | Shorten | 350 | none | The bond as a free energy; corrected rule needed (flavour audit) |

### Compléments sur les bases cristallines: Complements on Crystal Bases

| Block | Words | Proposal | After | Used by | Reason |
|---|---|---|---|---|---|
| [`prose:mass-complements-crystal-intro`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-complements-crystal-intro.md) | 202 | Recycle Bin | 0 | none | Section opening; the section goes |
| [`rem:chirality-residue-mass-term-comparison`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/chirality-residue-mass-term-comparison.md) | 147 | Speculations | 0 | none | Goes with the mass as six terms |
| [`rem:antiquark-channel-ledger`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/antiquark-channel-ledger.md) | 405 | Speculations | 0 | none | An outlook or source note without a user |
| [`rem:rho-k-h3a-refinement-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/rho-k-h3a-refinement-interpretation.md) | 64 | Speculations | 0 | none | Goes with the tower of logarithms |
| [`rem:qmn-recursive-memoized`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/qmn-recursive-memoized.md) | 69 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`rem:y-lambda-sign-pattern`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/y-lambda-sign-pattern.md) | 166 | Merge | 80 | 1 | into [`prop:wedderburn-bratteli-recursion`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/wedderburn-bratteli-recursion.md); the same weights, factorised |
| [`rem:frobenius-cocasimir-refuted-deuteron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-cocasimir-refuted-deuteron.md) | 84 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`rem:mn-classical-parity-blind`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mn-classical-parity-blind.md) | 94 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`tbl:mn-classical-parity-blind-table-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mn-classical-parity-blind-table-data.md) | 105 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`rem:q-character-closes-parity-gap`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/q-character-closes-parity-gap.md) | 83 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`rem:atomic-mass-gb-nf-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/atomic-mass-gb-nf-interpretation.md) | 954 | Speculations | 0 | none | Three forms of one nuclear formula; its definition is in the chapter on particles |
| [`rem:frobenius-limits-aether-cost`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-limits-substrate-cost.md) | 88 | Speculations | 0 | none | A sum of inverse dimensions on three strands |
| [`rem:content-scaling-dictionary`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/content-scaling-dictionary.md) | 202 | Merge | 40 | none | into [`prop:content-scaling-correspondence`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/content-scaling-correspondence.md); its dictionary |
| [`rem:frobenius-codim-universal-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-codim-universal-interpretation.md) | 198 | Speculations | 0 | none | A sum of inverse dimensions on three strands |
| [`rem:six-term-per-derivation-weights-argument`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/six-term-per-derivation-weights-proof.md) | 659 | Speculations | 0 | none | Goes with its conjecture |
| [`rem:isospin-mass-split-em-localisation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/isospin-mass-split-em-localisation.md) | 806 | Speculations | 0 | none | An explanation of the neutron mass by a pole; corrected rule needed (flavour audit) |
| [`rem:option-e-isospin-test`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/option-e-isospin-test.md) | 78 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`rem:crystal-bases-path-a`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-bases-path-a.md) | 143 | Speculations | 0 | none | Goes with the crystal reading of the mass |
| [`tbl:crystal-bases-path-a-table3-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-bases-path-a-table3-data.md) | 100 | Recycle Bin | 0 | none | Computing times and sizes |
| [`tbl:crystal-bases-path-a-table2-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-bases-path-a-table2-data.md) | 112 | Recycle Bin | 0 | none | Computing times and sizes |
| [`tbl:crystal-bases-path-a-table1-data`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/crystal-bases-path-a-table1-data.md) | 65 | Recycle Bin | 0 | none | Computing times and sizes |
| [`rem:frobenius-antipode-neutron-tower-closure`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-antipode-neutron-tower-closure.md) | 56 | Speculations | 0 | none | Goes with the mass as six terms |
| [`rem:frobenius-antipode-unifies-chirality-and-tower-interpretation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/frobenius-antipode-unifies-chirality-and-tower-interpretation.md) | 41 | Speculations | 0 | none | Goes with the mass as six terms |
| [`prop:skein-finiteness-bound`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/skein-finiteness-bound.md) | 273 | Speculations | 0 | none | When a factorial passes a power; no claim needs it |

## Literature checked

Not applicable. This is an editorial assessment and derives nothing.
