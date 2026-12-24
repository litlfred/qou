import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal.NormSqOnCircle
import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal

/-!
# `FiveTwoDiscriminantReal`, step 3 of 6: `norm_onCircle`

Split from `QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_onCircle
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.FiveTwoDiscriminant


theorem norm_onCircle {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) : ‖onCircle u‖ = 1 := by
  have h := normSq_onCircle h2 h2'
  have : ‖onCircle u‖ ^ 2 = 1 := by
    rw [← Complex.normSq_eq_norm_sq]
    exact h
  nlinarith [norm_nonneg (onCircle u), this]

end QOU.QBeta.FiveTwoDiscriminant
