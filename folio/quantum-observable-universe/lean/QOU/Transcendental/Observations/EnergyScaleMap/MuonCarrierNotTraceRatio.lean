import QOU.Transcendental.Observations.EnergyScaleMap.TraceRatioTendsto

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `muon_carrier_not_trace_ratio`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
section Traces
open QOU.QBeta.E0WeightAllWords
variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

/-- **The muon carrier is not a ratio of framed braid-word traces.** For any words `wμ`, `we`,
    any framing factors continuous at `1` (the electron's non-zero there) and any `V ≠ 0`,
    `fμ · T_{wμ} = (V/ℏ_q²) · fe · T_{we}` fails somewhere on `q > 1`. -/
theorem muon_carrier_not_trace_ratio (wmu : List (Letter α)) (we : List (Letter β))
    (fmu fe : ℝ → ℝ) (hfmu : ContinuousAt fmu 1) (hfe : ContinuousAt fe 1) (hfe1 : fe 1 ≠ 0)
    (V : ℝ) (hV : V ≠ 0) :
    ¬ ∀ q : ℝ, 1 < q → fmu q * traceD q wmu = V / hbarQ q ^ 2 * (fe q * traceD q we) := by
  intro h
  obtain ⟨L, hL⟩ := trace_ratio_tendsto wmu we fmu fe (fun q => V / hbarQ q ^ 2) hfmu hfe hfe1 h
  exact carrier_not_tendsto V L hV hL

end Traces
end QOU.Observations.EnergyScale
