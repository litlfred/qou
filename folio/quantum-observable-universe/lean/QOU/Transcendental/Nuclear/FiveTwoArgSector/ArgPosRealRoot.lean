import QOU.Transcendental.Nuclear.FiveTwoArgSector.BranchIntEqZeroOfSector
import QOU.Transcendental.Nuclear.FiveTwoArgSector

/-!
# `FiveTwoArgSector`, step 4 of 6: `arg_pos_real_root`

Split from `QOU.Transcendental.Nuclear.FiveTwoArgSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_pos_real_root
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **The positive real root lands in the open right half plane.**

If `y₁ = t` is real with `0 < t < 1` and `x` sits on the unit circle with
`Im x > 0`, then `1 − t·x` has positive real part — because `‖t·x‖ = t < 1` — and
negative imaginary part, so its argument lies in `(−π/2, 0)`.

This is the only use of `y₁ < 1`, and it is what replaces Route 27's measured
minimum `−1.4077` against `−π/2`. -/
theorem arg_pos_real_root {x : ℂ} {t : ℝ}
    (hxim : 0 < x.im) (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) (ht0 : 0 < t) (ht1 : t < 1) :
    -(π / 2) < (1 - (t : ℂ) * x).arg ∧ (1 - (t : ℂ) * x).arg < 0 := by
  have hxre : x.re ≤ 1 := by nlinarith
  have him : (1 - (t : ℂ) * x).im < 0 := by
    simp only [Complex.sub_im, Complex.one_im, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, zero_mul, add_zero, zero_sub, neg_lt_zero]
    positivity
  have hre : 0 < (1 - (t : ℂ) * x).re := by
    simp only [Complex.sub_re, Complex.one_re, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, zero_mul, sub_zero, sub_pos]
    nlinarith
  refine ⟨?_, Complex.arg_neg_iff.mpr him⟩
  exact (abs_lt.mp (Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hre))).1

end QOU.QBeta.FiveTwoDeformedSaddle
