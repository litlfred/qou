import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatPentagonSumEqOfRegion

/-!
# `FiveTwoFlattenedPentagon`, step 5 of 11: `flatPentagonSum_eq_pentagonSum`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T1 flatPentagonSum_eq_pentagonSum
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- Where the branch conditions do hold, flattening changes nothing. -/
theorem flatPentagonSum_eq_pentagonSum {x y : ℂ}
    (e3 : Complex.log ((1 - x) / (1 - x * y))
      = Complex.log (1 - x) - Complex.log (1 - x * y))
    (e3' : Complex.log (1 - (1 - x) / (1 - x * y))
      = Complex.log x + Complex.log (1 - y) - Complex.log (1 - x * y))
    (e4' : Complex.log (1 - (1 - x * y)) = Complex.log x + Complex.log y)
    (e5 : Complex.log ((1 - y) / (1 - x * y))
      = Complex.log (1 - y) - Complex.log (1 - x * y))
    (e5' : Complex.log (1 - (1 - y) / (1 - x * y))
      = Complex.log y + Complex.log (1 - x) - Complex.log (1 - x * y)) :
    flatPentagonSum y x = pentagonSum y x := by
  unfold flatPentagonSum pentagonSum flatRogers cRogersL
  rw [e3', e4', e5']
  rw [← e3, ← e5]
  ring

end QOU.QBeta.FiveTwoFlattenedPentagon
