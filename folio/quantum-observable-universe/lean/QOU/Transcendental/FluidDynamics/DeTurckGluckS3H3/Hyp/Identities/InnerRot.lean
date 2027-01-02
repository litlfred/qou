import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `inner_rot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `inner_rot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {x : H3} (hx : x ≠ 1)

include hx

omit hx

lemma inner_rot (v : T3) : ∑ a, hy x a * rot x v a = inner ℝ (gch x) v := by
  have h2 := t_mul x
  have h3 := ch_sq x
  simp only [Fin.sum_univ_three, inner3, rot, gch]
  simp
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

end QOU.FluidDynamics.H3
