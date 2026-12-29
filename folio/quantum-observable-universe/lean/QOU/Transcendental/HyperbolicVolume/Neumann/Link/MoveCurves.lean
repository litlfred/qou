import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveCurves.DisjointCurves

/-!
# Moving the curves of a section off the curves of two sections

Archimedean step: T1 TurnSection.exists_disjoint
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C}

/-- **The curves of `S` can be moved off the curves of `S` and `S'`** by a change over a compact set. -/
theorem exists_disjoint [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S S' : TurnSection Γ) :
    ∃ S₁ : TurnSection Γ, Disjoint S₁.link S.link ∧ Disjoint S₁.link S'.link ∧ ∃ K ⊆ upperHalfSpace, IsCompact K ∧
      ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S₁.s p = S.s p := by
  obtain ⟨c', hc', hcS'⟩ := S'.exists_curves
  exact S.exists_disjoint_curves h hfree hc' hcS' fun γ p => (S'.smul_mem_link γ p).2

end TurnSection

end QOU.HyperbolicVolume.Neumann
