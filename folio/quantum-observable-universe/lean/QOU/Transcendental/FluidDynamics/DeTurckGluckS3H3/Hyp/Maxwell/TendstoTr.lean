import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `tendsto_tr`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `tendsto_tr`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

lemma tendsto_tr {y : H3} (h : Continuous (tr V y)) : Tendsto (tr V y) (𝓝[≠] 1) (𝓝 (V y)) := by
  have h1 : Tendsto (tr V y) (𝓝 1) (𝓝 (V (y * 1))) := h.tendsto 1
  rw [mul_one] at h1
  exact h1.mono_left nhdsWithin_le_nhds

end QOU.FluidDynamics.H3
