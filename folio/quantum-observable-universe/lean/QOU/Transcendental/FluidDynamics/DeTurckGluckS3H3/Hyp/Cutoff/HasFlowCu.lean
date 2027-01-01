import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.ContinuousCuPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.HasDerivAtCu

/-!
# Cutoff functions at the identity of hyperbolic space: `hasFlow_cu`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `hasFlow_cu`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasFlow_cu (n : ℕ) : HasFlow flow (fun x => cu n (ch x)) fun a x => cu' n (ch x) * hy x a where
  cont := (smoothTransition.continuous.comp (by fun_prop : Continuous fun c : ℝ => ((n : ℝ) + 1) * (c - 1) - 1)).comp continuous_ch
  cont' a := ((continuous_cu' n).comp continuous_ch).mul (continuous_hy_apply a)
  deriv a x := hasDerivAt_comp_ch a (hasDerivAt_cu n _)

end QOU.FluidDynamics.H3
