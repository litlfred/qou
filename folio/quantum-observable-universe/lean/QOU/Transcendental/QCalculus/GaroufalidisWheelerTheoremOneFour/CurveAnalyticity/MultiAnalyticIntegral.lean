/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticSum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.integral`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.integral`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

/-- integrals with a parameter -/
theorem MultiAnalytic.integral {α : Type*} [MeasurableSpace α] {μ : Measure α} {F : E → α → ℂ} {b : α → ℝ}
    (h : ∀ᶠ y in 𝓝 x, ∀ a, CurveAnalytic (fun y => F y a) y) (hm : ∀ᶠ y in 𝓝 x, AEStronglyMeasurable (F y) μ)
    (hb : ∀ᶠ y in 𝓝 x, ∀ a, ‖F y a‖ ≤ b a) (hi : Integrable b μ) : MultiAnalytic (fun y => ∫ a, F y a ∂μ) x := by
  filter_upwards [(h.and (hm.and hb)).eventually_nhds] with y hy
  constructor
  · exact continuousAt_of_dominated (hy.mono fun _ h => h.2.1) (hy.mono fun _ h => Eventually.of_forall h.2.2) hi
      (Eventually.of_forall fun a => (hy.self_of_nhds.1 a).1)
  · intro u s hu hs
    obtain ⟨r, hr, hU⟩ := eventually_nhds_iff_ball.1 (((show Tendsto u (𝓝 s) (𝓝 y) from hs ▸ hu.continuousAt).eventually hy).and
      hu.eventually_analyticAt)
    refine differentiableAt_integral_of_dominated hr (F := fun s a => F (u s) a) (fun z hz => (hU z hz).1.2.1) (fun a z hz => ?_)
      (fun z hz => (hU z hz).1.2.2) hi
    exact (((hU z hz).1.1 a).2 u z (hU z hz).2 rfl).differentiableWithinAt

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
