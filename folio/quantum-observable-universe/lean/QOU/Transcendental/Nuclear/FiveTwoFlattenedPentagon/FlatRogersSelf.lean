import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.FiveTwoSaddleSumRuleHolds
import QOU.Core.FiveTwoFlattenedPentagon

/-!
# `FiveTwoFlattenedPentagon`, step 1 of 11: `flatRogers_self`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T1 flatRogers_self
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon

open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- **The flattened Rogers dilogarithm.** `Λ`, `Λ'` stand in for `log z` and
`log(1−z)`; when they *are* those logarithms this is `cRogersL z`. -/
noncomputable def flatRogers (z lam lamp : ℂ) : ℂ :=
  cLiTwoExt z + lam * lamp / 2 + (Complex.log (1 - z) - lamp) * Complex.log z

/-- With the true logarithms in the slots, flattening is the identity. -/
theorem flatRogers_self (z : ℂ) :
    flatRogers z (Complex.log z) (Complex.log (1 - z)) = cRogersL z := by
  unfold flatRogers cRogersL
  ring

end QOU.QBeta.FiveTwoFlattenedPentagon
