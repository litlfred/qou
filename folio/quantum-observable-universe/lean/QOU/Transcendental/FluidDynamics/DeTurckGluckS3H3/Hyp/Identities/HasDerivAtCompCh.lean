import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `hasDerivAt_comp_ch`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `hasDerivAt_comp_ch`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_comp_ch {f : ℝ → ℝ} {f' : ℝ} (a : Fin 3) {x : H3} (h : HasDerivAt f f' (ch x)) :
    HasDerivAt (fun s => f (ch (flow a s * x))) (f' * hy x a) 0 :=
  HasDerivAt.comp (0 : ℝ) (by rwa [flow_zero]) (hasDerivAt_ch a x)

end QOU.FluidDynamics.H3
