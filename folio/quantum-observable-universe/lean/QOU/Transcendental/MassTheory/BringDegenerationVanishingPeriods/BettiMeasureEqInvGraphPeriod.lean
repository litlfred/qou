import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod
import QOU.MassTheory.BringMaximalDegeneration
import QOU.Core.BringCycleCount

/-!
# `BringDegenerationVanishingPeriods`, step 2 of 4: `bettiMeasure_eq_inv_graphPeriod`

Split from `QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BringDegenerationVanishingPeriods.lean`, which holds step 1.

Archimedean step: T2 bettiMeasure_eq_inv_graphPeriod
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BringDegenerationVanishingPeriods
open Complex Real
open PhiVanishingCyclePeriod HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.PerLoopMeasureBettiRoute
open QOU.MassTheory.BringMaximalDegeneration
variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- **The tiling Betti route and the graph agree.** `μ₁ = 1/(π · b₁(surface))` equals
`1/‖graphPeriodSum Γ‖` for every totally degenerate stable graph of Bring's genus. -/
theorem bettiMeasure_eq_inv_graphPeriod (Γ : StableGraph V H) (hT : Γ.IsTotallyDegenerate)
    (hg : Γ.arithGenus = bringGenus) :
    bettiMeasure (π : ℝ) = 1 / ‖graphPeriodSum Γ‖ := by
  rw [show graphPeriodSum Γ = vanishingPeriodSum 4 from graphCycleSum_bring gmPeriod Γ hT hg]
  exact bettiMeasure_eq_inv_vanishingPeriod

end BringDegenerationVanishingPeriods
end QOU.Archimedean
