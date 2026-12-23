import QOU.Transcendental.Nuclear.CosResummationNoGo.Alpha

/-!
# `CosResummationNoGo`, step 2 of 7: `continuousOn_alpha`

Split from `QOU.Transcendental.Nuclear.CosResummationNoGo` so that each module carries one archimedean step
(per-theorem strangler, bean qou-pdix). The overview is in the root file, which holds
step 7 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 continuousOn_alpha
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real

theorem continuousOn_alpha : ContinuousOn alpha (Set.Ioi 0) := by
  intro q hq
  have hq0 : q ≠ 0 := ne_of_gt hq
  apply ContinuousAt.continuousWithinAt
  unfold alpha
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  fun_prop (disch := assumption)

end QOU.Transcendental.CosResummationNoGo
