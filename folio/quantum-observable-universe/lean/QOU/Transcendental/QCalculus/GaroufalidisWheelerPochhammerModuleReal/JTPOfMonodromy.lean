import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.MonodromyOfJTP

/-!
# `GaroufalidisWheelerPochhammerModuleReal`, step 6 of 8: `JTP_of_monodromy`

Split from `QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaroufalidisWheelerPochhammerModuleReal.lean`.

Archimedean step: T3 JTP_of_monodromy
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- Conversely, the monodromy clause gives the triple product wherever `θ ≠ 0`. -/
theorem JTP_of_monodromy (h : GWTheorem15Monodromy) {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0)
    (hq : ‖q‖ < 1) (hθ : jacobiTheta t q ≠ 0) :
    jacobiTheta t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q :=
  (monodromy_eq_one_iff hθ).mp (h t q ht hq0 hq hθ)

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
