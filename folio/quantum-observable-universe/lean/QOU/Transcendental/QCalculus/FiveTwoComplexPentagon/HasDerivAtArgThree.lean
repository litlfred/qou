import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtArgFour

/-!
# `FiveTwoComplexPentagon`, step 2 of 43: `hasDerivAt_argThree`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_argThree
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-- `a₃(w) = (1−w)/(1−wy)`, derivative `(y−1)/(1−xy)²`. -/
theorem hasDerivAt_argThree (y : ℂ) {x : ℂ} (hxy : (1 : ℂ) - x * y ≠ 0) :
    HasDerivAt (fun w : ℂ => (1 - w) / (1 - w * y)) ((y - 1) / (1 - x * y) ^ 2) x := by
  have hnum : HasDerivAt (fun w : ℂ => 1 - w) (-1) x := by
    simpa using (hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_id x)
  have h := hnum.div (hasDerivAt_argFour y x) hxy
  convert h using 1
  field_simp
  ring

end QOU.QBeta.FiveTwoComplexPentagon
