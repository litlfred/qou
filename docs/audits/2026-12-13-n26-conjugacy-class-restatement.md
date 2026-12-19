# N26 as non-split conjugacy classes, shortest word by convention (2026-12-13)

Owner, 2026-12-13: *"N26,... can we fix by saying non-split conjugacy classes, and we write
shortest braid by convention? are needed invariants compatible?"* Milestone `qou-nt00`.
Lean: [`QOU/StandardModel/PureBraidConjugacyClass.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PureBraidConjugacyClass.lean)
(lean-direct exit 0, sorry-free; `#print axioms`: the Part B theorems use no axioms, Part A uses
`propext`, `Classical.choice`, `Quot.sound`). No measured value enters.

## Literature first

- Conjugation is the first Markov move, so conjugate braids have isotopic closures; Markov's
  theorem: closures are isotopic iff the braids are related by conjugation and stabilisation
  (Birman 1974, §2.2, `birman1974`).
- The conjugacy problem in `B_n` is solved (Garside 1969, `garside1969`); the super summit set gives a finite,
  computable invariant of a class (Elrifai–Morton 1994, `elrifai-morton1994`), and Birman–Ko–Lee 1998
  (`birman-ko-lee1998`) give a faster normal form. So "the shortest words of a class" is a finite,
  computable set, and `ℓ_min(C) = min{|w| : w ∈ C}` is a computable class invariant.
- Milnor's `μ̄(123)` of a pure braid with zero pairwise linking is an invariant of the *ordered*
  link; reordering components by an odd permutation negates it (Milnor 1954, `milnor1954`).
- Traces of the Hecke algebra (Ocneanu's Markov trace, the characters `χ_λ`) are class functions
  (Jones 1987, `jones1987`).

## What is proved (Lean)

**Part A, one strand per constituent from independent labels.** At `q = 1` a braid acts on strand
labellings `s : Fin n → L` through its permutation `π`, with diagonal entry 1 exactly when
`s ∘ π = s`. With at least two labels, every labelling survives iff `π = 1`
(`forall_fixed_iff`), equivalently the trace of the label action is `|L|^n` iff `π = 1`
(`fixedCount_eq_card_pow_iff`). With rank two (N46) "the `n` constituents carry independent labels" is
the same statement as "the word on `n` strands is pure". Example: the electron word `σ₀σ₁σ₀`
keeps 4 of its 8 labellings (`electron_word_fixed_labellings`).

**Part B, the shortest class is one class.** The four length-six pure, pairwise `lk = 0`,
non-identity words (the vertex cubes) are conjugate in `B₃`: `Δ V³ Δ⁻¹ = (σ₁σ₀⁻¹)³`, and cyclic
rotations give the other two (`conj_delta_v1_v3`, `conj_v3_v2`, `conj_v1_v4`; equality checked on
the faithful Artin action). Their `μ̄(123)` values `1, 1, −1, −1` are the sign change from the
strand reordering by `Δ`, not different links. The length selection is not empty: `V⁶` is pure,
pairwise `lk = 0` and non-split (`μ̄(123) = 2`), another class, excluded only by length
(`v1_sixth_pure_nonsplit`).

## Are the invariants compatible?

| Quantity used on particle words | Conjugation in `B_n` (fixed `n`) | Markov stabilisation (`n → n+1`) |
|---|---|---|
| Closure link type, components, pairwise linking | invariant | invariant |
| Purity | invariant (`P_n` is normal) | not preserved (stabilised word is not pure) |
| Milnor `μ̄(123)` | invariant up to sign when strands are reordered; `|μ̄|` invariant | invariant as a link invariant |
| Exponent sum (writhe), so `p − m` and the writhe-balanced colour weight of `F_colour` | invariant | changes by ±1 |
| Per-component framing (blackboard self-writhe) | invariant (closure changes by Reidemeister II) | changes on the stabilised component |
| Markov trace, Hecke characters `χ_λ`, labelled RT mass | invariant (class functions) | RT and normalised Markov trace invariant; `χ_λ` of `H_n` is not defined across `n` |
| Mass tower `𝓜(W)` (traces `t_J` on multiplicity spaces, `ω̂_k = J_k/[k+1]^n`) | invariant | depends on `n` |
| Per-strand weight states of the sector mass | invariant if labels move with the strands (conjugate labelled braids) | not defined |
| Crossing energy `p q − m q⁻¹`, i.e. `p + m` = word length | **not** invariant; well defined once the word is a shortest representative, where `p + m = ℓ_min(C)` | not invariant |
| Letter-level data: binding interface letters, γγ construction of a word | **not** invariant; depend on the written word | not invariant |

So the restatement is compatible with everything that is a trace or a link invariant, provided
(i) classes are taken in `B_n` with `n` fixed to the number of constituents, (ii) labels are
transported with the strands (conjugacy of labelled braids), and (iii) the crossing energy is read
on a shortest representative, which is exactly the proposed convention.

## Where it does not fit

1. **The electron word.** `σ₀σ₁σ₀ ∈ B₃` is not pure; it is a Markov stabilisation of `σ₀² ∈ B₂`,
   not a conjugate. Under the restatement the electron is the class of `σ₀²` in `B₂` with lepton
   labels, the same word as the meson, separated by labels (already in the register). Every
   electron number that depends on `n` or on letters (crossing energy `3q` against `2q`, the mass
   tower at `n = 3` against `n = 2`, `H₃` characters) changes. The electron mass itself is CAL-1.
2. **Shortest is not only a convention.** Writing a shortest representative is a convention, but
   choosing the class of least `ℓ_min` among non-split classes with the given linking is a
   selection: `V⁶` passes every other condition. That selection stays a choice.
3. **Strand count.** Part A derives purity from independent labels, but not that a particle link
   has a pure representative at all: a link with braid index above its number of components (the
   Whitehead link) has none. What stays chosen: the particle link has braid index equal to its
   number of components.

## Proposed register wording (for the register thread to adopt or not)

> N26. A bound state of `n` independently labelled constituents is a non-split conjugacy class of
> labelled pure braids in `B_n` with the prescribed pairwise linking; among those it is the class of
> least minimal word length, and its word is written as a shortest representative (convention).
> Derived: purity from independent labels of a rank-two fibre (Part A); on three strands with zero
> linking the least class is unique, the vertex cube (Part B). Chosen: that the particle link has
> braid index equal to its number of components, the least-length selection, and the linking data.

N26 is therefore narrowed, not retired. The electron row (N5) needs a decision before this wording
is adopted.

## Owner principle and the electron migration inventory

Owner, 2026-12-13 (19:14Z), on the representative-dependent rows of the table above: *"should not depend on using shortest weught words... means computing in wrong place"*. So the crossing energy `p q − m q⁻¹` (through `p + m`), letter-level binding data and the letter-by-letter γγ construction are not fixed by the shortest-word convention; each is a quantity computed on a word where it should be computed on the class or the link, and is to be rebuilt from an invariant.

Owner card (19:14Z): the electron is the class of `σ₀²` in `B₂` with lepton labels. Blocks writing `σ₀σ₁σ₀` within 300 characters of *electron*, *lepton* or *positron*: **119**. Groups are a keyword sort (A: naming only, same Hopf closure; B: uses a crossing or letter count of the written word; C: uses the three-strand Hecke algebra or the six-word basis; D: builds the word letter by letter); the sort is approximate and each block is re-read before it is edited.

| Group | Block |
|---|---|
| A naming only | `appendix-knot-periodic-table/knot-atom-diagrams-sim.md` |
| A naming only | `appendix-knot-periodic-table/knot-atom-diagrams.md` |
| A naming only | `appendix-knot-periodic-table/knot-centric-table-intro.md` |
| A naming only | `appendix-knot-periodic-table/knot-operator-basis-table-table2-data.md` |
| A naming only | `appendix-knot-periodic-table/knot-operator-basis-table.md` |
| A naming only | `appendix-knot-periodic-table/knot-periodic-table-sim.md` |
| A naming only | `appendix-knot-periodic-table/master-atlas-particles.md` |
| A naming only | `appendix-mass-binding-algorithms/tm-knot-pairs.md` |
| A naming only | `appendix-mass-binding-algorithms/tm-notation-table3-data.md` |
| A naming only | `appendix-standard-model/lepton-word-gauge-ledger.md` |
| A naming only | `brings-surface/lepton-ladder-confinement-chirality.md` |
| A naming only | `brings-surface/orbital-fourier-decomposition.md` |
| A naming only | `brings-surface/orbital-space-normal-bundle.md` |
| A naming only | `brings-surface/torus-knot-generators-interpretation.md` |
| A naming only | `information-theory/jet-planck-steps-table1-data.md` |
| A naming only | `introduction/intro-gg-hadron-highlights.md` |
| A naming only | `introduction/intro-named-choices.md` |
| A naming only | `knots-particles-confinement/binding-knots-visual-inventory-table1-data.md` |
| A naming only | `knots-particles-confinement/fermion-boson-knot-link-table-data.md` |
| A naming only | `knots-particles-confinement/knot-particle-dictionary.md` |
| A naming only | `knots-particles-confinement/lepton.md` |
| A naming only | `knots-particles-confinement/pion-mass-hyperbolic-threshold.md` |
| A naming only | `knots-particles-confinement/unmapped-torus-knots.md` |
| A naming only | `mass-endomorphism/categorical-mass-markov-comparison.md` |
| A naming only | `mass-theory/mass-tower-colour-fidelity.md` |
| A naming only | `mass-theory/muon-n5-connector-and-frechet.md` |
| A naming only | `mass-theory/rem-vol41-from-connector.md` |
| A naming only | `mass-theory/skein-generation-hadron-reading.md` |
| A naming only | `molecular-construction/domain-weight-vsepr-angles.md` |
| A naming only | `nuclear-interactions/energy-scale-planck.md` |
| A naming only | `nuclear-interactions/parity-regime-dispatch.md` |
| A naming only | `observations/building-block-knots.md` |
| A naming only | `observations/hydrogen-knot-structure-table1-data.md` |
| A naming only | `observations/symmetry-preserving-leptons.md` |
| A naming only | `observations/terminal-resolution-cz.md` |
| A naming only | `observations/time-reversal-energy-barrier.md` |
| A naming only | `organic-chemistry/covalent-bond-types.md` |
| A naming only | `predicted-spectra/antiparticle-mirror-volume.md` |
| A naming only | `predicted-spectra/borromean-quark-table-data.md` |
| A naming only | `predicted-spectra/electron-braid-closure-figure.md` |
| A naming only | `predicted-spectra/electron-shells-hopf.md` |
| A naming only | `predicted-spectra/fundamental-particles-intro.md` |
| A naming only | `predicted-spectra/helium-hopf-diagram.md` |
| A naming only | `predicted-spectra/hydrogen-orbitals.md` |
| A naming only | `predicted-spectra/hydrogen-shell-writhe.md` |
| A naming only | `predicted-spectra/knot-formula-table-table2-data.md` |
| A naming only | `predicted-spectra/lepton-continuant-recurrence-proof.md` |
| A naming only | `predicted-spectra/shell-structure-eigenvalues.md` |
| A naming only | `predicted-spectra/skein-finiteness-bound-interpretation.md` |
| A naming only | `predicted-spectra/topology-geometry-boundary-table-data.md` |
| A naming only | `predicted-spectra/torus-knot-prime-powers.md` |
| A naming only | `predicted-spectra/two-component-seifert-orbital-and-spin-stats-proof.md` |
| A naming only | `predicted-spectra/two-component-seifert-orbital-and-spin-stats.md` |
| B letter-level count | `appendix-knot-periodic-table/gluon-model-comparison.md` |
| B letter-level count | `appendix-knot-periodic-table/intro-hecke-operations.md` |
| B letter-level count | `appendix-knot-periodic-table/knot-centric-table.md` |
| B letter-level count | `appendix-knot-periodic-table/knot-periodic-table.md` |
| B letter-level count | `appendix-mass-binding-algorithms/tm-interactions.md` |
| B letter-level count | `appendix-standard-model/sm-params-lepton-masses.md` |
| B letter-level count | `braids-and-knots/knot-notation-convention.md` |
| B letter-level count | `brings-surface/lepton-ladder-annulus-index.md` |
| B letter-level count | `brings-surface/trivial-knot-photon-interpretation-table4-data.md` |
| B letter-level count | `information-theory/jet-planck-particle-spectrum.md` |
| B letter-level count | `introduction/chapter-overview.md` |
| B letter-level count | `introduction/intro-particles-as-knots.md` |
| B letter-level count | `knots-particles-confinement/binding-knots-visual-inventory.md` |
| B letter-level count | `knots-particles-confinement/categorical-neutron-properties.md` |
| B letter-level count | `knots-particles-confinement/categorical-proton-properties.md` |
| B letter-level count | `knots-particles-confinement/fermion-boson-weight.md` |
| B letter-level count | `knots-particles-confinement/lepton-meson-torus-knot-dictionary.md` |
| B letter-level count | `knots-particles-confinement/nucleon-hecke-element-normal-form.md` |
| B letter-level count | `knots-particles-confinement/quark-antiquark-production-reduction.md` |
| B letter-level count | `mass-theory/knot-operator-transition-closures.md` |
| B letter-level count | `mass-theory/qbeta-odd-carrier-hopf-cubic.md` |
| B letter-level count | `mass-theory/topological-field-ansatz-table-data.md` |
| B letter-level count | `molecular-construction/symmetric-block-domain-weight.md` |
| B letter-level count | `nuclear-interactions/box-braid-irreducibility-interpretation.md` |
| B letter-level count | `nuclear-interactions/helium4-derived-nf.md` |
| B letter-level count | `nuclear-interactions/hydrogen-derived-nf.md` |
| B letter-level count | `nuclear-interactions/intro-pair-production-anyon.md` |
| B letter-level count | `nuclear-interactions/li6-derived-nf.md` |
| B letter-level count | `nuclear-interactions/nucleon-nf-observability.md` |
| B letter-level count | `nuclear-interactions/p-from-braid-mirror.md` |
| B letter-level count | `observations/electron-immortality.md` |
| B letter-level count | `observations/pair-creation-energy.md` |
| B letter-level count | `predicted-spectra/antineutrino-knot.md` |
| B letter-level count | `predicted-spectra/antiparticle-crossing-reversal-proof.md` |
| B letter-level count | `predicted-spectra/antiparticle-crossing-reversal.md` |
| B letter-level count | `predicted-spectra/beta-decay-skein-properties.md` |
| B letter-level count | `predicted-spectra/beta-decay-skein.md` |
| B letter-level count | `predicted-spectra/breit-wheeler-pair-production.md` |
| B letter-level count | `predicted-spectra/chirality-trefoil-electron-positron.md` |
| B letter-level count | `predicted-spectra/electron-knot-example.md` |
| B letter-level count | `predicted-spectra/hadron-half-life-proof.md` |
| B letter-level count | `predicted-spectra/hydrogen-orbital-tables.md` |
| B letter-level count | `predicted-spectra/knot-operator-selection-multichannel.md` |
| B letter-level count | `predicted-spectra/lepton-number-categorical-properties.md` |
| B letter-level count | `predicted-spectra/noble-gas-characterization-interpretation.md` |
| B letter-level count | `predicted-spectra/parity-violation-skein-interpretation.md` |
| B letter-level count | `predicted-spectra/spectral-decomposition-qvalue-table3-data.md` |
| B letter-level count | `predicted-spectra/spectral-decomposition-qvalue.md` |
| C three-strand algebra | `appendix-knot-periodic-table/recursive-atom-knot-atlas-registry.md` |
| C three-strand algebra | `braids-and-knots/fundamental-knots-operator-basis.md` |
| C three-strand algebra | `brings-surface/photon-lie-closure.md` |
| C three-strand algebra | `knots-particles-confinement/confined-particle-examples.md` |
| C three-strand algebra | `knots-particles-confinement/confined-particle.md` |
| C three-strand algebra | `knots-particles-confinement/electron-higgs-conjugation.md` |
| C three-strand algebra | `knots-particles-confinement/gamma-gamma-endpoint-selection.md` |
| C three-strand algebra | `knots-particles-confinement/gluon-stabiliser-ledger.md` |
| C three-strand algebra | `knots-particles-confinement/knot-particle-dictionary-table1-data.md` |
| C three-strand algebra | `knots-particles-confinement/lepton-ladder-relation.md` |
| C three-strand algebra | `mass-theory/breit-wheeler-vertex.md` |
| C three-strand algebra | `mass-theory/transfer-matrix-operator-properties.md` |
| C three-strand algebra | `molecular-construction/covalent-bond-shared-trefoil.md` |
| C three-strand algebra | `molecular-construction/electron-shell-braid-capacity.md` |
| C three-strand algebra | `nuclear-interactions/confinement-operator-selection-interpretation.md` |
| C three-strand algebra | `predicted-spectra/electron-knot.md` |
| D γγ construction | `molecular-construction/ilp-covalent-bond.md` |
| D γγ construction | `nuclear-interactions/two-photon-pair-production.md` |

## The crossing energy is a word functional (Lean)

[`CrossingEnergyWordDependence.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CrossingEnergyWordDependence.lean)
(lean-direct exit 0, sorry-free, over a generic commutative ring). A crossing-additive functional
with weights `a`, `b` is unchanged by every cancelling pair `σᵢσᵢ^{∓1}` iff `a + b = 0`, i.e. iff it
is a multiple of the writhe. For `𝔈_cross` (`a = q`, `b = −q⁻¹`) each cancelling pair, and so each
conjugation by a letter, adds `q − q⁻¹ = h`; it is a braid functional only where `q = q⁻¹`. Its
writhe channel `(p − m) cosh λ` is a conjugacy invariant; its `(p + m) sinh λ` channel is a
property of the written word. `σ₀σ₁σ₀` and `σ₀²` (both closing to the Hopf link) have crossing
energies `3q` and `2q`. About 110 content blocks link `def:crossing-energy`.
