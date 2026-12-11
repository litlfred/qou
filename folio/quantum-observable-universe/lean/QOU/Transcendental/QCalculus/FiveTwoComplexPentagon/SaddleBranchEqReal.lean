import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleBranchEq

/-!
# `FiveTwoComplexPentagon`, step 32 of 43: `saddle_branch_eq_real`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 saddle_branch_eq_real
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure

/-- **The branch integer at the real root is `0`** — both arguments vanish, so no
window argument is needed at all. -/
theorem saddle_branch_eq_real {t : ℝ} (h0 : 0 < t) (h1 : t < 1)
    (hcube : (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0) :
    2 * Complex.log (t : ℂ) - 3 * Complex.log (1 - (t : ℂ)) = 0 := by
  have hy : ((t : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  have h1y : (1 : ℂ) - ((t : ℝ) : ℂ) ≠ 0 := by
    rw [show (1 : ℂ) - ((t : ℝ) : ℂ) = ((1 - t : ℝ) : ℂ) by push_cast; ring]
    exact_mod_cast (by linarith : (0 : ℝ) < 1 - t).ne'
  have hargy : ((t : ℝ) : ℂ).arg = 0 := by
    rw [Complex.arg_ofReal_of_nonneg h0.le]
  have harg1 : ((1 : ℂ) - ((t : ℝ) : ℂ)).arg = 0 := by
    rw [show (1 : ℂ) - ((t : ℝ) : ℂ) = ((1 - t : ℝ) : ℂ) by push_cast; ring,
      Complex.arg_ofReal_of_nonneg (by linarith : (0 : ℝ) ≤ 1 - t)]
  have h := saddle_branch_eq (n := 0) hy h1y hcube
    (by rw [hargy, harg1]; simpa using Real.pi_pos)
    (by rw [hargy, harg1]; simpa using Real.pi_pos)
  simpa using h

end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
