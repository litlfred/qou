import QOU.Transcendental.FluidDynamics.DSSTailMatching.SingularCoeffNeZero

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `norm_ge_of_flux`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Non-collapse.** A nonzero zero of `A c + Q c = 0`, with coercive
dissipation `⟪A c, c⟫ ≤ −κ‖c‖²` and a cubic flux bound `⟪Q c, c⟫ ≤ C‖c‖³`,
has `‖c‖ ≥ κ / C`. Only the upper flux bound is needed (the bound has content
when `κ > 0`). -/
theorem norm_ge_of_flux (A Q : E → E) {κ C : ℝ} (hC : 0 < C)
    (hA : ∀ c, ⟪A c, c⟫_ℝ ≤ -κ * ‖c‖ ^ 2)
    (hQ : ∀ c, ⟪Q c, c⟫_ℝ ≤ C * ‖c‖ ^ 3)
    {c : E} (h : A c + Q c = 0) (hc : c ≠ 0) : κ / C ≤ ‖c‖ := by
  have h1 : ⟪A c + Q c, c⟫_ℝ = 0 := by rw [h, inner_zero_left]
  rw [inner_add_left] at h1
  have hA' := hA c
  have hQ' := hQ c
  have hn : 0 < ‖c‖ := norm_pos_iff.mpr hc
  have hn2 : 0 < ‖c‖ ^ 2 := by positivity
  have key : κ * ‖c‖ ^ 2 ≤ (C * ‖c‖) * ‖c‖ ^ 2 := by nlinarith
  have key2 : κ ≤ C * ‖c‖ := le_of_mul_le_mul_right key hn2
  rw [div_le_iff₀ hC]; linarith

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
