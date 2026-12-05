import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod
import QOU.MassTheory.BringMaximalDegeneration

/-!
# Vanishing cycles of a stable graph feed the Φ period count

Bean `qou-l4t2`, epic 08a2 (germ route). Exploration only: no instance or term of
`GermPeriodShare`, no core change, nothing wired into compute. Audit:
`docs/audits/2026-12-04-phi-bring-degeneration.md`.

`PhiVanishingCyclePeriod.vanishingPeriodSum g` takes the number of vanishing cycles as a bare
`g : ℕ`. Here that number is the first Betti number of a stable graph
(`QOU.MassTheory.BringMaximalDegeneration.StableGraph`): one `G_m` loop per independent cycle of
the dual graph (Mumford 1972, Schottky uniformisation; near each node the curve is `xy = π`,
whose vanishing cycle carries the period `∮ dq/q = 2πi`). Owner ruling 2026-12-04 21:15Z: Φ's
period share reads the Kohno form `dx/y`, equal in norm to `dq/q`, so each cycle contributes `2π`.

* `graphPeriodSum`, `graphPeriodSum_eq`: the sum over `Fin b₁(Γ)` of the `G_m` period is
  `vanishingPeriodSum b₁(Γ)`.
* `graphPeriodSum_bring`: for a totally degenerate stable graph of arithmetic genus `g(Bring)`
  (genus from the `(2,4,5)` tiling), this is `vanishingPeriodSum 4`; the `4` comes from the
  graph and the tiling, not from a literal.
* `bettiMeasure_eq_inv_graphPeriod`: the Betti `μ₁ = 1/(π · b₁(Bring surface))` is
  `1/‖graphPeriodSum Γ‖`. Two independent counts meet: `b₁(surface) = 8` from the tiling and
  `2 · b₁(graph) = 8` from the graph.
* `phi_equation_iff_arithGenus`: for a totally degenerate stable graph with `b₁ > 0`, the Φ
  **equation** with `μ₁ = 1/‖graphPeriodSum Γ‖` holds iff `arithGenus Γ = g(Bring)`.
* `phi_equation_k33`: the equation holds for the `K₃,₃` example.

What this does **not** prove: that the degeneration the germ holonomy selects is a degeneration
of Bring's curve, or that it is totally degenerate. The audit states that as the named open
hypothesis `GermDegenerationIsMumford` (prose only; no Lean class, no axiom).

-- Ref: [mumford1972] D. Mumford, Compositio Math. 24 (1972) 129–174.
-- Ref: [baker-norine2007] M. Baker, S. Norine, Adv. Math. 215 (2007) 766–788.
-- Ref: [clemens1980] C. H. Clemens, A Scrapbook of Complex Curve Theory, Plenum 1980, Ch. 2.
No measured value enters.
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

/-- The number of vanishing cycles of a stable graph: its first Betti number, as a count. -/
def cycleCount (Γ : StableGraph V H) : ℕ := Γ.b1.toNat

/-- **One `G_m` loop per independent cycle of the dual graph.** -/
noncomputable def graphPeriodSum (Γ : StableGraph V H) : ℂ :=
  ∑ _c : Fin (cycleCount Γ), gmPeriod

theorem graphPeriodSum_eq (Γ : StableGraph V H) :
    graphPeriodSum Γ = vanishingPeriodSum (cycleCount Γ) := rfl

theorem cycleCount_eq_four (Γ : StableGraph V H) (hT : Γ.IsTotallyDegenerate)
    (hg : Γ.arithGenus = bringGenus) : cycleCount Γ = 4 := by
  unfold cycleCount; rw [Γ.b1_eq_four hT hg]; rfl

/-- **The graph feeds `vanishingPeriodSum` with `g = b₁(Γ) = g(Bring)`.** -/
theorem graphPeriodSum_bring (Γ : StableGraph V H) (hT : Γ.IsTotallyDegenerate)
    (hg : Γ.arithGenus = bringGenus) : graphPeriodSum Γ = vanishingPeriodSum 4 := by
  rw [graphPeriodSum_eq, cycleCount_eq_four Γ hT hg]

/-- `‖Σ‖ = π · 2 b₁(Γ)`. -/
theorem norm_graphPeriodSum (Γ : StableGraph V H) :
    ‖graphPeriodSum Γ‖ = π * firstBettiP ((cycleCount Γ : ℕ) : ℝ) :=
  norm_vanishingPeriodSum _

/-- **The tiling Betti route and the graph agree.** `μ₁ = 1/(π · b₁(surface))` equals
`1/‖graphPeriodSum Γ‖` for every totally degenerate stable graph of Bring's genus. -/
theorem bettiMeasure_eq_inv_graphPeriod (Γ : StableGraph V H) (hT : Γ.IsTotallyDegenerate)
    (hg : Γ.arithGenus = bringGenus) :
    bettiMeasure (π : ℝ) = 1 / ‖graphPeriodSum Γ‖ := by
  rw [graphPeriodSum_bring Γ hT hg]; exact bettiMeasure_eq_inv_vanishingPeriod

/-- **Φ equation ⇔ the graph has Bring's genus.** For a totally degenerate stable graph with at
least one cycle, `channelCount · (1/‖graphPeriodSum Γ‖) = a₀` iff `arithGenus Γ = g(Bring)`.
An equation about the vanishing-cycle reading of `μ₁`; not the class `GermPeriodShare`. -/
theorem phi_equation_iff_arithGenus (Γ : StableGraph V H) (hT : Γ.IsTotallyDegenerate)
    (hpos : 0 < Γ.b1) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum Γ‖) = leadingCoeff t ↔
      Γ.arithGenus = bringGenus := by
  have hne : cycleCount Γ ≠ 0 := by unfold cycleCount; omega
  rw [graphPeriodSum_eq, phi_equation_iff_four _ hne t ht, Γ.arithGenus_eq_b1 hT, bringGenus_eq]
  unfold cycleCount
  omega

/-- The equation holds on `K₃,₃` (an example graph, not claimed to be Bring's reduction). -/
theorem phi_equation_k33 (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum k33‖) = leadingCoeff t :=
  (phi_equation_iff_arithGenus k33 k33_isTotallyDegenerate (by rw [k33_b1]; norm_num) t ht).mpr
    k33_arithGenus

end BringDegenerationVanishingPeriods
end QOU.Archimedean
