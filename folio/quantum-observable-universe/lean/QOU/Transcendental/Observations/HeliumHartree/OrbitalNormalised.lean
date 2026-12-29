import QOU.Transcendental.Observations.HeliumHartree.DensityNonneg

/-!
# `HeliumHartree`, step 4 of 10: `orbital_normalised`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 orbital_normalised
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

/-- The orbital is normalised. -/
theorem orbital_normalised (hc : 0 < c) :
    Integrable (fun x => orbital c x ^ 2) ∧ ∫ x, orbital c x ^ 2 = 1 := by
  simp only [orbital_sq hc]
  obtain ⟨h1, h2⟩ := moment 2 (b := 2 * c) (by positivity)
  have e : (fun r => r ^ 2 * density c r) = fun r => c ^ 3 / π * (r ^ 2 * exp (-(2 * c * r))) := by
    ext r; unfold density; ring
  constructor
  · rw [integrable_radial, e]; exact h1.const_mul _
  · rw [integral_radial, e, integral_const_mul, h2]
    field_simp; norm_num [Nat.factorial]; try ring

end QOU.Observations.HeliumHartree
