import QOU.Transcendental.Observations.EnergyScaleMap.MuonCarrierNotTraceRatio

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `E0_not_trace_ratio`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
section Traces
open QOU.QBeta.E0WeightAllWords
variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

/-- **`E₀/m_e = 1/(q(q − 1))` is not a ratio of framed braid-word traces.** -/
theorem E0_not_trace_ratio (wX : List (Letter α)) (we : List (Letter β))
    (fX fe : ℝ → ℝ) (hfX : ContinuousAt fX 1) (hfe : ContinuousAt fe 1) (hfe1 : fe 1 ≠ 0) :
    ¬ ∀ q : ℝ, 1 < q → fX q * traceD q wX = 1 / (q * (q - 1)) * (fe q * traceD q we) := by
  intro h
  obtain ⟨L, hL⟩ := trace_ratio_tendsto wX we fX fe (fun q => 1 / (q * (q - 1))) hfX hfe hfe1 h
  refine not_tendsto_of_pole (fun q => 1 / (q * (q - 1))) (fun q => 1 / q) 1 le_rfl 1 L
    one_ne_zero ?_ (fun q hq => ?_) hL
  · have : ContinuousAt (fun q : ℝ => 1 / q) 1 := continuousAt_const.div continuousAt_id one_ne_zero
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (1 : ℝ)))
  · have hq0 : q ≠ 0 := by positivity
    have hq1 : q - 1 ≠ 0 := sub_ne_zero.2 (ne_of_gt hq)
    field_simp

end Traces
end QOU.Observations.EnergyScale
