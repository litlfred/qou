import QOU.Transcendental.Observations.EnergyScaleMap.CarrierNotTendsto

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `trace_ratio_tendsto`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial
section Traces
open QOU.QBeta.E0WeightAllWords
variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

/-- **A framed trace ratio has a finite limit at `1⁺`.** For braid words `wX` (on `α`-strands)
    and `we` (on `β`-strands) and framing factors `fX`, `fe` continuous at `1` with
    `fe 1 ≠ 0`: if `fX · T_{wX} = R · fe · T_{we}` on `q > 1`, then `R` has a finite limit. -/
theorem trace_ratio_tendsto (wX : List (Letter α)) (we : List (Letter β)) (fX fe R : ℝ → ℝ)
    (hfX : ContinuousAt fX 1) (hfe : ContinuousAt fe 1) (hfe1 : fe 1 ≠ 0)
    (h : ∀ q : ℝ, 1 < q → fX q * traceD q wX = R q * (fe q * traceD q we)) :
    ∃ L, Tendsto R (𝓝[>] 1) (𝓝 L) := by
  have hT1 : traceD 1 we ≠ 0 := by
    rw [traceD_one]
    exact_mod_cast (trClassical_pos (wordPerm we)).ne'
  exact ⟨_, ratio_tendsto (fun q => fX q * traceD q wX) (fun q => fe q * traceD q we) R
    (hfX.mul (traceD_continuousAt_one wX)) (hfe.mul (traceD_continuousAt_one we))
    (mul_ne_zero hfe1 hT1) h⟩

end Traces
end QOU.Observations.EnergyScale
