import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtCompCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtDhy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtKp

/-!
# The pointwise identities for the kernel in hyperbolic space: `hasDerivAt_ker`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `hasDerivAt_ker`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_ker (a : Fin 3) {x : H3} (hx : x ≠ 1) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => ker (flow a s * x) (V s)) (ker' a x (V 0) w) 0 := by
  refine ((hasDerivAt_comp_ch a (hasDerivAt_kp (one_lt_ch hx))).smul
    (hasDerivAt_cross (hasDerivAt_hy a x) (hasDerivAt_dhy a x hV))).congr_deriv ?_
  simp only [flow_zero, ker']
  module

end QOU.FluidDynamics.H3
