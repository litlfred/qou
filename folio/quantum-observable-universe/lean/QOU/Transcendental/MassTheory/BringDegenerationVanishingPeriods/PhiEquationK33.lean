import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods.PhiEquationIffArithGenus
import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod
import QOU.MassTheory.BringMaximalDegeneration
import QOU.Core.BringCycleCount

/-!
# `BringDegenerationVanishingPeriods`, step 4 of 4: `phi_equation_k33`

Split from `QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BringDegenerationVanishingPeriods.lean`, which holds step 1.

Archimedean step: T3 phi_equation_k33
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

/-- The equation holds on `K₃,₃` (an example graph, not claimed to be Bring's reduction). -/
theorem phi_equation_k33 (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum k33‖) = leadingCoeff t :=
  (phi_equation_iff_arithGenus k33 k33_isTotallyDegenerate (by rw [k33_b1]; norm_num) t ht).mpr
    k33_arithGenus

end BringDegenerationVanishingPeriods
end QOU.Archimedean
