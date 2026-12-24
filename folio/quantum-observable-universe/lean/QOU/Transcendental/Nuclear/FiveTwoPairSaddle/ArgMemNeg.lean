import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ArgOneSubMem

/-!
# `FiveTwoPairSaddle`, step 3 of 13: `arg_mem_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 arg_mem_neg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-- `arg z ∈ (−π, 0)` whenever `Im z < 0`. -/
theorem arg_mem_neg {z : ℂ} (h : z.im < 0) : -Real.pi < z.arg ∧ z.arg < 0 :=
  ⟨Complex.neg_pi_lt_arg z, Complex.arg_neg_iff.2 h⟩

end QOU.QBeta.FiveTwoDeformedSaddle
