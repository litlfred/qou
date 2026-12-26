import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.VecNotation

/-!
# QOU.Core.EndTiles — four triangles at a folded end, as rectangles

The surface at a folded end consists of four triangles. In coordinates they are the rectangles `EndTile s`:

* `s = 1` and `s = 3`: `0 ≤ θ ≤ 1`, `0 ≤ y < 1` without the two lower corners;
* `s = 0` and `s = 2`: `0 < m < 2`, `0 ≤ x ≤ 1` without the point `m = x = 1`.

`EndGlue` says how their sides are glued.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- The four triangles in coordinates. -/
def EndTile (s : Fin 4) (d : R × R) : Prop :=
  if s = 1 ∨ s = 3 then (0 ≤ d.1 ∧ d.1 ≤ 1) ∧ (0 ≤ d.2 ∧ d.2 < 1) ∧ (d.2 = 0 → 0 < d.1 ∧ d.1 < 1)
  else (0 < d.1 ∧ d.1 < 2) ∧ (0 ≤ d.2 ∧ d.2 ≤ 1) ∧ (d.1 = 1 → d.2 < 1)

/-- The sides that are glued. -/
inductive EndGlue : Fin 4 × R × R → Fin 4 × R × R → Prop
  | left (y : R) : EndGlue (1, 0, y) (0, 1 - y, 1)
  | right (y : R) : EndGlue (1, 1, y) (2, 1 - y, 1)
  | low (θ : R) : EndGlue (1, θ, 0) (0, 1 + θ, 1)
  | loop (θ : R) : EndGlue (3, θ, 0) (2, 1 + θ, 1)
  | ray (y : R) : EndGlue (3, 0, y) (3, 1, y)
  | mid (m : R) : EndGlue (0, m, 0) (2, m, 0)

end QOU.Core.SimplexGluing
