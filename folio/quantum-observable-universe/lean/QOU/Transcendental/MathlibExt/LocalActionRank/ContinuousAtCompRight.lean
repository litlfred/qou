import QOU.Transcendental.MathlibExt.LocalActionRank.FinrankRangeEqOfComp

/-!
# The orbit map of a local group action has constant rank, step 2 of 4: `continuousAt_comp_right`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionRank`.

Archimedean step: T3 `MathlibExt.LocalAction.continuousAt_comp_right`
-/

namespace MathlibExt.LocalAction

open Filter Topology Module

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] {A : V × E → E} {m : V × V → V} {o : E}

omit [NormedSpace ℝ V] in
theorem continuousAt_comp_right {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G] {B : V → F →L[ℝ] G} {a : V} (hB : ContinuousAt B a)
    (i : E →L[ℝ] F) : ContinuousAt (fun a => (B a).comp i) a :=
  ((ContinuousLinearMap.compL ℝ E F G).flip i).continuous.continuousAt.comp hB

end MathlibExt.LocalAction
