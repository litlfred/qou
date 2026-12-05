import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.MassTheory.BringTwoAdicReduction

/-!
# Bring's 2-adic dual graph feeds the vanishing-period sum

Bean `qou-l4t2`, epic 08a2. Exploration only: no instance or term of `GermPeriodShare`, nothing
wired into compute. Audit: `docs/audits/2026-12-04-bring-2adic-degeneration.md`.

Given the cited reduction data of `QOU.MassTheory.BringTwoAdicReduction` (Tate criterion,
products, isogeny invariance, Raynaud: all explicit hypotheses, none proved here), the dual graph
`Γ` of Bring's stable reduction over a finite extension of `ℚ₂` is totally degenerate of Bring's
genus, so `BringDegenerationVanishingPeriods` applies to it: `graphPeriodSum Γ =
vanishingPeriodSum 4`, and the Φ *equation* holds on `Γ`.

**Caveat.** `graphPeriodSum Γ` assigns one archimedean `G_m` loop `∮ dq/q` to each independent
cycle of `Γ`. For a 2-adic `Γ` that is a combinatorial transfer of the count `b₁(Γ)`, not a
period computed on a complex family: the 2-adic degeneration is not the Legendre/Tate family over
the `q`-disc, and `GermDegenerationIsMumford` stays open.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BringTwoAdicVanishingPeriods

open QOU.MassTheory.BringMaximalDegeneration QOU.MassTheory.BringTwoAdicReduction
open BringDegenerationVanishingPeriods PhiVanishingCyclePeriod HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- The 2-adic dual graph has `b₁(Γ) = 4` vanishing cycles' worth of period. -/
theorem graphPeriodSum_two_adic (R : SplitReduction 2 bringFactorCount)
    (hj : ∀ i, R.j i = serreJ) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ bringFactorCount R.jacToricRank) :
    graphPeriodSum Γ = vanishingPeriodSum 4 := by
  obtain ⟨hT, hg, _⟩ := bring_two_adic_totallyDegenerate R hj Γ B
  exact graphPeriodSum_bring Γ hT hg

/-- **The Φ equation on the 2-adic dual graph** (an equation, not the class `GermPeriodShare`),
conditional on the cited reduction theorems carried by `R` and `B`. -/
theorem phi_equation_two_adic (R : SplitReduction 2 bringFactorCount)
    (hj : ∀ i, R.j i = serreJ) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ bringFactorCount R.jacToricRank) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum Γ‖) = leadingCoeff t := by
  obtain ⟨hT, hg, hb⟩ := bring_two_adic_totallyDegenerate R hj Γ B
  exact (phi_equation_iff_arithGenus Γ hT (by rw [hb]; norm_num) t ht).mpr hg

end BringTwoAdicVanishingPeriods
end QOU.Archimedean
