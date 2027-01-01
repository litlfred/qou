# The core narrative, as a list of claims

Status: the 35 claims were accepted by the owner on 2027-01-01 (*"A Yes, as listed"*, relayed by the swarm manager). Nothing in the paper is moved, changed or retired by this document.

Owner's direction, 2027-01-01: *"is it a core point of the narrative? does it have broad reuse? assess existing content to streamline and move to eiteher ltilfred/mathlibcontrib or speculations."*

The list below answers the first question. Everything a claim needs for its statement or proof stays. Results outside it are then judged on reuse, and read one by one before anything is proposed.

It follows the introduction, its list of key results, the named choices, and the chapters *One strand of any degree* and its counterpart for the Standard Model, which the owner approved on 2027-01-01. The opening statement of each block was read and compared with its claim; the full proofs were not.

## The claims


### Universe

| No. | Claim | Carried by |
|---|---|---|
| 1 | Nature is described as processes that compose, run side by side and cross, all seen through one shared object, the aether. Two axioms: time and frame. | [`def:quantum-universe`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-universes/quantum-universe.md) |
| 2 | The time of a composite is made of the times of its parts and of their meetings in pairs. | [`thm:lantern-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-universes/lantern-relation.md) |
| 3 | The strands determine the aether; nothing about it is left to choose. | [`prop:strands-determine-aether`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-universes/strands-determine-aether.md) |
| 4 | Numbers enter only through a transcription to modules over a commutative ring. | [`def:quantum-universe-model`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-universes/quantum-universe-model.md) |
| 5 | A universe is observable if every particle has an antiparticle and the invariant integral detects every element. | [`def:quantum-observable-universe`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/quantum-observable-universe.md), [`prop:haar-integral-facts`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-universes/haar-integral-facts.md) |

### Vacuum

| No. | Claim | Carried by |
|---|---|---|
| 6 | The vacuum carries one parameter q. | [`def:aether-parameter`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/substrate-parameter.md) |
| 7 | Its dynamics is one Dirac operator, with a Lagrangian, an action and the field equations obtained by varying it. | [`def:categorical-dirac-operator`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/categorical-dirac-operator.md), [`def:categorical-lagrangian`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/categorical-lagrangian.md), [`prop:qou-canonical-action`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/qou-canonical-action.md), [`prop:variational-equations`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/variational-equations.md) |

### Strands

| No. | Claim | Carried by |
|---|---|---|
| 8 | A fundamental strand of degree k: k copies close to the vacuum by a volume form (axioms N0, N1, N2, W2, W3). | [`def:fundamental-object`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-universes/fundamental-object.md) |
| 9 | A strand crosses itself with two eigenvalues; from the crossing alone come the exterior powers, the exclusion principle with q in it. Strands are coherent if one q serves for all of them. | [`def:hecke-strand`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/hecke-strand.md), [`prop:two-eigenvalue-strand`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/two-eigenvalue-strand.md), [`def:coherent-strands`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/coherent-strands.md), [`prop:coherent-strands`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/coherent-strands-pullback.md) |
| 10 | A closed strand has size [k] up to scale, and the antistrand is k-1 strands. | [`prop:strand-dimension-duality`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/strand-dimension-duality.md) |
| 11 | The laws are the derivatives of the volume form, and their solutions are its stationary points. | [`thm:volume-form-stationary`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/volume-form-stationary.md) |
| 12 | One operator exchanges symmetric and exterior states, and its square counts strands. | [`prop:koszul-dirac`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/koszul-dirac.md) |
| 13 | A strand acts on another by a phase and a force; a line gives only a phase. | [`prop:phase-or-force`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/phase-or-force.md) |
| 14 | Independent strands split, and their exterior states multiply; an odd number of states makes matter and antimatter differ. | [`prop:strands-split`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/strands-split.md), [`prop:exterior-states-of-a-sum`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/dynamics-of-the-vacuum/exterior-states-of-a-sum-splitting.md), [`prop:odd-rank-exterior-chirality`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/odd-rank-exterior-chirality.md) |
| 15 | In degree two the fibre has rank two and the symmetry is quantum SU(2). | [`prop:transcription-fibre-rank-two`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/transcription-fibre-rank-two.md), [`thm:su2-emergence`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/su2-emergence.md) |

### Lifting and descent

| No. | Claim | Carried by |
|---|---|---|
| 16 | Observation is built in a tower of levels; what descends is observable. | [`def:recursive-brane-tower`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/lifting-and-descent/recursive-brane-tower.md), [`def:descent-involution`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/lifting-and-descent/descent-involution.md) |
| 17 | Local data glue to a global object; what can prevent it is named by the lifting condition. | [`def:yekutieli-lifting-condition`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/lifting-and-descent/yekutieli-lifting-condition.md), [`prop:global-gluing`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/lifting-and-descent/global-gluing.md) |

### Crossing and trace

| No. | Claim | Carried by |
|---|---|---|
| 18 | Braids act on copies of a strand, and the action factors through the Hecke algebra. | [`prop:braid-action-tensor`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/braid-action-tensor.md), [`rem:hecke-algebra-from-braiding`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/braids-and-knots/hecke-algebra-from-braiding.md) |
| 19 | Schur-Weyl: the copies split into blocks, one for each partition, where braids and symmetry commute. | [`prop:quantum-schur-weyl-duality`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/quantum-schur-weyl-duality.md) |
| 20 | There is one Markov trace, and with Markov's theorem it gives an invariant of the closed braid. | [`thm:jones-markov-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/jones-markov-trace.md), [`prop:markov-theorem`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/braids-and-knots/markov-theorem.md) |
| 21 | The value of a closed braid is a quantum trace in the ring. | [`thm:braid-closure-quantum-trace`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/braid-closure-quantum-trace.md) |

### Mass

| No. | Claim | Carried by |
|---|---|---|
| 22 | The mass of a closed braid is its quantum trace. Reading it as inertial mass is an identification. | [`def:mass-identity`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mass-endomorphism/mass-identity.md), [`thm:mass-of-a-closed-braid`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mass-endomorphism/mass-of-a-closed-braid.md) |
| 23 | Hyperbolic volume is another reading of a braid and not its mass; the knot and the growth bring it in, not the strand. | [`prop:vacuum-volume-scale-not-mass`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-theory/vacuum-volume-scale-not-mass.md), [`def:vacuum-volume-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-theory/vacuum-volume-scale.md), [`thm:knot-habiro-cyclotomic-expansion`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/q-geometry/knot-habiro-cyclotomic-expansion.md), [`thm:figure-eight-borromean-volume-conjecture`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/climax-volume-mass/figure-eight-borromean-volume-conjecture.md) |

### Bring's surface

| No. | Claim | Carried by |
|---|---|---|
| 24 | If the base curve has genus four (the Descartes condition) and S5 symmetry, it is Bring's surface. | [`def:archimedean-condition`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/brings-surface/archimedean-condition.md), [`thm:descartes`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/brings-surface/descartes.md) |

### Standard Model

| No. | Claim | Carried by |
|---|---|---|
| 25 | The Standard Model is an instance: independent strands of degree two and three and a line, with three axioms. | [`def:standard-model`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/sm-forces-and-charges/standard-model.md) |
| 26 | One generation is the even half of the 32 exterior states of five strands: sixteen states. | [`prop:sm-constituents-complete`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/sm-one-generation/sm-constituents-complete.md), [`prop:even-strand-generation`](https://github.com/litlfred/qou/blob/main/folio/meqou-annexes/appendix-standard-model/even-strand-generation.md) |
| 27 | Neutrality of the volume form fixes all charges up to one unit, and the anomalies cancel. | [`prop:sm-charge`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/sm-forces-and-charges/sm-charge.md), [`prop:sm-anomalies`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/sm-forces-and-charges/sm-anomalies.md) |
| 28 | Three generations, by axiom. | [`prop:sm-three-generations-complete`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/sm-forces-and-charges/sm-three-generations-complete.md) |
| 29 | Particles are named braids: electron, photon, leptons, hadrons. This dictionary is a choice. | [`def:electron-knot`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/electron-knot.md), [`def:photon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/photon.md), [`def:charged-lepton-braids`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/charged-lepton-braids.md), [`def:hadron-braids`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/hadron-braids.md), [`def:neutrino-knot`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/neutrino-knot.md) |
| 30 | A baryon is three coloured strands joined as the Borromean rings; proton and neutron are the two lightest. | [`def:borromean-baryon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/borromean-baryon.md), [`def:categorical-proton`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/categorical-proton.md), [`def:categorical-neutron`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/categorical-neutron.md) |

### Binding

| No. | Claim | Carried by |
|---|---|---|
| 31 | Binding has a cost, the logarithm of a product over the levels of the colour tower; its principles are assumed. | [`def:slot-cost`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/slot-cost.md), [`def:mass-tower-colour-fidelity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-colour-fidelity.md) |
| 32 | A nucleus is a braid of nucleons; it has a unique normal form, and as a model its bonds form a tetrahedral network. | [`def:stable-nucleus`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/stable-nucleus.md), [`prop:nuclear-groebner-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/nuclear-groebner-reduction.md), [`prop:tetrahedral-simplicial-network-saturation`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/tetrahedral-simplicial-network-saturation.md) |
| 33 | Beta decay is an operation on the braid of a nucleus, and its energy is a difference of actions. | [`def:beta-decay-skein`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/beta-decay-skein.md), [`def:Q-value-transition`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/nuclear-interactions/q-value-transition.md) |

### Experiment

| No. | Claim | Carried by |
|---|---|---|
| 34 | Three calibrations connect the ring to measured numbers. | [`def:three-calibration-discipline`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/three-calibration-discipline.md) |
| 35 | The predictions are compared with experiment and the misses are shown; some were fixed in advance. | [`def:muon-lepton-relation`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/muon-lepton-relation.md), [`conj:alpha-em-two-loop-bloch-schwinger`](https://github.com/litlfred/qou/blob/main/folio/meqou-empirics/observations/alpha-em-two-loop-bloch-schwinger.md), [`def:derived-mass-formula-light-isotopes`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/mass-archimedean-realisation/derived-mass-formula-light-isotopes.md) |

## Five themes that stay with their main results

The owner decided on 2027-01-01, on a card: *"C All five"*: *"All five themes stay with their main results."* The blocks below are my choice of main results; the owner accepted them on 2027-01-01 (*"A Yes, as listed (Recommended)"*, relayed by the swarm manager). They count as further starting points. The rest of these chapters is judged by reuse, like everything else.

| | Theme | Main results |
|---|---|---|
| A | The vacuum is a fluid: quantum pressure and a q-Navier-Stokes equation. | [`def:quantum-pressure`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mechanics-of-the-aether/quantum-pressure.md), [`prop:discrete-quantum-pressure`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mechanics-of-the-aether/discrete-quantum-pressure.md), [`def:q-navier-stokes`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mechanics-of-the-aether/q-navier-stokes.md), [`prop:reeb-coefficient-is-hbar-q`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mechanics-of-the-aether/reeb-coefficient-is-hbar-q.md), [`thm:ns-singularity-descartes`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mechanics-of-the-aether/ns-singularity-descartes.md), [`conj:q-ns-wellposedness`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mechanics-of-the-aether/q-ns-wellposedness.md), [`conj:regularity-breakdown`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/fluid-dynamics/regularity-breakdown.md) |
| B | The curvature term of the action is read as gravity. | [`prop:einstein-equation-frame-variation`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/einstein-equation-frame-variation.md), [`def:gravitational-constant`](https://github.com/litlfred/qou/blob/main/folio/meqou-geometry-and-mass/mechanics-of-the-aether/gravitational-constant.md), [`prop:scalar-curvature-coupling-no-source`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/gravity-spacetime/scalar-curvature-coupling-no-source.md), [`prop:gravitational-coupling-scale`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/gravity-spacetime/gravitational-coupling-scale.md), [`conj:gravitational-coupling-fefferman`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/gravity-spacetime/gravitational-coupling-conjecture.md) |
| C | Atoms, molecules and organic chemistry are built from the same braids. | [`def:atomic-braid`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/atomic-braid.md), [`def:electron-shell-braid-capacity`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/molecular-construction/electron-shell-braid-capacity.md), [`prop:shell-capacity-self-square`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/molecular-construction/shell-capacity-self-square.md), [`prop:shell-filling-rule`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/molecular-construction/shell-filling-rule.md), [`def:molecular-braid`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/molecular-construction/molecular-braid.md), [`prop:h2-lp-dual-binding`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/molecular-construction/h2-lp-dual-binding.md), [`def:covalent-bond-types`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/organic-chemistry/covalent-bond-types.md), [`thm:organic-gb-confinement-toolbox`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/organic-chemistry/organic-gb-confinement-toolbox.md) |
| D | Information: a speed of light from the spread of braids, and rest energy from it. | [`def:information-speed-of-light`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/lifting-and-descent/information-speed-of-light.md), [`prop:mass-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/lifting-and-descent/mass-energy-equivalence.md), [`cor:braid-rest-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/information-theory/braid-rest-energy.md), [`def:computational-horizon`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/information-theory/computational-horizon.md) |
| E | Measurement: the observer is part of the bundle. | [`def:observation`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-observable-universes/observation.md), [`def:bundle-initial-conditions`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/measurement-observation/bundle-initial-conditions.md), [`thm:cell-expansion-exhaustive`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/measurement-observation/cell-expansion-exhaustive.md), [`prop:sorting-color-energy`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/measurement-observation/sorting-color-energy.md), [`thm:adiabatic-boundary-observational-uncertainty`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/measurement-observation/adiabatic-boundary-observational-uncertainty.md) |

Together they add 45 results to the 290 that the claims need.

Electrical networks are not a question: claim 32 needs [`def:electrical-network`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-networks-and-entanglement/electrical-network.md) and [`prop:kron-reduction`](https://github.com/litlfred/qou/blob/main/folio/meqou-foundations/quantum-networks-and-entanglement/kron-reduction.md), so these stay. The rest of that chapter is judged by reuse.

## Places where the paper tells a point twice or in two ways

See [`two-ways-told.md`](two-ways-told.md): each point with one proposed wording.

Two pages say less than their titles suggest. [`def:confined-particle`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/knots-particles-confinement/confined-particle.md) defines a format for recording particles and a test for being confined; it proves no confinement. [`def:beta-decay-skein`](https://github.com/litlfred/qou/blob/main/folio/meqou-standard-model/particles-defined/beta-decay-skein.md) inserts a torus knot at a quark, and is part of the open decision on torus knots (#22610).

## Count

Counted on main, commit `0542cb4ec9`, over 1906 propositions, theorems, lemmas and corollaries in the five volumes.

| Group | Results |
|---|---|
| Needed by the 35 claims, by declared dependencies (`uses[]`, including those of the proofs) | 290 |
| Needed in addition by the main results of the five themes | 45 |
| Outside that, but used by definitions or results in at least three chapters | 41 |
| The rest, to be read | 1530 |
| of these, used by no definition, result or conjecture | 699 |

These numbers replace those of the first version of this page (271 for the claims, 311 with the themes). That version missed the dependencies of 1018 proofs, which are named by their result and not by themselves.

`uses[]` is incomplete. If every link in the text also counted as a dependency, the claims and themes would need 685 results instead of 335. Dependencies in Lean, traced from declaration to declaration, raise the count for the claims alone from 290 only to 294; 47 of 3447 Lean references could not be resolved. **Being in "the rest" is a reason to read a page, and not a verdict.**

Outside the needs of the claims, 261 results already have their Lean in `MathlibContrib`. They are listed in [`lean-already-general.md`](lean-already-general.md).

The four chapters to be read first. The first proposal is [`chapter-knots-particles-confinement.md`](chapter-knots-particles-confinement.md), the second [`chapter-mass-habiro-plancherel.md`](chapter-mass-habiro-plancherel.md), the third [`chapter-mass-archimedean-realisation.md`](chapter-mass-archimedean-realisation.md), the fourth [`chapter-nuclear-interactions.md`](chapter-nuclear-interactions.md). The fifth proposal is [`chapter-observations.md`](chapter-observations.md), because the model of binding depends on it.

| Chapter | Results | Needed | Reused | To be read |
|---|---|---|---|---|
| nuclear-interactions | 178 | 6 | 1 | 171 |
| mass-habiro-plancherel | 81 | 8 | 2 | 71 |
| mass-archimedean-realisation | 129 | 4 | 1 | 124 |
| knots-particles-confinement | 76 | 17 | 0 | 59 |

## Literature checked

Not applicable. This is an editorial assessment of pages that exist, and it derives nothing.

## How to repeat the count

`scripts/` holds the block dump (`dump.ts`), the dependency graph (`graph.py`), the list (`spine.py`) the counts (`support.py`, `more.py`), the Lean dependencies (`leanedges.py`) and the list of general Lean (`general.py`). In that folder, run `bun dump.ts blocks.json`, `python3 more.py`, `python3 leanedges.py` and `python3 general.py out.md`. The last two need the `mathlibContrib` package in `.lake/packages`.
