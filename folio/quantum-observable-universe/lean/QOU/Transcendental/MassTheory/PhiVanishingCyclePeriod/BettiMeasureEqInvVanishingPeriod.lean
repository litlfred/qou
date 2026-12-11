import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod.NormVanishingPeriodSum

/-!
# `PhiVanishingCyclePeriod`, step 3 of 5: `bettiMeasure_eq_inv_vanishingPeriod`

Split from `QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiVanishingCyclePeriod.lean`.

Archimedean step: T1 bettiMeasure_eq_inv_vanishingPeriod
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiVanishingCyclePeriod

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod
open GaussMassPolarSplit HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.PerLoopMeasureBettiRoute

/-- **The Betti `μ₁` is the inverse total vanishing period** (`g = 4`, Bring). -/
theorem bettiMeasure_eq_inv_vanishingPeriod :
    bettiMeasure (π : ℝ) = 1 / ‖vanishingPeriodSum 4‖ := by
  rw [bettiMeasure_eq, Ring.inverse_eq_inv, ← one_div, norm_vanishingPeriodSum,
    QOU.Archimedean.firstBettiP]
  push_cast; ring_nf

end PhiVanishingCyclePeriod
end QOU.Archimedean
