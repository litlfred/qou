import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choice (a): the radial levels and the one-strand framing tower (commutative ring)

Algebraic core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/FramingLevels.lean`:
* `theta_plus_field`, `theta_minus_field`, `kinked_unknot_normalised_field`,
  `level_weight_eq_deframing`: hold over any commutative ring for `q : Kˣ` with `q² + 1` a unit
  (§7c, bean qou-8318); over a field these are the hypotheses `q ≠ 0`, `q² + 1 ≠ 0`.
* The archimedean `Real.log` / `Summable` divergence proof `negative_framings_not_summable`
  lives in `QOU/Transcendental/MassTheory/MTower/FramingLevelsReal.lean`.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.FramingLevels

section Ring

variable {K : Type*} [CommRing K]

theorem theta_plus_field {q : Kˣ} (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    ((q : K) + ↑q⁻¹) * ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)) = (q : K) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ h1
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  linear_combination (q : K) ^ 2 * e + (q : K) ^ 2 * Ring.inverse ((q : K) ^ 2 + 1) * hq

theorem theta_minus_field {q : Kˣ} (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    ((q : K) + ↑q⁻¹) * ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) - ((q : K) - ↑q⁻¹)) =
      (↑q⁻¹ : K) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ h1
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  · linear_combination ((q : K)^2*((q : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)*(↑q⁻¹ : K) - (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1) + 1)) * e
      + (-(q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)*((q : K)^2
      + 1)*((q : K)^2*Ring.inverse ((q : K) ^ 2 + 1) - 1)) * hq

theorem kinked_unknot_normalised_field {q : Kˣ} (h1 : IsUnit ((q : K) ^ 2 + 1)) (m : ℕ) :
    (1 + (q : K) ^ 2) ^ (m + 1) * ((q ^ (m + 1 + 2 * m))⁻¹ : Kˣ) *
      ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)) ^ m = (q : K) + ↑q⁻¹ := by
  have e := Ring.mul_inverse_cancel _ h1
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  rw [← inv_pow, Units.val_pow_eq_pow_val]
  have h1m : (1 + (q : K) ^ 2) ^ m * Ring.inverse ((q : K) ^ 2 + 1) ^ m = 1 := by
    rw [← mul_pow, show (1 + (q : K) ^ 2) * Ring.inverse ((q : K) ^ 2 + 1) = 1 by
      linear_combination e, one_pow]
  have hqm : (q : K) ^ (3 * m) * (↑q⁻¹ : K) ^ (3 * m) = 1 := by rw [← mul_pow, hq, one_pow]
  calc (1 + (q : K) ^ 2) ^ (m + 1) * (↑q⁻¹ : K) ^ (m + 1 + 2 * m) *
        ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)) ^ m
      = (1 + (q : K) ^ 2) * ((1 + (q : K) ^ 2) ^ m * Ring.inverse ((q : K) ^ 2 + 1) ^ m) *
          ((q : K) ^ (3 * m) * (↑q⁻¹ : K) ^ (3 * m)) * ↑q⁻¹ := by ring
    _ = (q : K) + ↑q⁻¹ := by rw [h1m, hqm]; linear_combination (q : K) * hq

theorem level_weight_eq_deframing {q : Kˣ} (m : ℕ) :
    (q ^ (2 * m + 1))⁻¹ = q⁻¹ * ((q ^ 2) ^ m)⁻¹ := by
  rw [← pow_mul, pow_succ, mul_inv, mul_comm]

end Ring

/-! Over a strict ordered field the unit hypotheses are automatic (`0 < q` gives `q ≠ 0` and
`q² + 1 ≠ 0`), so the positive-`q` forms are the instances of the ring statements above. -/

end QOU.MTower.FramingLevels
