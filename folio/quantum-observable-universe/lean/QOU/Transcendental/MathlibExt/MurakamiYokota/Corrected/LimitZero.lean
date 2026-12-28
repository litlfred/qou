import QOU.Transcendental.MathlibExt.MurakamiYokota.Corrected.NormNegReal

/-!
# The theorem of Murakami and Yokota, corrected for real parameters: `limit_zero`

A step of `Corrected`.

Archimedean step: T3 limit_zero
-/

set_option autoImplicit false

open Filter Topology MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- At `u = 0` the limit is the volume of the figure-eight knot complement over `2π`. -/
theorem limit_zero : Tendsto (fun N : ℕ => Real.log ‖coloredJones41
      (Complex.exp (2 * Real.pi * Complex.I / N)) N‖ / N) atTop
        (𝓝 (QOU.Knot.FigureEightVolume.VOL_4_1 / (2 * Real.pi))) := by
  have h := QOU.Knot.FigureEightVolume.tendsto_log_kashaev_vol.div_const (2 * Real.pi)
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have h1 := coloredJones41_eq_realJones 0 hN
  have h2 : realJones 0 N = QOU.Knot.FigureEightVolume.kashaev N := by
    rw [QOU.Knot.FigureEightVolume.kashaev_eq_sum, realJones]
    refine Finset.sum_congr rfl fun k hk => ?_
    clear hk
    rw [QOU.Knot.FigureEightVolume.kashaevProd]
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Finset.prod_range_succ, Finset.prod_Icc_succ_top (by omega), ih, fac]
      push_cast; simp
  have h3 : (-(2 * Real.pi * ((0 : ℝ) : ℂ) * Complex.I) + 2 * Real.pi * Complex.I) =
      2 * Real.pi * Complex.I := by simp
  rw [h3, h2] at h1
  rw [h1, Complex.norm_real, Real.norm_eq_abs, Real.log_abs]
  have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  have := Real.pi_ne_zero
  field_simp

end MathlibExt.MurakamiYokota
