import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `D_const_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `D_const_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma D_const_smul {V : S3 → E} (hV : CDiff 1 V) (r : ℝ) (y : S3) (a : Fin 3) : D (fun y => r • V y) y (bas a) = r • D V y (bas a) :=
  ((hV.clm (r • ContinuousLinearMap.id ℝ E)).hasDerivAt_mul_flow a y).unique ((hV.hasDerivAt_mul_flow a y).const_smul r)

end S3

end QOU.FluidDynamics
