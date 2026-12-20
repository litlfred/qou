import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.ArgPosRealRootDiv
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB

/-!
# `FiveTwoBranchPinnedB`, step 4 of 8: `sum_window_B`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_window_B
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **The mirrored window.** -/
theorem sum_window_B {a₁ a₂ a₃ φ : ℝ} (hφ0 : 0 ≤ φ) (hφπ : φ < π)
    (h1lo : 0 < a₁) (h1hi : a₁ < π / 2)
    (h2lo : -π < a₂) (h2hi : a₂ ≤ 0)
    (h3lo : -π < a₃) (h3hi : a₃ ≤ π)
    (hbig : π / 2 < φ → a₃ ≤ 0) :
    -φ - 2 * π < a₁ + a₂ + a₃ ∧ a₁ + a₂ + a₃ < -φ + 2 * π := by
  refine ⟨by linarith, ?_⟩
  rcases le_or_gt φ (π / 2) with h | h
  · linarith
  · have := hbig h; linarith

end QOU.QBeta.FiveTwoDeformedSaddle
