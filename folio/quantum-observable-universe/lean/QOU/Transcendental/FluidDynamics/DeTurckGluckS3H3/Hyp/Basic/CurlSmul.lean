import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DConstSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `curl_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `curl_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma curl_smul {V : H3 → T3} (hV : CDiff 1 V) (r : ℝ) (y : H3) : curl (fun y => r • V y) y = r • curl V y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_const_smul hV, Fin.sum_univ_three, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

end QOU.FluidDynamics.H3
