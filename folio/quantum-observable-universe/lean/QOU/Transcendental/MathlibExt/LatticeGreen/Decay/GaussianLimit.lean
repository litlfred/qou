import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.IntegrableQuad

/-!
# The Gaussian limit of the heat kernel

In coordinates in which the quadratic form of the walk is a sum of squares (`Walk.Frame`), the heat
kernel obeys an exponential bound in both regimes of time (`Frame.exists_bound`), and its rescaled
integrand tends to a Gaussian in `L¹` (`tendsto_resc`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

/-- **The rescaled integrand tends to the Gaussian in `L¹`.** -/
theorem tendsto_resc [DecidableEq ι] (W : Walk ℝ ι) {s : ℝ} (hs : 0 < s) :
    Tendsto (fun r : ℝ => ∫ u, |W.resc s r u - exp (-(s / 2 * W.quad u))|) atTop (𝓝 0) := by
  obtain ⟨c, hc, h⟩ := W.symb_lower
  obtain ⟨hi, -⟩ := integral_gauss (ι := ι) (mul_pos hs hc)
  -- the limit integrand obeys the same bound
  have hb := W.abs_resc_le hs h
  have hlim (u : ι → ℝ) : Tendsto (fun r : ℝ => W.resc s r u) atTop
      (𝓝 (exp (-(s / 2 * W.quad u)))) := by
    have h1 : Tendsto (fun r : ℝ => exp (-(s * (r ^ 2 * W.symb (r⁻¹ • u))))) atTop
        (𝓝 (exp (-(s * (W.quad u / 2))))) :=
      (continuous_exp.tendsto _).comp ((W.tendsto_symb u).const_mul s).neg
    rw [show s / 2 * W.quad u = s * (W.quad u / 2) by ring]
    refine h1.congr' ?_
    filter_upwards [eventually_ge_atTop (max 1 ‖u‖)] with r hr
    have hr1 : 1 ≤ r := (le_max_left _ _).trans hr
    have hr0 : 0 < r := by linarith
    have hz : r⁻¹ • u ∈ zone ι := fun i _ => by
      have h2 : |r⁻¹ * u i| ≤ 1 := by
        rw [abs_mul, abs_of_pos (inv_pos.2 hr0), inv_mul_le_iff₀ hr0, mul_one]
        exact (norm_le_pi_norm u i).trans ((le_max_right _ _).trans hr)
      have h3 := abs_le.1 h2
      have h4 := one_le_pi_div_two
      exact ⟨by simp only [Pi.smul_apply, smul_eq_mul]; linarith [h3.1],
        by simp only [Pi.smul_apply, smul_eq_mul]; linarith [h3.2]⟩
    rw [resc, Set.indicator_of_mem hz]; congr 2; ring
  have hb' (u : ι → ℝ) : exp (-(s / 2 * W.quad u)) ≤ exp (-(s * c * sq u)) :=
    le_of_tendsto (hlim u) ((eventually_gt_atTop 0).mono fun r hr =>
      (le_abs_self _).trans (hb r hr u))
  have hm (r : ℝ) : Measurable (W.resc s r) :=
    (Measurable.indicator (by fun_prop) measurableSet_zone).comp (measurable_const_smul _)
  have := tendsto_integral_filter_of_dominated_convergence (μ := volume) (l := atTop)
    (F := fun r u => |W.resc s r u - exp (-(s / 2 * W.quad u))|) (f := fun _ => (0 : ℝ))
    (fun u => 2 * exp (-(s * c * sq u)))
    (Eventually.of_forall fun r => 
      (((hm r).sub (Continuous.measurable (by fun_prop))).norm).aestronglyMeasurable)
    ((eventually_gt_atTop 0).mono fun r hr => ae_of_all _ fun u => by
      rw [norm_eq_abs, abs_abs]
      refine (abs_sub _ _).trans ?_
      rw [abs_of_pos (exp_pos (-(s / 2 * W.quad u)))]
      linarith [hb r hr u, hb' u])
    (hi.const_mul 2)
    (ae_of_all _ fun u => by
      have := ((hlim u).sub_const (exp (-(s / 2 * W.quad u)))).abs
      simpa using this)
  simpa using this

end Walk

end LatticeWalk.Decay
