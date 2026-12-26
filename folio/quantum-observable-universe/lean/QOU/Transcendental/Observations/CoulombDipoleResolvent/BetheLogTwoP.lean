import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChange
import QOU.Transcendental.Observations.CoulombDipoleResolvent.RatPIntegral
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffLimit

/-!
# The Coulomb dipole resolvent: `bethe_log_twoP`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 bethe_log_twoP
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- **The Bethe logarithm of 2p from the radial equations.** The S and D channels of the 2p gradient are summed with the weights `1/3` and `2/3`; the 1s level, below 2p, is taken out of the integral and enters through `ln(K − 3p²) − ln(3p²)`, which is its principal value. The factor `p/18` is `1/3` of the ratio of `‖u‖⁻² = 4p⁵/3` to the 2s normaliser `8p⁴`. No unit of energy is needed: the first moment of 2p is zero. -/
theorem bethe_log_twoP {p : ℝ} (hp : 0 < p) :
    Tendsto (fun K : ℝ => -(p / 18) * ((∫ k in (0:ℝ)..K, sumTwoP p (√(p ^ 2 + k)))
        - 512 / (243 * p) * (log (K - 3 * p ^ 2) - log (3 * p ^ 2)))) atTop
      (𝓝 (256 / 2187 * log 2 - 2992 / 25515 + 1 / 9 * ∑' n : ℕ, ∫ z in (0:ℝ)..1, gTwoP n z)) := by
  obtain ⟨hI, hS⟩ := integral_gTwoP
  rw [hS.tsum_eq]
  set T := ∫ z in (0:ℝ)..1, ∑' n, gTwoP n z with hT
  have hII : IntervalIntegrable (fun z => ∑' n, gTwoP n z) volume 0 1 :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 hI
  set F : ℝ → ℝ := fun K => -(p / 18) * ((∫ k in (0:ℝ)..K, sumTwoP p (√(p ^ 2 + k)))
        - 512 / (243 * p) * (log (K - 3 * p ^ 2) - log (3 * p ^ 2))) with hF
  set G : ℝ → ℝ := fun ε => log (1 / ε ^ 2 - 1)
      + 1 / 9 * ((∫ z in ε..1, ratP z) - ∫ z in ε..1, ∑' n, gTwoP n z)
      - 256 / 2187 * (log (p ^ 2 * (1 / ε ^ 2 - 1) - 3 * p ^ 2) - log (3 * p ^ 2)) with hG
  have hp2 : p ^ 2 ≠ 0 := by positivity
  have key := cutoff_limit (L := 256 / 2187 * log 2 - 2992 / 25515 + 1 / 9 * T)
    (Φ := fun K => log (K / p ^ 2) - F K) (G := G) hp (fun ε h0 h1 => ?_) ?_
  · refine key.congr fun K => ?_
    ring
  · have h := sumTwoP_integral hp h0 h1
    simp only [hF, hG]
    rw [← h, mul_div_cancel_left₀ _ hp2]
    field_simp
    ring
  · have t0 : Tendsto (fun ε : ℝ => -log (1 - ε ^ 2) - 1 / 9 * (256 / 243 * (log (2 * ε + 1) + log (1 + ε))
        + 128 / 81 * ((1 / 2) - (1 + ε)⁻¹) - 4180 / 27 * ((1 / 2) ^ 2 - (1 + ε)⁻¹ ^ 2)
        + 15368 / 27 * ((1 / 2) ^ 3 - (1 + ε)⁻¹ ^ 3) - 2804 / 3 * ((1 / 2) ^ 4 - (1 + ε)⁻¹ ^ 4)
        + 3968 / 5 * ((1 / 2) ^ 5 - (1 + ε)⁻¹ ^ 5) - 336 * ((1 / 2) ^ 6 - (1 + ε)⁻¹ ^ 6)
        + 384 / 7 * ((1 / 2) ^ 7 - (1 + ε)⁻¹ ^ 7)) + 256 / 2187 * log (1 - 4 * ε ^ 2)
        + 256 / 2187 * log 2) (𝓝[>] 0) (𝓝 (256 / 2187 * log 2 - 2992 / 25515)) := by
      have : ContinuousAt (fun ε : ℝ => -log (1 - ε ^ 2) - 1 / 9 * (256 / 243 * (log (2 * ε + 1) + log (1 + ε))
        + 128 / 81 * ((1 / 2) - (1 + ε)⁻¹) - 4180 / 27 * ((1 / 2) ^ 2 - (1 + ε)⁻¹ ^ 2)
        + 15368 / 27 * ((1 / 2) ^ 3 - (1 + ε)⁻¹ ^ 3) - 2804 / 3 * ((1 / 2) ^ 4 - (1 + ε)⁻¹ ^ 4)
        + 3968 / 5 * ((1 / 2) ^ 5 - (1 + ε)⁻¹ ^ 5) - 336 * ((1 / 2) ^ 6 - (1 + ε)⁻¹ ^ 6)
        + 384 / 7 * ((1 / 2) ^ 7 - (1 + ε)⁻¹ ^ 7)) + 256 / 2187 * log (1 - 4 * ε ^ 2)
        + 256 / 2187 * log 2) 0 := by
        fun_prop (disch := norm_num)
      refine (this.tendsto.mono_left nhdsWithin_le_nhds).trans (le_of_eq ?_)
      congr 1
      norm_num
      ring
    have t1 : Tendsto (fun ε => ∫ z in ε..1, ∑' n, gTwoP n z) (𝓝[>] 0) (𝓝 T) := by
      have hc := intervalIntegral.continuousOn_primitive_interval_left
        (((intervalIntegrable_iff' ).1 hII))
      have := (hc 0 left_mem_uIcc).tendsto
      refine this.mono_left (nhdsWithin_le_of_mem ?_)
      rw [uIcc_of_le zero_le_one]
      exact Icc_mem_nhdsGT zero_lt_one
    refine (t0.add (t1.const_mul (1 / 9))).congr' ?_
    filter_upwards [Ioo_mem_nhdsGT (by norm_num : (0:ℝ) < 1 / 2)] with ε hε
    have h0 : 0 < ε := hε.1
    have h1 : ε < 1 := by linarith [hε.2]
    have hsq : ε ^ 2 < 1 / 4 := by nlinarith [hε.2]
    have l1 : log (1 / ε ^ 2 - 1) = log (1 - ε ^ 2) - 2 * log ε := by
      rw [show 1 / ε ^ 2 - 1 = (1 - ε ^ 2) / ε ^ 2 by field_simp,
        Real.log_div (by linarith) (by positivity), Real.log_pow]
      push_cast; ring
    have l2 : log (p ^ 2 * (1 / ε ^ 2 - 1) - 3 * p ^ 2) - log (3 * p ^ 2)
        = log (1 - 4 * ε ^ 2) - 2 * log ε - log 3 := by
      rw [show p ^ 2 * (1 / ε ^ 2 - 1) - 3 * p ^ 2 = p ^ 2 * ((1 - 4 * ε ^ 2) / ε ^ 2) by
          field_simp; ring,
        Real.log_mul hp2 (div_pos (by linarith) (by positivity)).ne',
        Real.log_div (by linarith) (by positivity), Real.log_mul (by norm_num) hp2, Real.log_pow ε]
      push_cast; ring
    simp only [hG]
    rw [integral_ratP h0 h1, l1, l2]
    ring

end QOU.Observations.CoulombDipoleResolvent
