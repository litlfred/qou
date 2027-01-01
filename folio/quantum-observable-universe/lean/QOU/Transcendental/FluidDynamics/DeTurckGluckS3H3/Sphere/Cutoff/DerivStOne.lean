import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs

/-!
# Cutoff functions at the identity of the 3-sphere: `deriv_st_one`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `deriv_st_one`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma deriv_st_one {x : ℝ} (h : 1 < x) : deriv smoothTransition x = 0 := by
  have : smoothTransition =ᶠ[𝓝 x] fun _ => 1 := (lt_mem_nhds h).mono fun y hy => smoothTransition.one_of_one_le (le_of_lt hy)
  rw [this.deriv_eq, deriv_const]

end QOU.FluidDynamics.S3
