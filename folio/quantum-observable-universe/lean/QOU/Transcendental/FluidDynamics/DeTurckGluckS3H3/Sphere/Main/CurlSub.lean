import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.DSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `curl_sub`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `curl_sub`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma curl_sub {V W : S3 → T3} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : S3) : curl (fun y => V y - W y) y = curl V y - curl W y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_sub hV hW, Fin.sum_univ_three, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

end S3

end QOU.FluidDynamics
