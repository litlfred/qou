import QOU.Transcendental.Nuclear.FiveTwoArgSector

/-!
# `FiveTwoArgSector`, step 2 of 6: `sum_window`

Split from `QOU.Transcendental.Nuclear.FiveTwoArgSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_window
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **The window, from the sector data.**

`a₁` is the argument at the positive real root, confined to `(−π/2, 0)` because
that root has modulus `< 1`. `a₃` is nonnegative. `a₂` is free — except when
`φ > π/2`, which is exactly where the slack below `φ − 2π` runs out. -/
theorem sum_window {a₁ a₂ a₃ φ : ℝ} (hφ0 : 0 ≤ φ) (hφπ : φ < π)
    (h1lo : -(π / 2) < a₁) (h1hi : a₁ < 0)
    (h2lo : -π < a₂) (h2hi : a₂ ≤ π)
    (h3lo : 0 ≤ a₃) (h3hi : a₃ ≤ π)
    (hbig : π / 2 < φ → 0 ≤ a₂) :
    φ - 2 * π < a₁ + a₂ + a₃ ∧ a₁ + a₂ + a₃ < φ + 2 * π := by
  refine ⟨?_, by linarith⟩
  rcases le_or_gt φ (π / 2) with h | h
  · linarith
  · have := hbig h; linarith

end QOU.QBeta.FiveTwoDeformedSaddle
