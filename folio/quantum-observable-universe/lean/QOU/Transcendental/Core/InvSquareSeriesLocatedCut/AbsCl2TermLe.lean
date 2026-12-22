import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ConvergesToTsumOfAbsLeInvSq
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut

/-!
# `InvSquareSeriesLocatedCut`, step 5 of 11: `abs_cl2Term_le`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_cl2Term_le
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

theorem abs_cl2Term_le (θ : ℝ) (k : ℕ) :
    |Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk]
  gcongr
  exact abs_le.mpr ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩

end QOU.Transcendental.InvSquareSeriesLocatedCut
