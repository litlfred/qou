import QOU.Transcendental.QCalculus.FiveTwoResurgence.PochLe
import QOU.Transcendental.QCalculus.FiveTwoResurgence.PeakLe
import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs

/-!
# The terms of the series of the mirror image

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 mirror_term
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

open MathlibExt.FigureEightGrowth in
/-- The `m`-th term of the series is at most `e^{P/y} e^{−my}` with `P` the largest exponent. -/
theorem mirror_term {p : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1 < p) {y : ℝ} (y0 : 0 < y) (m : ℕ) :
    ‖(1 : ℂ) ^ m * resCoef 2 (Real.exp (-y) : ℂ) 1 m‖ ≤
      Real.exp ((-(3 * Real.log p) ^ 2 + 3 * (reLi 0 - reLi (-(3 * Real.log p)))) / y) * Real.exp (-y) ^ m := by
  have pos : ∀ j : ℕ, 0 < 1 - Real.exp (-y) ^ (j + 1) := fun j =>
    sub_pos.2 (pow_lt_one₀ (Real.exp_pos _).le (Real.exp_lt_one_iff.2 (by linarith)) j.succ_ne_zero)
  have e1 : (1 : ℂ) ^ m * resCoef 2 (Real.exp (-y) : ℂ) 1 m =
      (((∏ j ∈ Finset.range m, Real.exp (-y) ^ ((j + 1) * 2)) * ((∏ j ∈ Finset.range m, (1 - Real.exp (-y) ^ (j + 1)))⁻¹) ^ 3 : ℝ) : ℂ) := by
    rw [resCoef, one_pow, one_mul, ← Finset.prod_inv_distrib, ← Finset.prod_pow, ← Finset.prod_mul_distrib, ofReal_prod]
    refine Finset.prod_congr rfl fun j _ => ?_
    push_cast; rw [mul_one, div_eq_mul_inv, inv_pow]; ring
  have e2 : ∏ j ∈ Finset.range m, Real.exp (-y) ^ ((j + 1) * 2) = Real.exp (-(y * m) ^ 2 / y) * Real.exp (-y) ^ m := by
    have e3 : ∀ m : ℕ, ∏ j ∈ Finset.range m, Real.exp (-y) ^ ((j + 1) * 2) = Real.exp (-y) ^ (m * (m + 1)) := fun m => by
      induction m with
      | zero => simp
      | succ n ih => rw [Finset.prod_range_succ, ih, ← pow_add]; congr 1; ring
    rw [e3 m, ← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add]
    congr 1; push_cast; field_simp; ring
  have b3 := pow_le_pow_left₀ (inv_nonneg.2 (Finset.prod_nonneg fun j (_ : j ∈ Finset.range m) => (pos j).le)) (poch_le y0 m) 3
  rw [e1, norm_real, Real.norm_of_nonneg (by
    have := inv_nonneg.2 (Finset.prod_nonneg fun j (_ : j ∈ Finset.range m) => (pos j).le); positivity), e2]
  calc _ ≤ Real.exp (-(y * m) ^ 2 / y) * Real.exp (-y) ^ m * Real.exp ((reLi 0 - reLi (-(y * m))) / y) ^ 3 := by gcongr
    _ = Real.exp ((-(y * m) ^ 2 + 3 * (reLi 0 - reLi (-(y * m)))) / y) * Real.exp (-y) ^ m := by
        rw [mul_right_comm, ← Real.exp_nat_mul, ← Real.exp_add]; congr 2; push_cast; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (div_le_div_of_nonneg_right
        (peak_le hp p1 (mul_nonneg y0.le (Nat.cast_nonneg m))) y0.le)) (by positivity)

end QOU.QCalculus.FiveTwoResurgence
