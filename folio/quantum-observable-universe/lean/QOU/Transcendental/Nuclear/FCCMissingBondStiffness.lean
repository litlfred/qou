import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Nuclear.FCCMissingBondStiffness

/-!
# FCCMissingBondStiffness: the archimedean step

The algebraic part lives in `QOU.Nuclear.FCCMissingBondStiffness`: the shadow jets, the
per-axis coefficients for any `CircleMean`, the six-axis sums, the closed-form stiffness and
the Wulff integer sums, over a commutative ring. This file keeps what needs the real place:
the mean over a great circle, `(1/2π) ∫₀^{2π} (a₀ + a₂ cos² θ + a₄ cos⁴ θ) dθ`, is a
`CircleMean`, i.e. its moments are `1`, `1/2`, `3/8` (`circle_quartic_integral`).

Archimedean step: T3 circle_quartic_integral
-/

namespace QOU.Nuclear.FCCMissingBondStiffness

open Real intervalIntegral

/-- `∫₀^{2π} cos² = π`. -/
theorem integral_cos_sq_two_pi : ∫ x in (0 : ℝ)..(2 * π), cos x ^ 2 = π := by
  rw [integral_cos_sq]; simp

/-- `∫₀^{2π} cos⁴ = 3π/4`, cleared: `4 ∫ cos⁴ = 3π`. -/
theorem integral_cos_four_two_pi : 4 * ∫ x in (0 : ℝ)..(2 * π), cos x ^ 4 = 3 * π := by
  have h := integral_cos_pow (a := 0) (b := 2 * π) (n := 2)
  norm_num at h
  rw [h]; ring

/-- **The circle integral of an even quartic in `cos`**, cleared of denominators:
`8 ∫₀^{2π} (a₀ + a₂ cos² + a₄ cos⁴) = 2π (8a₀ + 4a₂ + 3a₄)`. -/
theorem circle_quartic_integral (a₀ a₂ a₄ : ℝ) :
    8 * ∫ x in (0 : ℝ)..(2 * π), (a₀ + a₂ * cos x ^ 2 + a₄ * cos x ^ 4)
      = 2 * π * (8 * a₀ + 4 * a₂ + 3 * a₄) := by
  have i2 : IntervalIntegrable (fun x => a₂ * cos x ^ 2) MeasureTheory.volume 0 (2 * π) :=
    (by fun_prop : Continuous fun x => a₂ * cos x ^ 2).intervalIntegrable _ _
  have i4 : IntervalIntegrable (fun x => a₄ * cos x ^ 4) MeasureTheory.volume 0 (2 * π) :=
    (by fun_prop : Continuous fun x => a₄ * cos x ^ 4).intervalIntegrable _ _
  have i0 : IntervalIntegrable (fun _ : ℝ => a₀) MeasureTheory.volume 0 (2 * π) :=
    _root_.intervalIntegrable_const
  rw [integral_add (i0.add i2) i4, integral_add i0 i2, integral_const_mul, integral_const_mul,
    integral_const, integral_cos_sq_two_pi]
  have h4 := integral_cos_four_two_pi
  simp only [sub_zero, smul_eq_mul]
  linear_combination 2 * a₄ * h4

/-- The real circle mean: `J (a₀, a₂, a₄) = (1/2π) ∫₀^{2π} (a₀ + a₂ cos² + a₄ cos⁴)`. -/
noncomputable def realCircleMean : CircleMean ℝ where
  J a₀ a₂ a₄ := (∫ x in (0 : ℝ)..(2 * π), (a₀ + a₂ * cos x ^ 2 + a₄ * cos x ^ 4)) / (2 * π)
  law a₀ a₂ a₄ := by
    have h := circle_quartic_integral a₀ a₂ a₄
    have hπ : (2 * π) ≠ 0 := by positivity
    rw [mul_div_assoc', div_eq_iff hπ]
    linear_combination h

end QOU.Nuclear.FCCMissingBondStiffness
