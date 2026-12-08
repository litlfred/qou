import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtArgThree

/-!
# `FiveTwoComplexPentagon`, step 3 of 43: `hasDerivAt_argFive`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_argFive
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-- `a₅(w) = (1−y)/(1−wy)`, derivative `(1−y)·y/(1−xy)²`. -/
theorem hasDerivAt_argFive (y : ℂ) {x : ℂ} (hxy : (1 : ℂ) - x * y ≠ 0) :
    HasDerivAt (fun w : ℂ => (1 - y) / (1 - w * y)) ((1 - y) * y / (1 - x * y) ^ 2) x := by
  have h := (hasDerivAt_const x ((1 : ℂ) - y)).div (hasDerivAt_argFour y x) hxy
  convert h using 1
  field_simp
  ring

end QOU.QBeta.FiveTwoComplexPentagon
