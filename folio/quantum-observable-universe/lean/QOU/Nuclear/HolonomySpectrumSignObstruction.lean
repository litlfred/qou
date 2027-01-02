import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# A real-spectrum holonomy cannot produce the Q_β ladder's correction

Bean `qou-pdix` (child of `qou-cds1`), route 5 / branch 3; constructive algebraic form
(`qou-dk7p`) over any strict linear ordered commutative ring
`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` with zero transcendental imports.

For any positive generator eigenvalue unit `u > 0`, the normalised character
`(u + Ring.inverse u) * Ring.inverse 2` satisfies `1 ≤ (u + Ring.inverse u) * Ring.inverse 2`
(`real_spectrum_character_ge_one`), with excess
`(q + Ring.inverse q) * Ring.inverse 2 − 1 = (q − 1)² * Ring.inverse (2 * q)`
(`kd_character_sub_one`). Consequently no sub-unit correction `κ < 1` can be realised by
`(u + Ring.inverse u) * Ring.inverse 2` (`correction_below_one_excludes_real_spectrum`,
`kd_holonomy_cannot_realise_subunit_correction`).
-/

namespace QOU.QBeta

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem inverse_pos_of_pos {x : K} (hx : 0 < x) (hu : IsUnit x) :
    0 < Ring.inverse x :=
  (pos_iff_pos_of_mul_pos (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos)).mp hx

/-- `x + x⁻¹ ≥ 2` for every positive unit `x` in any strict linear ordered commutative ring. -/
theorem two_le_add_inv {x : K} (hx : 0 < x) (hux : IsUnit x) :
    2 ≤ x + Ring.inverse x := by
  have hmul : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hux
  have hid : x * (x + Ring.inverse x - 2) = (x - 1) ^ 2 := by linear_combination hmul
  have hnn : 0 ≤ x * (x + Ring.inverse x - 2) := by rw [hid]; exact sq_nonneg _
  have hsub : 0 ≤ x + Ring.inverse x - 2 := (mul_nonneg_iff_of_pos_left hx).mp hnn
  linarith

/-- **A holonomy with positive reciprocal eigenvalues `(u, u⁻¹)` has character at least 1.** -/
theorem real_spectrum_character_ge_one {u : K} (hu : 0 < u) (huu : IsUnit u)
    (h2 : IsUnit (2 : K)) :
    1 ≤ (u + Ring.inverse u) * Ring.inverse 2 := by
  have h2i : 0 < Ring.inverse (2 : K) := inverse_pos_of_pos (by norm_num) h2
  have h2m : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have hle := mul_le_mul_of_nonneg_right (two_le_add_inv hu huu) h2i.le
  linarith

/-- **Hence a sub-unit correction `κ < 1` excludes every positive reciprocal-pair character.** -/
theorem correction_below_one_excludes_real_spectrum {κ u : K} (hκ : κ < 1) (hu : 0 < u)
    (huu : IsUnit u) (h2 : IsUnit (2 : K)) :
    κ ≠ (u + Ring.inverse u) * Ring.inverse 2 := by
  intro hEq
  exact absurd (hEq ▸ real_spectrum_character_ge_one hu huu h2) (not_le.mpr hκ)

/-- The Kohno–Drinfeld character excess `(q + q⁻¹)/2 − 1 = (q − 1)²/(2q)` for a positive unit `q`. -/
theorem kd_character_sub_one {q : K} (_hq : 0 < q) (huq : IsUnit q) (h2 : IsUnit (2 : K)) :
    (q + Ring.inverse q) * Ring.inverse 2 - 1 = (q - 1) ^ 2 * Ring.inverse (2 * q) := by
  rw [Ring.mul_inverse_rev]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ huq
  linear_combination (-q * Ring.inverse 2 + 1) * eq + (q * Ring.inverse q) * e2

/-- **With `q > 0` a unit, the holonomy character `(q + q⁻¹)/2 ≥ 1` cannot equal any `κ < 1`.** -/
theorem kd_holonomy_cannot_realise_subunit_correction {q κ : K}
    (hq : 0 < q) (huq : IsUnit q) (h2 : IsUnit (2 : K)) (hκ : κ < 1) :
    κ ≠ (q + Ring.inverse q) * Ring.inverse 2 :=
  correction_below_one_excludes_real_spectrum hκ hq huq h2

/-- Equality `(q + q⁻¹)/2 = 1` holds for a positive unit `q` if and only if `q = 1`. -/
theorem kd_character_eq_one_iff {q : K} (hq : 0 < q) (huq : IsUnit q) (h2 : IsUnit (2 : K)) :
    (q + Ring.inverse q) * Ring.inverse 2 = 1 ↔ q = 1 := by
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ huq
  constructor
  · intro hEq
    have hsq : (q - 1) ^ 2 = 0 := by
      have h1 : (2 * q) * ((q + Ring.inverse q) * Ring.inverse 2 - 1) = (q - 1) ^ 2 := by
        linear_combination (q ^ 2 + 1) * e2 + (2 * Ring.inverse 2) * eq
      rw [hEq, sub_self, mul_zero] at h1
      exact h1.symm
    have h4 : q - 1 = 0 := sq_eq_zero_iff.mp hsq
    linarith
  · rintro rfl
    rw [Ring.inverse_one]
    linear_combination e2

end QOU.QBeta
