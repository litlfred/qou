import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `curl_sub`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `curl_sub`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma curl_sub {V W : H3 → T3} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : H3) : curl (fun y => V y - W y) y = curl V y - curl W y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_sub hV hW, Fin.sum_univ_three, PiLp.sub_apply, PiLp.add_apply, cross_apply3]
  ring

end QOU.FluidDynamics.H3
