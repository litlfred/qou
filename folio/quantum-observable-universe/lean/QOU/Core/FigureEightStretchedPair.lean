import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The stretched pair of tetrahedra in the figure-eight complement, over commutative rings

Let `q` be a unit with inverse `qi`. The two shapes `z₀, z₁` of the figure-eight gluing that
satisfy the edge equation `z₀ z₁ (1 - z₀)(1 - z₁) = 1` and have meridian holonomy
`z₀ (1 - z₁) = q` are determined by one quadratic for `z₁`. This file gives

* `stretched_iff`: the two equations are equivalent to `z₀ - z₁ = q - q⁻¹` and
  `z₁² - (1 - q + q⁻¹) z₁ + q⁻¹ = 0`;
* `norm_z₁`, `norm_z₀`: with the second root as conjugate, the norms are `q⁻¹` and `q`;
* `discriminant`: `q²` times the discriminant is `(q² - 3q + 1)(q² + q + 1)`;
* `shapes_regular`: at `q = 1` both shapes are roots of `z² - z + 1`;
* `discriminant_neg_iff`: over an ordered commutative ring, for `q > 0`, the shapes are not real exactly
  when `q² - 3q + 1 < 0`; at a root of `q² - 3q + 1` the two conjugate shapes coincide
  (`flat`).

The identification of the meridian holonomy with the letter `q` is a choice of parameter.

-- Ref: [thurston1978] eq. 4.6.1
-- Ref: [murakami-h2010] §5.2
-/

namespace QOU.Core.FigureEightStretchedPair

section Ring

variable {R : Type*} [CommRing R] {q qi z₀ z₁ w₀ w₁ : R}

/-- The edge equation of the figure-eight gluing together with meridian holonomy `q`. -/
structure Stretched (q z₀ z₁ : R) : Prop where
  edge : z₀ * z₁ * (1 - z₀) * (1 - z₁) = 1
  meridian : z₀ * (1 - z₁) = q

/-- **The stretched pair.** The edge equation and meridian holonomy `q` hold exactly when
`z₀ - z₁ = q - q⁻¹` and `z₁` is a root of `x² - (1 - q + q⁻¹) x + q⁻¹`. -/
theorem stretched_iff (hq : q * qi = 1) :
    Stretched q z₀ z₁ ↔
      z₀ - z₁ = q - qi ∧ z₁ ^ 2 - (1 - q + qi) * z₁ + qi = 0 := by
  constructor
  · rintro ⟨e, m⟩
    have o : z₁ * (1 - z₀) = qi := by
      linear_combination qi * e - qi * z₁ * (1 - z₀) * m - z₁ * (1 - z₀) * hq
    exact ⟨by linear_combination m - o, by linear_combination -z₁ * m + z₁ * o - o⟩
  · rintro ⟨d, r⟩
    have m : z₀ * (1 - z₁) = q := by linear_combination (1 - z₁) * d - r
    have o : z₁ * (1 - z₀) = qi := by linear_combination -z₁ * d - r
    exact ⟨by linear_combination z₁ * (1 - z₀) * m + q * o + hq, m⟩

/-- The second root `w₁` is the conjugate of `z₁`, and the norm of `z₁` is `q⁻¹`. -/
theorem norm_z₁ (t : z₁ + w₁ = 1 - q + qi)
    (r : z₁ ^ 2 - (1 - q + qi) * z₁ + qi = 0) : z₁ * w₁ = qi := by
  linear_combination z₁ * t - r

/-- The norm of `z₀` is `q`. -/
theorem norm_z₀ (hq : q * qi = 1) (t : z₁ + w₁ = 1 - q + qi)
    (r : z₁ ^ 2 - (1 - q + qi) * z₁ + qi = 0)
    (hz : z₀ - z₁ = q - qi) (hw : w₀ - w₁ = q - qi) : z₀ * w₀ = q := by
  have n := norm_z₁ t r
  linear_combination w₀ * hz + z₁ * hw + n + (q - qi) * hw + (q - qi) * t - 0 * hq

/-- The discriminant of the quadratic, cleared of `q⁻¹`. -/
theorem discriminant (hq : q * qi = 1) (t : z₁ + w₁ = 1 - q + qi) (n : z₁ * w₁ = qi) :
    q ^ 2 * (z₁ - w₁) ^ 2 = (q ^ 2 - 3 * q + 1) * (q ^ 2 + q + 1) := by
  have a : q * (z₁ + w₁) = q - q ^ 2 + 1 := by linear_combination q * t + hq
  linear_combination (q * (z₁ + w₁) + (q - q ^ 2 + 1)) * a - 4 * q ^ 2 * n - 4 * q * hq

/-- At `q = 1` both shapes are roots of `z² - z + 1`: the two regular ideal tetrahedra. -/
theorem shapes_regular (h : Stretched 1 z₀ z₁) :
    z₀ = z₁ ∧ z₁ ^ 2 - z₁ + 1 = 0 := by
  obtain ⟨d, r⟩ := (stretched_iff (mul_one (1 : R))).mp h
  exact ⟨by linear_combination d, by linear_combination r⟩

/-- At a root of `q² - 3q + 1` the shape and its conjugate coincide: the tetrahedra are flat. -/
theorem flat [IsDomain R] (hq : q * qi = 1) (t : z₁ + w₁ = 1 - q + qi) (n : z₁ * w₁ = qi)
    (h : q ^ 2 - 3 * q + 1 = 0) : z₁ = w₁ := by
  have d := discriminant hq t n
  rw [h, zero_mul] at d
  have q0 : q ≠ 0 := left_ne_zero_of_mul_eq_one hq
  exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp
    ((mul_eq_zero.mp d).resolve_left (pow_ne_zero 2 q0)))

end Ring

/-- Over an ordered commutative ring, for `q > 0` with inverse `qi`, the quadratic has negative
discriminant exactly when `q² - 3q + 1 < 0`. -/
theorem discriminant_neg_iff {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : 0 < q) (h : q * qi = 1) :
    (1 - q + qi) ^ 2 - 4 * qi < 0 ↔ q ^ 2 - 3 * q + 1 < 0 := by
  have a : 0 < q ^ 2 := by positivity
  have b : 0 < q ^ 2 + q + 1 := by positivity
  have e : q ^ 2 * ((1 - q + qi) ^ 2 - 4 * qi) = (q ^ 2 + q + 1) * (q ^ 2 - 3 * q + 1) := by
    linear_combination (q * qi + 1 + 2 * q * (1 - q) - 4 * q) * h
  constructor
  · intro o
    exact neg_of_mul_neg_right (e.symm.trans_lt (mul_neg_of_pos_of_neg a o)) b.le
  · intro o
    exact neg_of_mul_neg_right (e.trans_lt (mul_neg_of_pos_of_neg b o)) a.le

end QOU.Core.FigureEightStretchedPair
