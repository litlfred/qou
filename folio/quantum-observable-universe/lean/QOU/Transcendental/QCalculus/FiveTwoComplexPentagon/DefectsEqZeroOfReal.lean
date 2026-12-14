import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonSumEqOfRegion

/-!
# `FiveTwoComplexPentagon`, step 17 of 43: `defects_eq_zero_of_real`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 defects_eq_zero_of_real
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-- **A real base point supplies all five base values.** `0 < x₀, y < 1` makes
every defect vanish, by `pentagon_branch_conditions_of_real`. -/
theorem defects_eq_zero_of_real {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hy0 : 0 < y) (hy1 : y < 1) :
    defectThree (y : ℂ) (x : ℂ) = 0 ∧ defectThree' (y : ℂ) (x : ℂ) = 0
      ∧ defectFour' (y : ℂ) (x : ℂ) = 0 ∧ defectFive (y : ℂ) (x : ℂ) = 0
      ∧ defectFive' (y : ℂ) (x : ℂ) = 0 := by
  obtain ⟨e3, e3', e4', e5, e5'⟩ := pentagon_branch_conditions_of_real hx0 hx1 hy0 hy1
  unfold defectThree defectThree' defectFour' defectFive defectFive'
  exact ⟨by linear_combination e3, by linear_combination e3', by linear_combination e4',
    by linear_combination e5, by linear_combination e5'⟩

end QOU.QBeta.FiveTwoComplexPentagon
