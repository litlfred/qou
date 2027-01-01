import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `hasFlow_kl`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `hasFlow_kl`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

lemma hasFlow_kl : HasFlow flow (fun x => (ch x)⁻¹ • hy x) kl' where
  cont := (continuous_ch.inv₀ fun x => (ch_pos x).ne').smul continuous_hy
  cont' a := ((continuous_ch.inv₀ fun x => (ch_pos x).ne').smul (continuous_hy' a)).sub
    (((continuous_hy_apply a).div (continuous_ch.pow 2) fun x => pow_ne_zero 2 (ch_pos x).ne').smul continuous_hy)
  deriv a x := by
    have := ((hasDerivAt_ch a x).inv (by rw [flow_zero]; exact (ch_pos x).ne')).smul (hasDerivAt_hy a x)
    refine this.congr_deriv ?_
    simp only [flow_zero, kl', Pi.inv_apply]
    module

end QOU.FluidDynamics.H3
