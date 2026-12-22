import QOU.Transcendental.Observations.EnergyScaleMap.RatioUnitFree

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `ratio_tendsto`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial

/-- **A ratio of two functions continuous at `1`, the denominator non-zero there, has a finite
    limit at `1⁺`.** -/
theorem ratio_tendsto (f g R : ℝ → ℝ) (hf : ContinuousAt f 1) (hg : ContinuousAt g 1)
    (hg1 : g 1 ≠ 0) (h : ∀ q : ℝ, 1 < q → f q = R q * g q) :
    Tendsto R (𝓝[>] 1) (𝓝 (f 1 / g 1)) := by
  have hfg : Tendsto (fun q => f q / g q) (𝓝[>] 1) (𝓝 (f 1 / g 1)) :=
    ((hf.div hg hg1).tendsto).mono_left nhdsWithin_le_nhds
  have hne : ∀ᶠ q in 𝓝[>] (1 : ℝ), g q ≠ 0 :=
    (hg.eventually_ne hg1).filter_mono nhdsWithin_le_nhds
  refine hfg.congr' ?_
  filter_upwards [hne, self_mem_nhdsWithin] with q hq hq1
  rw [h q hq1]
  field_simp

end QOU.Observations.EnergyScale
