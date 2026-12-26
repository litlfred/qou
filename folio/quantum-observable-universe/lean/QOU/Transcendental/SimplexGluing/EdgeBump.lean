import QOU.Core.SurfaceGluing
import QOU.Transcendental.SimplexGluing.Proper

/-!
# SimplexGluing: a function on a surface that lives on the two triangles at an edge

* `exists_bump`: let `F k` be a function on the triangle that vanishes on the two edges other than `k`, and is
  carried along by renaming the vertices. Then the functions `F k₀` and `F k₁` on the two triangles at an edge,
  and `0` on the others, are one continuous function on the surface.

Archimedean step: T3 `exists_bump`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

open Point

/-- **A function on the two triangles at an edge.** -/
theorem exists_bump {S Z : Type*} [Finite S] [DecidableEq S] [TopologicalSpace Z] {E : Glue S (Fin 3)}
    (hS : E.IsSurf) {μ : S → Point (Fin 3) ℝ 2 → Z} (hμ : IsMarked μ) (hE : Respects ℝ E μ)
    (hp : ∀ s, IsProperMap (μ s)) {s₀ s₁ : S} {k₀ : Fin 3} {σ : Equiv.Perm (Fin 3)} (h01 : s₀ ≠ s₁)
    (he : E s₀ k₀ s₁ σ) {F : Fin 3 → Point (Fin 3) ℝ 2 → ℝ} (cF : ∀ k, Continuous (F k))
    (F0 : ∀ k i a, i ≠ k → a.coord i = 0 → F k a = 0)
    (Fσ : ∀ k (σ : Equiv.Perm (Fin 3)) a, F (σ k) (a.map σ) = F k a) :
    ∃ g : Z → ℝ, Continuous g ∧
      ∀ s a, g (μ s a) = if s = s₀ then F k₀ a else if s = s₁ then F (σ k₀) a else 0 := by
  let f : S → Point (Fin 3) ℝ 2 → ℝ := fun s a =>
    if s = s₀ then F k₀ a else if s = s₁ then F (σ k₀) a else 0
  -- The value on an edge.
  have val : ∀ s k a, a.coord k = 0 →
      f s a = if (s = s₀ ∧ k = k₀) ∨ (s = s₁ ∧ k = σ k₀) then F k a else 0 := by
    intro s k a ha
    change (if s = s₀ then F k₀ a else if s = s₁ then F (σ k₀) a else 0) = _
    by_cases h0 : s = s₀
    · subst h0
      by_cases hk : k = k₀
      · subst hk; rw [if_pos rfl, if_pos (.inl ⟨rfl, rfl⟩)]
      · rw [if_pos rfl, if_neg (by rintro (⟨-, h⟩ | ⟨h, -⟩) <;> [exact hk h; exact h01 h]), F0 _ k a hk ha]
    · by_cases h1 : s = s₁
      · subst h1
        by_cases hk : k = σ k₀
        · subst hk; rw [if_neg h0, if_pos rfl, if_pos (.inr ⟨rfl, rfl⟩)]
        · rw [if_neg h0, if_pos rfl, if_neg (by rintro (⟨h, -⟩ | ⟨-, h⟩) <;> [exact h0 h; exact hk h]),
            F0 _ k a hk ha]
      · rw [if_neg h0, if_neg h1, if_neg (by rintro (⟨h, -⟩ | ⟨h, -⟩) <;> [exact h0 h; exact h1 h])]
  have hf : Respects ℝ E f := by
    intro s k s' σ' e a ha
    rw [val s k a ha, val s' (σ' k) (a.map σ') ((map_coord _ _ _).trans ha), Fσ]
    refine if_congr ⟨?_, ?_⟩ rfl rfl
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · obtain ⟨rfl, rfl⟩ := hS.unique e he; exact .inr ⟨rfl, rfl⟩
      · obtain ⟨rfl, rfl⟩ := hS.unique e (hS.symm he); exact .inl ⟨rfl, σ.symm_apply_apply _⟩
    · have e' := hS.symm e
      have b : σ'⁻¹ (σ' k) = k := σ'.symm_apply_apply k
      rintro (⟨rfl, h⟩ | ⟨rfl, h⟩)
      · rw [h] at e' b
        obtain ⟨rfl, h'⟩ := hS.unique e' he
        exact .inr ⟨rfl, by rw [← h', b]⟩
      · rw [h] at e' b
        obtain ⟨rfl, h'⟩ := hS.unique e' (hS.symm he)
        refine .inl ⟨rfl, ?_⟩
        rw [← b, h']; exact σ.symm_apply_apply _
  have ex : ∀ z, ∃ y, ∀ s a, μ s a = z → f s a = y := fun z => by
    obtain ⟨s, a, rfl⟩ := hμ.surj z
    exact ⟨f s a, fun s' a' e => hf.of_rel (hS.rel_of_eq hμ hE e)⟩
  choose g hg using ex
  have cf : ∀ s, Continuous (f s) := fun s => by
    change Continuous fun a => if s = s₀ then F k₀ a else if s = s₁ then F (σ k₀) a else 0
    split_ifs
    · exact cF _
    · exact cF _
    · exact continuous_const
  refine ⟨g, continuous_iff_isClosed.2 fun D hD => ?_, fun s a => (hg _ s a rfl).symm⟩
  have : g ⁻¹' D = ⋃ s, μ s '' (f s ⁻¹' D) := by
    ext z
    constructor
    · intro hz
      obtain ⟨s, a, rfl⟩ := hμ.surj z
      exact Set.mem_iUnion.2 ⟨s, a, by change f s a ∈ D; rw [hg _ s a rfl]; exact hz, rfl⟩
    · intro hz
      obtain ⟨s, a, ha, rfl⟩ := Set.mem_iUnion.1 hz
      change g _ ∈ D
      rw [← hg _ s a rfl]; exact ha
  rw [this]
  exact isClosed_iUnion_of_finite fun s => (hp s).isClosedMap _ (hD.preimage (cf s))

end QOU.Core.SimplexGluing
