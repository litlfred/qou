import QOU.Transcendental.MathlibExt.CoveringHomotopyGroup.ScaleZero

/-!
# CoveringHomotopyGroup: `scale_one`

* `scale_one`

Archimedean step: T3 `scale_one`
-/

open Topology unitInterval

variable {N E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

namespace Cube

theorem scale_one (y : I^N) : scale y 1 = y := funext fun _ => one_mul _

end Cube
