import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion.HasFDerivAtInversion

/-!
# `HyperbolicVolumeInversion`, step 2 of 4: `hypDensity_inversion_mul`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeInversion` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeInversion.lean`. Statement and proof unchanged.

Archimedean step: T3 hypDensity_inversion_mul
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-- The density times the Jacobian is the density: `|det Dσ(x)| · 1/((σx)₂)³ = 1/x₂³`. -/
theorem hypDensity_inversion_mul {x : Fin 3 → ℝ} (hx : x ∈ upperHalfSpace) :
    ENNReal.ofReal |(inversionDeriv x).det| * hypDensity (inversion x) = hypDensity x := by
  have hn := nsq_pos_of_mem (x := x) hx
  have h2 : 0 < x 2 := hx
  rw [det_inversionDeriv hn.ne', hypDensity, hypDensity, inversion_apply_two,
    Ring.inverse_eq_inv', ← ENNReal.ofReal_mul (abs_nonneg _)]
  congr 1
  rw [abs_neg, abs_of_pos (by positivity)]
  field_simp

end QOU.Archimedean.HyperbolicVolume
