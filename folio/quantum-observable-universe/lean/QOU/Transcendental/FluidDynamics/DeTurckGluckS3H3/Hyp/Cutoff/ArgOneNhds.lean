import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `arg_one_nhds`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `arg_one_nhds`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma arg_one_nhds (n : ℕ) : ∀ᶠ x in 𝓝 (1 : H3), ((n : ℝ) + 1) * (ch x - 1) - 1 < 0 := by
  have hc : Continuous fun x : H3 => ((n : ℝ) + 1) * (ch x - 1) - 1 := by have := continuous_ch; fun_prop
  exact hc.continuousAt.eventually_lt continuousAt_const (by rw [ch, dist_self, cosh_zero]; norm_num)

end QOU.FluidDynamics.H3
