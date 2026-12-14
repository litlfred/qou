import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ArgMemNeg

/-!
# `FiveTwoPairSaddle`, step 4 of 13: `arg_mem_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 arg_mem_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-- `arg z ∈ (0, π]` whenever `Im z > 0`. -/
theorem arg_mem_pos {z : ℂ} (h : 0 < z.im) : 0 < z.arg ∧ z.arg ≤ Real.pi := by
  refine ⟨lt_of_le_of_ne (Complex.arg_nonneg_iff.2 h.le) ?_, Complex.arg_le_pi z⟩
  intro hz
  exact absurd (Complex.arg_eq_zero_iff.1 hz.symm).2 (ne_of_gt h)

end QOU.QBeta.FiveTwoDeformedSaddle
