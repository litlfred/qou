import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.DConstSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `curl_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `curl_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma curl_smul {V : S3 → T3} (hV : CDiff 1 V) (r : ℝ) (y : S3) : curl (fun y => r • V y) y = r • curl V y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_const_smul hV, Fin.sum_univ_three, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

end S3

end QOU.FluidDynamics
