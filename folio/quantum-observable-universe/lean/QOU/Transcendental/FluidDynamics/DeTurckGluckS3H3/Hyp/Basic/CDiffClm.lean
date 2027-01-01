import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `clm`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `clm`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section linear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma CDiff.clm {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {V : H3 → E} {n : ℕ∞} (h : CDiff n V) (L : E →L[ℝ] F) :
    CDiff n fun y => L (V y) := L.contDiff.comp_contDiffOn h

end linear

end QOU.FluidDynamics.H3
