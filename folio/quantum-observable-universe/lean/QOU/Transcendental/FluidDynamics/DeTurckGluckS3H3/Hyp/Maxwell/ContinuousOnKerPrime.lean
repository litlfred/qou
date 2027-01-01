import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousDhyPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `continuousOn_ker'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `continuousOn_ker'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section fields

variable {U W : H3 → T3} (hU : Continuous U) (hW : Continuous W)

include hU

include hW

lemma continuousOn_ker' (a : Fin 3) : ContinuousOn (fun x => ker' a x (U x) (W x)) {1}ᶜ :=
  ((continuousOn_kp'.mul (continuous_hy_apply a).continuousOn).smul
    (continuous_crossC continuous_hy (continuous_dhy hU)).continuousOn).add
    (continuousOn_kp.smul ((continuous_crossC (continuous_hy' a) (continuous_dhy hU)).add
      (continuous_crossC continuous_hy (continuous_dhy' hU hW a))).continuousOn)

end fields

end QOU.FluidDynamics.H3
