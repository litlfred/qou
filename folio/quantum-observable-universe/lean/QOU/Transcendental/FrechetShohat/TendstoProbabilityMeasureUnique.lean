import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import QOU.Transcendental.FrechetShohat.HasStieltjesMomentsSchwinger
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 8 of 9: `tendsto_probabilityMeasure_unique`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_probabilityMeasure_unique
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

/-! ## Uniqueness of weak limits (PROVED — the determinate-limit
uniqueness step of Fréchet–Shohat that existing Mathlib does supply) -/

/-- **Weak limits of probability measures on `ℝ` are unique.** Two weak
limits of the same net integrate every bounded continuous function
identically (`tendsto_nhds_unique` in `ℝ`), hence coincide by
`ext_of_forall_integral_eq_of_IsFiniteMeasure`.

TODO upstream: `Mathlib.MeasureTheory.Measure.ProbabilityMeasure` — a
`T2Space (ProbabilityMeasure ℝ)` instance would subsume this. -/
theorem tendsto_probabilityMeasure_unique {ι : Type*} {L : Filter ι} [L.NeBot]
    {μs : ι → ProbabilityMeasure ℝ} {μ ν : ProbabilityMeasure ℝ}
    (hμ : Tendsto μs L (𝓝 μ)) (hν : Tendsto μs L (𝓝 ν)) : μ = ν := by
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  exact tendsto_nhds_unique
    (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp hμ f)
    (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp hν f)

end QOU.MathlibExt.FrechetShohat
