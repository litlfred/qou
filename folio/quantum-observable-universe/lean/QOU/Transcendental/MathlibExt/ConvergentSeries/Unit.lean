import QOU.Transcendental.MathlibExt.ConvergentSeries.Separate

/-!
# A convergent power series with nonzero constant term is a unit on a smaller disc

Archimedean step: T3 `exists_isUnit`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries Filter Topology

/-- Restriction to a smaller disc. -/
def res {r r' : ℝ} (hr : 0 ≤ r) (hr' : 0 ≤ r') (h : r' ≤ r) : Conv r hr →ₐ[ℂ] Conv r' hr' := Subalgebra.inclusion fun _ hp =>
  Summable.of_nonneg_of_le (fun _ => by positivity) (fun n => mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hr' h n) (norm_nonneg _)) hp

/-- The value near `0` is an analytic function. -/
theorem analyticAt_ev {r : ℝ} (hr : 0 < r) (p : Conv r hr.le) : AnalyticAt ℂ (fun κ => ∑' n, coeff n p.1 * κ ^ n) 0 := by
  obtain ⟨P, -, hP⟩ := hasFPowerSeriesAt_ev hr p
  exact ⟨P, hP⟩

theorem exists_isUnit {r : ℝ} (hr : 0 < r) (p : Conv r hr.le) (h0 : coeff 0 p.1 ≠ 0) : ∃ (r' : ℝ) (hr' : 0 < r') (h : r' ≤ r),
    IsUnit (res hr.le hr'.le h p) := by
  have hf := analyticAt_ev hr p
  have hf0 : (∑' n, coeff n p.1 * (0 : ℂ) ^ n) ≠ 0 := by
    rwa [tsum_eq_single 0 fun n hn => by rw [zero_pow hn, mul_zero], pow_zero, mul_one]
  obtain ⟨Q, ρ, hQ⟩ := hf.inv hf0
  obtain ⟨r1, hr1, hr1'⟩ := ENNReal.lt_iff_exists_nnreal_btwn.1 hQ.r_pos
  have hr1p : (0 : ℝ) < r1 := by exact_mod_cast hr1
  have hsum : Summable fun n => ‖Q.coeff n‖ * (r1 : ℝ) ^ n := by
    refine (Q.summable_norm_mul_pow (hr1'.trans_le hQ.r_le)).congr fun n => ?_
    rw [FormalMultilinearSeries.norm_apply_eq_norm_coef]
  refine ⟨min r r1, lt_min hr hr1p, min_le_left _ _, ?_⟩
  set t := min r (r1 : ℝ)
  have ht : 0 < t := lt_min hr hr1p
  let q : Conv t ht.le := ⟨mk fun n => Q.coeff n, by
    change Summable fun n => ‖coeff n (mk fun n => Q.coeff n)‖ * t ^ n
    simp only [coeff_mk]
    exact hsum.of_nonneg_of_le (fun n => by positivity) fun n =>
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht.le (min_le_right _ _) n) (norm_nonneg _)⟩
  refine isUnit_of_mul_eq_one _ q (sub_eq_zero.1 (eq_zero_of_frequently ht _ (Eventually.frequently ?_)))
  have h1 : ∀ᶠ κ in 𝓝 (0 : ℂ), (∑' n, coeff n p.1 * κ ^ n) ≠ 0 := hf.continuousAt.eventually_ne hf0
  filter_upwards [nhdsWithin_le_nhds h1, nhdsWithin_le_nhds (EMetric.ball_mem_nhds (0 : ℂ) hQ.r_pos)] with κ h2 h3 hκ
  have h4 : ev ht.le hκ q = (∑' n, coeff n p.1 * κ ^ n)⁻¹ := ev_eq hκ q (by
    have h5 := hQ.hasSum h3
    rw [zero_add] at h5
    refine h5.congr_fun fun n => ?_
    change coeff n (mk fun n => Q.coeff n) * _ = _
    rw [coeff_mk, FormalMultilinearSeries.apply_eq_pow_smul_coeff, smul_eq_mul, mul_comm])
  rw [map_sub, map_mul, map_one, h4]
  change (∑' n, coeff n p.1 * κ ^ n) * _ - 1 = 0
  rw [mul_inv_cancel₀ h2, sub_self]

end ConvergentSeries
