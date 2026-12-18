import QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods.PhiEquationBouquet4
import QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods
import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods.PhiEquationK33
import QOU.MassTheory.BringS4LegendreFamily
import QOU.Core.BringCycleSumCusps

/-!
# `BringS4FamilyVanishingPeriods`, step 3 of 3: `phi_equation_doubledTriangle`

Split from `QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BringS4FamilyVanishingPeriods.lean`, which holds step 1.

Archimedean step: T3 phi_equation_doubledTriangle
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BringS4FamilyVanishingPeriods
open PhiVanishingCyclePeriod HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.BringMaximalDegeneration QOU.MassTheory.BringS4LegendreFamily
open BringDegenerationVanishingPeriods
variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- On the doubled triangle (the double-transposition cusp). -/
theorem phi_equation_doubledTriangle (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum doubledTriangle‖) = leadingCoeff t :=
  phi_equation_s4_cusp doubledTriangle _ (Or.inl rfl) doubledTriangle_bridge t ht

end BringS4FamilyVanishingPeriods
end QOU.Archimedean
