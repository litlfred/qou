import QOU.Transcendental.Observations.CoulombDipoleResolvent.OneLevel
import Mathlib.MeasureTheory.Integral.Prod

/-!
# The Coulomb dipole resolvent: `spectral_bridge`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 spectral_bridge
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `0 ≤ ln(K + x) − ln K ≤ ln 2 + |ln x|` for `K ≥ 1`. -/
theorem log_add_le {x K : ℝ} (hx : 0 < x) (hK : 1 ≤ K) :
    0 ≤ log (K + x) - log K ∧ log (K + x) - log K ≤ log 2 + |log x| := by
  have hK0 : 0 < K := by linarith
  constructor
  · have := log_le_log hK0 (by linarith : K ≤ K + x); linarith
  · have h1 : log (K + x) ≤ log (K * (1 + x)) := log_le_log (by linarith) (by nlinarith)
    rw [log_mul hK0.ne' (by linarith)] at h1
    have h2 : log (1 + x) ≤ log 2 + |log x| := by
      rcases le_total x 1 with h | h
      · have := log_le_log (by linarith) (by linarith : 1 + x ≤ 2)
        have := abs_nonneg (log x); linarith
      · have := log_le_log (by linarith) (by linarith : 1 + x ≤ 2 * x)
        rw [log_mul two_ne_zero hx.ne'] at this
        have := le_abs_self (log x); linarith
    linarith

/-- **The bridge.** For any measure on the positive energies with finite `∫ x` and `∫ x|ln x|`, the cutoff limit is `∫ x ln x`. A finite list of levels is the case of point masses. -/
theorem spectral_bridge (μ : Measure ℝ) [SFinite μ] (hpos : ∀ᵐ x ∂μ, 0 < x)
    (h1 : Integrable (fun x : ℝ => x) μ) (h2 : Integrable (fun x : ℝ => x * log x) μ) :
    Tendsto (fun K : ℝ => (∫ x, x ∂μ) * log K - ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂μ) atTop
      (𝓝 (∫ x, x * log x ∂μ)) := by
  have h2' : Integrable (fun x : ℝ => x * |log x|) μ := by
    refine h2.abs.congr ?_
    filter_upwards [hpos] with x hx
    rw [abs_mul, abs_of_pos hx]
  have hB : Integrable (fun x : ℝ => x * (log 2 + |log x|)) μ := by
    refine ((h1.mul_const (log 2)).add h2').congr (Eventually.of_forall fun x => ?_)
    simp only [Pi.add_apply]; ring
  have hD : ∀ K : ℝ, 1 ≤ K → Integrable (fun x : ℝ => x * (log (K + x) - log K)) μ := by
    intro K hK
    refine hB.mono' (by apply Measurable.aestronglyMeasurable; fun_prop) ?_
    filter_upwards [hpos] with x hx
    obtain ⟨a, b⟩ := log_add_le hx hK
    rw [Real.norm_of_nonneg (mul_nonneg hx.le a)]
    exact mul_le_mul_of_nonneg_left b hx.le
  -- the remainder tends to zero
  have hlim : Tendsto (fun K : ℝ => ∫ x, x * (log (K + x) - log K) ∂μ) atTop (𝓝 0) := by
    have := tendsto_integral_filter_of_dominated_convergence (μ := μ) (l := atTop)
      (F := fun (K : ℝ) x => x * (log (K + x) - log K)) (f := fun _ => 0)
      (fun x => x * (log 2 + |log x|))
      (Eventually.of_forall fun K => by apply Measurable.aestronglyMeasurable; fun_prop)
      ?_ hB ?_
    · simpa using this
    · filter_upwards [eventually_ge_atTop 1] with K hK
      filter_upwards [hpos] with x hx
      obtain ⟨a, b⟩ := log_add_le hx hK
      rw [Real.norm_of_nonneg (mul_nonneg hx.le a)]
      exact mul_le_mul_of_nonneg_left b hx.le
    · filter_upwards [hpos] with x hx
      have h : Tendsto (fun K : ℝ => log (1 + x / K)) atTop (𝓝 0) := by
        have h0 : Tendsto (fun K : ℝ => 1 + x / K) atTop (𝓝 (1 + 0)) :=
          (tendsto_const_nhds.div_atTop tendsto_id).const_add 1
        have := h0.log (by norm_num)
        simpa using this
      have h' := h.const_mul x
      rw [mul_zero] at h'
      refine h'.congr' ?_
      filter_upwards [eventually_gt_atTop 0] with K hK
      rw [← log_div (by linarith) hK.ne']
      congr 2; field_simp
  have key : ∀ K : ℝ, 1 ≤ K → (∫ x, x ∂μ) * log K - ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂μ
      = ∫ x, x * log x ∂μ - ∫ x, x * (log (K + x) - log K) ∂μ := by
    intro K hK
    have hK0 : 0 ≤ K := by linarith
    have hin : ∀ᵐ x ∂μ, ∫ k in Ioc 0 K, x / (x + k) = x * (log (K + x) - log x) := by
      filter_upwards [hpos] with x hx
      rw [← intervalIntegral.integral_of_le hK0]; exact one_level hx hK0
    have hi3 : Integrable (fun x : ℝ => x * (log (K + x) - log x)) μ := by
      refine (((hD K hK).add (h1.mul_const (log K))).sub h2).congr (Eventually.of_forall fun x => ?_)
      simp only [Pi.add_apply, Pi.sub_apply]; ring
    have hprod : Integrable (Function.uncurry fun (k x : ℝ) => x / (x + k))
        ((volume.restrict (Ioc 0 K)).prod μ) := by
      rw [integrable_prod_iff' (by apply Measurable.aestronglyMeasurable; unfold Function.uncurry; fun_prop)]
      constructor
      · filter_upwards [hpos] with x hx
        have : ContinuousOn (fun k : ℝ => x / (x + k)) (Icc 0 K) := fun k hk => by
          have h0 : x + k ≠ 0 := by linarith [hk.1]
          exact ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption))
        exact (this.integrableOn_Icc).mono_set Ioc_subset_Icc_self
      · refine hi3.congr ?_
        filter_upwards [hpos, hin] with x hx hx'
        rw [← hx']
        refine setIntegral_congr_fun measurableSet_Ioc fun k hk => ?_
        simp only [Function.uncurry]
        rw [Real.norm_of_nonneg (div_nonneg hx.le (by linarith [hk.1]))]
    rw [intervalIntegral.integral_of_le hK0, integral_integral_swap hprod, integral_congr_ae hin,
      ← MeasureTheory.integral_mul_const, ← MeasureTheory.integral_sub (h1.mul_const _) hi3, ← MeasureTheory.integral_sub h2 (hD K hK)]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    simp only; ring
  have := hlim.const_sub (∫ x, x * log x ∂μ)
  rw [sub_zero] at this
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with K hK using (key K hK).symm

end QOU.Observations.CoulombDipoleResolvent
