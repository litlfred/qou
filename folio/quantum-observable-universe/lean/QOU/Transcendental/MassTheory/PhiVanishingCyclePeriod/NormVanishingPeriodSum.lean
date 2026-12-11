import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod.GmPeriodEq

/-!
# `PhiVanishingCyclePeriod`, step 2 of 5: `norm_vanishingPeriodSum`

Split from `QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiVanishingCyclePeriod.lean`.

Archimedean step: T1 norm_vanishingPeriodSum
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiVanishingCyclePeriod

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod
open GaussMassPolarSplit HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.PerLoopMeasureBettiRoute

/-- The total period of `g` vanishing cycles, each a `G_m` loop. -/
noncomputable def vanishingPeriodSum (g : ℕ) : ℂ := ∑ _j : Fin g, gmPeriod

/-- **Total vanishing period = `π · b₁`.** -/
theorem norm_vanishingPeriodSum (g : ℕ) :
    ‖vanishingPeriodSum g‖ = π * QOU.Archimedean.firstBettiP (g : ℝ) := by
  have h : (gmPeriod : ℂ) = ((2 * π : ℝ) : ℂ) * I := by rw [gmPeriod_eq]; push_cast; ring
  unfold vanishingPeriodSum
  rw [h, QOU.Archimedean.PhiKohnoNormalisation.norm_sum_const_real_mul_I, abs_of_pos (by positivity), QOU.Archimedean.firstBettiP]
  ring

end PhiVanishingCyclePeriod
end QOU.Archimedean
