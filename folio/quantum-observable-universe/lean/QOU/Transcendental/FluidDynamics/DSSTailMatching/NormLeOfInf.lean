import QOU.Transcendental.FluidDynamics.DSSTailMatching.NormDirEqOne

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `norm_le_of_inf`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Upper bound from a sphere infimum.** If `‖K u‖ ≥ m > 0` on the unit
sphere, every nonzero zero of `c + K c = 0` has `‖c‖ ≤ 1 / m`. -/
theorem norm_le_of_inf (K : E → E) (hK : ∀ (s : ℝ) c, K (s • c) = s ^ 2 • K c)
    {m : ℝ} (hm : 0 < m) (hinf : ∀ u : E, ‖u‖ = 1 → m ≤ ‖K u‖)
    {c : E} (h : c + K c = 0) (hc : c ≠ 0) : ‖c‖ ≤ 1 / m := by
  have hid := radius_identity K hK h hc
  have hb := hinf _ (norm_dir_eq_one hc)
  have hn : 0 < ‖c‖ := norm_pos_iff.mpr hc
  rw [le_div_iff₀ hm]
  calc ‖c‖ * m ≤ ‖c‖ * ‖K (‖c‖⁻¹ • c)‖ := mul_le_mul_of_nonneg_left hb hn.le
    _ = 1 := hid

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
