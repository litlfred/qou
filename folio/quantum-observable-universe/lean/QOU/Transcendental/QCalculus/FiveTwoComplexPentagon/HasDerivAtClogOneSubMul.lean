import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtClogOneSub

/-!
# `FiveTwoComplexPentagon`, step 9 of 43: `hasDerivAt_clog_one_sub_mul`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_clog_one_sub_mul
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Defects
variable {y x : ℂ}

/-- `d/dw log(1−wy) = (1−xy)⁻¹·(−y)`. -/
theorem hasDerivAt_clog_one_sub_mul (h : (1 : ℂ) - x * y ∈ Complex.slitPlane) :
    HasDerivAt (fun w : ℂ => Complex.log (1 - w * y)) ((1 - x * y)⁻¹ * (-y)) x := by
  have h1 : HasDerivAt (Complex.log ∘ fun w : ℂ => 1 - w * y) ((1 - x * y)⁻¹ * (-y)) x :=
    (Complex.hasDerivAt_log h).comp x (hasDerivAt_argFour y x)
  exact h1

end Defects
end QOU.QBeta.FiveTwoComplexPentagon
