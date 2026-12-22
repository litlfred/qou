import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.FormalGroups.GmPeriod.InvEightPiEq
import QOU.Transcendental.MassTheory.GaussMassPolarSplit
import QOU.MassTheory.PerLoopMeasureBettiRoute
import QOU.MassTheory.EmPerLoopMeasureConditional
import QOU.Core.PhiShareIffCount
import QOU.Core.PeriodPhaseAlgebra

/-!
# `PhiVanishingCyclePeriod`, step 1 of 5: `gmPeriod_eq`

Split from `QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiVanishingCyclePeriod.lean`.

Archimedean step: T1 gmPeriod_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiVanishingCyclePeriod

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod
open GaussMassPolarSplit HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.PerLoopMeasureBettiRoute

/-- The `G_m` period `∮_{|q|=1} dq/q`. -/
noncomputable def gmPeriod : ℂ := ∮ z in C(0, 1), z⁻¹

theorem gmPeriod_eq : gmPeriod = 2 * π * I := gm_period

end PhiVanishingCyclePeriod
end QOU.Archimedean
