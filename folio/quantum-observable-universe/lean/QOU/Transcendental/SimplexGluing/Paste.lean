import QOU.Transcendental.SimplexGluing.PasteMap
import Mathlib.Topology.Homeomorph.Defs

/-!
# SimplexGluing: extending a homeomorphism over a closed set

* `exists_paste`: a homeomorphism between the complements of two closed sets `A` and `B`. If `A` and `B` have
  neighbourhoods `φ` and `ψ` with the same parameters, on which the homeomorphism is `ψ ∘ φ⁻¹`, then it extends.

Archimedean step: T3 `exists_paste`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **Extending a homeomorphism over a closed set.** -/
theorem exists_paste {X Y W : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace W] {A : Set X}
    {B : Set Y} (hA : IsClosed A) (hB : IsClosed B) (f : {x // x ∉ A} ≃ {y // y ∉ B}) (cf : Continuous f)
    (cf' : Continuous f.symm) {φ : W → X} {ψ : W → Y} (hφ : IsOpenEmbedding φ) (hψ : IsOpenEmbedding ψ)
    (Aφ : A ⊆ range φ) (Bψ : B ⊆ range ψ) (hAB : ∀ w, φ w ∈ A ↔ ψ w ∈ B)
    (hf : ∀ w (h : φ w ∉ A), (f ⟨φ w, h⟩).1 = ψ w) :
    ∃ g : X ≃ Y, Continuous g ∧ Continuous g.symm ∧ (∀ x h, g x = (f ⟨x, h⟩).1) ∧ ∀ w, g (φ w) = ψ w := by
  obtain ⟨g, cg, g1, g2⟩ := exists_paste_map hA cf hφ hψ.continuous Aφ hf
  obtain ⟨g', cg', g1', g2'⟩ := exists_paste_map hB cf' hψ hφ.continuous Bψ fun w h => by
    have h' : φ w ∉ A := fun h' => h ((hAB w).1 h')
    have : (⟨ψ w, h⟩ : {y // y ∉ B}) = f ⟨φ w, h'⟩ := Subtype.ext (hf w h').symm
    rw [this, f.symm_apply_apply]
  refine ⟨⟨g, g', fun x => ?_, fun y => ?_⟩, cg, cg', g1, g2⟩
  · by_cases h : x ∈ A
    · obtain ⟨w, rfl⟩ := Aφ h
      rw [g2, g2']
    · rw [g1 x h, g1' _ (f ⟨x, h⟩).2, f.symm_apply_apply]
  · by_cases h : y ∈ B
    · obtain ⟨w, rfl⟩ := Bψ h
      rw [g2', g2]
    · rw [g1' y h, g1 _ (f.symm ⟨y, h⟩).2, f.apply_symm_apply]

end QOU.Core.SimplexGluing
