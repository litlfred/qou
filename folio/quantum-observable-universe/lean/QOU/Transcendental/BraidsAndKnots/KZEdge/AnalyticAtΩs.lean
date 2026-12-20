import QOU.Transcendental.BraidsAndKnots.KZEdge.ClosedBallSubsetU

/-!
# `KZEdge`, step 10 of 13: `analyticAt_Ωs`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 analyticAt_Ωs
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem analyticAt_Ωs (P Q B : R) (s : ℂ) : AnalyticAt ℂ (fun z => Ωs P Q B s z) 0 := by
  unfold Ωs
  refine analyticAt_const.sub ?_
  have h : AnalyticAt ℂ (fun z : ℂ => z / (1 - z * (1 - (s : ℂ)))) 0 :=
    analyticAt_id.div (analyticAt_const.sub (analyticAt_id.mul analyticAt_const)) (by simp)
  exact h.smul (analyticAt_const (v := B))

end QOU.KZ.KZEdge
