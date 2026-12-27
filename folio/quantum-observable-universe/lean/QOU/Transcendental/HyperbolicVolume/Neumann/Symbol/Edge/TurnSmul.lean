import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.EdgeSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TurnValueEq
import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TurnSmul.IsEdgeTurnSmul

/-!
# The term of an edge is invariant under the group

Archimedean step: T1 IsEdgeTurn.smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set

open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.HyperbolicVolume Mat2 SLtwo QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

variable {u u' : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **The terms of the edges as an invariant function** of two labels. -/
theorem exists_turnTerm {L : LabelSystem u A} {L' : LabelSystem u' A} {Γ : Type*} [Group Γ] [MulAction Γ A] (ψ : Γ →* SL2)
    (hpos : ∀ (g : Γ) a, ∃ w : ℝ, 0 < w ∧ hermAct (ent (ψ g)) (hermVec (L.pos a)) = w • hermVec (L.pos (g • a)))
    (hx : ∀ (g : Γ) a j, L.x (g • a) 0 * toSL2C (ψ g) 0 j + L.x (g • a) 1 * toSL2C (ψ g) 1 j = L.x a j) (hc : ∀ (g : Γ) a b, L.c (g • a) (g • b) = L.c a b)
    (hl : ∀ (g : Γ) a, ∀ p ∈ L.N a, toSL2C (ψ g) • p ∈ L.N (g • a) ∧ L.l (g • a) (toSL2C (ψ g) • p) = L.l a p)
    (hl' : ∀ (g : Γ) a, ∀ p ∈ L'.N a, toSL2C (ψ g) • p ∈ L'.N (g • a) ∧ L'.l (g • a) (toSL2C (ψ g) • p) = L'.l a p ∧
      SameFrame (u' (toSL2C (ψ g) • p)) (toSL2C (ψ g) * u' p)) :
    ∃ E : A → A → CModPiSq, (∀ m n φ k s, IsEdgeTurn L L' m n φ k s → E m n = turnValue L φ k s m n) ∧ ∀ (g : Γ) m n, E (g • m) (g • n) = E m n := by
  have hex : ∀ m n, ∃ e : CModPiSq, (∀ φ k s, IsEdgeTurn L L' m n φ k s → e = turnValue L φ k s m n) ∧ ((¬∃ φ k s, IsEdgeTurn L L' m n φ k s) → e = 0) := fun m n => by
    by_cases h : ∃ φ k s, IsEdgeTurn L L' m n φ k s
    · obtain ⟨φ, k, s, h⟩ := h
      exact ⟨turnValue L φ k s m n, fun φ' k' s' h' => turnValue_eq h' h, fun hn => absurd ⟨φ, k, s, h⟩ hn⟩
    · exact ⟨0, fun φ k s h' => absurd ⟨φ, k, s, h'⟩ h, fun _ => rfl⟩
  choose E h1 h2 using hex
  refine ⟨E, h1, fun g m n => ?_⟩
  have key : ∀ (g : Γ) {m n φ k s}, IsEdgeTurn L L' m n φ k s → ∃ φ' k' s', IsEdgeTurn L L' (g • m) (g • n) φ' k' s' ∧
      turnValue L φ' k' s' (g • m) (g • n) = turnValue L φ k s m n := fun g m n φ k s h =>
    h.smul (ψ g) (MulAction.toPerm g) (hpos g) (hx g) (hc g) (hl g) (hl' g)
  by_cases h : ∃ φ k s, IsEdgeTurn L L' m n φ k s
  · obtain ⟨φ, k, s, h⟩ := h
    obtain ⟨φ', k', s', a, b⟩ := key g h
    rw [h1 _ _ _ _ _ a, b, h1 _ _ _ _ _ h]
  · rw [h2 _ _ h, h2]
    rintro ⟨φ, k, s, h'⟩
    obtain ⟨φ', k', s', a, -⟩ := key g⁻¹ h'
    rw [inv_smul_smul, inv_smul_smul] at a
    exact h ⟨_, _, _, a⟩

end QOU.HyperbolicVolume.Neumann
