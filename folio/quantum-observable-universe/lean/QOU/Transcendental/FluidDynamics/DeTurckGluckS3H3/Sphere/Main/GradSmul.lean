import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.DConstSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `grad_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `grad_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma grad_smul {f : S3 → ℝ} (hf : CDiff 1 f) (r : ℝ) (y : S3) : grad (fun y => r • f y) y = r • grad f y := by
  simp only [grad, D_const_smul hf, Finset.smul_sum, smul_assoc]

end S3

end QOU.FluidDynamics
