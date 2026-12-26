import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.Nuclear.HolonomySpectrumSignObstruction

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# `Im(q)` cannot supply the elliptic generator route 5 needs

Beans `qou-pdix` (route 5) / `qou-cds1` (branch 3). Sequel to
`QOU.QBeta.HolonomySpectrumSignObstruction`, formulated over any strict linear ordered field
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`qou-dk7p`).

Writing `q = x + i y` in `K[i]`:
* `abs_sq_gt_one`: for `1 < x`, `1 < x² + y²` for every `y`.
* `character_im_zero_iff`: `(y/2)(1 − 1/(x² + y²)) = 0 ↔ y = 0` when `1 < x`.
* `no_complex_q_gives_real_subunit_character`: when `1 < x` and the imaginary part of
  `(q + q⁻¹)/2` vanishes, the real part equals `(x + x⁻¹)/2 ≥ 1`, excluding any `κ < 1`.
* `hecke_eigenvalues_not_unit_modulus`: for `1 < q`, neither `q` nor `-q⁻¹` has unit modulus.
-/

namespace QOU.QBeta

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- With `1 < x`, the modulus-squared `s = x² + y²` exceeds `1` whatever `y` is. -/
theorem abs_sq_gt_one {x y : K} (hx : 1 < x) : 1 < x ^ 2 + y ^ 2 := by
  nlinarith [sq_nonneg y, sq_nonneg (x - 1)]

/-- **The character's imaginary part vanishes only at `y = 0` when `1 < x`.** -/
theorem character_im_zero_iff {x y : K} (hx : 1 < x) :
    (y / 2) * (1 - 1 / (x ^ 2 + y ^ 2)) = 0 ↔ y = 0 := by
  have hs : 1 < x ^ 2 + y ^ 2 := abs_sq_gt_one hx
  have hs0 : (0 : K) < x ^ 2 + y ^ 2 := lt_trans one_pos hs
  have hpos : 0 < 1 - 1 / (x ^ 2 + y ^ 2) := by
    have : 1 / (x ^ 2 + y ^ 2) < 1 := by
      rw [div_lt_one hs0]; exact hs
    linarith
  constructor
  · intro hEq
    rcases mul_eq_zero.mp hEq with h | h
    · linarith
    · exact absurd h (ne_of_gt hpos)
  · rintro rfl; simp

/-- **No `q = x + i y` with `1 < x` gives a real character strictly below `1`.** -/
theorem no_complex_q_gives_real_subunit_character {x y κ : K} (hx : 1 < x)
    (hreal : (y / 2) * (1 - 1 / (x ^ 2 + y ^ 2)) = 0) (hκ : κ < 1) :
    κ ≠ (x / 2) * (1 + 1 / (x ^ 2 + y ^ 2)) := by
  have hy : y = 0 := (character_im_zero_iff hx).mp hreal
  subst hy
  have hx0 : 0 < x := lt_trans one_pos hx
  have hxne : x ≠ 0 := ne_of_gt hx0
  have hform : (x / 2) * (1 + 1 / (x ^ 2 + (0 : K) ^ 2)) = (x + x⁻¹) / 2 := by
    rw [show (0 : K) ^ 2 = 0 by ring, add_zero, one_div, ← inv_pow]
    linear_combination (x⁻¹ / 2) * mul_inv_cancel₀ hxne
  rw [hform]
  exact kd_holonomy_cannot_realise_subunit_correction hx0 hκ

/-- **Route B dissolves the scale-fixing:** for `1 < q`, `q ≠ 1` and `|-q⁻¹| ≠ 1`. -/
theorem hecke_eigenvalues_not_unit_modulus {q : K} (hq : 1 < q) :
    q ≠ 1 ∧ |(-q⁻¹)| ≠ 1 := by
  refine ⟨ne_of_gt hq, ?_⟩
  have hq0 : 0 < q := lt_trans one_pos hq
  have hinv : |(-q⁻¹)| = q⁻¹ := by
    rw [abs_neg, abs_of_pos (inv_pos.mpr hq0)]
  rw [hinv]
  have : q⁻¹ < 1 := by
    rw [inv_lt_one_iff₀]; right; exact hq
  exact ne_of_lt this

end QOU.QBeta
