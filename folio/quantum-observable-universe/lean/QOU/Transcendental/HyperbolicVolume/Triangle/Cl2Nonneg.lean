import QOU.Transcendental.HyperbolicVolume.Triangle.TriangleSubsetClosedBall

set_option autoImplicit false

/-!
# The volume over a triangle: `Cl_2_nonneg`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `Cl_2_nonneg`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem Cl_2_nonneg {x : ℝ} (h0 : 0 < x) (hx : x ≤ π) : 0 ≤ ClausenFunctionMathlibFiller.Cl_2 x := by
  rw [← QOU.Knot.clausen_eq_series ⟨h0, by linarith [Real.pi_pos]⟩]
  exact QOU.Knot.WhiteheadSaddle.clausen_nonneg h0.le hx

end QOU.HyperbolicVolume
