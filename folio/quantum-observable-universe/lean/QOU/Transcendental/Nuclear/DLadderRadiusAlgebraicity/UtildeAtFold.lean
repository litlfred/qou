import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.DerivUtildeEqZeroIff
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 3 of 11: `utilde_at_fold`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 utilde_at_fold
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- **The critical value at the fold.** At a fold point (`t³ = 2`, `t > 1`) the value
of `ũ` is `−(t² − 1)^{3/2}`. -/
theorem utilde_at_fold {t : ℝ} (ht : 1 < t) (hfold : t ^ 3 = 2) :
    utilde t = -((t ^ 2 - 1) * Real.sqrt (t ^ 2 - 1)) := by
  have ht0 : t ≠ 0 := by positivity
  simp only [utilde]
  field_simp
  nlinarith [hfold, Real.sqrt_nonneg (t ^ 2 - 1)]

end QOU.QBeta.DLadderRadiusAlgebraicity
