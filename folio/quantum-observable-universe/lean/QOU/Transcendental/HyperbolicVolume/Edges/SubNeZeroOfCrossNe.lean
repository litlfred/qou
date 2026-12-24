import QOU.Transcendental.HyperbolicVolume.Edges.ExpSubNeZero

set_option autoImplicit false

/-!
# Edge functions of a fan: `sub_ne_zero_of_cross_ne`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `sub_ne_zero_of_cross_ne`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem sub_ne_zero_of_cross_ne {a b : ℂ} (h : cross a b ≠ 0) : b - a ≠ 0 := by
  intro hab; rw [sub_eq_zero.mp hab] at h; apply h; simp only [cross_eq]; ring

end QOU.HyperbolicVolume
