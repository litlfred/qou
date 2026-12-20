import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.OhtsukiKappa2MemQPiSq
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 12 of 13: `ohtsukiKappa3_mem_qsqrt3_pi_cube`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ohtsukiKappa3_mem_qsqrt3_pi_cube
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- **`κ₃ ∈ ℚ·√3·π³`** — the odd-rung parity: a rational multiple of `√3·π³`,
    like `κ₁`. -/
theorem ohtsukiKappa3_mem_qsqrt3_pi_cube :
    ∃ r : ℚ, ohtsukiKappa3 = (r : ℝ) * (Real.sqrt 3 * π ^ 3) := by
  refine ⟨1081 / 21870, ?_⟩
  rw [ohtsukiKappa3]; push_cast; ring

end QOU.QBeta.Qsqrt3Saddle
