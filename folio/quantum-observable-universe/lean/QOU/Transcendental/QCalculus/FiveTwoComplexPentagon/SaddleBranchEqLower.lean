import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleBranchEqUpper

/-!
# `FiveTwoComplexPentagon`, step 34 of 43: `saddle_branch_eq_lower`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 saddle_branch_eq_lower
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure

/-- **The branch integer at the lower complex root is `−1`** — the mirror of
`saddle_branch_eq_upper`, from `Im y < 0` and `Re y ≤ 1`. The expression lies in
`(−7π/2, 0) ⊂ (−4π, 0)`. -/
theorem saddle_branch_eq_lower {y : ℂ} (hy : y ≠ 0) (h1y : (1 : ℂ) - y ≠ 0)
    (hcube : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0)
    (him : y.im < 0) (hre : y.re ≤ 1) :
    2 * Complex.log y - 3 * Complex.log (1 - y) = -(2 * (Real.pi : ℂ) * Complex.I) := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  have hargy_neg : y.arg < 0 := Complex.arg_neg_iff.mpr him
  have hargy_gt : -Real.pi < y.arg := Complex.neg_pi_lt_arg y
  have him1 : 0 < ((1 : ℂ) - y).im := by simpa [Complex.sub_im] using him
  have hre1 : 0 ≤ ((1 : ℂ) - y).re := by
    simp only [Complex.sub_re, Complex.one_re]; linarith
  have harg1_pos : 0 < ((1 : ℂ) - y).arg := by
    refine lt_of_le_of_ne (Complex.arg_nonneg_iff.mpr him1.le) ?_
    intro hc
    exact absurd (Complex.arg_eq_zero_iff.mp hc.symm).2 (ne_of_gt him1)
  have harg1_le : ((1 : ℂ) - y).arg ≤ Real.pi / 2 :=
    Complex.arg_le_pi_div_two_iff.mpr (Or.inl hre1)
  have h := saddle_branch_eq (n := -1) hy h1y hcube (by push_cast; nlinarith)
    (by push_cast; nlinarith)
  push_cast at h
  linear_combination h

end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
