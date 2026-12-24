import QOU.Transcendental.BraidsAndKnots.NonSelfIntersectionDivergence.SquareIntegral

/-!
# The closest-pair integral diverges

Archimedean step: closest_pair_integral_tendsto_atTop (the limit as the separation decreases to `h`)
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots

open MeasureTheory Set Filter

/-- The closest-pair integral diverges as the closest separation `d` decreases to `h`.
`r2 d s t` is the squared separation of the two arcs at parameters `(s, t)`
measured from the closest pair; hypothesis (C) is `hC2`. -/
theorem closest_pair_integral_tendsto_atTop {k C ρ h : ℝ} (hk : 0 < k) (hC : 0 < C)
    (hρ : 0 < ρ) (hh : 0 < h) (r2 : ℝ → ℝ × ℝ → ℝ)
    (hcont : ∀ d, h < d → ContinuousOn (r2 d) (Icc 0 ρ ×ˢ Icc 0 ρ))
    (hlow : ∀ d, h < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ, d ^ 2 ≤ r2 d p)
    (hupp : ∀ d, h < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ,
      r2 d p ≤ d ^ 2 + C * (p.1 ^ 2 + p.2 ^ 2)) :
    Tendsto (fun d => ∫ p in Icc 0 ρ ×ˢ Icc 0 ρ, k / (r2 d p - h ^ 2))
      (nhdsWithin h (Ioi h)) atTop := by
  have hε : Tendsto (fun d : ℝ => d ^ 2 - h ^ 2) (nhdsWithin h (Ioi h))
      (nhdsWithin 0 (Ioi 0)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun d : ℝ => d ^ 2 - h ^ 2 := by fun_prop
      simpa using (this.tendsto h).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with d hd
      have : h < d := hd
      exact mem_Ioi.2 (by nlinarith)
  have hlog : Tendsto (fun ε : ℝ => k / (4 * C) * Real.log ((ε + 2 * C * ρ ^ 2) / ε))
      (nhdsWithin 0 (Ioi 0)) atTop := by
    refine Tendsto.const_mul_atTop (by positivity) (Real.tendsto_log_atTop.comp ?_)
    refine tendsto_atTop_mono' _ (f₁ := fun ε : ℝ => 2 * C * ρ ^ 2 * ε⁻¹) ?_
      (tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity))
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have : (0 : ℝ) < ε := hε
    rw [← div_eq_mul_inv]
    gcongr
    linarith
  refine tendsto_atTop_mono' _ ?_ (hlog.comp hε)
  filter_upwards [self_mem_nhdsWithin] with d hd
  have hd : h < d := hd
  have hε : 0 < d ^ 2 - h ^ 2 := by nlinarith
  have hcpt : IsCompact (Icc 0 ρ ×ˢ Icc 0 ρ : Set (ℝ × ℝ)) := isCompact_Icc.prod isCompact_Icc
  refine (log_le_square_integral hk hC hρ hε).trans ?_
  refine setIntegral_mono_on ?_ ?_ (measurableSet_Icc.prod measurableSet_Icc) fun p hp => ?_
  · refine (Continuous.continuousOn ?_).integrableOn_compact hcpt
    exact continuous_const.div (by fun_prop) fun p =>
      (by positivity : 0 < d ^ 2 - h ^ 2 + C * (p.1 ^ 2 + p.2 ^ 2)).ne'
  · refine ContinuousOn.integrableOn_compact hcpt ?_
    exact continuousOn_const.div ((hcont d hd).sub continuousOn_const) fun p hp =>
      (by linarith [hlow d hd p hp] : 0 < r2 d p - h ^ 2).ne'
  · exact div_le_div_of_nonneg_left hk.le (by linarith [hlow d hd p hp])
      (by linarith [hupp d hd p hp])

end QOU.BraidsAndKnots
