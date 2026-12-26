/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Topology.Connected.Clopen
import Mathlib.Data.Fintype.Card

/-!
# Two sides of a point on a cut

Bean `qou-eutb`: towards the Euler number of a closed surface from Radó's triangulation.

Let open, pairwise disjoint faces cover the complement of a set `Γ`. Take a point `x` and an open
neighbourhood `N` of it whose part off `Γ` splits into two preconnected pieces, each with `x` in
its closure. Then exactly the faces holding the two pieces have `x` in their closure: at most two
faces, and exactly two when no single face holds both pieces.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set

variable {X F : Type*} [TopologicalSpace X] (U : F → Set X) (Γ : Set X)

/-- A preconnected set off `Γ` lies in one face. -/
theorem exists_face_superset (hU : ∀ f, IsOpen (U f))
    (hdisj : Pairwise fun f g => Disjoint (U f) (U g)) (hcov : Γᶜ ⊆ ⋃ f, U f)
    {S : Set X} (hS : IsPreconnected S) (hSΓ : Disjoint S Γ) (hne : S.Nonempty) :
    ∃ f, S ⊆ U f := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨f, hf⟩ := mem_iUnion.1 (hcov (hSΓ.notMem_of_mem_left hy))
  refine ⟨f, ?_⟩
  have hopen : IsOpen (⋃ g ∈ ({f}ᶜ : Set F), U g) := isOpen_biUnion fun g _ => hU g
  have hcover : S ⊆ U f ∪ ⋃ g ∈ ({f}ᶜ : Set F), U g := by
    intro z hz
    obtain ⟨g, hg⟩ := mem_iUnion.1 (hcov (hSΓ.notMem_of_mem_left hz))
    by_cases h : g = f
    · exact Or.inl (h ▸ hg)
    · exact Or.inr (mem_biUnion (mem_compl_singleton_iff.2 h) hg)
  have hdis : Disjoint (U f) (⋃ g ∈ ({f}ᶜ : Set F), U g) := by
    rw [disjoint_iUnion₂_right]
    exact fun g hg => hdisj (Ne.symm (mem_compl_singleton_iff.1 hg))
  rcases isPreconnected_iff_subset_of_disjoint.1 hS _ _ (hU f) hopen hcover
      (by rw [hdis.inter_eq, inter_empty]) with h | h
  · exact h
  · exact absurd (h hy) (hdis.notMem_of_mem_left hf)

/-- **Two sides.** The faces with `x` in their closure are those holding the two pieces. -/
theorem closure_face_iff (hU : ∀ f, IsOpen (U f))
    (hdisj : Pairwise fun f g => Disjoint (U f) (U g)) (hcov : Γᶜ ⊆ ⋃ f, U f)
    (hUΓ : ∀ f, Disjoint (U f) Γ) {x : X} {N N₁ N₂ : Set X} (hN : IsOpen N) (hxN : x ∈ N)
    (hsplit : N \ Γ ⊆ N₁ ∪ N₂) (h₁ : N₁ ⊆ N \ Γ) (h₂ : N₂ ⊆ N \ Γ)
    (hc₁ : IsPreconnected N₁) (hc₂ : IsPreconnected N₂)
    (hx₁ : x ∈ closure N₁) (hx₂ : x ∈ closure N₂) :
    ∃ f₁ f₂, N₁ ⊆ U f₁ ∧ N₂ ⊆ U f₂ ∧ ∀ f, x ∈ closure (U f) ↔ f = f₁ ∨ f = f₂ := by
  have hd : ∀ {S : Set X}, S ⊆ N \ Γ → Disjoint S Γ := fun hS =>
    disjoint_left.2 fun _ hz => (hS hz).2
  obtain ⟨f₁, hf₁⟩ := exists_face_superset U Γ hU hdisj hcov hc₁ (hd h₁)
    (Set.Nonempty.of_closure ⟨x, hx₁⟩)
  obtain ⟨f₂, hf₂⟩ := exists_face_superset U Γ hU hdisj hcov hc₂ (hd h₂)
    (Set.Nonempty.of_closure ⟨x, hx₂⟩)
  refine ⟨f₁, f₂, hf₁, hf₂, fun f => ⟨fun hf => ?_, ?_⟩⟩
  · obtain ⟨y, hyN, hyf⟩ := mem_closure_iff.1 hf N hN hxN
    have hyΓ : y ∉ Γ := (hUΓ f).notMem_of_mem_left hyf
    rcases hsplit ⟨hyN, hyΓ⟩ with hy | hy
    · by_contra h
      push Not at h
      exact (hdisj h.1).notMem_of_mem_left hyf (hf₁ hy)
    · by_contra h
      push Not at h
      exact (hdisj h.2).notMem_of_mem_left hyf (hf₂ hy)
  · rintro (rfl | rfl)
    · exact closure_mono hf₁ hx₁
    · exact closure_mono hf₂ hx₂

/-- With the two pieces in different faces, exactly two faces have `x` in their closure. -/
theorem card_closure_face [Fintype F] [DecidableEq F] {x : X} [DecidablePred fun f => x ∈ closure (U f)]
    {f₁ f₂ : F} (hne : f₁ ≠ f₂) (h : ∀ f, x ∈ closure (U f) ↔ f = f₁ ∨ f = f₂) :
    (Finset.univ.filter fun f => x ∈ closure (U f)).card = 2 := by
  have : (Finset.univ.filter fun f => x ∈ closure (U f)) = {f₁, f₂} := by
    ext f; simp [h]
  rw [this, Finset.card_pair hne]

end MathlibExt.Rado
