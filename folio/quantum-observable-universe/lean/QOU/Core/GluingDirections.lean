import QOU.Core.GluingEdgeFun
import QOU.Core.GluingSignParity
import Mathlib.Order.WellFounded
import Mathlib.SetTheory.Cardinal.Order

/-!
# Directions on the edges of a gluing

If the ends of every edge of a gluing can be told apart, then the edges can be directed.
-/

set_option autoImplicit false

namespace QOU.Core.GluingSignParity

open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv

variable {n : ℕ} {G : Gluing n}

/-- **The edges can be directed** if a function of the flags tells the ends of an edge apart. -/
theorem exists_directions (h : G.WellFormed) {V : Type*} {a b : TetFlag n → V} (hab : ∀ x, a x ≠ b x) (h0 : ∀ x, a (step h 0 x) = b x ∧ b (step h 0 x) = a x)
    (h2 : ∀ x, a (step h 2 x) = a x ∧ b (step h 2 x) = b x) (h3 : ∀ x, a (step h 3 x) = a x ∧ b (step h 3 x) = b x) : Nonempty (Directions h) := by
  have hc : ∀ p q : V, ∃ c : ZMod 2, (WellOrderingRel p q → c = 1) ∧ (¬ WellOrderingRel p q → c = 0) := fun p q => by
    by_cases hr : WellOrderingRel p q
    · exact ⟨1, fun _ => rfl, fun h => absurd hr h⟩
    · exact ⟨0, fun h => absurd h hr, fun _ => rfl⟩
  choose c c1 c0 using hc
  have hcs : ∀ p q, p ≠ q → c q p = c p q + 1 := fun p q hpq => by
    rcases trichotomous_of WellOrderingRel p q with hr | hr | hr
    · rw [c1 _ _ hr, c0 _ _ (asymm hr)]; rfl
    · exact absurd hr hpq
    · rw [c1 _ _ hr, c0 _ _ (asymm hr)]; rfl
  have key : ∀ i s t, ∃ d, ∀ σ : Perm (Fin 4), σ 0 = s → σ 1 = t → c (a (i, σ)) (b (i, σ)) = d := fun i s t => by
    by_cases hs : ∃ σ : Perm (Fin 4), σ 0 = s ∧ σ 1 = t
    · obtain ⟨σ, rfl, rfl⟩ := hs
      refine ⟨c (a (i, σ)) (b (i, σ)), fun τ e0 e1 => ?_⟩
      have : τ = σ ∨ τ = σ * swap 2 3 := by
        have hd : ∀ σ τ : Perm (Fin 4), τ 0 = σ 0 → τ 1 = σ 1 → τ = σ ∨ τ = σ * swap 2 3 := by decide
        exact hd σ τ e0 e1
      rcases this with rfl | rfl
      · rfl
      · obtain ⟨e2, e3⟩ := h2 (i, σ)
        exact congrArg₂ c e2 e3
    · exact ⟨0, fun σ e0 e1 => absurd ⟨σ, e0, e1⟩ hs⟩
  choose u hu using key
  have hex : ∀ s t : Fin 4, s ≠ t → ∃ σ : Perm (Fin 4), σ 0 = s ∧ σ 1 = t := by decide
  have hex3 : ∀ s t k : Fin 4, s ≠ k → t ≠ k → s ≠ t → ∃ σ : Perm (Fin 4), σ 0 = s ∧ σ 1 = t ∧ σ 3 = k := by decide
  refine ⟨⟨u, fun i s t hst => ?_, fun i k s t hs ht hst => ?_⟩⟩
  · obtain ⟨σ, rfl, rfl⟩ := hex s t hst
    rw [← hu i _ _ σ rfl rfl, ← hcs _ _ (hab _), ← hu i _ _ (σ * swap 0 1) (congrArg σ (show swap (0 : Fin 4) 1 0 = 1 by decide))
      (congrArg σ (show swap (0 : Fin 4) 1 1 = 0 by decide))]
    exact congrArg₂ c (h0 (i, σ)).1 (h0 (i, σ)).2
  · obtain ⟨σ, rfl, rfl, rfl⟩ := hex3 s t k hs ht hst
    rw [← hu i _ _ σ rfl rfl]
    exact (hu _ _ _ (step h 3 (i, σ)).2 rfl rfl).symm.trans (congrArg₂ c (h3 (i, σ)).1 (h3 (i, σ)).2)

end QOU.Core.GluingSignParity
