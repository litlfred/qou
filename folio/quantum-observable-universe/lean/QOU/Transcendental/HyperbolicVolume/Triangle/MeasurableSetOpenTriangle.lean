import QOU.Transcendental.HyperbolicVolume.Triangle.SinAddSinSubSin

set_option autoImplicit false

/-!
# The volume over a triangle: `measurableSet_openTriangle`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `measurableSet_openTriangle`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem measurableSet_openTriangle (v1 v2 v3 : ℂ) : MeasurableSet (openTriangle v1 v2 v3) :=
  (measurableSet_lt_cross _ _ 0).inter ((measurableSet_lt_cross _ _ 0).inter
    (measurableSet_lt_cross _ _ 0))

end QOU.HyperbolicVolume
