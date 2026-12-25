import QOU.Transcendental.HyperbolicVolume.Edges.MeasurableSetLtCross

set_option autoImplicit false

/-!
# Edge functions of a fan: `measurableSet_posFan`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `measurableSet_posFan`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem measurableSet_posFan (o vi vj : ℂ) : MeasurableSet (posFan o vi vj) :=
  (measurableSet_lt_cross _ _ 0).inter ((measurableSet_cross_lt _ _ 0).inter
    (measurableSet_lt_cross _ _ 0))

end QOU.HyperbolicVolume
