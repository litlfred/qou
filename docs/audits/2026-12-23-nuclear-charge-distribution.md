# The nuclear charge distribution: what is proved, refuted and independent

**Date:** 2026-12-23. **Beans:** qou-ii93, qou-x5zq, qou-af5p. No measured value is used and nothing is fitted. No block, table or scored number is changed.

## Literature

The Coulomb displacement energies of mirror nuclei are not reproduced by the direct Coulomb term alone (the Nolen–Schiffer anomaly). Charge-symmetry breaking of the strong force reduces the discrepancy but does not remove it (Harzer, Müther, Machleidt, [nucl-th/9903013](https://arxiv.org/abs/nucl-th/9903013), abstract). Duflo and Zuker ([nucl-th/0201081](https://arxiv.org/abs/nucl-th/0201081), abstract) reach an rms deviation of 127 keV with smooth averages of charge-symmetry-breaking potentials. So exact strong charge symmetry is a model premise, not an established fact. The algebra below is elementary, and no novelty is claimed.

Corpus results used and not repeated: the site-sum limit (`prop:fcc-site-sum-ball-limit`); `SpacingRatioFree` (the ratio d/a is a choice, N47); `CoulombHeckePairWeight` (pair weights of any state); `StrongChargeSymmetryFromWeightMirror` and `ChiralHolonomyChargeSymmetry` (readouts of braid words).

## 1. Packed charge sites (`conj:site-packed-charge`)

`QOU/Nuclear/ChargePlacementMirrorLaw.lean`, `QOU/Nuclear/SiteCentredThreeFour.lean`.

* **Proved.** Exchanging protons and neutrons changes the Coulomb energy by a sum over single sites. So the mirror law `A(A−1)·ΔE = 2Z·S` needs only that each site is equally often a proton. The conjecture's premise, that all placements are equally likely, is stronger than needed.
* **Proved.** On three or more sites, the law holds for every symmetric pair potential if and only if the one-site occupations are equal.
* **Proved.** On mutually touching sites (the three-nucleon triangle) the law holds for every state. There it is not a premise.
* **Independent.** On every `2Z + 1 ≥ 3` sites some state and some potential break the law. The sites, the potential and the proton number do not give it.
* **Two descriptions disagree at A = 3 and 4.** The site-centred ball averages over neighbours that need not touch. Its pair sum is strictly below the triangle's and the tetrahedron's for any potential that is smaller at the longer distances. Production already uses a separate rule for A ≤ 4; the conjecture is stated for every A.

**Missing:** a reason for the spacing (N47, already a named choice), a reason for the charge to sit on the sites, and equal proton occupation of the sites. (2026-12-27: equal occupation follows at q = 1 for the even mixture over an isospin level; see [the later note](2026-12-27-charge-of-an-isospin-level.md).)

## 2. Uniform sphere (`conj:uniform-sphere-fcc-charge`)

`QOU/Nuclear/UniformSphereVersusSites.lean`.

* **Defect in the Lean statement, repaired here.** The class `UniformSphereFccCharge` asked its laws at A = 0 as well, where the radius is zero. No energy over an integral domain of characteristic zero satisfies that (`no_law_at_zero`), so `UniformSphereFccCharge.he3` was vacuous there. The class now asks the laws for A ≥ 1.
* **The energy is now a parameter.** Before, the class supplied its own energy. Some energy always satisfies the laws, namely the one defined by them (`exists_energy`), so only a statement about a given energy makes a claim.
* **Refuted for charge on packed sites, for A ≤ 10.** For at least two protons the sphere energy is strictly larger than that of any placement on sites at least one spacing apart, with any pair potential at most `1/r`. This includes the smeared potential of section 1.
* **The bound is sharp.** From A = 11 on, two point charges on neighbouring sites exceed the sphere.

For large A the averaged site sum tends to the sphere law, which is already proved. So the sphere is the bulk limit of section 1 and not a second description of light nuclei.

## 3. Strong charge symmetry on three nucleons (`conj:tritium-mirror-coulomb-closure`)

`QOU/Nuclear/ChargeSymmetryIndependence.lean`.

* **Proved.** If the pair bond operator commutes with isospin lowering, then χ_pp = χ_nn.
* **Independent.** Commuting with the braiding and with the charge leaves χ_pp and χ_nn arbitrary.
* **The choice of trace matters.** If the readout carries the charge weight K ⊗ K of the quantum trace, equal entries λ become q²λ and q⁻²λ. For the braiding these agree only if q⁴ = 1. So the premise holds for a plain-trace readout and fails for a charge-weighted one.
* **Proved.** The determinants of the two triangles agree exactly when `2χ_np(χ_pp − χ_nn) = 0`.

### Does the paper supply the premise?

`QOU/Nuclear/StrongBondFlavourBlind.lean`. The ruled bond word is the cup–cap `e = q − σ` (owner ruling 2026-12-07). Commutation of the Hecke generators with isospin is Jimbo's theorem, formalised in `HeckeCommutesCoproductEveryN`; equal weight traces come from `LoweringBijectiveEveryN`.

* **Proved: the word commutes with isospin lowering**, on any number of strands (`bond_commutes`). Every letter `α + βσ` reads the same value `α + βq` on pp and on nn, at every unit `q`. The cup–cap reads 0 on both, because it projects to the pn singlet.
* **Proved: the spin reading gives the same conclusion for a plain trace.** A word that commutes with the exchange of the two flavours has equal traces on them (`trace_eq_of_flavour_blind`).
* **Proved: for a ratio of traces the choice of trace no longer matters** (generic `q`). On one weight space the charge weight is a scalar, so it cancels between numerator and denominator (`quantumTrace_ratio`). It also cancels against the product of Z free protons and N free neutrons (`quantumTrace_free_ratio`). The corpus defines the bond factor as such a ratio, `r₂ = τ(abℓ)/τ(ab)` (`BondWordOptions.ratio_eq_tr2`), though of traces over all charges.
* **Proved: without the ratio it fails.** For generic `q` and Z ≠ N, one quantum trace agrees on a nucleus and its mirror only if the plain trace is zero (`quantumTrace_rev_iff`).

**Missing:** one identification. The strong part of a nucleus has to be a function of such a ratio, taken over the charge sector of that nucleus. The algebra and the ruled word do not say this. The production evaluator is a placement that seats protons first, and it is not such a ratio. Its agreement with a ratio on nuclei with Z ≤ N would not give the symmetry (`placement_not_forced`): the proton-rich side is separate information, which is the existing named choice min(Z, N).

The ³H/³He split, its lattice step and its score belong to the beta decay work and are not touched.
