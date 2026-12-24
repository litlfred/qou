import QOU.Transcendental.FluidDynamics.DSSTailMatching.NormLeOfInf

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `norm_ge_of_sup`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Lower bound from a sphere supremum.** If `‖K u‖ ≤ M` on the unit sphere,
with `M > 0`, every nonzero zero has `‖c‖ ≥ 1 / M`. -/
theorem norm_ge_of_sup (K : E → E) (hK : ∀ (s : ℝ) c, K (s • c) = s ^ 2 • K c)
    {M : ℝ} (hM : 0 < M) (hsup : ∀ u : E, ‖u‖ = 1 → ‖K u‖ ≤ M)
    {c : E} (h : c + K c = 0) (hc : c ≠ 0) : 1 / M ≤ ‖c‖ := by
  have hid := radius_identity K hK h hc
  have hb := hsup _ (norm_dir_eq_one hc)
  have hn : 0 < ‖c‖ := norm_pos_iff.mpr hc
  rw [div_le_iff₀ hM]
  calc 1 = ‖c‖ * ‖K (‖c‖⁻¹ • c)‖ := hid.symm
    _ ≤ ‖c‖ * M := mul_le_mul_of_nonneg_left hb hn.le

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
