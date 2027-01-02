import QOU.Nuclear.FccUpTetrahedraCounting

/-!
# Counting tetrahedra of one orientation, every item

Content block `prop:fcc-up-tetrahedra-count`, with the mirror images `-t(v)`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FccUpTetrahedraCounting

open Finset

/-- **`prop:fcc-up-tetrahedra-count`, every item.** Let `t(v) = {v, v + (1,1,0), v + (1,0,1), v + (0,1,1)}` for `v ∈ ℤ³`.
(a) If `t(v)` and `t(w)` have two points in common, then `v = w`. Each point lies in exactly four of the sets `t(v)`.
(b) Let `X` be a finite set and let `T` be the number of `v` with `t(v) ⊆ X`. Then `T ≤ |X|`, and the tetrahedra have together exactly
    `4 T` different triangular faces.
(c) The same bounds hold for the mirror images `-t(v)`. If the coordinate sum of `v` is even, then so is that of each point of `t(v)`. -/
theorem fcc_up_tetrahedra_every_item :
    (∀ v p : Pt, p ∈ verts v ↔ p = v ∨ p = v + (1, 1, 0) ∨ p = v + (1, 0, 1) ∨ p = v + (0, 1, 1)) ∧
    (∀ v w : Pt, 2 ≤ (verts v ∩ verts w).card → v = w) ∧
    (∀ p : Pt, {w : Pt | p ∈ verts w}.ncard = 4) ∧
    (∀ X : Finset Pt, ∃ S : Finset Pt, (∀ v, v ∈ S ↔ verts v ⊆ X) ∧ S.card ≤ X.card ∧
      (S.biUnion fun v => (verts v).powersetCard 3).card = 4 * S.card) ∧
    (∀ X : Finset Pt, ∃ S : Finset Pt, (∀ v, v ∈ S ↔ (verts v).image (fun p => -p) ⊆ X) ∧ S.card ≤ X.card ∧
      (S.biUnion fun v => ((verts v).image fun p => -p).powersetCard 3).card = 4 * S.card) ∧
    ∀ v p : Pt, p ∈ verts v → Even (v.1 + v.2.1 + v.2.2) → Even (p.1 + p.2.1 + p.2.2) := by
  have hmem : ∀ v p : Pt, p ∈ verts v ↔ p = v ∨ p = v + (1, 1, 0) ∨ p = v + (1, 0, 1) ∨ p = v + (0, 1, 1) := fun v p => by
    rw [mem_verts, offsets]
    simp only [mem_insert, mem_singleton, sub_eq_iff_eq_add']
    rw [show v + ((0, 0, 0) : Pt) = v from add_zero v]
  have hneg : Function.Injective fun p : Pt => -p := neg_injective
  refine ⟨hmem, fun v w h => ?_, fun p => ?_, fun X => ⟨upTets X, fun _ => mem_upTets, card_upTets_le X, card_upFaces X⟩, fun X => ?_,
    fun v p hp hv => ?_⟩
  · obtain ⟨a, ha, b, hb, hab⟩ := one_lt_card.mp h
    rw [mem_inter] at ha hb
    exact eq_of_two_common_vertices hab ha.1 hb.1 ha.2 hb.2
  · have : {w : Pt | p ∈ verts w} = ↑(offsets.image fun s => p - s) := by
      ext w; rw [mem_coe, ← mem_verts_iff_base]; rfl
    rw [this, Set.ncard_coe_finset, card_bases]
  · have h : ∀ v, (verts v).image (fun p => -p) ⊆ X ↔ verts v ⊆ X.image fun p => -p := fun v => by
      constructor
      · intro h p hp; exact mem_image.2 ⟨-p, h (mem_image_of_mem _ hp), neg_neg p⟩
      · intro h p hp
        obtain ⟨a, ha, rfl⟩ := mem_image.1 hp
        obtain ⟨b, hb, hba⟩ := mem_image.1 (h ha)
        rw [← hba]; simpa using hb
    refine ⟨upTets (X.image fun p => -p), fun v => mem_upTets.trans (h v).symm,
      (card_upTets_le _).trans card_image_le, ?_⟩
    rw [← card_upFaces]
    rw [← card_image_of_injective (upFaces (X.image fun p => -p)) (image_injective hneg)]
    congr 1
    rw [upFaces, biUnion_image]
    refine biUnion_congr rfl fun v _ => ?_
    ext f
    simp only [faces, mem_image, mem_powersetCard]
    constructor
    · rintro ⟨hf, hc⟩
      refine ⟨f.image fun p => -p, ⟨fun p hp => ?_, by rw [card_image_of_injective _ hneg, hc]⟩, ?_⟩
      · obtain ⟨a, ha, rfl⟩ := mem_image.1 hp
        obtain ⟨b, hb, rfl⟩ := mem_image.1 (hf ha)
        simpa using hb
      · rw [image_image]; simp
    · rintro ⟨g, ⟨hg, hc⟩, rfl⟩
      exact ⟨image_subset_image hg, by rw [card_image_of_injective _ hneg, hc]⟩
  · obtain ⟨k, hk⟩ := hv
    rcases (hmem v p).1 hp with rfl | rfl | rfl | rfl
    · exact ⟨k, hk⟩
    all_goals exact ⟨k + 1, by simp only [Prod.fst_add, Prod.snd_add]; omega⟩

end QOU.Nuclear.FccUpTetrahedraCounting
