import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The response of the vacuum to a charge, and the share returned at a crossing

Exact steps, with no measured value. `K₀` is the vacuum's own term, `x` the response, `F₀` and `F` the
force without and with the response, both for the same charge.

* `compensated_share`: the response takes away the share `x / (K₀ + x)` of the force.
* `no_own_term`: without an own term, the force with the response is still not zero.
* `tick_size_cancels`: response per tick times number of ticks does not depend on the size of a tick.
* `return_ratio`: for the crossing read as a random step, with `q² p = 1` for the chance `p` to pass
  against the preferred direction, the returned share is `(q² - 1) p`.
* `pass_and_return`: for the crossing with a phase `u`, the squares of the amplitudes to pass and to
  return add up to the norm of the diagonal entry.
-/

namespace QOU.Electromagnetism.VacuumResponse

theorem compensated_share {R : Type*} [CommRing R] {K₀ x F₀ F Q : R}
    (h₀ : K₀ * F₀ = Q) (h : (K₀ + x) * F = Q) : (K₀ + x) * (F₀ - F) = x * F₀ := by
  linear_combination h₀ - h

theorem no_own_term {R : Type*} [CommRing R] {x F Q : R} (h : (0 + x) * F = Q) (hQ : Q ≠ 0) :
    F ≠ 0 := by
  rintro rfl
  exact hQ (by linear_combination -h)

/-- A tick of size `t` has the response `s t`. Ticks of size `t` and `t'` that fill the same length
`ℓ` give the same total. -/
theorem tick_size_cancels {R : Type*} [CommRing R] {s t t' n n' ℓ : R}
    (h : n * t = ℓ) (h' : n' * t' = ℓ) : n * (s * t) = n' * (s * t') := by
  linear_combination s * h - s * h'

theorem return_ratio {R : Type*} [CommRing R] {q p : R} (h : q ^ 2 * p = 1) :
    1 - p = (q ^ 2 - 1) * p := by
  linear_combination -h

/-- `q'` and `u'` are the inverses of `q` and `u`. For a phase `u`, the product `(u - u') (u' - u)` is the
square of the modulus of `u - u'`, and similarly for the right-hand side with real `q`. -/
theorem pass_and_return {R : Type*} [CommRing R] {q q' u u' : R} (hq : q * q' = 1)
    (hu : u * u' = 1) :
    (u - u') * (u' - u) + (q - q') ^ 2 = (u * q - u' * q') * (u' * q - u * q') := by
  linear_combination (-2 + u ^ 2 + u' ^ 2) * hq + (2 - q ^ 2 - q' ^ 2) * hu

end QOU.Electromagnetism.VacuumResponse
