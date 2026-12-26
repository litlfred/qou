import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.BranchEq

/-!
# `LiWangRegulatorPeriods`, step 38 of 51: `turns_locally`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 turns_locally
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- That multiple is locally constant for continuous logarithms. -/
theorem turns_locally {X : Type*} [TopologicalSpace X] {a b m : X → ℂ} {y : X} (ha : ContinuousAt a y) (hb :
    ContinuousAt b y)
    (h0 : ∀ᶠ x in 𝓝 y, m x ≠ 0) (h : ∀ᶠ x in 𝓝 y, exp (a x) = m x) (h' : ∀ᶠ x in 𝓝 y, exp (b x) = m x) :
    ∀ᶠ x in 𝓝 y, turns (a x - b x) = turns (a y - b y) := by
  have hc : ContinuousAt (fun x => a x - b x) y := ha.sub hb
  have h1 : ∀ᶠ x in 𝓝 y, exp (a x - b x) = 1 := by
    filter_upwards [h0, h, h'] with x h0 h1 h2; rw [exp_sub, h1, h2, div_self h0]
  have := branch_eq (f := fun _ => 1) hc continuousAt_const h1
  filter_upwards [this] with x hx
  rw [hx, div_self one_ne_zero, log_one, add_zero]

end QOU.MassTheory.LiWangRegulatorPeriods
