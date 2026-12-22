import QOU.Transcendental.FluidDynamics.DSSTailMatching.NormGeOfFlux

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `norm_ge_of_flux_sharp`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Sharpness of `norm_ge_of_flux`: on `ℝ` with `A c = −c` (`κ = 1`) and
`Q c = c²` (flux `c³ ≤ |c|³`, `C = 1`), the zero `c = 1` has `‖c‖ = κ / C`. -/
theorem norm_ge_of_flux_sharp :
    (∀ c : ℝ, ⟪-c, c⟫_ℝ ≤ -1 * ‖c‖ ^ 2) ∧ (∀ c : ℝ, ⟪c ^ 2, c⟫_ℝ ≤ 1 * ‖c‖ ^ 3) ∧
      (-(1 : ℝ)) + 1 ^ 2 = 0 ∧ ‖(1 : ℝ)‖ = 1 / 1 := by
  refine ⟨fun c => ?_, fun c => ?_, by norm_num, by norm_num⟩
  · rw [inner_neg_left, real_inner_self_eq_norm_sq]; linarith
  · simp only [RCLike.inner_apply, conj_trivial, Real.norm_eq_abs, one_mul]
    have h3 : c ^ 2 * c ≤ |c| ^ 3 := by
      have : c ^ 2 * c = c ^ 3 := by ring
      rw [this]; exact le_trans (le_abs_self _) (by rw [abs_pow])
    linarith [mul_comm c (c ^ 2)]

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
