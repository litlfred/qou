import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.KJCos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.KPCos

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `kP_rel_open`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `kP_rel_open`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

/-- The first relation on `(-1, 1)`. -/
lemma kP_rel_open {c : ℝ} (h0 : -1 < c) (h1 : c < 1) : kP c * (1 - c ^ 2) = c * kJ c + 1 := by
  have a0 : 0 < arccos c := arccos_pos.2 h1
  have a1 : arccos c < π := lt_of_le_of_ne (arccos_le_pi c) fun h => by rw [arccos_eq_pi] at h; linarith
  have e := cos_arccos h0.le h1.le
  have hs := (sin_pos_of_pos_of_lt_pi a0 a1).ne'
  have h2 := cos_sq_add_sin_sq (arccos c)
  rw [← e, kP_cos a0 a1, kJ_cos a0 a1, show 1 - cos (arccos c) ^ 2 = sin (arccos c) ^ 2 by linarith]
  field_simp
  ring

end QOU.FluidDynamics.S3
