import QOU.Core.BringCycleCount
import QOU.MassTheory.BringS4LegendreFamily
import QOU.MassTheory.BringTwoAdicReduction

set_option autoImplicit false

/-!
# Four cycles at the `S₄` cusps and at the prime `2` (graph combinatorics)

**Moved out of** `QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods` and
`QOU.Transcendental.MassTheory.BringTwoAdicVanishingPeriods` (per-theorem strangler, bean
`qou-tnz0`). The Transcendental statements `graphPeriodSum_s4_cusp` and
`graphPeriodSum_two_adic` said `graphPeriodSum Γ = vanishingPeriodSum 4`. That is
`graphCycleSum gmPeriod Γ = ∑ over Fin 4 of gmPeriod`, so they are the statements below at the
one value `p = gmPeriod`. Here they hold for every `p` in any additive commutative monoid: the
content is that the dual graph has four independent cycles, given the cited bridges.

* `IsS4Cusp`: the three boundary points of the `S₄` family, as cusp counts.
* `graphCycleSum_s4_cusp`: at every `S₄` cusp, `graphCycleSum p Γ = ∑ over Fin 4 of p`.
* `graphCycleSum_two_adic`: on the 2-adic dual graph, the same.
-/

namespace QOU.Archimedean

open QOU.MassTheory.BringMaximalDegeneration

namespace BringS4FamilyVanishingPeriods

open QOU.MassTheory.BringS4LegendreFamily BringDegenerationVanishingPeriods

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- The three boundary points of the `S₄` family, as cusp counts. -/
def IsS4Cusp (d : CuspCounts) : Prop :=
  d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] ∨
    d = cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3] ∨
    d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 3, 2, 1] [0, 1, 3, 2] [2, 0, 3, 1]

/-- **Four cycles at every cusp of the `S₄` family** (given the cited bridge). At
`p = gmPeriod` this is `graphPeriodSum Γ = vanishingPeriodSum 4`. -/
theorem graphCycleSum_s4_cusp {M : Type*} [AddCommMonoid M] (p : M) (Γ : StableGraph V H)
    (d : CuspCounts) (hd : IsS4Cusp d) (B : AdmissibleBridge Γ d) :
    graphCycleSum p Γ = ∑ _c : Fin 4, p := by
  obtain ⟨hT, hg, _⟩ := s4_cusp_totallyDegenerate Γ d hd B
  exact graphCycleSum_bring p Γ hT hg

end BringS4FamilyVanishingPeriods

namespace BringTwoAdicVanishingPeriods

open QOU.MassTheory.BringTwoAdicReduction BringDegenerationVanishingPeriods

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- **Four cycles on the 2-adic dual graph** (given the cited reduction data and the Raynaud
bridge). At `p = gmPeriod` this is `graphPeriodSum Γ = vanishingPeriodSum 4`. -/
theorem graphCycleSum_two_adic {M : Type*} [AddCommMonoid M] (p : M)
    (R : SplitReduction 2 bringFactorCount) (hj : ∀ i, R.j i = serreJ) (Γ : StableGraph V H)
    (B : RaynaudBridge Γ bringFactorCount R.jacToricRank) :
    graphCycleSum p Γ = ∑ _c : Fin 4, p := by
  obtain ⟨hT, hg, _⟩ := bring_two_adic_totallyDegenerate R hj Γ B
  exact graphCycleSum_bring p Γ hT hg

end BringTwoAdicVanishingPeriods

end QOU.Archimedean
