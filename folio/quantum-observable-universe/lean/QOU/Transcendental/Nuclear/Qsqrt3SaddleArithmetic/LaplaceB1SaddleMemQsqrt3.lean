import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.HessianEq
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 8 of 13: `laplaceB1_saddle_mem_qsqrt3`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 laplaceB1_saddle_mem_qsqrt3
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- **The naive saddle `b₁` is a rational multiple of `√3·π` — i.e. it lives in
    `ℚ(√3)·π`** (`b₁ = (1/54)·√3π`). This is the exact arithmetic *home* of the
    even channel; it is NOT the observable action coefficient `c₁` (see the module
    docstring's honest-scope note). -/
theorem laplaceB1_saddle_mem_qsqrt3 :
    ∃ r : ℚ, laplaceB1 (-2 * Real.sqrt 3 * π) (-8 * π ^ 2) (-16 * Real.sqrt 3 * π ^ 3)
      = (r : ℝ) * (Real.sqrt 3 * π) := by
  refine ⟨1 / 54, ?_⟩
  rw [laplaceB1_at_saddle]
  push_cast
  ring

end QOU.QBeta.Qsqrt3Saddle
