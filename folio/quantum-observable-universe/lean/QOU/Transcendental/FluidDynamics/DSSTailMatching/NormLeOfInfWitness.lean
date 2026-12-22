import QOU.Transcendental.FluidDynamics.DSSTailMatching.NormGeOfSup

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `norm_le_of_inf_witness`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Non-vacuity of `norm_le_of_inf`: on `ℝ`, `K x = x²` has `‖K u‖ = 1` on the
unit sphere and the nonzero zero `c = −1` of `c + c² = 0`, with `‖c‖ = 1/1`. -/
theorem norm_le_of_inf_witness :
    (∀ u : ℝ, ‖u‖ = 1 → (1 : ℝ) ≤ ‖u ^ 2‖) ∧ (-1 : ℝ) + (-1) ^ 2 = 0 ∧
      ‖(-1 : ℝ)‖ = 1 / 1 := by
  refine ⟨fun u hu => ?_, by norm_num, by norm_num⟩
  rw [norm_pow, hu, one_pow]

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
