import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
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
(`qou-dk7p`) over any strict linear ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
with zero transcendental imports.

For any positive generator eigenvalue unit `u > 0`, the normalised character `(u + u⁻¹) / 2`
satisfies `1 ≤ (u + u⁻¹) / 2` (`real_spectrum_character_ge_one`), with excess
`(q + q⁻¹) / 2 − 1 = (q − 1)² / (2q)` (`kd_character_sub_one`). Consequently no sub-unit
correction `κ < 1` can be realised by `(u + u⁻¹) / 2` (`correction_below_one_excludes_real_spectrum`,
`kd_holonomy_cannot_realise_subunit_correction`).
-/

namespace QOU.QBeta

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `x + x⁻¹ ≥ 2` for every positive `x` in any strict linear ordered field. -/
theorem two_le_add_inv {x : K} (hx : 0 < x) : 2 ≤ x + x⁻¹ := by
  have h : x + x⁻¹ - 2 = (x - 1) ^ 2 / x := by
    rw [div_eq_mul_inv]; linear_combination (2 - x) * mul_inv_cancel₀ hx.ne'
  have h3 : 0 ≤ x + x⁻¹ - 2 := by
    rw [h]; exact div_nonneg (sq_nonneg _) hx.le
  linarith

/-- **A holonomy with positive reciprocal eigenvalues `(u, u⁻¹)` has character at least 1.** -/
theorem real_spectrum_character_ge_one {u : K} (hu : 0 < u) :
    1 ≤ (u + u⁻¹) / 2 := by
  rw [le_div_iff₀ (by norm_num : (0 : K) < 2)]
  linarith [two_le_add_inv hu]

/-- **Hence a sub-unit correction `κ < 1` excludes every positive reciprocal-pair character.** -/
theorem correction_below_one_excludes_real_spectrum {κ u : K} (hκ : κ < 1) (hu : 0 < u) :
    κ ≠ (u + u⁻¹) / 2 := by
  intro hEq
  exact absurd (hEq ▸ real_spectrum_character_ge_one hu) (not_le.mpr hκ)

/-- The Kohno–Drinfeld character excess `(q + q⁻¹)/2 − 1 = (q − 1)²/(2q)` for `q > 0`. -/
theorem kd_character_sub_one {q : K} (hq : 0 < q) :
    (q + q⁻¹) / 2 - 1 = (q - 1) ^ 2 / (2 * q) := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  all_goals try simp only [QStep.stepTwo]
  all_goals try have eqn2K : (2 : K) * 2⁻¹ = 1 := mul_inv_cancel₀ (by norm_num)
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (-q*2⁻¹ + 1) * (mul_inv_cancel₀ hq0) + (q*q⁻¹) * eqn2K

/-- **With `q > 0`, the holonomy character `(q + q⁻¹)/2 ≥ 1` cannot equal any `κ < 1`.** -/
theorem kd_holonomy_cannot_realise_subunit_correction {q κ : K}
    (hq : 0 < q) (hκ : κ < 1) : κ ≠ (q + q⁻¹) / 2 :=
  correction_below_one_excludes_real_spectrum hκ hq

/-- Equality `(q + q⁻¹)/2 = 1` holds for `q > 0` if and only if `q = 1`. -/
theorem kd_character_eq_one_iff {q : K} (hq : 0 < q) :
    (q + q⁻¹) / 2 = 1 ↔ q = 1 := by
  constructor
  · intro hEq
    have hq0 : q ≠ 0 := ne_of_gt hq
    have h : (q - 1) ^ 2 / (2 * q) = 0 := by
      rw [← kd_character_sub_one hq, hEq]; ring
    have h2 : (q - 1) ^ 2 = 0 := by
      have hden : 2 * q ≠ 0 := mul_ne_zero two_ne_zero hq0
      exact (div_eq_zero_iff.mp h).resolve_right hden
    have h4 : q - 1 = 0 := sq_eq_zero_iff.mp h2
    linarith
  · rintro rfl; norm_num

end QOU.QBeta
