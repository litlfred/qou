import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal.OnCircleAddInv
import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal

/-!
# `FiveTwoDiscriminantReal`, step 6 of 6: `exists_unit_circle_disc_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_unit_circle_disc_zero
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.FiveTwoDiscriminant


/-- **The refutation.** There is a point of the unit circle at which the GGM
curve's discriminant vanishes. -/
theorem exists_unit_circle_disc_zero : ∃ x : ℂ, ‖x‖ = 1 ∧ disc x = 0 := by
  obtain ⟨u, hu, hqu⟩ := exists_root_Q
  have h2 : (-2 : ℝ) ≤ u := le_of_lt hu.1
  have h2' : u ≤ 2 := by linarith [hu.2]
  refine ⟨onCircle u, norm_onCircle h2 h2', ?_⟩
  rw [disc_eq_Q (onCircle_ne_zero h2 h2'), onCircle_add_inv h2 h2', Qc_ofReal, hqu]
  simp

end QOU.QBeta.FiveTwoDiscriminant
