import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# `Im(q)` cannot supply the elliptic generator route 5 needs

Beans `qou-pdix` (route 5) / `qou-cds1` (branch 3). Sequel to
`QOU.QBeta.HolonomySpectrumSignObstruction`, formulated division-free over any strict linear
ordered commutative ring `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` (`qou-dk7p`).

Writing `q = x + i y` in `K[i]` with modulus squared `s = x² + y²` and clearing the positive
denominator `2 s`:
* `abs_sq_gt_one`: for `1 < x`, `1 < x² + y²` for every `y`.
* `character_im_zero_iff`: `y * (x² + y² - 1) = 0 ↔ y = 0` when `1 < x`.
* `no_complex_q_gives_real_subunit_character`: when `1 < x` and the imaginary part vanishes
  (`y * (x² + y² - 1) = 0`), the cleared real part `x * (x² + y² + 1)` is at least `2 * (x² + y²)`,
  excluding `2 * (x² + y²) * κ = x * (x² + y² + 1)` for any `κ < 1`.
* `hecke_eigenvalues_not_unit_modulus`: for any unit `q : Kˣ` with `1 < q`, neither `q` nor `-q⁻¹`
  has unit modulus.
-/

namespace QOU.QBeta

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- With `1 < x`, the modulus-squared `s = x² + y²` exceeds `1` whatever `y` is. -/
theorem abs_sq_gt_one {x y : K} (hx : 1 < x) : 1 < x ^ 2 + y ^ 2 := by
  nlinarith [sq_nonneg y, sq_nonneg (x - 1)]

/-- **The character's imaginary part vanishes only at `y = 0` when `1 < x`** (cleared by `2(x²+y²)`). -/
theorem character_im_zero_iff {x y : K} (hx : 1 < x) :
    y * (x ^ 2 + y ^ 2 - 1) = 0 ↔ y = 0 := by
  have hs : 1 < x ^ 2 + y ^ 2 := abs_sq_gt_one hx
  have hpos : 0 < x ^ 2 + y ^ 2 - 1 := sub_pos.mpr hs
  constructor
  · intro hEq
    rcases mul_eq_zero.mp hEq with h | h
    · exact h
    · exact absurd h (ne_of_gt hpos)
  · rintro rfl; simp

/-- **No `q = x + i y` with `1 < x` gives a real character strictly below `1`**
(cleared of the positive denominator `2(x² + y²)`). -/
theorem no_complex_q_gives_real_subunit_character {x y κ : K} (hx : 1 < x)
    (hreal : y * (x ^ 2 + y ^ 2 - 1) = 0) (hκ : κ < 1) :
    2 * (x ^ 2 + y ^ 2) * κ ≠ x * (x ^ 2 + y ^ 2 + 1) := by
  have hy : y = 0 := (character_im_zero_iff hx).mp hreal
  subst hy
  have hx0 : 0 < x := lt_trans zero_lt_one hx
  have hsq : 0 ≤ x * (x - 1) ^ 2 := mul_nonneg hx0.le (sq_nonneg (x - 1))
  have hx2 : 0 < 2 * x ^ 2 := by nlinarith
  have hlt : 2 * x ^ 2 * κ < 2 * x ^ 2 := by nlinarith
  intro hEq
  have hEq' : 2 * x ^ 2 * κ = x * (x ^ 2 + 1) := by simpa using hEq
  nlinarith

/-- **Route B dissolves the scale-fixing:** for any unit `q` with `1 < q`, `q ≠ 1` and `|-q⁻¹| ≠ 1`. -/
theorem hecke_eigenvalues_not_unit_modulus {q : Kˣ} (hq : (1 : K) < q) :
    (q : K) ≠ 1 ∧ |(-((q⁻¹ : Kˣ) : K))| ≠ 1 := by
  refine ⟨ne_of_gt hq, ?_⟩
  have hq0 : (0 : K) < q := lt_trans zero_lt_one hq
  have hmul : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  have hqi_pos : (0 : K) < ((q⁻¹ : Kˣ) : K) := by
    by_contra hle
    push Not at hle
    have : (q : K) * ((q⁻¹ : Kˣ) : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [hmul] at this
    exact not_le.mpr zero_lt_one this
  have hqi_lt : ((q⁻¹ : Kˣ) : K) < 1 := by
    by_contra hge
    push Not at hge
    have : (1 : K) < (q : K) * ((q⁻¹ : Kˣ) : K) := by
      calc (1 : K) < q := hq
        _ = (q : K) * 1 := (mul_one _).symm
        _ ≤ (q : K) * ((q⁻¹ : Kˣ) : K) := mul_le_mul_of_nonneg_left hge hq0.le
    rw [hmul] at this
    exact lt_irrefl _ this
  rw [abs_neg, abs_of_pos hqi_pos]
  exact ne_of_lt hqi_lt

end QOU.QBeta
