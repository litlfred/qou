import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsSpec

/-!
# `LiWangRegulatorPeriods`, step 37 of 51: `turns_log`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 turns_log
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- Two logarithms of one number differ by a multiple of `2πi`. -/
theorem turns_log {a b x : ℂ} (h0 : x ≠ 0) (h : exp a = x) (h' : exp b = x) : a - b = turns (a - b) *
    (2 * Real.pi * I) := by
  refine turns_spec ?_; rw [exp_sub, h, h', div_self h0]

end QOU.MassTheory.LiWangRegulatorPeriods
