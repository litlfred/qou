import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.NormSq4
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure4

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

/-- The flows. -/
noncomputable def flow (a : Fin 3) (s : ℝ) : S3 :=
  ⟨!₂[cos s, if a = 0 then sin s else 0, if a = 1 then sin s else 0, if a = 2 then sin s else 0],
    (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 (by
      rw [norm_sq4]; fin_cases a <;> simp)⟩

end QOU.FluidDynamics.S3
