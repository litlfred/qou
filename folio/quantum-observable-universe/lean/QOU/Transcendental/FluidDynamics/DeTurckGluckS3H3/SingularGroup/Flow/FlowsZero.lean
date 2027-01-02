import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.Defs

/-!
# Differentiation along left translations on a locally compact group: `zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow`.

Archimedean step: T2 `zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G]
variable {ι : Type*} {E F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

lemma Flows.zero {g : ι → ℝ → G} (hg : Flows g) (a : ι) : g a 0 = 1 := by
  have := hg.add a 0 0
  rwa [add_zero, left_eq_mul] at this

end QOU.FluidDynamics.SingularGroup
