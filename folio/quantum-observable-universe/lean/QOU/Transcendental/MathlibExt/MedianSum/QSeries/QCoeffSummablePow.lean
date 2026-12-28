import QOU.Transcendental.MathlibExt.MedianSum.QSeries.NormQexp

/-!
# The mean of the two ray integrals of a `q`-series: `QCoeff.summable_pow`

A step of `QSeries`.

Archimedean step: T2 QCoeff.summable_pow
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem QCoeff.summable_pow {c : ℕ → ℂ} (hc : QCoeff c) (s : ℝ) {y : ℝ} (hy : 0 < y) :
    Summable fun n : ℕ => ‖c n * (n : ℂ) ^ (-(s : ℂ))‖ * Real.exp (-(2 * Real.pi * y * n)) := by
  have h1 := (isLittleO_rpow_exp_pos_mul_atTop (-s) (show 0 < Real.pi * y by
      positivity)).isBigO.comp_tendsto
    tendsto_natCast_atTop_atTop
  refine summable_of_isBigO_nat (hc.summable (y / 2) (by positivity)) ?_
  have h2 : (fun n : ℕ => ‖(n : ℂ) ^ (-(s : ℂ))‖) =O[atTop] fun n : ℕ =>
      Real.exp (Real.pi * y * n) := by
    refine Asymptotics.IsBigO.trans (.of_bound 1 (.of_forall fun n => ?_)) h1
    have := norm_cpow_real_le (n : ℂ) (-s)
    rw [ofReal_neg, norm_natCast] at this
    simp only [Function.comp, norm_norm, one_mul]
    exact this.trans (le_abs_self _)
  have h3 := ((Asymptotics.isBigO_refl (fun n : ℕ => ‖c n‖) atTop).mul h2).mul
    (Asymptotics.isBigO_refl (fun n : ℕ => Real.exp (-(2 * Real.pi * y * n))) atTop)
  refine (h3.congr (fun n => by rw [norm_mul]) fun n => ?_)
  rw [mul_assoc, ← Real.exp_add]; congr 2; ring

end MathlibExt.MedianSum
