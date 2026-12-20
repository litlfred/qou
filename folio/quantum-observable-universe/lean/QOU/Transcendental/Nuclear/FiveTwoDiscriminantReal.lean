/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.FiveTwoDiscriminant
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.Complex.Basic

/-!
# Unit-Circle Root of the GGM `5₂` Deformed Discriminant (Archimedean Companion)

Applies the intermediate value theorem to `Q` on `(-2, -1)` and lifts the root `u` to the unit
circle via `onCircle u = ⟨u / 2, √(1 - u² / 4)⟩`, proving `exists_unit_circle_disc_zero`
(`epic qou-dk7p`).

Archimedean step: T3 Q_continuous. The other statements are one per module in the `FiveTwoDiscriminantReal/` chain; import `QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal.ExistsUnitCircleDiscZero` for all of them.
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.FiveTwoDiscriminant

theorem Q_continuous : Continuous Q := by
  unfold Q; fun_prop

/-- **`Q` has a real root in `(−2,−1)`.** -/
theorem exists_root_Q : ∃ u : ℝ, u ∈ Set.Ioo (-2 : ℝ) (-1) ∧ Q u = 0 := by
  have hmem : (0 : ℝ) ∈ Set.Ioo (Q (-1)) (Q (-2)) := by
    rw [Q_neg_one, Q_neg_two]; constructor <;> norm_num
  obtain ⟨u, hu, hqu⟩ :=
    intermediate_value_Ioo' (by norm_num : (-2 : ℝ) ≤ -1) Q_continuous.continuousOn hmem
  exact ⟨u, hu, hqu⟩

/-- The unit-circle point with `x + 1/x = u`. -/
noncomputable def onCircle (u : ℝ) : ℂ := ⟨u / 2, Real.sqrt (1 - u ^ 2 / 4)⟩

end QOU.QBeta.FiveTwoDiscriminant
