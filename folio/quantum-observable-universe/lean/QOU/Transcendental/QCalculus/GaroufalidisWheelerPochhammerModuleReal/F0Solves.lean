import QCalculus.GaroufalidisWheelerPochhammerModule
import QOU.Transcendental.MathlibExt.QPochhammerTheta
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `GaroufalidisWheelerPochhammerModuleReal`, step 1 of 8: `f0_solves`

Split from `QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaroufalidisWheelerPochhammerModuleReal.lean`.

Archimedean step: T3 f0_solves
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- The solution at `t = 0`, `f⁽⁰⁾(t; q) = (qt; q)_∞` (eq. (156)). -/
noncomputable def f0 (t q : ℂ) : ℂ := f0Alg qPochInf t q

/-- The solution at `t = ∞`, `g⁽¹⁾(t; q) = θ(t; q) / ((t⁻¹; q)_∞ (q; q)_∞)` (eq. (161)). -/
noncomputable def g1 (t q : ℂ) : ℂ := g1Alg qPochInf jacobiTheta t q

/-- `f⁽⁰⁾` solves (19): `(1 − qt) f(qt) − f(t) = 0`. -/
theorem f0_solves (t : ℂ) {q : ℂ} (hq : ‖q‖ < 1) : (1 - q * t) * f0 (q * t) q - f0 t q = 0 :=
  f0Alg_solves qPochInf t q (qPochInf_eq_mul_shift (q * t) hq)

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
