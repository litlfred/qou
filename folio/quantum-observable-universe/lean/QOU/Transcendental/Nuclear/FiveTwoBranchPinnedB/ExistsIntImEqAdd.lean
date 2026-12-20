import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.BranchIntEqZeroOfRootsB
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB

/-!
# `FiveTwoBranchPinnedB`, step 6 of 8: `exists_int_im_eq_add`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_int_im_eq_add
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- `exp(A + log x) = 1` pins `Im A` to `−arg x` modulo `2π`. -/
theorem exists_int_im_eq_add {A x : ℂ} (h : Complex.exp (A + Complex.log x) = 1) :
    ∃ k : ℤ, A + Complex.log x = k * (2 * π * Complex.I) ∧ A.im = -x.arg + 2 * π * k := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp h
  refine ⟨n, hn, ?_⟩
  have hrw : (n : ℂ) * (2 * (π : ℂ) * Complex.I) = ((2 * π * n : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [hrw] at hn
  have him := congrArg Complex.im hn
  simp only [Complex.add_im, Complex.log_im, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im] at him
  linarith

end QOU.QBeta.FiveTwoDeformedSaddle
