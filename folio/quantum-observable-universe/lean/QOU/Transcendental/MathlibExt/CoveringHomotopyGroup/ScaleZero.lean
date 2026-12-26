import QOU.Transcendental.MathlibExt.CoveringHomotopyGroup.ContinuousUnitIntervalMul

/-!
# CoveringHomotopyGroup: `scale_zero`

* `scale`: scale the coordinates of a point of the cube.
* `scale_zero`

Archimedean step: T3 `scale_zero`
-/

open Topology unitInterval

variable {N E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

namespace Cube

/-- Scale the coordinates of a point of the cube. -/
def scale (y : I^N) : C(I, I^N) := ⟨fun t i => t * y i, continuous_pi fun _ => continuous_unitInterval_mul continuous_id continuous_const⟩

theorem scale_zero (y : I^N) : scale y 0 = 0 := funext fun _ => zero_mul _

end Cube
