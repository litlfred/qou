import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `LiWangRegulatorPeriods`, step 29 of 51: `exists_primitive`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 exists_primitive
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric

/-- A primitive on a disc. -/
theorem exists_primitive {f : ℂ → ℂ} {c : ℂ} {r : ℝ} (hf : DifferentiableOn ℂ f (ball c r)) :
    ∃ F : ℂ → ℂ, ∀ z ∈ ball c r, HasDerivAt F (f z) z := hf.isExactOn_ball

end QOU.MassTheory.LiWangRegulatorPeriods
