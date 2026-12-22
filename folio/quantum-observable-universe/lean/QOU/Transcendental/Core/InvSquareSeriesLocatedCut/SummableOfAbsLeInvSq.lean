import QOU.Transcendental.Core.InvSquareSeriesLocatedCut

/-!
# `InvSquareSeriesLocatedCut`, step 2 of 11: `summable_of_abs_le_inv_sq`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_of_abs_le_inv_sq
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)

include hf

theorem summable_of_abs_le_inv_sq : Summable f := by
  refine Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun k => ?_) (hasSum_telescope_from 0).summable)
  rw [Real.norm_eq_abs, Nat.add_zero]
  exact (hf k).trans (inv_sq_le_telescope _ (by positivity))

end QOU.Transcendental.InvSquareSeriesLocatedCut
