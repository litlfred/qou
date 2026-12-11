import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatPentagonSumEqPentagonSum

/-!
# `FiveTwoFlattenedPentagon`, step 6 of 11: `flatPentagonSum_ofReal`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T3 flatPentagonSum_ofReal
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- On the positive real square the flattened sum is `π²/2`. -/
theorem flatPentagonSum_ofReal {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hy0 : 0 < y) (hy1 : y < 1) :
    flatPentagonSum (y : ℂ) (x : ℂ) = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  obtain ⟨e3, e3', e4', e5, e5'⟩ := pentagon_branch_conditions_of_real hx0 hx1 hy0 hy1
  rw [flatPentagonSum_eq_pentagonSum e3 e3' e4' e5 e5', pentagonSum_ofReal hx0 hx1 hy0 hy1]

end QOU.QBeta.FiveTwoFlattenedPentagon
