import QOU.Transcendental.Observations.LogMomentIntegrable.IntegralCutoff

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

variable {μ : Measure ℝ} [IsFiniteMeasure μ]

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
