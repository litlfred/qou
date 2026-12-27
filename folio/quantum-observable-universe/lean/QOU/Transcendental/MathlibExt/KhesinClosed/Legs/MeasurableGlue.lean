import QOU.Transcendental.MathlibExt.KhesinClosed.Legs.ExistsIndex

/-!
# Paths from all points into an open set: `measurable_glue`

One step towards `exists_legs`; see `Legs.lean`.

Archimedean step: T1 measurable_glue
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma measurable_glue {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y] {j : X → ℕ}
    (hj : Measurable j) {F : ℕ → X → Y} {S : ℕ → Set X} (hS : ∀ i, MeasurableSet (S i))
    (hjS : ∀ x, x ∈ S (j x)) (hF : ∀ i, Measurable ((S i).restrict (F i))) :
    Measurable fun x => F (j x) x := fun A hA => by
  have h1 : (fun x => F (j x) x) ⁻¹' A = ⋃ i,
      j ⁻¹' {i} ∩ (Subtype.val '' ((S i).restrict (F i) ⁻¹' A)) := by
    ext x
    simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_singleton_iff, mem_image,
      Subtype.exists, restrict_apply]
    constructor
    · intro h; exact ⟨j x, rfl, x, hjS x, h, rfl⟩
    · rintro ⟨i, h2, y, hy, h3, rfl⟩; rw [h2]; exact h3
  rw [h1]
  exact MeasurableSet.iUnion fun i => (hj (measurableSet_singleton i)).inter
    ((MeasurableEmbedding.subtype_coe (hS i)).measurableSet_image.2 (hF i hA))

end

end MathlibExt.KhesinClosed
