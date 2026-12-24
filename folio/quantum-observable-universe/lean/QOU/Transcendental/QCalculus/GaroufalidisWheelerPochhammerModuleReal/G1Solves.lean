import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.F0Solves

/-!
# `GaroufalidisWheelerPochhammerModuleReal`, step 2 of 8: `g1_solves`

Split from `QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaroufalidisWheelerPochhammerModuleReal.lean`.

Archimedean step: T3 g1_solves
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- `g⁽¹⁾` solves (19), for `t ≠ 0`, `0 < |q| < 1`, `qt ≠ 1`. -/
theorem g1_solves {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (h1 : q * t ≠ 1) :
    (1 - q * t) * g1 (q * t) q - g1 t q = 0 :=
  g1Alg_solves qPochInf jacobiTheta ht.isUnit hq0.isUnit (sub_ne_zero.mpr h1.symm).isUnit
    (by simpa only [Ring.inverse_eq_inv'] using qPochInf_eq_mul_shift (q * t)⁻¹ hq)
    (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using jacobiTheta_mul_q ht hq0 hq)

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
