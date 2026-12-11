import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.MassTheory.BringS4LegendreFamily
import QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods.PhiEquationS4Cusp

/-!
# `phi_equation_bouquet4`

One link of `QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods`:
Vanishing periods at the cusps of the `S₄` family through Bring's curve.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 phi_equation_bouquet4
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BringS4FamilyVanishingPeriods

open PhiVanishingCyclePeriod HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.BringMaximalDegeneration QOU.MassTheory.BringS4LegendreFamily
open BringDegenerationVanishingPeriods

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- On the bouquet of four loops (the 3-cycle cusps). -/
theorem phi_equation_bouquet4 (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum bouquet4‖) = leadingCoeff t :=
  phi_equation_s4_cusp bouquet4 _ (Or.inr (Or.inl rfl)) bouquet4_bridge t ht

end BringS4FamilyVanishingPeriods
end QOU.Archimedean
