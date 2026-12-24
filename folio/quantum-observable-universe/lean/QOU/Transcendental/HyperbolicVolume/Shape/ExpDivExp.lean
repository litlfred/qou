import QOU.Transcendental.HyperbolicVolume.Shape.ExpSubExp

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `exp_div_exp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `exp_div_exp`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem exp_div_exp (x y : ℝ) : exp ((x : ℂ) * I) / exp ((y : ℂ) * I) = exp (((x - y : ℝ) : ℂ) * I) := by
  rw [← Complex.exp_sub]; congr 1; push_cast; ring

end QOU.HyperbolicVolume
