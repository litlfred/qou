import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.NormQconj
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.NormQm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.NormSq4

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

noncomputable instance : Group S3 where
  mul x y := ⟨qm x.v y.v, by rw [norm_qm, x.norm_v, y.norm_v, one_mul]⟩
  one := ⟨!₂[1, 0, 0, 0], (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 (by rw [norm_sq4]; simp)⟩
  inv x := ⟨qconj x.v, by rw [norm_qconj, x.norm_v]⟩
  mul_assoc x y z := S3.ext (by
    change qm (qm x.v y.v) z.v = qm x.v (qm y.v z.v)
    ext i; fin_cases i <;> simp [qm] <;> ring)
  one_mul x := S3.ext (by
    change qm !₂[1, 0, 0, 0] x.v = x.v
    ext i; fin_cases i <;> simp [qm])
  mul_one x := S3.ext (by
    change qm x.v !₂[1, 0, 0, 0] = x.v
    ext i; fin_cases i <;> simp [qm])
  inv_mul_cancel x := S3.ext (by
    change qm (qconj x.v) x.v = !₂[1, 0, 0, 0]
    have h := sum_sq x.norm_v
    ext i; fin_cases i <;> simp [qm, qconj]
    · linear_combination h
    all_goals ring)

end QOU.FluidDynamics.S3
