import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.DivSmul

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `div_BS`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `div_BS`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {V : S3 → T3}

lemma div_BS (h : CDiff 1 V) (y : S3) : div (BS V) y = 0 := by
  rw [BS_eq, div_smul (h.conv (integrable_kerL 1)), sum_div h, mul_zero]

end S3

end QOU.FluidDynamics
