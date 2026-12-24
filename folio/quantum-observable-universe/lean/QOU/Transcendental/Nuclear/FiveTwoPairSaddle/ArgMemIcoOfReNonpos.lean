import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ArgMemIooOfRePos

/-!
# `FiveTwoPairSaddle`, step 9 of 13: `arg_mem_Ico_of_re_nonpos`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 arg_mem_Ico_of_re_nonpos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-- `Re y ≤ 0` and `Im y > 0` put `arg y` in `[π/2, π)`, hence `−C ∈ (0, π]`. -/
theorem arg_mem_Ico_of_re_nonpos {y : ℂ} (hre : y.re ≤ 0) (him : 0 < y.im) :
    Real.pi / 2 ≤ y.arg ∧ y.arg < Real.pi := by
  constructor
  · by_contra h
    push_neg at h
    have hy0 : y ≠ 0 := fun hz => by simp [hz] at him
    have habs : |y.arg| < Real.pi / 2 := by
      rw [abs_lt]
      exact ⟨by linarith [Complex.arg_nonneg_iff.2 him.le], h⟩
    rcases Complex.abs_arg_lt_pi_div_two_iff.1 habs with hr | hr
    · linarith
    · exact hy0 hr
  · rcases lt_or_eq_of_le (Complex.arg_le_pi y) with h | h
    · exact h
    · exact absurd (Complex.arg_eq_pi_iff.1 h).2 (ne_of_gt him)

end QOU.QBeta.FiveTwoDeformedSaddle
