import QOU.Transcendental.HyperbolicVolume.Edges.LintegralClosedFan

set_option autoImplicit false

/-!
# Edge functions of a fan: `exp_sub_ne_zero`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `exp_sub_ne_zero`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem exp_sub_ne_zero {R : ℝ} (hR : 0 < R) (x : ℝ) : (R : ℂ) * exp ((x : ℝ) * I) ≠ 0 :=
  mul_ne_zero (by exact_mod_cast hR.ne') (Complex.exp_ne_zero _)

end QOU.HyperbolicVolume
