import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ReLogNegSqOfPosReal
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 8 of 11: `re_log_neg_sq_conj_of_im_pos`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_log_neg_sq_conj_of_im_pos
-/


namespace FiveTwo

open Complex


/-- The conjugate of an upper-half-plane point contributes the *same*
`Re Log(−·)²`: `arg(conj z) = −arg z` there, and `(−θ + π)² = (θ − π)²`. -/
theorem re_log_neg_sq_conj_of_im_pos {z : ℂ} (hz : 0 < z.im) :
    (Complex.log (-(starRingEnd ℂ z)) ^ 2).re
      = Real.log ‖z‖ ^ 2 - (Complex.arg z - Real.pi) ^ 2 := by
  have harg : Complex.arg (starRingEnd ℂ z) = -Complex.arg z := by
    rw [Complex.arg_conj, if_neg]
    intro h
    exact absurd (Complex.arg_eq_pi_iff.mp h).2 (ne_of_gt hz)
  rw [re_log_neg_sq_of_im_neg (by simpa using hz), harg, RCLike.norm_conj]
  ring


end FiveTwo
