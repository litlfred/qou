import QOU.Transcendental.QCalculus.HabiroTailAction.PhiNe
import QOU.Transcendental.QCalculus.HabiroTailAction.Sqrt5Nonneg

/-!
# `HabiroTailAction`, step 4 of 12: `phi_sq`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 phi_sq
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-- `φ² = φ + 1`. -/
lemma phi_sq : phi ^ 2 = phi + 1 := by
  unfold phi
  have h : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  ring_nf
  nlinarith [h]

end QOU.QBeta.HabiroTailAction
