import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.SubPosHy

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `continuous_hyInv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `continuous_hyInv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuous_hyInv : Continuous hyInv := by
  have h : Continuous fun Y : T3 => (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ := Continuous.inv₀ (by fun_prop) fun Y => (sub_pos_hy Y).ne'
  exact h.smul ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop))

end QOU.FluidDynamics.H3
