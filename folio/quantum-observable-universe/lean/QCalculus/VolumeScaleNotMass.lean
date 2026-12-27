import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.GroupWithZero.Basic

/-!
# The mass of a braid class is not a constant over the square of the quantum Planck constant

Let `R` be the ground ring with units `q`, `qi = q⁻¹`, and `ħ = 1 - qi`. If an element `m` satisfies
`m * ħ ^ 2 = v`, then `v` vanishes under every evaluation at `q = 1`. So no element of the ground
ring equals a non-zero constant divided by `ħ ^ 2`.
-/

set_option autoImplicit false

namespace QCalculus.VolumeScale

/-- A solution of `m ħ² = v` forces `v` to vanish at `q = 1`. -/
theorem value_eq_zero {R K : Type*} [CommRing R] [CommRing K] (ev : R →+* K) {q qi m v : R}
    (hq : q * qi = 1) (h1 : ev q = 1) (h : m * (1 - qi) ^ 2 = v) : ev v = 0 := by
  have hi : ev qi = 1 := by
    have := congrArg ev hq
    rwa [map_mul, h1, one_mul, map_one] at this
  rw [← h, map_mul, map_pow, map_sub, map_one, hi]; ring

end QCalculus.VolumeScale
