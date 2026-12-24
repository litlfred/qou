import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.DVdyEqZeroOfArgSumBound

/-!
# `FiveTwoPairSaddle`, step 2 of 13: `arg_one_sub_mem`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 arg_one_sub_mem
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-! ## The two components that are free in every regime -/

/-- `arg (1−y) ∈ (−π/2, 0)` whenever `Re y < 1` and `Im y > 0`. -/
theorem arg_one_sub_mem {y : ℂ} (hre : y.re < 1) (him : 0 < y.im) :
    -(Real.pi / 2) < (1 - y).arg ∧ (1 - y).arg < 0 := by
  have hre' : 0 < ((1 : ℂ) - y).re := by simp [Complex.sub_re]; linarith
  have him' : ((1 : ℂ) - y).im < 0 := by simp [Complex.sub_im]; linarith
  have hlt : (1 - y).arg < 0 := Complex.arg_neg_iff.2 him'
  have habs : |(1 - y).arg| < Real.pi / 2 :=
    Complex.abs_arg_lt_pi_div_two_iff.2 (Or.inl hre')
  exact ⟨by rw [abs_lt] at habs; exact habs.1, hlt⟩

end QOU.QBeta.FiveTwoDeformedSaddle
