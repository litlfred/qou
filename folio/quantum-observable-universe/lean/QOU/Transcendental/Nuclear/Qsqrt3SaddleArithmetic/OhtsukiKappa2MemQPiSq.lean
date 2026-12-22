import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.OhtsukiKappa1MemQsqrt3
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 11 of 13: `ohtsukiKappa2_mem_q_pi_sq`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ohtsukiKappa2_mem_q_pi_sq
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- **`κ₂ ∈ ℚ·π²`** — the even-rung parity: a rational multiple of `π²`,
    with no `√3` factor. -/
theorem ohtsukiKappa2_mem_q_pi_sq :
    ∃ r : ℚ, ohtsukiKappa2 = (r : ℝ) * π ^ 2 := by
  refine ⟨2 / 27, ?_⟩
  rw [ohtsukiKappa2]; push_cast; ring

end QOU.QBeta.Qsqrt3Saddle
