import QOU.Transcendental.MassTheory.CrewPartialTheta.NaturalBoundary.EvenPeriodicIsAsymptoticAt

/-!
# Resurgence of partial theta series: the natural boundary: `analytic_isAsymptoticAt`

A step of `NaturalBoundary`.

Archimedean step: T2 analytic_isAsymptoticAt
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open QOU.MassTheory.McSpiritRolenModularResurgence (IsAsymptoticAt isAsymptoticAt_of_large
  ray_asymptotic)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- An analytic function is asymptotic to its Taylor series. -/
theorem analytic_isAsymptoticAt {E : ℂ → ℂ} (hE : AnalyticAt ℂ E 0) :
    ∃ (φ : PowerSeries ℂ) (C R : ℝ), 0 < R ∧ IsAsymptoticAt E 0 φ ∧
      ∀ n, ‖PowerSeries.coeff n φ‖ ≤ C * R ^ n := by
  obtain ⟨p, hp⟩ := hE
  obtain ⟨r, hr⟩ := hp
  obtain ⟨C, a, -, ha, hC⟩ := p.le_mul_pow_of_radius_pos (hr.r_pos.trans_le hr.r_le)
  refine ⟨PowerSeries.mk fun n => p.coeff n, C, a, ha, isAsymptoticAt_of_large 0 fun k _ => ?_,
    fun n => ?_⟩
  · have h1 := hr.hasFPowerSeriesAt.isBigO_sub_partialSum_pow k
    have h2 : Tendsto (fun t : ℝ => I * (t : ℂ)) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun t : ℝ => I * (t : ℂ) := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    have h3 := h1.comp_tendsto h2
    refine (h3.congr_left fun t => ?_).trans (IsBigO.of_norm_right ?_)
    · simp only [Function.comp_apply, FormalMultilinearSeries.partialSum, ofReal_zero, zero_add]
      congr 1
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [PowerSeries.coeff_mk, FormalMultilinearSeries.apply_eq_pow_smul_coeff, smul_eq_mul,
        mul_comm]
    · refine IsBigO.of_bound 1 (.of_forall fun t => ?_)
      simp
  · rw [PowerSeries.coeff_mk, ← FormalMultilinearSeries.norm_apply_eq_norm_coef]
    exact hC n

end MathlibExt.PartialTheta
