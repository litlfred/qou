import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The deuteron deficit on the ruled bond `V³` is fourth order in `h`

Write `h = q − q⁻¹` and `x = h²`. Let `t₁ = tr₃(V³)` with `V³ = (σ₀σ₁⁻¹)³` the
Borromean core, and `t₄ = tr₄((σ₁σ₂⁻¹)³(σ₀σ₁⁻¹)³)` the two-bond word, both
normalised Markov traces in convention D. The deuteron ratio is
`r₂ = t₄ / t₁`.

## What is proved here (`0` `ℝ` imports — `[CommRing R]`, `[Field F]`, and strict ordered fields)

* `one_sub_ratio_cleared`: over any `[CommRing R]`, the `(4 + x)`-cleared difference
  `t₁_cleared − t₄_cleared = x²(1+x)(3+x)`.
* `one_sub_ratio` & `one_sub_ratio_q`: `1 − r₂ = x²(1+x)(3+x) / (4 + x − 3x² − x³)` over any field.
* `ratio_deficit_bounds`: over any strict linearly ordered field `K`, for `0 < x ≤ 1/4`, the rational
  deficit `y = x²(1+x)(3+x)/(4+x−3x²−x³)` and its reciprocal excess `y/(1−y)` satisfy
  `(3/4)·x² ≤ y` and `y/(1−y) ≤ (11/10)·x²` (`0 < 1 − y`).

(The `Real.log` specialisation `log_drop_bounds` / `deuteron_log_drop_bounds` lives in
`QOU.Transcendental.Nuclear.DeuteronBondDropReal`.)
-/

namespace QOU.Nuclear.DeuteronBondDrop

/-- **Denominator-free `[CommRing R]` deficit**: clearing `4 + x` in `t₁` and `t₄` yields
`t₁_cleared − t₄_cleared = x²(1 + x)(3 + x)`, fourth order in `h`. -/
theorem one_sub_ratio_cleared {R : Type*} [CommRing R] (x t1Cleared t4Cleared : R)
    (ht1 : t1Cleared = 4 + x - x ^ 2 * (3 + x))
    (ht4 : t4Cleared = 4 + x - x ^ 2 * (3 + x) * (2 + x)) :
    t1Cleared - t4Cleared = x ^ 2 * (1 + x) * (3 + x) := by
  rw [ht1, ht4]
  ring

/-- Algebraic core: with the trace values `t₁`, `t₄` in closed form, the deficit
`1 − t₄/t₁` is exactly `x²(1+x)(3+x)/(4+x−3x²−x³)`, i.e. fourth order in `h`. -/
theorem one_sub_ratio {F : Type*} [CommRing F] (x t1 t4 : F)
    (hd : IsUnit (4 + x)) (hd1 : IsUnit (4 + x - 3 * x ^ 2 - x ^ 3))
    (ht1 : t1 = 1 - x ^ 2 * (3 + x) * Ring.inverse (4 + x))
    (ht4 : t4 = 1 - x ^ 2 * (3 + x) * (2 + x) * Ring.inverse (4 + x)) :
    1 - t4 * Ring.inverse t1 =
      x ^ 2 * (1 + x) * (3 + x) * Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3) := by
  have e4 := Ring.mul_inverse_cancel _ hd
  have eD := Ring.mul_inverse_cancel _ hd1
  have ht1' : t1 = (4 + x - 3 * x ^ 2 - x ^ 3) * Ring.inverse (4 + x) := by
    rw [ht1]; linear_combination -e4
  have hu : IsUnit t1 := by rw [ht1']; exact hd1.mul hd.ringInverse
  have et := Ring.mul_inverse_cancel _ hu
  · linear_combination (-Ring.inverse (4 + x)*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1*(x + 4)*(x^4 + 5*x^3 + 6*x^2 - x - 4)) * ht1
      + (-Ring.inverse t1) * ht4 + (x^5*Ring.inverse (4 + x)*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1 + 8*x^4*Ring.inverse (4 + x)*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1 - x^4*Ring.inverse (4 + x)*Ring.inverse t1
      + x^4*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3) + 19*x^3*Ring.inverse (4
      + x)*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1 - 5*x^3*Ring.inverse (4
      + x)*Ring.inverse t1 + 4*x^3*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3)
      + 12*x^2*Ring.inverse (4 + x)*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1 - 6*x^2*Ring.inverse (4 + x)*Ring.inverse t1
      + 3*x^2*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3) + Ring.inverse t1 - 1) * e4
      + (-Ring.inverse (4 + x)*(x + 4)*(t1*x^4*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1 + 4*t1*x^3*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1 + 3*t1*x^2*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3)*Ring.inverse t1 + x^4*Ring.inverse (4
      + x)*Ring.inverse t1 - x^4*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3) + 5*x^3*Ring.inverse (4
      + x)*Ring.inverse t1 - 4*x^3*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3)
      + 6*x^2*Ring.inverse (4 + x)*Ring.inverse t1 - 3*x^2*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3) - Ring.inverse t1 + 1)) * eD + (-Ring.inverse (4
      + x)*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3)*(x + 4)*(x^3
      + 3*x^2 - x - 4)*(x^4*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3) + 4*x^3*Ring.inverse (4
      + x - 3 * x ^ 2 - x ^ 3) + 3*x^2*Ring.inverse (4 + x - 3 * x ^ 2 - x ^ 3) - 1)) * et

/-- `one_sub_ratio` at `x = h²`, `h = q − q⁻¹`, for a unit `q`. -/
theorem one_sub_ratio_q {F : Type*} [CommRing F] (q : Fˣ) (t1 t4 : F)
    (hd : IsUnit (4 + ((q : F) - ↑q⁻¹) ^ 2))
    (hd1 : IsUnit (4 + ((q : F) - ↑q⁻¹) ^ 2 - 3 * (((q : F) - ↑q⁻¹) ^ 2) ^ 2 -
      (((q : F) - ↑q⁻¹) ^ 2) ^ 3))
    (ht1 : t1 = 1 - (((q : F) - ↑q⁻¹) ^ 2) ^ 2 * (3 + ((q : F) - ↑q⁻¹) ^ 2) *
      Ring.inverse (4 + ((q : F) - ↑q⁻¹) ^ 2))
    (ht4 : t4 = 1 - (((q : F) - ↑q⁻¹) ^ 2) ^ 2 * (3 + ((q : F) - ↑q⁻¹) ^ 2) *
      (2 + ((q : F) - ↑q⁻¹) ^ 2) * Ring.inverse (4 + ((q : F) - ↑q⁻¹) ^ 2)) :
    1 - t4 * Ring.inverse t1 = (((q : F) - ↑q⁻¹) ^ 2) ^ 2 * (1 + ((q : F) - ↑q⁻¹) ^ 2) *
      (3 + ((q : F) - ↑q⁻¹) ^ 2) * Ring.inverse (4 + ((q : F) - ↑q⁻¹) ^ 2 -
        3 * (((q : F) - ↑q⁻¹) ^ 2) ^ 2 - (((q : F) - ↑q⁻¹) ^ 2) ^ 3) :=
  one_sub_ratio _ t1 t4 hd hd1 ht1 ht4

/-- **Ordered-ring rational secant bounds (`0` `Real.log`), denominators cleared:** over any
strict linearly ordered commutative ring `K`, for `0 < x` with `4x ≤ 1`, the denominator
`D = 4 + x − 3x² − x³` and numerator `N = D − x²(1+x)(3+x)` are strictly positive,
`(3/4)·x² ≤ x²(1+x)(3+x)/D` (as `3x²·D ≤ 4·x²(1+x)(3+x)`), and
`x²(1+x)(3+x)/N ≤ (11/10)·x²` (as `10·x²(1+x)(3+x) ≤ 11x²·N`). -/
theorem ratio_deficit_bounds {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (x : K) (hx0 : 0 < x) (hx1 : 4 * x ≤ 1) :
    0 < 4 + x - 3 * x ^ 2 - x ^ 3 ∧
      0 < (4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x) ∧
      3 * x ^ 2 * (4 + x - 3 * x ^ 2 - x ^ 3) ≤ 4 * (x ^ 2 * (1 + x) * (3 + x)) ∧
      10 * (x ^ 2 * (1 + x) * (3 + x)) ≤
        11 * x ^ 2 * ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) := by
  have hx2 : 4 * x ^ 2 ≤ x := by nlinarith
  have hx3 : 16 * x ^ 3 ≤ x := by nlinarith
  have hD : 0 < 4 + x - 3 * x ^ 2 - x ^ 3 := by nlinarith
  have hDN : 0 < (4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x) := by
    nlinarith [pow_pos hx0 4]
  have hquart : 11 * x ^ 4 + 55 * x ^ 3 + 76 * x ^ 2 + 29 * x - 14 ≤ 0 := by
    have hx4 : 64 * x ^ 4 ≤ x := by nlinarith
    nlinarith
  refine ⟨hD, hDN, ?_, ?_⟩
  · nlinarith [pow_pos hx0 2, pow_pos hx0 3, pow_pos hx0 5]
  · nlinarith [mul_nonneg (sq_nonneg x) (neg_nonneg.mpr hquart)]

end QOU.Nuclear.DeuteronBondDrop
