import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsEq

/-!
# `LiWangRegulatorPeriods`, step 18 of 51: `turns_spec`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 turns_spec
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- `a = 2πi` times that integer, when `exp a = 1`. -/
theorem turns_spec {a : ℂ} (h : exp a = 1) : a = turns a * (2 * Real.pi * I) := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 h
  rw [turns_eq hn]; exact hn

end QOU.MassTheory.LiWangRegulatorPeriods
