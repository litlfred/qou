import QOU.Core.GluingFlags
import Mathlib.Data.Sym.Sym2

/-!
# Functions of the edges and of the faces

A function of the flags of a tetrahedron that two steps preserve is a function of the edges, or of the faces.
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics Equiv

variable {n : ℕ} {G : Gluing n}

theorem perm_of_edge : ∀ σ τ : Perm (Fin 4), σ 0 = τ 0 ∧ σ 1 = τ 1 ∨ σ 0 = τ 1 ∧ σ 1 = τ 0 →
    τ = σ ∨ τ = σ * swap 0 1 ∨ τ = σ * swap 2 3 ∨ τ = σ * swap 0 1 * swap 2 3 := by decide

theorem perm_of_face : ∀ σ τ : Perm (Fin 4), σ 3 = τ 3 →
    τ = σ ∨ τ = σ * swap 0 1 ∨ τ = σ * swap 1 2 ∨ τ = σ * swap 0 1 * swap 1 2 ∨ τ = σ * swap 1 2 * swap 0 1 ∨
      τ = σ * swap 0 1 * swap 1 2 * swap 0 1 := by decide

/-- **Functions of the edges.** -/
theorem exists_edge_fun (h : G.WellFormed) {M : Type*} [Nonempty M] {g : TetFlag n → M} (g0 : ∀ x, g (step h 0 x) = g x) (g2 : ∀ x, g (step h 2 x) = g x) :
    ∃ f : Fin n → Sym2 (Fin 4) → M, ∀ i (σ : Perm (Fin 4)), f i s(σ 0, σ 1) = g (i, σ) := by
  have key : ∀ i s, ∃ c, ∀ σ : Perm (Fin 4), s(σ 0, σ 1) = s → g (i, σ) = c := fun i s => by
    by_cases hs : ∃ σ : Perm (Fin 4), s(σ 0, σ 1) = s
    · obtain ⟨σ, rfl⟩ := hs
      refine ⟨g (i, σ), fun τ e => ?_⟩
      have h0 : ∀ ρ : Perm (Fin 4), g (i, ρ * swap 0 1) = g (i, ρ) := fun ρ => g0 (i, ρ)
      have h2 : ∀ ρ : Perm (Fin 4), g (i, ρ * swap 2 3) = g (i, ρ) := fun ρ => g2 (i, ρ)
      rcases perm_of_edge σ τ (Sym2.eq_iff.1 e.symm) with rfl | rfl | rfl | rfl
      exacts [rfl, h0 _, h2 _, (h2 _).trans (h0 _)]
    · obtain ⟨d⟩ := ‹Nonempty M›
      exact ⟨d, fun σ e => absurd ⟨σ, e⟩ hs⟩
  choose f hf using key
  exact ⟨f, fun i σ => (hf i _ σ rfl).symm⟩

/-- **Functions of the faces.** -/
theorem exists_face_fun (h : G.WellFormed) {M : Type*} [Nonempty M] {g : TetFlag n → M} (g0 : ∀ x, g (step h 0 x) = g x) (g1 : ∀ x, g (step h 1 x) = g x) :
    ∃ f : Fin n → Fin 4 → M, ∀ i (σ : Perm (Fin 4)), f i (σ 3) = g (i, σ) := by
  have key : ∀ i s, ∃ c, ∀ σ : Perm (Fin 4), σ 3 = s → g (i, σ) = c := fun i s => by
    by_cases hs : ∃ σ : Perm (Fin 4), σ 3 = s
    · obtain ⟨σ, rfl⟩ := hs
      refine ⟨g (i, σ), fun τ e => ?_⟩
      have h0 : ∀ ρ : Perm (Fin 4), g (i, ρ * swap 0 1) = g (i, ρ) := fun ρ => g0 (i, ρ)
      have h1 : ∀ ρ : Perm (Fin 4), g (i, ρ * swap 1 2) = g (i, ρ) := fun ρ => g1 (i, ρ)
      rcases perm_of_face σ τ e.symm with rfl | rfl | rfl | rfl | rfl | rfl
      exacts [rfl, h0 _, h1 _, (h1 _).trans (h0 _), (h0 _).trans (h1 _), (h0 _).trans ((h1 _).trans (h0 _))]
    · obtain ⟨d⟩ := ‹Nonempty M›
      exact ⟨d, fun σ e => absurd ⟨σ, e⟩ hs⟩
  choose f hf using key
  exact ⟨f, fun i σ => (hf i _ σ rfl).symm⟩

end QOU.Core.GluingFlags
