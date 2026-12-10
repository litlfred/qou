import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatPentagonSumEqPiSqDivTwo

/-!
# `FiveTwoFlattenedPentagon`, step 9 of 11: `flatPentagonSum_symm`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T1 flatPentagonSum_symm
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

section OnTheCut

/-- **The flattened sum is symmetric in its two variables**, like the unflattened
one: `x ↔ y` permutes the five triples `(argument, Λ, Λ')` rather than changing
them (`1 ↔ 2`, `3 ↔ 5`, `4` fixed). So transport in the *second* variable is the
same theorem — which is what reaching a pair with both entries non-real needs. -/
theorem flatPentagonSum_symm (y x : ℂ) : flatPentagonSum y x = flatPentagonSum x y := by
  unfold flatPentagonSum
  rw [mul_comm x y, add_comm (Complex.log x) (Complex.log y)]
  ring

end OnTheCut
end QOU.QBeta.FiveTwoFlattenedPentagon
