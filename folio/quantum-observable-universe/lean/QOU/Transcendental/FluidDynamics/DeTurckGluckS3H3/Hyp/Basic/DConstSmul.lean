import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffClm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `D_const_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `D_const_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section linear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma D_const_smul {V : H3 → E} (hV : CDiff 1 V) (r : ℝ) (y : H3) (a : Fin 3) : D (fun y => r • V y) y (bas a) = r • D V y (bas a) :=
  ((hV.clm (r • ContinuousLinearMap.id ℝ E)).hasDerivAt_mul_flow a y).unique ((hV.hasDerivAt_mul_flow a y).const_smul r)

end linear

end QOU.FluidDynamics.H3
