/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.OptionELevelAcceptanceTest
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# Intermediate-Value Interior-Root Companion for `OptionELevelAcceptanceTest` (`ℝ` Companion)

Proves `brackets_forces_interior_root`, `continuous_traceCurve`, and `option_E_rejected_of_brackets`
behind `QOU/Transcendental/` (`epic qou-dk7p`).

-- Ref: [leitner2026] docs/audits/2026-09-05-qbeta-functional-decision-options.md §3, Option E
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta

/-- **Bracketing forces an interior root.** -/
theorem brackets_forces_interior_root {f : ℝ → ℝ} {a b T : ℝ} (hab : a < b)
    (hf : ContinuousOn f (Set.Icc a b)) (hlo : f a < T) (hhi : T < f b) :
    ∃ c ∈ Set.Ioo a b, f c = T := by
  have hsub := intermediate_value_Ioo hab.le hf
  have hmem : T ∈ Set.Ioo (f a) (f b) := ⟨hlo, hhi⟩
  obtain ⟨c, hc, hfc⟩ := hsub hmem
  exact ⟨c, hc, hfc⟩

theorem continuous_traceCurve (A B C : ℝ) : Continuous (traceCurve A B C) := by
  unfold traceCurve
  fun_prop

/-- **Capstone.** Bracketing the target across the two admissible parameters forces an interior
root on `Set.Ioo a b` and excludes both endpoints. -/
theorem option_E_rejected_of_brackets {A B C a b T : ℝ} (hab : a < b)
    (hlo : traceCurve A B C a < T) (hhi : T < traceCurve A B C b) :
    (∃ c ∈ Set.Ioo a b, traceCurve A B C c = T) ∧
      traceCurve A B C a ≠ T ∧ traceCurve A B C b ≠ T := by
  refine ⟨brackets_forces_interior_root hab ?_ hlo hhi,
    endpoints_not_roots_of_brackets hlo hhi⟩
  exact (continuous_traceCurve A B C).continuousOn

end QOU.QBeta
