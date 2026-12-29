import QOU.Transcendental.Observations.HeliumHartree.NormFderivOrbital

/-!
# `HeliumHartree`, step 7 of 10: `orbital_kinetic`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 orbital_kinetic
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

/-- The kinetic integral `∫ ‖∇φ‖² = c²`. -/
theorem orbital_kinetic (hc : 0 < c) :
    Integrable (fun x => ‖fderiv ℝ (orbital c) x‖ ^ 2) ∧
      ∫ x, ‖fderiv ℝ (orbital c) x‖ ^ 2 = c ^ 2 := by
  have e : (fun x => c ^ 2 * orbital c x ^ 2) =ᵐ[volume]
      fun x => ‖fderiv ℝ (orbital c) x‖ ^ 2 := by
    filter_upwards [compl_mem_ae_iff.2 (measure_singleton (0 : E3))] with x hx
    rw [norm_fderiv_orbital hc hx, mul_pow]
  obtain ⟨h1, h2⟩ := orbital_normalised hc
  exact ⟨(h1.const_mul _).congr e, by rw [← integral_congr_ae e, integral_const_mul, h2, mul_one]⟩

end QOU.Observations.HeliumHartree
