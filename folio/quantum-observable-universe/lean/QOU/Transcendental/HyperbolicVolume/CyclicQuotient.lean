import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolEqTopOfSmulH

set_option autoImplicit false

/-!
# Quotients of H³ by one Möbius map have infinite volume

A measurable set that meets every orbit of a fixed-point free `g ∈ SL₂(ℂ)` has infinite volume
(`vol_eq_top_of_smulH`).

**Why.** Over `ℂ` the map `g` is conjugate to an upper triangular one, `(z, t) ↦ (m z + c, |m| t)`. If `|m| ≠ 1`, the
slab of heights between `1` and `|m|` has disjoint images and infinite volume, because the plane has infinite area. If
`m = 1`, the same holds for the part between two heights of a strip of the width of the translation `c`. If `|m| = 1` and
`m ≠ 1`, the map has a fixed point. A set with disjoint images is no larger than a set that meets every orbit.

The statements are split one per module, in this order:

* `vol_slab` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolSlab)
* `measurable_z` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.MeasurableZ)
* `measurable_t` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.MeasurableT)
* `volPres_zpow` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolPresZpow)
* `vol_eq_top_of_similarity` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolEqTopOfSimilarity)
* `isom_apply` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.IsomApply)
* `isom_mul` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.IsomMul)
* `isom_one` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.IsomOne)
* `exists_conj_upper` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.ExistsConjUpper)
* `vol_eq_top_of_smulH` (QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolEqTopOfSmulH)
-/
