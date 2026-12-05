import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.MassTheory.BringS4LegendreFamily

/-!
# Vanishing periods at the cusps of the `S₄` family through Bring's curve

Bean `qou-l4t2`, epic 08a2 (germ route). Exploration only: no instance or term of
`GermPeriodShare`, no core change, nothing wired into compute. Audit:
`docs/audits/2026-12-04-bring-family-germ.md`.

`BringS4LegendreFamily` shows (given the cited Harris–Mumford bridge) that every cusp of the
one-parameter `S₄`-equisymmetric family through Bring's curve (Galois closures of quartic
polynomials; its `A₄`-quotient is the Legendre family) is totally degenerate with `b₁ = 4`. Here
the corpus's vanishing-period sum is evaluated on those cusps.

* `graphPeriodSum_s4_cusp`: at each of the three boundary points, `graphPeriodSum Γ =
  vanishingPeriodSum 4`.
* `phi_equation_s4_cusp`: the Φ **equation** `channelCount · (1/‖graphPeriodSum Γ‖) = a₀` holds
  there. An equation, not the class `GermPeriodShare`.
* `phi_equation_bouquet4`, `phi_equation_doubledTriangle`: the same on the two stabilised graphs.

The `4` is `b₁` of the limit graph, computed from coset counts of the family's monodromy; it is
not chosen. Of the four vanishing cycles, one lies in the Legendre factor `E_λ = C_λ/A₄` and three
in `B_λ³` (`B_λ = C_λ/C₄`, not isogenous to `E_λ`, `no_isogeny_at_cusps`); that each of them
carries the Kohno share `2π` is the owner's reading (2026-12-04 21:15Z) applied to each elliptic
quotient's own `dx/y`, not derived here.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BringS4FamilyVanishingPeriods

open PhiVanishingCyclePeriod HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.BringMaximalDegeneration QOU.MassTheory.BringS4LegendreFamily
open BringDegenerationVanishingPeriods

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- The three boundary points of the `S₄` family, as cusp counts. -/
def IsS4Cusp (d : CuspCounts) : Prop :=
  d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] ∨
    d = cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3] ∨
    d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 3, 2, 1] [0, 1, 3, 2] [2, 0, 3, 1]

/-- At every cusp of the `S₄` family, the vanishing-period sum is `vanishingPeriodSum 4`. -/
theorem graphPeriodSum_s4_cusp (Γ : StableGraph V H) (d : CuspCounts) (hd : IsS4Cusp d)
    (B : AdmissibleBridge Γ d) :
    graphPeriodSum Γ = vanishingPeriodSum 4 := by
  obtain ⟨hT, hg, _⟩ := s4_cusp_totallyDegenerate Γ d hd B
  exact graphPeriodSum_bring Γ hT hg

/-- **The Φ equation at every cusp of the `S₄` family** (an equation, not `GermPeriodShare`),
conditional on the cited Harris–Mumford bridge. -/
theorem phi_equation_s4_cusp (Γ : StableGraph V H) (d : CuspCounts) (hd : IsS4Cusp d)
    (B : AdmissibleBridge Γ d) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum Γ‖) = leadingCoeff t := by
  obtain ⟨hT, hg, hb⟩ := s4_cusp_totallyDegenerate Γ d hd B
  exact (phi_equation_iff_arithGenus Γ hT (by rw [hb]; norm_num) t ht).mpr hg

/-- On the bouquet of four loops (the 3-cycle cusps). -/
theorem phi_equation_bouquet4 (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum bouquet4‖) = leadingCoeff t :=
  phi_equation_s4_cusp bouquet4 _ (Or.inr (Or.inl rfl)) bouquet4_bridge t ht

/-- On the doubled triangle (the double-transposition cusp). -/
theorem phi_equation_doubledTriangle (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum doubledTriangle‖) = leadingCoeff t :=
  phi_equation_s4_cusp doubledTriangle _ (Or.inl rfl) doubledTriangle_bridge t ht

end BringS4FamilyVanishingPeriods
end QOU.Archimedean
