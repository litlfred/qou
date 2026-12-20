import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.OhtsukiKappa1EqElevenHalvesB1
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 10 of 13: `ohtsukiKappa1_mem_qsqrt3`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ohtsukiKappa1_mem_qsqrt3
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- **`κ₁ ∈ ℚ(√3)·π`** (`κ₁ = (11/108)·√3π`) — the exact even-channel observable
    leading coefficient lives in the same real quadratic field `ℚ(√3)` as the naive
    saddle `b₁`, not merely near it. -/
theorem ohtsukiKappa1_mem_qsqrt3 :
    ∃ r : ℚ, ohtsukiKappa1 = (r : ℝ) * (Real.sqrt 3 * π) := by
  refine ⟨11 / 108, ?_⟩
  rw [ohtsukiKappa1]; push_cast; ring

end QOU.QBeta.Qsqrt3Saddle
