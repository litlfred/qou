import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 2 of 11: `deriv_utilde_eq_zero_iff`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_utilde_eq_zero_iff
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- **The fold.** On `t > 1` the only critical point of `ũ` is `t³ = 2`. -/
theorem deriv_utilde_eq_zero_iff {t : ℝ} (ht : 1 < t) :
    deriv utilde t = 0 ↔ t ^ 3 = 2 := by
  have hs : (0:ℝ) < t ^ 2 - 1 := by nlinarith
  have hSpos : 0 < Real.sqrt (t ^ 2 - 1) := Real.sqrt_pos.mpr hs
  have hden : t ^ 2 * Real.sqrt (t ^ 2 - 1) ≠ 0 := by positivity
  rw [(hasDerivAt_utilde ht).deriv, div_eq_zero_iff]
  constructor
  · rintro (h | h)
    · linarith
    · exact absurd h hden
  · intro h; left; linarith

end QOU.QBeta.DLadderRadiusAlgebraicity
