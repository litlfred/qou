import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.EqZeroOfHasDerivAtZero

/-!
# `FiveTwoComplexPentagon`, step 8 of 43: `hasDerivAt_clog_one_sub`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_clog_one_sub
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-! #### The five defects -/

/-- `log a₃ − log(1−w) + log(1−wy)`; the branch condition `e3` is its vanishing. -/
noncomputable def defectThree (y w : ℂ) : ℂ :=
  Complex.log ((1 - w) / (1 - w * y)) - Complex.log (1 - w) + Complex.log (1 - w * y)

/-- `log(1−a₃) − log w − log(1−y) + log(1−wy)`; the branch condition `e3'`. -/
noncomputable def defectThree' (y w : ℂ) : ℂ :=
  Complex.log (1 - (1 - w) / (1 - w * y)) - Complex.log w - Complex.log (1 - y)
    + Complex.log (1 - w * y)

/-- `log(wy) − log w − log y`; the branch condition `e4'`. -/
noncomputable def defectFour' (y w : ℂ) : ℂ :=
  Complex.log (1 - (1 - w * y)) - Complex.log w - Complex.log y

/-- `log a₅ − log(1−y) + log(1−wy)`; the branch condition `e5`. -/
noncomputable def defectFive (y w : ℂ) : ℂ :=
  Complex.log ((1 - y) / (1 - w * y)) - Complex.log (1 - y) + Complex.log (1 - w * y)

/-- `log(1−a₅) − log y − log(1−w) + log(1−wy)`; the branch condition `e5'`. -/
noncomputable def defectFive' (y w : ℂ) : ℂ :=
  Complex.log (1 - (1 - y) / (1 - w * y)) - Complex.log y - Complex.log (1 - w)
    + Complex.log (1 - w * y)

section Defects

variable {y x : ℂ}

/-- `d/dw log(1−w) = −(1−x)⁻¹`. -/
theorem hasDerivAt_clog_one_sub (h : (1 : ℂ) - x ∈ Complex.slitPlane) :
    HasDerivAt (fun w : ℂ => Complex.log (1 - w)) (-((1 - x)⁻¹)) x := by
  have hinner : HasDerivAt (fun w : ℂ => 1 - w) (-1) x := by
    simpa using (hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_id x)
  have h1 : HasDerivAt (Complex.log ∘ fun w : ℂ => 1 - w) ((1 - x)⁻¹ * (-1)) x :=
    (Complex.hasDerivAt_log h).comp x hinner
  simpa using h1

end Defects
end QOU.QBeta.FiveTwoComplexPentagon
