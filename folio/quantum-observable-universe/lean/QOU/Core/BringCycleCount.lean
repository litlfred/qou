import QOU.MassTheory.BringMaximalDegeneration
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-!
# The number of vanishing cycles of a stable graph: the algebraic part

**Moved out of `QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods`** (per-theorem
strangler, issue #11909); names, namespace and statements unchanged. `cycleCount Γ = b₁(Γ)` is a
natural number read off the graph, and `cycleCount_eq_four` is the graph-combinatorial fact that a
totally degenerate stable graph of Bring's genus has four independent cycles. The sum of one
copy of a value `p` per cycle (`graphCycleSum`, over any additive commutative monoid) is here
too; only the value `p = gmPeriod`, the `G_m` period `∮ dq/q`, stays in the Transcendental
module (`graphPeriodSum`).
-/

namespace QOU.Archimedean
namespace BringDegenerationVanishingPeriods

open QOU.MassTheory.BringMaximalDegeneration

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- The number of vanishing cycles of a stable graph: its first Betti number, as a count. -/
def cycleCount (Γ : StableGraph V H) : ℕ := Γ.b1.toNat

theorem cycleCount_eq_four (Γ : StableGraph V H) (hT : Γ.IsTotallyDegenerate)
    (hg : Γ.arithGenus = bringGenus) : cycleCount Γ = 4 := by
  unfold cycleCount; rw [Γ.b1_eq_four hT hg]; rfl

/-- **One copy of `p` per independent cycle of the dual graph**, in any additive commutative
monoid. At `p = gmPeriod` (the `G_m` period `∮ dq/q`) this is the Transcendental
`graphPeriodSum Γ`; the count of copies is graph combinatorics and lives here. -/
def graphCycleSum {M : Type*} [AddCommMonoid M] (p : M) (Γ : StableGraph V H) : M :=
  ∑ _c : Fin (cycleCount Γ), p

/-- **A totally degenerate stable graph of Bring's genus carries four copies.** For every `p`,
`graphCycleSum p Γ = ∑ over Fin 4 of p`. At `p = gmPeriod` this reads
`graphPeriodSum Γ = vanishingPeriodSum 4` (formerly the Transcendental
`graphPeriodSum_bring`, which is this statement at one `p`). -/
theorem graphCycleSum_bring {M : Type*} [AddCommMonoid M] (p : M) (Γ : StableGraph V H)
    (hT : Γ.IsTotallyDegenerate) (hg : Γ.arithGenus = bringGenus) :
    graphCycleSum p Γ = ∑ _c : Fin 4, p := by
  unfold graphCycleSum; rw [cycleCount_eq_four Γ hT hg]

end BringDegenerationVanishingPeriods
end QOU.Archimedean
