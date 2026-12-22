import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.ImDivOtherRootsSndPos
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB

/-!
# `FiveTwoBranchPinnedB`, step 3 of 8: `arg_pos_real_root_div`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_pos_real_root_div
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- `arg(1 − t/x) ∈ (0, π/2)` for the positive real root. -/
theorem arg_pos_real_root_div {x : ℂ} {t : ℝ}
    (hxim : 0 < x.im) (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) (ht0 : 0 < t) (ht1 : t < 1) :
    0 < (1 - (t : ℂ) / x).arg ∧ (1 - (t : ℂ) / x).arg < π / 2 := by
  have hxre : x.re ≤ 1 := by nlinarith
  have him : 0 < (1 - (t : ℂ) / x).im := by
    rw [Complex.sub_im, Complex.one_im, div_im_of_normSq_one hxnorm]
    simp only [Complex.ofReal_re, Complex.ofReal_im, zero_mul, zero_sub, sub_neg_eq_add,
      zero_add]
    nlinarith
  have hre : 0 < (1 - (t : ℂ) / x).re := by
    rw [Complex.sub_re, Complex.one_re, div_re_of_normSq_one hxnorm]
    simp only [Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, sub_pos]
    nlinarith
  refine ⟨?_, ?_⟩
  · exact lt_of_le_of_ne (Complex.arg_nonneg_iff.mpr him.le)
      (fun hz => absurd (Complex.arg_eq_zero_iff.mp hz.symm).2 (by simpa using him.ne'))
  · exact (abs_lt.mp (Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hre))).2

end QOU.QBeta.FiveTwoDeformedSaddle
