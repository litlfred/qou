import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `div_sub`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `div_sub`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma div_sub {V W : H3 → T3} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : H3) : div (fun y => V y - W y) y = div V y - div W y := by
  simp only [div_eq, D_sub hV hW, PiLp.sub_apply, Finset.sum_sub_distrib]; ring

end QOU.FluidDynamics.H3
