import QOU.Transcendental.FluidDynamics.DSSTailMatching.RadiusIdentity

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `norm_dir_eq_one`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Unit direction of a nonzero vector. -/
theorem norm_dir_eq_one {c : E} (hc : c ≠ 0) : ‖‖c‖⁻¹ • c‖ = 1 := by
  have hn : 0 < ‖c‖ := norm_pos_iff.mpr hc
  rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
