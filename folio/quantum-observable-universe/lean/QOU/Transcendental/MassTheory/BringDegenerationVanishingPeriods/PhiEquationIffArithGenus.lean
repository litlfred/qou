import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods.BettiMeasureEqInvGraphPeriod
import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod
import QOU.MassTheory.BringMaximalDegeneration
import QOU.Core.BringCycleCount

/-!
# `BringDegenerationVanishingPeriods`, step 3 of 4: `phi_equation_iff_arithGenus`

Split from `QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BringDegenerationVanishingPeriods.lean`, which holds step 1.

Archimedean step: T3 phi_equation_iff_arithGenus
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

/-- **Φ equation ⇔ the graph has Bring's genus.** For a totally degenerate stable graph with at
least one cycle, `channelCount · (1/‖graphPeriodSum Γ‖) = a₀` iff `arithGenus Γ = g(Bring)`.
An equation about the vanishing-cycle reading of `μ₁`; not the class `GermPeriodShare`. -/
theorem phi_equation_iff_arithGenus (Γ : StableGraph V H) (hT : Γ.IsTotallyDegenerate)
    (hpos : 0 < Γ.b1) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum Γ‖) = leadingCoeff t ↔
      Γ.arithGenus = bringGenus := by
  have hne : cycleCount Γ ≠ 0 := by unfold cycleCount; omega
  rw [show graphPeriodSum Γ = vanishingPeriodSum (cycleCount Γ) from rfl,
    phi_equation_iff_four _ hne t ht, Γ.arithGenus_eq_b1 hT, bringGenus_eq]
  unfold cycleCount
  omega

end BringDegenerationVanishingPeriods
end QOU.Archimedean
