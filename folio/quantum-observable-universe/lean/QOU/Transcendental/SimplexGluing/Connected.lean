import QOU.Transcendental.SimplexGluing.Hausdorff
import QOU.Transcendental.SimplexGluing.Segments

/-!
# SimplexGluing: a connected gluing has a path connected space

* `Glue.pathConnectedSpace`: if any two simplices are joined by a chain of glued faces, the glued space,
  with every simplex mapping into it continuously, is path connected.

Archimedean step: T3 `Glue.pathConnectedSpace`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

namespace Glue

variable {T V : Type*} [Fintype V] [DecidableEq V] {c : ℕ} {G : Glue T V}

/-- **A connected gluing has a path connected space.** -/
theorem pathConnectedSpace (hc : 1 ≤ c) (hV : c < Fintype.card V) (t₀ : T)
    (h : ∀ t, Relation.EqvGen (fun t t' => ∃ k ρ, G t k t' ρ) t₀ t) :
    (∀ t, Continuous (pt G t : Point V ℝ c → Space G ℝ c)) ∧ PathConnectedSpace (Space G ℝ c) := by
  have hpt : ∀ t, Continuous (pt G t : Point V ℝ c → Space G ℝ c) := t2Space.2
  let B : Centres V ℝ c := centres hc hV.le
  have hin : ∀ t (p q : Point V ℝ c), Joined (pt G t p) (pt G t q) := fun t p q => by
    obtain ⟨γ, -⟩ := Point.exists_segment.1 p q
    exact ⟨γ.map (hpt t)⟩
  have hall : ∀ t t', Relation.EqvGen (fun t t' => ∃ k ρ, G t k t' ρ) t t' →
      ∀ p q : Point V ℝ c, Joined (pt G t p) (pt G t' q) := by
    intro t t' h
    induction h with
    | rel t t' h =>
      obtain ⟨k, ρ, hG⟩ := h
      intro p q
      have hS : c ≤ ({k}ᶜ : Finset V).card := by
        rw [Finset.card_compl, Finset.card_singleton]; omega
      have h0 : (B.m {k}ᶜ).coord k = 0 := by
        by_contra hne
        have := B.supp _ hS ▸ Point.mem_supp.2 hne
        simp at this
      have e : pt G t (B.m {k}ᶜ) = pt G t' ((B.m {k}ᶜ).map ρ) :=
        Quot.sound (.rel _ _ (.mk hG h0))
      exact (hin t p (B.m {k}ᶜ)).trans (e ▸ hin t' _ q)
    | refl t => exact hin t
    | symm _ _ _ ih => exact fun p q => (ih q p).symm
    | trans _ _ _ _ _ ih ih' => exact fun p q => (ih p (B.m Finset.univ)).trans (ih' _ q)
  refine ⟨hpt, ⟨pt G t₀ (B.m Finset.univ)⟩, ?_⟩
  rintro ⟨⟨t, p⟩⟩ ⟨⟨t', q⟩⟩
  exact hall t t' (((h t).symm _ _).trans _ _ _ (h t')) p q

end Glue

end QOU.Core.SimplexGluing
