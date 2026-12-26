import QOU.Core.SimplexGluing
import Mathlib.Data.Finset.Sym

/-!
# QOU.Core.TetrahedraPotential — for tetrahedra without vertices, potentials on edges suffice

A cocycle on the faces of a gluing of tetrahedra whose product round each edge is `1` has potentials on
the edges. To get the covering space of `QOU.Core.SimplexGluing` one needs potentials on every face that
carries points, here the edges and the triangles. `Glue.exists_isPotential` gives them when every face
is glued to at most one face, not to itself, and crossing back gives the inverse element: a pair of glued
triangles always has potentials. Any group.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

namespace Glue

open Finset

variable {T Γ : Type*} [Group Γ]

/-- **Potentials on the edges give potentials on the edges and triangles.** -/
theorem exists_isPotential {G : Glue T (Fin 4)} {el : T → Fin 4 → Γ} (pot : T → Sym2 (Fin 4) → Γ)
    (hpot : ∀ t k t' σ, G t k t' σ → ∀ e : Sym2 (Fin 4), ¬ e.IsDiag → k ∉ e →
      pot t e * el t k = pot t' (e.map σ))
    (hback : ∀ t k t' σ, G t k t' σ → (∃ τ, G t' (σ k) t τ ∧ τ (σ k) = k) ∧
      el t' (σ k) = (el t k)⁻¹)
    (huniq : ∀ t k t' t'' σ τ, G t k t' σ → G t k t'' τ → t' = t'' ∧ σ = τ)
    (hne : ∀ t k t' σ, G t k t' σ → (t', σ k) ≠ (t, k)) :
    ∃ pot' : T → Finset (Fin 4) → Γ, IsPotential G 2 el pot' := by
  -- The faces glued to a face, with the face itself.
  let S : Setoid (T × Fin 4) := ⟨fun a b => a = b ∨ ∃ σ, G a.1 a.2 b.1 σ ∧ σ a.2 = b.2,
    fun a => .inl rfl, by
      rintro a b (h | ⟨σ, h, hb⟩)
      · exact .inl h.symm
      · obtain ⟨⟨τ, h1, h2⟩, -⟩ := hback _ _ _ _ h
        rw [hb] at h1 h2
        exact .inr ⟨τ, h1, h2⟩, by
      rintro a b d (h | ⟨σ, h, hb⟩) h'
      · rw [h]; exact h'
      · rcases h' with h' | ⟨ρ, h', hd⟩
        · rw [← h']; exact .inr ⟨σ, h, hb⟩
        · obtain ⟨⟨τ, h1, h2⟩, -⟩ := hback _ _ _ _ h
          rw [hb] at h1 h2
          obtain ⟨e1, e2⟩ := huniq _ _ _ _ _ _ h1 h'
          exact .inl (Prod.ext e1 (by rw [← h2, e2, hd]))⟩
  let rep : T × Fin 4 → T × Fin 4 := fun a => (Quotient.mk S a).out
  have hrep : ∀ a, S (rep a) a := fun a => Quotient.exact (Quotient.out_eq (Quotient.mk S a))
  -- The potential of a triangle.
  have tri : ∃ P : T × Fin 4 → Γ, ∀ t k t' σ, G t k t' σ → P (t, k) * el t k = P (t', σ k) := by
    have : ∀ a : T × Fin 4, ∃ g : Γ, (a = rep a → g = 1) ∧ (a ≠ rep a → g = el (rep a).1 (rep a).2) :=
      fun a => by
        by_cases h : a = rep a
        · exact ⟨1, fun _ => rfl, fun h' => absurd h h'⟩
        · exact ⟨_, fun h' => absurd h' h, fun _ => rfl⟩
    choose P h1 h2 using this
    refine ⟨P, fun t k t' σ h => ?_⟩
    have hs : S (t, k) (t', σ k) := .inr ⟨σ, h, rfl⟩
    have hr : rep (t', σ k) = rep (t, k) := congrArg Quotient.out (Quotient.sound (S.symm hs))
    have hn := hne _ _ _ _ h
    rcases hrep (t, k) with e | ⟨τ, hτ, e⟩
    · rw [h1 _ e.symm, one_mul, h2 (t', σ k) (by rw [hr, e]; exact hn), hr, e]
    · -- The representative is glued to `(t, k)`, so it is `(t', σ k)`.
      obtain ⟨⟨ρ, h3, h4⟩, -⟩ := hback _ _ _ _ hτ
      rw [e] at h3 h4
      obtain ⟨e1, e2⟩ := huniq _ _ _ _ _ _ h h3
      have e3 : rep (t, k) = (t', σ k) := Prod.ext e1.symm (by rw [e2]; exact h4.symm)
      rw [h1 (t', σ k) (by rw [hr, e3]), h2 (t, k) (by rw [e3]; exact hn.symm), e3]
      dsimp only
      rw [(hback _ _ _ _ h).2, inv_mul_cancel]
  obtain ⟨P, hP⟩ := tri
  have edge : ∀ (t : T) (A : Finset (Fin 4)), ∃ g : Γ,
      (∀ e : Sym2 (Fin 4), ¬ e.IsDiag → e.toFinset = A → g = pot t e) ∧
      ∀ k, A = {k}ᶜ → g = P (t, k) := by
    intro t A
    by_cases h : ∃ e : Sym2 (Fin 4), ¬ e.IsDiag ∧ e.toFinset = A
    · obtain ⟨e, he, hA⟩ := h
      refine ⟨pot t e, fun e' he' hA' => ?_, fun k hk => ?_⟩
      · have : e = e' := (show ∀ e e' : Sym2 (Fin 4), ¬ e.IsDiag → ¬ e'.IsDiag →
          e.toFinset = e'.toFinset → e = e' by decide) e e' he he' (hA.trans hA'.symm)
        rw [this]
      · exact absurd (hA.trans hk) ((show ∀ (e : Sym2 (Fin 4)) (k : Fin 4), ¬ e.IsDiag →
          e.toFinset ≠ {k}ᶜ by decide) e k he)
    · by_cases h' : ∃ k, A = {k}ᶜ
      · obtain ⟨k, hk⟩ := h'
        refine ⟨P (t, k), fun e he hA => absurd ⟨e, he, hA⟩ h, fun k' hk' => ?_⟩
        have : k = k' := (show ∀ k k' : Fin 4, ({k}ᶜ : Finset (Fin 4)) = {k'}ᶜ → k = k' by
          decide) k k' (hk.symm.trans hk')
        rw [this]
      · exact ⟨1, fun e he hA => absurd ⟨e, he, hA⟩ h, fun k hk => absurd ⟨k, hk⟩ h'⟩
  choose pot' h1 h2 using edge
  refine ⟨pot', fun t k t' σ h A hA hk => ?_⟩
  rcases (show ∀ (k : Fin 4) (A : Finset (Fin 4)), 2 ≤ A.card → k ∉ A →
      A = {k}ᶜ ∨ ∃ e : Sym2 (Fin 4), ¬ e.IsDiag ∧ e.toFinset = A ∧ k ∉ e by decide) k A hA hk with
    e | ⟨e, he, hA, hke⟩
  · rw [h2 t A k e, hP _ _ _ _ h, h2 t' _ (σ k)]
    rw [e]; ext i; simp [Finset.mem_map_equiv, Equiv.symm_apply_eq]
  · rw [h1 t A e he hA, hpot _ _ _ _ h e he hke, h1 t' _ (e.map σ)]
    · rwa [Sym2.isDiag_map σ.injective]
    · rw [← hA]; ext i
      rw [Sym2.mem_toFinset, Finset.mem_map_equiv, Sym2.mem_toFinset, Sym2.mem_map]
      exact ⟨fun ⟨a, ha, e⟩ => by rw [← e, σ.symm_apply_apply]; exact ha,
        fun ha => ⟨_, ha, σ.apply_symm_apply i⟩⟩

end Glue

end QOU.Core.SimplexGluing
