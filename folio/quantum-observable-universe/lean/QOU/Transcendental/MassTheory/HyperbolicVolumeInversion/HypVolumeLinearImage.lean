import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion.HypVolumeInversionImage

/-!
# `HyperbolicVolumeInversion`, step 4 of 4: `hypVolume_linear_image`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeInversion` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeInversion.lean`. Statement and proof unchanged.

Archimedean step: T3 hypVolume_linear_image
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-- **H2 (vertical-axis rotations and vertical reflections).** If `L` is an injective
continuous linear map with `|det L| = 1` and `(L x)₂ = x₂` for all `x`, then
`hypVolume (L '' A) = hypVolume A` for every measurable `A`. -/
theorem hypVolume_linear_image {L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)}
    (hdet : |L.det| = 1) (hL2 : ∀ x, L x 2 = x 2) (hinj : Function.Injective L)
    {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A) : hypVolume (L '' A) = hypVolume A := by
  rw [hypVolume, withDensity_apply' _ _, withDensity_apply' _ _,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hA
      (fun x _ => L.hasFDerivAt.hasFDerivWithinAt) hinj.injOn]
  refine setLIntegral_congr_fun hA fun x _ => ?_
  rw [hdet, ENNReal.ofReal_one, one_mul, hypDensity, hypDensity, hL2]

end QOU.Archimedean.HyperbolicVolume
