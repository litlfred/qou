import Mathlib.Algebra.Ring.Regular
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# Bohr's orbit, the strength of a charge, and the square of the clock generator

Exact steps, with no measured value. `s` is the strength, `c` the speed of light, `hb` the quantum of
action, `m` the mass, `r` a radius, `v` a speed.

* `speed_is_strength`: on the lowest orbit the speed is `s c`.
* `every_strength_has_an_orbit`: the two conditions of the orbit hold for every strength, with the
  radius that belongs to it. So they do not select a strength.
* `radius_is_clock_square`: if the square of the clock generator on the label `n - 1` is `K + 1` with
  `K = (n - 1)(n + 1)`, the radius `n² a₀` is `a₀` times that square.
* `radii_not_geometric`: the first three radii are not in geometric progression.
-/

namespace QOU.Electromagnetism.BohrOrbitAndClock

theorem speed_is_strength {R : Type*} [CommRing R] {m v r hb s c : R} (hreg : IsLeftRegular hb)
    (h₁ : m * v * r = hb) (h₂ : m * v ^ 2 * r = s * hb * c) : v = s * c :=
  hreg (show hb * v = hb * (s * c) by linear_combination h₂ - v * h₁)

theorem every_strength_has_an_orbit {R : Type*} [CommRing R] {m r hb c : R} (s : R)
    (h : m * s * c * r = hb) :
    m * (s * c) * r = hb ∧ m * (s * c) ^ 2 * r = s * hb * c :=
  ⟨by linear_combination h, by linear_combination s * c * h⟩

/-- `K` is the action on the label `n - 1`, `D2` the square of the clock generator, `k` the exponent of
the clock, with `2 k = D2 - 1`. -/
theorem radius_is_clock_square {R : Type*} [CommRing R] {n K D2 k a₀ r : R}
    (hK : K = (n - 1) * (n - 1 + 2)) (hD : D2 = K + 1) (hk : 2 * k = D2 - 1)
    (hr : r = n ^ 2 * a₀) : r = a₀ * D2 ∧ r = a₀ * (1 + 2 * k) := by
  subst hK hD hr
  exact ⟨by ring, by linear_combination -a₀ * hk⟩

theorem radii_not_geometric {R : Type*} [CommRing R] [IsDomain R] [CharZero R] {a₀ : R}
    (h : a₀ ≠ 0) : (1 ^ 2 * a₀) * (3 ^ 2 * a₀) ≠ (2 ^ 2 * a₀) ^ 2 := by
  intro e
  have e' : (7 : R) * a₀ ^ 2 = 0 := by linear_combination -e
  exact (mul_ne_zero (by norm_num) (pow_ne_zero 2 h)) e'

end QOU.Electromagnetism.BohrOrbitAndClock
