import QOU.Transcendental.HyperbolicVolume.Isometry.ExistsSqEqSmulH

set_option autoImplicit false

/-!
# The isometries of H³

Every isometry of `H³` is `p ↦ g · p` or `p ↦ g · p̄` for some `g ∈ SL₂(ℂ)`, where `p̄` is the reflection
`(z̄, t)` of `p = (z, t)` (`isometry_classification`). So isometries preserve volume (`vol_image_isometry`), and the
square of an isometry is a Möbius map (`exists_sq_eq_smulH`).

**Why.** `SL₂(ℂ)` moves any two points at the distance `log 2` to `(0, 1)` and `(0, 2)` (`exists_pair`), and a rotation
about the axis moves a third point to `(1, 1)`. An isometry that fixes these three points sends `(i, 1)` to itself or to
its reflection. An isometry that fixes the four points is the identity, because the four distances determine a point.

The statements are split one per module, in this order:

* `eq_of_dist` (QOU.Transcendental.HyperbolicVolume.Isometry.EqOfDist)
* `fix_t` (QOU.Transcendental.HyperbolicVolume.Isometry.FixT)
* `fix_dist` (QOU.Transcendental.HyperbolicVolume.Isometry.FixDist)
* `fix_all` (QOU.Transcendental.HyperbolicVolume.Isometry.FixAll)
* `conjH_conjH` (QOU.Transcendental.HyperbolicVolume.Isometry.ConjHConjH)
* `dist_conjH` (QOU.Transcendental.HyperbolicVolume.Isometry.DistConjH)
* `smulH_Dm'` (QOU.Transcendental.HyperbolicVolume.Isometry.SmulHDmPrime)
* `smulH_Tm'` (QOU.Transcendental.HyperbolicVolume.Isometry.SmulHTmPrime)
* `exists_to_axis` (QOU.Transcendental.HyperbolicVolume.Isometry.ExistsToAxis)
* `exists_pair` (QOU.Transcendental.HyperbolicVolume.Isometry.ExistsPair)
* `isometry_classification` (QOU.Transcendental.HyperbolicVolume.Isometry.IsometryClassification)
* `conjH_eq_linH` (QOU.Transcendental.HyperbolicVolume.Isometry.ConjHEqLinH)
* `vol_image_conjH` (QOU.Transcendental.HyperbolicVolume.Isometry.VolImageConjH)
* `vol_image_isometry` (QOU.Transcendental.HyperbolicVolume.Isometry.VolImageIsometry)
* `conjH_smulH` (QOU.Transcendental.HyperbolicVolume.Isometry.ConjHSmulH)
* `exists_sq_eq_smulH` (QOU.Transcendental.HyperbolicVolume.Isometry.ExistsSqEqSmulH)
-/
