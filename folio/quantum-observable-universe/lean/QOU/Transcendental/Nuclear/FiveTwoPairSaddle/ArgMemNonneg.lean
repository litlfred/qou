import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ArgMemPos

/-!
# `FiveTwoPairSaddle`, step 5 of 13: `arg_mem_nonneg`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 arg_mem_nonneg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-- `arg z ∈ [0, π]` whenever `Im z ≥ 0`. -/
theorem arg_mem_nonneg {z : ℂ} (h : 0 ≤ z.im) : 0 ≤ z.arg ∧ z.arg ≤ Real.pi :=
  ⟨Complex.arg_nonneg_iff.2 h, Complex.arg_le_pi z⟩

end QOU.QBeta.FiveTwoDeformedSaddle
