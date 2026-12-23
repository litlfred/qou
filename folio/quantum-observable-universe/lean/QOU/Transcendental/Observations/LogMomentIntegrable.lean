import QOU.Transcendental.Observations.CoulombDipoleResolvent.SpectralBridge

/-!
# The logarithmic moment is finite when the cutoff limit exists

`μ` is a finite measure on the positive energies with finite first moment. If
`(∫ x dμ) ln K − ∫₀^K ∫ x/(x + k) dμ dk` converges as `K → ∞`, then `∫ x |ln x| dμ` is finite
(`integrable_mul_log`). So for the 1s dipole the finiteness of the Bethe logarithm is a consequence of
the explicit resolvent and is not an assumption on the state.

Archimedean step: T2 integrable_mul_log
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.LogMomentIntegrable

open Real MeasureTheory Set Filter Topology
open QOU.Observations.CoulombDipoleResolvent

/-- `x ln((K + x)/x)` lies between `0` and `K`. -/
theorem level_bound {x K : ℝ} (hx : 0 < x) (hK : 0 ≤ K) :
    0 ≤ x * (log (K + x) - log x) ∧ x * (log (K + x) - log x) ≤ K := by
  rw [← log_div (by linarith) hx.ne']
  have h1 : (K + x) / x = 1 + K / x := by field_simp; ring
  have h0 : 0 ≤ K / x := by positivity
  rw [h1]
  refine ⟨mul_nonneg hx.le (log_nonneg (by linarith)), ?_⟩
  have h2 := log_le_sub_one_of_pos (show 0 < 1 + K / x by linarith)
  calc x * log (1 + K / x) ≤ x * (K / x) := mul_le_mul_of_nonneg_left (by linarith) hx.le
    _ = K := by field_simp

variable {μ : Measure ℝ} [IsFiniteMeasure μ]

theorem level_integrable (hpos : ∀ᵐ x ∂μ, 0 < x) {K : ℝ} (hK : 0 ≤ K) :
    Integrable (fun x : ℝ => x * (log (K + x) - log x)) μ := by
  refine (integrable_const K).mono' (by apply Measurable.aestronglyMeasurable; fun_prop) ?_
  filter_upwards [hpos] with x hx
  obtain ⟨a, b⟩ := level_bound hx hK
  rwa [Real.norm_of_nonneg a]

/-- The photon integral up to `K`, exchanged with the sum over states. -/
theorem integral_cutoff (hpos : ∀ᵐ x ∂μ, 0 < x) {K : ℝ} (hK0 : 0 ≤ K) :
    ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂μ = ∫ x, x * (log (K + x) - log x) ∂μ := by
  have hin : ∀ᵐ x ∂μ, ∫ k in Ioc 0 K, x / (x + k) = x * (log (K + x) - log x) := by
    filter_upwards [hpos] with x hx
    rw [← intervalIntegral.integral_of_le hK0]; exact one_level hx hK0
  have hprod : Integrable (Function.uncurry fun (k x : ℝ) => x / (x + k))
      ((volume.restrict (Ioc 0 K)).prod μ) := by
    rw [integrable_prod_iff'
      (by apply Measurable.aestronglyMeasurable; unfold Function.uncurry; fun_prop)]
    constructor
    · filter_upwards [hpos] with x hx
      have : ContinuousOn (fun k : ℝ => x / (x + k)) (Icc 0 K) := fun k hk => by
        have h0 : x + k ≠ 0 := by linarith [hk.1]
        exact ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption))
      exact (this.integrableOn_Icc).mono_set Ioc_subset_Icc_self
    · refine (level_integrable hpos hK0).congr ?_
      filter_upwards [hpos, hin] with x hx hx'
      rw [← hx']
      refine setIntegral_congr_fun measurableSet_Ioc fun k hk => ?_
      simp only [Function.uncurry]
      rw [Real.norm_of_nonneg (div_nonneg hx.le (by linarith [hk.1]))]
  rw [intervalIntegral.integral_of_le hK0, integral_integral_swap hprod, integral_congr_ae hin]

/-- **Finiteness of the logarithmic moment.** -/
theorem integrable_mul_log (hpos : ∀ᵐ x ∂μ, 0 < x) (h1 : Integrable (fun x : ℝ => x) μ) {L : ℝ}
    (hL : Tendsto (fun K : ℝ => (∫ x, x ∂μ) * log K - ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂μ)
      atTop (𝓝 L)) : Integrable (fun x : ℝ => x * log x) μ := by
  let G : ℕ → ℝ → ℝ := fun n x => x * log ((n : ℝ) + 1) - x * (log ((n : ℝ) + 1 + x) - log x) + 1
  have hGi : ∀ n, Integrable (G n) μ := fun n =>
    ((h1.mul_const _).sub (level_integrable hpos (by positivity))).add (integrable_const 1)
  have hGm : ∀ n, Measurable (G n) := fun n => by fun_prop
  have hG0 : ∀ n, ∀ᵐ x ∂μ, 0 ≤ G n x := by
    intro n
    filter_upwards [hpos] with x hx
    have hn : (0:ℝ) ≤ n := n.cast_nonneg
    have a := (level_bound hx zero_le_one).2
    have b : log ((n : ℝ) + 1 + x) ≤ log ((n : ℝ) + 1) + log (1 + x) := by
      rw [← log_mul (by positivity) (by positivity)]
      exact log_le_log (by positivity) (by nlinarith)
    have c := mul_le_mul_of_nonneg_left b hx.le
    simp only [G]; nlinarith
  have hlim : ∀ᵐ x ∂μ, Tendsto (fun n => ENNReal.ofReal (G n x)) atTop
      (𝓝 (ENNReal.ofReal (x * log x + 1))) := by
    filter_upwards [hpos] with x hx
    have h : Tendsto (fun n : ℕ => log (1 + x / ((n : ℝ) + 1))) atTop (𝓝 0) := by
      have h0 : Tendsto (fun n : ℕ => 1 + x / ((n : ℝ) + 1)) atTop (𝓝 (1 + 0)) :=
        (tendsto_const_nhds.div_atTop
          (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop)).const_add 1
      have := h0.log (by norm_num)
      simpa using this
    have h' := (h.const_mul x).const_sub (x * log x + 1)
    rw [mul_zero, sub_zero] at h'
    refine (ENNReal.continuous_ofReal.tendsto _).comp (h'.congr fun n => ?_)
    have hn : (0:ℝ) < (n : ℝ) + 1 := by positivity
    have e : 1 + x / ((n : ℝ) + 1) = ((n : ℝ) + 1 + x) / ((n : ℝ) + 1) := by field_simp
    rw [e, log_div (by positivity) hn.ne']
    simp only [G]; ring
  have hint : ∀ n, ∫ x, G n x ∂μ = ((∫ x, x ∂μ) * log ((n : ℝ) + 1)
      - ∫ k in (0:ℝ)..((n : ℝ) + 1), ∫ x, x / (x + k) ∂μ) + μ.real univ := by
    intro n
    have hn : (0:ℝ) ≤ (n : ℝ) + 1 := by positivity
    rw [integral_cutoff hpos hn, ← integral_mul_const,
      ← integral_sub (h1.mul_const _) (level_integrable hpos hn),
      show μ.real univ = ∫ _, (1:ℝ) ∂μ by simp,
      ← integral_add (f := fun x => x * log ((n : ℝ) + 1) - x * (log ((n : ℝ) + 1 + x) - log x))
        ((h1.mul_const _).sub (level_integrable hpos hn)) (integrable_const 1)]
  have hbd : Tendsto (fun n => ENNReal.ofReal (∫ x, G n x ∂μ)) atTop
      (𝓝 (ENNReal.ofReal (L + μ.real univ))) := by
    simp only [hint]
    exact (ENNReal.continuous_ofReal.tendsto _).comp ((hL.comp
      (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop)).add_const _)
  have hfat : ∫⁻ x, ENNReal.ofReal (x * log x + 1) ∂μ ≤ ENNReal.ofReal (L + μ.real univ) := by
    calc _ = ∫⁻ x, liminf (fun n => ENNReal.ofReal (G n x)) atTop ∂μ :=
          lintegral_congr_ae (hlim.mono fun x hx => hx.liminf_eq.symm)
      _ ≤ liminf (fun n => ∫⁻ x, ENNReal.ofReal (G n x) ∂μ) atTop :=
          lintegral_liminf_le fun n => (hGm n).ennreal_ofReal
      _ = liminf (fun n => ENNReal.ofReal (∫ x, G n x ∂μ)) atTop := by
          congr 1; funext n
          exact (ofReal_integral_eq_lintegral_ofReal (hGi n) (hG0 n)).symm
      _ = _ := hbd.liminf_eq
  have hI : Integrable (fun x : ℝ => x * log x + 1) μ := by
    refine ⟨by apply Measurable.aestronglyMeasurable; fun_prop, ?_⟩
    rw [hasFiniteIntegral_iff_ofReal]
    · exact hfat.trans_lt ENNReal.ofReal_lt_top
    · filter_upwards [hpos] with x hx
      have a := (level_bound hx zero_le_one).2
      have b := mul_nonneg hx.le (log_nonneg (show (1:ℝ) ≤ 1 + x by linarith))
      simp only [Pi.zero_apply]; nlinarith
  refine (hI.sub (integrable_const 1)).congr (Eventually.of_forall fun x => ?_)
  simp

end QOU.Transcendental.Observations.LogMomentIntegrable
