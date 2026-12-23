import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF

/-!
# TimeSlots, step 2 of 10: `hasDerivAt_σ`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 hasDerivAt_σ
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

/-- The clock of the `j`-th slot. -/
def σ (n j : ℕ) (θ : ℝ) : ℝ := ∫ x in (0 : ℝ)..θ, b n j (cexp (x * I))

theorem hasDerivAt_σ (n j : ℕ) (θ : ℝ) : HasDerivAt (σ n j) (b n j (cexp (θ * I))) θ := by
  have h : Continuous fun x : ℝ => b n j (cexp (x * I)) :=
    (contDiff_b n j).continuous.comp (by fun_prop)
  exact intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable _ _)
    (h.stronglyMeasurableAtFilter _ _) h.continuousAt

end MathlibExt.TimeSlots

end
