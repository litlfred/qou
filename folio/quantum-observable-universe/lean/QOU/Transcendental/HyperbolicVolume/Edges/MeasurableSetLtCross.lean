import QOU.Transcendental.HyperbolicVolume.Edges.MeasurableSetCrossLt

set_option autoImplicit false

/-!
# Edge functions of a fan: `measurableSet_lt_cross`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `measurableSet_lt_cross`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem measurableSet_lt_cross (a b : ℂ) (c : ℝ) : MeasurableSet {w : ℂ | c < cross a (w - b)} :=
  measurableSet_lt measurable_const (by simp only [cross_eq]; fun_prop)

end QOU.HyperbolicVolume
