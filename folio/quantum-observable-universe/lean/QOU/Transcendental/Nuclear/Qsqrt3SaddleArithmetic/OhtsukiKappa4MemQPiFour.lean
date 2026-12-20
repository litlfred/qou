import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.OhtsukiKappa3MemQsqrt3PiCube
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 13 of 13: `ohtsukiKappa4_mem_q_pi_four`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ohtsukiKappa4_mem_q_pi_four
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- **`κ₄ ∈ ℚ·π⁴`** — the even-rung parity: a rational multiple of `π⁴`. -/
theorem ohtsukiKappa4_mem_q_pi_four :
    ∃ r : ℚ, ohtsukiKappa4 = (r : ℝ) * π ^ 4 := by
  refine ⟨98 / 729, ?_⟩
  rw [ohtsukiKappa4]; push_cast; ring

end QOU.QBeta.Qsqrt3Saddle
