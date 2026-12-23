import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.PuncturedPreconnected
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `LiWangRegulatorPeriods`, step 32 of 51: `punctured_const`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 punctured_const
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric

/-- A function with derivative zero on a punctured disc is constant there. -/
theorem punctured_const {G : ℂ → ℂ} {c : ℂ} {r : ℝ} (h : ∀ z ∈ ball c r \ {c}, HasDerivAt G 0 z) :
    ∃ C, ∀ z ∈ ball c r \ {c}, G z = C := by
  have o : IsOpen (ball c r \ {c}) := isOpen_ball.sdiff isClosed_singleton
  exact o.exists_is_const_of_deriv_eq_zero (punctured_preconnected c r)
    (fun z hz => (h z hz).differentiableAt.differentiableWithinAt) fun z hz => (h z hz).deriv

end QOU.MassTheory.LiWangRegulatorPeriods
