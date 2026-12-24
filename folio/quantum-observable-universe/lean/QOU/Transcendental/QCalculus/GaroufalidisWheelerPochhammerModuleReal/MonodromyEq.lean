import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.G1Solves

/-!
# `GaroufalidisWheelerPochhammerModuleReal`, step 3 of 8: `monodromy_eq`

Split from `QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaroufalidisWheelerPochhammerModuleReal.lean`.

Archimedean step: T1 monodromy_eq
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- The monodromy `M(t; q) = V⁻¹U = f⁽⁰⁾/g⁽¹⁾` (eq. (162)). -/
noncomputable def monodromy (t q : ℂ) : ℂ := monodromyAlg qPochInf jacobiTheta t q

theorem monodromy_eq (t q : ℂ) :
    monodromy t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q / jacobiTheta t q :=
  by
  simp only [monodromy, monodromyAlg, f0Alg, g1Alg, Ring.inverse_eq_inv']
  rw [← div_eq_mul_inv, ← div_eq_mul_inv, div_div_eq_mul_div, mul_assoc]

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
