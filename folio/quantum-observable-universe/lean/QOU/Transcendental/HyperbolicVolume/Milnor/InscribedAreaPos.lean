import QOU.Transcendental.HyperbolicVolume.Triangle

set_option autoImplicit false

/-!
# Milnor's formula: `inscribed_area_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Milnor`.

Archimedean step: T3 `inscribed_area_pos`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- Three counterclockwise points on a circle span a positively oriented triangle. -/
theorem inscribed_area_pos {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ} (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3)
    (h31 : ψ3 < ψ1 + 2 * π) :
    0 < cross ((o + R * exp ((ψ1 : ℂ) * I)) - o) ((o + R * exp ((ψ2 : ℂ) * I)) - o)
      + cross ((o + R * exp ((ψ2 : ℂ) * I)) - o) ((o + R * exp ((ψ3 : ℂ) * I)) - o)
      + cross ((o + R * exp ((ψ3 : ℂ) * I)) - o) ((o + R * exp ((ψ1 : ℂ) * I)) - o) := by
  simp only [add_sub_cancel_left, cross_exp]
  have hs := sin_add_sin_sub_sin ((ψ2 - ψ1) / 2) ((ψ3 - ψ2) / 2)
  rw [show 2 * ((ψ2 - ψ1) / 2) = ψ2 - ψ1 by ring, show 2 * ((ψ3 - ψ2) / 2) = ψ3 - ψ2 by ring,
    show ψ2 - ψ1 + (ψ3 - ψ2) = -(ψ1 - ψ3) by ring, Real.sin_neg] at hs
  have p1 : 0 < Real.sin ((ψ2 - ψ1) / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have p2 : 0 < Real.sin ((ψ3 - ψ2) / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have p3 : 0 < Real.sin ((ψ2 - ψ1) / 2 + (ψ3 - ψ2) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have : 0 < Real.sin (ψ2 - ψ1) + Real.sin (ψ3 - ψ2) + Real.sin (ψ1 - ψ3) := by
    rw [sub_neg_eq_add] at hs; rw [hs]; positivity
  have hR2 : 0 < R ^ 2 := by positivity
  nlinarith

end QOU.HyperbolicVolume
