import QOU.Transcendental.Observations.E0ScaleChart.FramedTraceContinuousAt

/-!
# `E0ScaleChart`, step 2 of 9: `trace_chart_ne_e0`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 trace_chart_ne_e0
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity
section Trace
variable {β : Type*} [Fintype β] [DecidableEq β]

/-- **No framed-trace electron weight makes `Λ = E₀ = m_e/(q(q−1))`.** -/
theorem trace_chart_ne_e0 {me : ℝ} {Λ : ℝ → ℝ} (fe : ℝ → ℝ) (hfe : ContinuousAt fe 1)
    (hfe1 : fe 1 ≠ 0) (we : List (Letter β))
    [h : CalibratedLinearChart me (fun q => fe q * traceD q we) Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0Weight q :=
  scale_ne_of_regular_electron (h := h) e0Weight (fun _ hq => e0Weight_ne hq)
    e0Weight_continuousAt e0Weight_one (framedTrace_continuousAt fe hfe we)
    (framedTrace_one_ne fe hfe1 we)

end Trace
end QOU.Transcendental.Observations.E0ScaleChart
