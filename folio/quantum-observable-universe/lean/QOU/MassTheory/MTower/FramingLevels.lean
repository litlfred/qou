import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choice (a): the radial levels and the one-strand framing tower (`[Field K]`)

Algebraic core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/FramingLevels.lean`:
* `theta_plus_field`, `theta_minus_field`, `kinked_unknot_normalised_field`,
  `level_weight_eq_deframing`: hold over any `[Field K]` (`q ≠ 0`, `q² + 1 ≠ 0`), with
  strict-ordered-field wrappers `theta_plus`, `theta_minus`, `kinked_unknot_normalised`
  (`hq : 0 < q`).
* The archimedean `Real.log` / `Summable` divergence proof `negative_framings_not_summable`
  lives in `QOU/Transcendental/MassTheory/MTower/FramingLevelsReal.lean`.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.FramingLevels

section Field

variable {K : Type*} [Field K]

theorem theta_plus_field {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (q + q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) = q ^ 2 := by
  field_simp

theorem theta_minus_field {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (q + q⁻¹) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q⁻¹ ^ 2 := by
  field_simp
  ring

theorem kinked_unknot_normalised_field {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) (m : ℕ) :
    (1 + q ^ 2) ^ (m + 1) * (q ^ (m + 1 + 2 * m))⁻¹ * (q ^ 3 / (q ^ 2 + 1)) ^ m = q + q⁻¹ := by
  rw [div_pow, show (1 + q ^ 2) = (q ^ 2 + 1) by ring]
  field_simp
  ring

theorem level_weight_eq_deframing {q : K} (m : ℕ) :
    (q ^ (2 * m + 1))⁻¹ = q⁻¹ * ((q ^ 2) ^ m)⁻¹ := by
  rw [← pow_mul, pow_succ, mul_inv, mul_comm]

end Field

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

theorem theta_plus (hq : 0 < q) : (q + q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) = q ^ 2 :=
  theta_plus_field hq.ne' (by positivity)

theorem theta_minus (hq : 0 < q) :
    (q + q⁻¹) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q⁻¹ ^ 2 :=
  theta_minus_field hq.ne' (by positivity)

theorem kinked_unknot_normalised (hq : 0 < q) (m : ℕ) :
    (1 + q ^ 2) ^ (m + 1) * (q ^ (m + 1 + 2 * m))⁻¹ * (q ^ 3 / (q ^ 2 + 1)) ^ m = q + q⁻¹ :=
  kinked_unknot_normalised_field hq.ne' (by positivity) m

end OrderedField

end QOU.MTower.FramingLevels
