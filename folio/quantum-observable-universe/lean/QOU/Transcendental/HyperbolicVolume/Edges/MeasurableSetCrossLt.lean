import QOU.Transcendental.HyperbolicVolume.Edges.NegFanEqPosFan

set_option autoImplicit false

/-!
# Edge functions of a fan: `measurableSet_cross_lt`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `measurableSet_cross_lt`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem measurableSet_cross_lt (a b : ℂ) (c : ℝ) : MeasurableSet {w : ℂ | cross a (w - b) < c} :=
  measurableSet_lt (by simp only [cross_eq]; fun_prop) measurable_const

end QOU.HyperbolicVolume
