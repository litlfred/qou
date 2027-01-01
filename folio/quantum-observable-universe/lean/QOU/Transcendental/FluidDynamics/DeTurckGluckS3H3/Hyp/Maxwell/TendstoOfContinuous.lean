import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `tendsto_of_continuous`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `tendsto_of_continuous`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma tendsto_of_continuous {E : Type*} [TopologicalSpace E] {f : H3 → E} (h : Continuous f) : Tendsto f (𝓝[≠] 1) (𝓝 (f 1)) :=
  (h.tendsto 1).mono_left nhdsWithin_le_nhds

end QOU.FluidDynamics.H3
