import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.InvV
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.NormQm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure2

/-!
# The 3-sphere as the group of unit quaternions: structure

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

/-- The left translation of `ℝ⁴` by a unit quaternion. -/
noncomputable def leftL (h : S3) : E4 ≃ₗᵢ[ℝ] E4 where
  toFun := qm h.v
  invFun := qm (h⁻¹).v
  map_add' a b := by ext i; fin_cases i <;> simp [qm] <;> ring
  map_smul' c a := by ext i; fin_cases i <;> simp [qm] <;> ring
  left_inv a := by
    have e := sum_sq h.norm_v
    ext i; fin_cases i <;> simp [qm, inv_v, qconj]
    · linear_combination a 0 * e
    · linear_combination a 1 * e
    · linear_combination a 2 * e
    · linear_combination a 3 * e
  right_inv a := by
    have e := sum_sq h.norm_v
    ext i; fin_cases i <;> simp [qm, inv_v, qconj]
    · linear_combination a 0 * e
    · linear_combination a 1 * e
    · linear_combination a 2 * e
    · linear_combination a 3 * e
  norm_map' a := by change ‖qm h.v a‖ = ‖a‖; rw [norm_qm, h.norm_v, one_mul]

end QOU.FluidDynamics.S3
