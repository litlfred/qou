import QOU.Transcendental.Observations.HeliumHartree.OrbitalNormalised

/-!
# `HeliumHartree`, step 5 of 10: `orbital_attraction`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 orbital_attraction
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

/-- The attraction integral `∫ φ² / ‖x‖ = c`. -/
theorem orbital_attraction (hc : 0 < c) :
    Integrable (fun x => orbital c x ^ 2 / ‖x‖) ∧ ∫ x, orbital c x ^ 2 / ‖x‖ = c := by
  simp only [orbital_sq hc]
  obtain ⟨h1, h2⟩ := moment 1 (b := 2 * c) (by positivity)
  have e : EqOn (fun r => c ^ 3 / π * (r ^ 1 * exp (-(2 * c * r))))
      (fun r => r ^ 2 * (density c r / r)) (Ioi 0) := fun r hr => by
    have : r ≠ 0 := ne_of_gt hr
    simp only [density]; field_simp
  constructor
  · rw [integrable_radial (f := fun r => density c r / r)]
    exact IntegrableOn.congr_fun (h1.const_mul _) e measurableSet_Ioi
  · rw [integral_radial (fun r => density c r / r), ← setIntegral_congr_fun measurableSet_Ioi e,
      integral_const_mul, h2]
    field_simp; norm_num [Nat.factorial]; try ring

end QOU.Observations.HeliumHartree
