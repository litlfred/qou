import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal.NormOnCircle
import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal

/-!
# `FiveTwoDiscriminantReal`, step 4 of 6: `onCircle_ne_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 onCircle_ne_zero
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.FiveTwoDiscriminant


theorem onCircle_ne_zero {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) : onCircle u ≠ 0 := by
  intro h
  have := norm_onCircle h2 h2'
  rw [h] at this
  simp at this

end QOU.QBeta.FiveTwoDiscriminant
