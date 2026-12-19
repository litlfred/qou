import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod
import QOU.MassTheory.BringMaximalDegeneration
import QOU.Core.BringCycleCount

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

* `graphPeriodSum`: the sum over `Fin b₁(Γ)` of the `G_m` period; by definition it is
  `vanishingPeriodSum b₁(Γ)`.
* For a totally degenerate stable graph of arithmetic genus `g(Bring)` (genus from the
  `(2,4,5)` tiling), this is `vanishingPeriodSum 4`; the `4` comes from the graph and the
  tiling, not from a literal. That count is algebraic and is stated in Core for every value
  `p` (`QOU.Core.BringCycleCount.graphCycleSum_bring`).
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

Archimedean step: T2 norm_graphPeriodSum

The other archimedean statements of this file are one per module in the `BringDegenerationVanishingPeriods/` chain; import `QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods.PhiEquationK33` for all of them.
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

/-- **One `G_m` loop per independent cycle of the dual graph.**

The count is `QOU.Core`'s `graphCycleSum` at the value `gmPeriod`; by definition
`graphPeriodSum Γ = vanishingPeriodSum (cycleCount Γ)`, and Core's `graphCycleSum_bring` at
`p = gmPeriod` gives `graphPeriodSum Γ = vanishingPeriodSum 4` for a totally degenerate graph of
Bring's genus. -/
noncomputable def graphPeriodSum (Γ : StableGraph V H) : ℂ :=
  graphCycleSum gmPeriod Γ

/-- `‖Σ‖ = π · 2 b₁(Γ)`. -/
theorem norm_graphPeriodSum (Γ : StableGraph V H) :
    ‖graphPeriodSum Γ‖ = π * firstBettiP ((cycleCount Γ : ℕ) : ℝ) :=
  norm_vanishingPeriodSum _

end BringDegenerationVanishingPeriods
end QOU.Archimedean
