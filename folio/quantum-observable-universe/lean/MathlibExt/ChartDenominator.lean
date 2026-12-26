import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# The denominator of stereographic projection

`den p = 1 + p₀² + p₁² + p₂²` over a commutative ring. Over an ordered commutative ring it is positive (`den_pos`).
-/

namespace MathlibExt.SphereChart

/-- `1 + |p|²`. -/
def den {R : Type*} [CommRing R] (p : Fin 3 → R) : R := 1 + p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2

theorem den_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (p : Fin 3 → R) : 0 < den p := by
  unfold den; positivity

end MathlibExt.SphereChart
