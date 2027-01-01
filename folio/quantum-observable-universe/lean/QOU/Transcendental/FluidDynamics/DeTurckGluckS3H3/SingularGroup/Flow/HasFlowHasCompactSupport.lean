import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow.HasFlowSupport

/-!
# Differentiation along left translations on a locally compact group: `hasCompactSupport`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow`.

Archimedean step: T2 `hasCompactSupport`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G]
variable {ι : Type*} {E F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

variable {g : ι → ℝ → G} {V : G → E} {V' : ι → G → E}

variable [IsTopologicalGroup G]

lemma HasFlow.hasCompactSupport (h : HasFlow g V V') (hg : Flows g) (hs : HasCompactSupport V) (a : ι) :
    HasCompactSupport (V' a) := hs.of_isClosed_subset (isClosed_tsupport _) (h.support hg a)

end QOU.FluidDynamics.SingularGroup
