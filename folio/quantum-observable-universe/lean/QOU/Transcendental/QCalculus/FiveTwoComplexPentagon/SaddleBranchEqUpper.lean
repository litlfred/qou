import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleBranchEqReal

/-!
# `FiveTwoComplexPentagon`, step 33 of 43: `saddle_branch_eq_upper`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 saddle_branch_eq_upper
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure

/-- **The branch integer at the upper complex root is `1`**, from two crude sign
conditions: `Im y > 0` and `Re y ≤ 1`.

Those give `arg y ∈ (0, π)` and `arg(1−y) ∈ (−π/2, 0)`, so the branch expression
lies in `(0, 7π/2) ⊂ (0, 4π)` — inside the window, with room. Nothing numeric,
and no fact about the cubic beyond the cubic itself. -/
theorem saddle_branch_eq_upper {y : ℂ} (hy : y ≠ 0) (h1y : (1 : ℂ) - y ≠ 0)
    (hcube : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0)
    (him : 0 < y.im) (hre : y.re ≤ 1) :
    2 * Complex.log y - 3 * Complex.log (1 - y) = 2 * (Real.pi : ℂ) * Complex.I := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  have hargy_pos : 0 < y.arg := by
    refine lt_of_le_of_ne (Complex.arg_nonneg_iff.mpr him.le) ?_
    intro hc
    exact absurd (Complex.arg_eq_zero_iff.mp hc.symm).2 (ne_of_gt him)
  have hargy_lt : y.arg < Real.pi := Complex.arg_lt_pi_iff.mpr (Or.inr (ne_of_gt him))
  have him1 : ((1 : ℂ) - y).im < 0 := by
    simpa [Complex.sub_im] using him
  have hre1 : 0 ≤ ((1 : ℂ) - y).re := by
    simp only [Complex.sub_re, Complex.one_re]
    linarith
  have harg1_neg : ((1 : ℂ) - y).arg < 0 := Complex.arg_neg_iff.mpr him1
  have harg1_gt : -(Real.pi / 2) ≤ ((1 : ℂ) - y).arg :=
    Complex.neg_pi_div_two_le_arg_iff.mpr (Or.inl hre1)
  have h := saddle_branch_eq (n := 1) hy h1y hcube (by push_cast; nlinarith)
    (by push_cast; nlinarith)
  simpa using h

end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
