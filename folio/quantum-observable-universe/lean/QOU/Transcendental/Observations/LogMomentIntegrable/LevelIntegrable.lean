import QOU.Transcendental.Observations.LogMomentIntegrable.LevelBound

/-!
# LogMomentIntegrable: `level_integrable`

One archimedean statement of `QOU.Transcendental.Observations.LogMomentIntegrable`.

Archimedean step: T2 level_integrable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.LogMomentIntegrable

open Real MeasureTheory Set Filter Topology
open QOU.Observations.CoulombDipoleResolvent

variable {μ : Measure ℝ} [IsFiniteMeasure μ]

theorem level_integrable (hpos : ∀ᵐ x ∂μ, 0 < x) {K : ℝ} (hK : 0 ≤ K) :
    Integrable (fun x : ℝ => x * (log (K + x) - log x)) μ := by
  refine (integrable_const K).mono' (by apply Measurable.aestronglyMeasurable; fun_prop) ?_
  filter_upwards [hpos] with x hx
  obtain ⟨a, b⟩ := level_bound hx hK
  rwa [Real.norm_of_nonneg a]

end QOU.Transcendental.Observations.LogMomentIntegrable
