import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `sub`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `sub`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section linear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma CDiff.sub {V W : H3 → E} {n : ℕ∞} (h : CDiff n V) (h' : CDiff n W) : CDiff n fun y => V y - W y := ContDiffOn.sub h h'

end linear

end QOU.FluidDynamics.H3
