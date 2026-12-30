import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs

/-!
# Cutoff functions at the identity of the 3-sphere: `deriv_st_neg`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `deriv_st_neg`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma deriv_st_neg {x : ℝ} (h : x < 0) : deriv smoothTransition x = 0 := by
  have : smoothTransition =ᶠ[𝓝 x] fun _ => 0 := (gt_mem_nhds h).mono fun y hy => smoothTransition.zero_of_nonpos (le_of_lt hy)
  rw [this.deriv_eq, deriv_const]

end QOU.FluidDynamics.S3
