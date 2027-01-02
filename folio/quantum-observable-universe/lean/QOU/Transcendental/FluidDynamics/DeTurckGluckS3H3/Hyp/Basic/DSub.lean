import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `D_sub`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `D_sub`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section linear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma D_sub {V W : H3 → E} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : H3) (a : Fin 3) :
    D (fun y => V y - W y) y (bas a) = D V y (bas a) - D W y (bas a) :=
  ((hV.sub hW).hasDerivAt_mul_flow a y).unique ((hV.hasDerivAt_mul_flow a y).sub (hW.hasDerivAt_mul_flow a y))

end linear

end QOU.FluidDynamics.H3
