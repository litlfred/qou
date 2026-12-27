import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.UnitSphereInversion

/-!
# The geodesic between two points of the boundary plane

The geodesic of `ℍ³` from `c` to `d` in the plane consists of the points `(x, y, t)` with `(x, y) = (1 - m) c + m d` and
`t² = m (1 - m) |d - c|²`. On it `|p|²` is the linear function `(1 - m) |c|² + m |d|²` of `m`. This holds over every commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.GeodesicArc

open QOU.Core.UnitSphereInversion

variable {R : Type*} [CommRing R]

/-- **On a geodesic `|p|²` is linear.** -/
theorem nsq_arc (c d : Fin 2 → R) (m t : R) (ht : t ^ 2 = m * (1 - m) * ((d 0 - c 0) ^ 2 + (d 1 - c 1) ^ 2)) :
    nsq ![(1 - m) * c 0 + m * d 0, (1 - m) * c 1 + m * d 1, t] = (1 - m) * (c 0 ^ 2 + c 1 ^ 2) + m * (d 0 ^ 2 + d 1 ^ 2) := by
  show ((1 - m) * c 0 + m * d 0) ^ 2 + ((1 - m) * c 1 + m * d 1) ^ 2 + t ^ 2 = _
  rw [ht]; ring

end QOU.Core.GeodesicArc
