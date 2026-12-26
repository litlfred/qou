import Mathlib.Topology.ContinuousOn

/-!
# SimplexGluing: extending a map over a closed set

* `exists_paste_map`: a map from the complement of a closed set `A` to the complement of `B`. If `A` has a
  neighbourhood `φ` in which the map is `ψ ∘ φ⁻¹`, with `ψ` continuous, then it extends to a continuous map.

Archimedean step: T3 `exists_paste_map`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **Extending a map over a closed set.** -/
theorem exists_paste_map {X Y W : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace W] {A : Set X}
    {B : Set Y} (hA : IsClosed A) {f : {x // x ∉ A} → {y // y ∉ B}} (cf : Continuous f) {φ : W → X} {ψ : W → Y}
    (hφ : IsOpenEmbedding φ) (cψ : Continuous ψ) (Aφ : A ⊆ range φ)
    (hf : ∀ w (h : φ w ∉ A), (f ⟨φ w, h⟩).1 = ψ w) :
    ∃ g : X → Y, Continuous g ∧ (∀ x h, g x = (f ⟨x, h⟩).1) ∧ ∀ w, g (φ w) = ψ w := by
  have : ∀ x, ∃ y, (∀ h, y = (f ⟨x, h⟩).1) ∧ ∀ w, φ w = x → y = ψ w := fun x => by
    by_cases h : x ∈ A
    · obtain ⟨w, rfl⟩ := Aφ h
      exact ⟨ψ w, fun h' => absurd h h', fun w' e => by rw [hφ.injective e]⟩
    · exact ⟨(f ⟨x, h⟩).1, fun _ => rfl, fun w e => by subst e; exact hf w h⟩
  choose g hg hg' using this
  refine ⟨g, continuous_iff_continuousAt.2 fun x => ?_, hg, fun w => hg' _ w rfl⟩
  by_cases h : x ∈ A
  · obtain ⟨w, rfl⟩ := Aφ h
    refine (hφ.continuousAt_iff (f := φ) (g := g)).1 (cψ.continuousAt.congr ?_)
    exact Filter.Eventually.of_forall fun w => (hg' _ w rfl).symm
  · refine ((hA.isOpen_compl.isOpenEmbedding_subtypeVal).continuousAt_iff (x := (⟨x, h⟩ : {x // x ∉ A}))).1 ?_
    refine ((continuous_subtype_val.comp cf).continuousAt).congr ?_
    exact Filter.Eventually.of_forall fun x => (hg _ x.2).symm

end QOU.Core.SimplexGluing
