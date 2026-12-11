import QOU.MassTheory.BringMaximalDegeneration

set_option autoImplicit false

/-!
# The number of vanishing cycles of a stable graph: the algebraic part

**Moved out of `QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods`** (per-theorem
strangler, issue #11909); names, namespace and statements unchanged. `cycleCount Γ = b₁(Γ)` is a
natural number read off the graph, and `cycleCount_eq_four` is the graph-combinatorial fact that a
totally degenerate stable graph of Bring's genus has four independent cycles. The `G_m` period
assigned to each cycle (`graphPeriodSum`) stays in the Transcendental module.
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

end BringDegenerationVanishingPeriods
end QOU.Archimedean
