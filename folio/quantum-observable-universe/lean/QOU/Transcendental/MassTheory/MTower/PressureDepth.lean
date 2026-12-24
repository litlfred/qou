import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The infinite depth mass is `1 / P`

Archimedean step: T2 depth_mass

Bean `qou-9f4h`. The one limit step behind `MTower.PressureDepth`: for `q > 1`,
`Σ_j j q⁻ʲ = q/(q − 1)² = 1/P` with `P = (q − 1)²/q`. The algebra (finite sums, the pressure
scale) is in `QOU/MassTheory/MTower/PressureDepth.lean`. No measured value, no `q₀`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.MTower.PressureDepth

/-- **The depth mass is `1 / P`.** -/
theorem depth_mass {q : ℝ} (hq : 1 < q) :
    HasSum (fun j : ℕ => (j : ℝ) * q⁻¹ ^ j) (1 / ((q - 1) ^ 2 / q)) := by
  have hr : ‖q⁻¹‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (by linarith))]
    exact inv_lt_one_of_one_lt₀ hq
  convert hasSum_coe_mul_geometric_of_norm_lt_one hr using 1
  have h1 : q - 1 ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  field_simp

end QOU.Transcendental.MassTheory.MTower.PressureDepth
