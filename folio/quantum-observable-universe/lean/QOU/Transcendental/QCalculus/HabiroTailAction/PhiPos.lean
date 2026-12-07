import QOU.Transcendental.QCalculus.HabiroTailAction.Sqrt5Nonneg

/-!
# `HabiroTailAction`, step 2 of 12: `phi_pos`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T3 phi_pos
-/

namespace QOU.QBeta.HabiroTailAction
open Real

lemma phi_pos : 0 < phi := by
  unfold phi; have := sqrt5_nonneg; linarith

end QOU.QBeta.HabiroTailAction
