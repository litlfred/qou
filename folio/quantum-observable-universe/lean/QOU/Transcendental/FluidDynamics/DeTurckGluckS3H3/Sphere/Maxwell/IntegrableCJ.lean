import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `integrable_cJ`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `integrable_cJ`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

lemma integrable_cJ : Integrable (fun z => re z * kJ (re z)) vol := by
  refine integrable_of_bound (C := π) (aesm_of_continuousOn (continuous_re.continuousOn.mul continuousOn_kJ)) fun z h1 h => ?_
  have a := J_mul h1 h
  have b := norm_im_le z
  have c := norm_nonneg (im z)
  have d : |re z| ≤ 1 := abs_le.2 ⟨neg_one_le_re z, re_le z⟩
  rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_J h1]
  calc |re z| * kJ (re z) * ‖im z‖ ^ 2 = |re z| * ‖im z‖ * (kJ (re z) * ‖im z‖) := by ring
    _ ≤ 1 * 1 * π := by gcongr; exact mul_nonneg (zero_le_one.trans (one_le_J h1)) c
    _ = π := by ring

end QOU.FluidDynamics.S3
