import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal

/-!
# `FiveTwoDiscriminantReal`, step 2 of 6: `normSq_onCircle`

Split from `QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 normSq_onCircle
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.FiveTwoDiscriminant


theorem normSq_onCircle {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) :
    Complex.normSq (onCircle u) = 1 := by
  have hnn : (0 : ℝ) ≤ 1 - u ^ 2 / 4 := by nlinarith
  simp only [onCircle, Complex.normSq_mk]
  rw [Real.mul_self_sqrt hnn]
  ring

end QOU.QBeta.FiveTwoDiscriminant
