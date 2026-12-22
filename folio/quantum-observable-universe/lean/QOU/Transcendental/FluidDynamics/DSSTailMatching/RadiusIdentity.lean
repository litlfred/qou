import QOU.Transcendental.FluidDynamics.DSSTailMatching.ZeroIffInverted

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `radius_identity`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Exact radius identity.** If `K` is homogeneous of degree 2 and
`c + K c = 0` with `c ≠ 0`, then `‖c‖ · ‖K u‖ = 1` for the direction
`u = ‖c‖⁻¹ • c`. The radius of a nonzero zero is determined by its direction. -/
theorem radius_identity (K : E → E) (hK : ∀ (s : ℝ) c, K (s • c) = s ^ 2 • K c)
    {c : E} (h : c + K c = 0) (hc : c ≠ 0) :
    ‖c‖ * ‖K (‖c‖⁻¹ • c)‖ = 1 := by
  have hn : 0 < ‖c‖ := norm_pos_iff.mpr hc
  have hc' : c = ‖c‖ • (‖c‖⁻¹ • c) := by
    rw [smul_smul, mul_inv_cancel₀ hn.ne', one_smul]
  have hKc : K c = ‖c‖ ^ 2 • K (‖c‖⁻¹ • c) := by
    conv_lhs => rw [hc']
    exact hK _ _
  have hcK : c = -K c := eq_neg_of_add_eq_zero_left h
  have h1 : ‖c‖ = ‖c‖ ^ 2 * ‖K (‖c‖⁻¹ • c)‖ := by
    conv_lhs => rw [hcK]
    rw [norm_neg, hKc, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  have h2 : ‖c‖ * (‖c‖ * ‖K (‖c‖⁻¹ • c)‖) = ‖c‖ * 1 := by
    rw [← mul_assoc, ← pow_two, ← h1, mul_one]
  exact mul_left_cancel₀ hn.ne' h2

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
