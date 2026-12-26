import QOU.Core.Cech.OrientedTriangulation

/-!
# The faces of an oriented triangulation and their subsets

For a closed connected oriented triangulated surface `T` (`OrientedTriangulation nV nF`), the
nonempty vertex sets that lie in a face are the `nV` vertices, the `nE` edges and the `nF` faces
(`card_sub_one`, `card_sub_two`, `card_sub_three`), so their alternating count is
`nV − nE + nF` (`face_count`). With
`MathlibExt.SimplicialComplexEuler.euler_simplicial` this identifies the combinatorial Euler
characteristic of `T` with the singular one of its realisation.
-/

set_option autoImplicit false

namespace CentralExtension.Cech.OrientedTriangulation

open Finset

variable {nV nF : ℕ} (T : OrientedTriangulation nV nF)

/-- The nonempty vertex sets that lie in a face. -/
noncomputable def subFaces : Finset (Finset (Fin nV)) :=
  ((univ.image T.tables.face).biUnion powerset).filter Finset.Nonempty

theorem mem_subFaces (S : Finset (Fin nV)) :
    S ∈ T.subFaces ↔ S.Nonempty ∧ ∃ f, S ⊆ T.tables.face f := by
  simp only [subFaces, mem_filter, mem_biUnion, mem_image, mem_univ, true_and, mem_powerset]
  constructor
  · rintro ⟨⟨_, ⟨f, rfl⟩, h⟩, hne⟩
    exact ⟨hne, f, h⟩
  · rintro ⟨hne, f, h⟩
    exact ⟨⟨_, ⟨f, rfl⟩, h⟩, hne⟩

theorem face_eq_image (f : Fin nF) : T.tables.face f = univ.image fun i => T.vert (f, i) := by
  ext u
  rw [T.mem_face_iff]
  simp

theorem card_face (f : Fin nF) : (T.tables.face f).card = 3 := by
  rw [face_eq_image, card_image_of_injective _ (T.corner_inj f), card_univ, Fintype.card_fin]

theorem vert_mem_face (d : Fin nF × Fin 3) : T.vert d ∈ T.tables.face d.1 :=
  (T.mem_face_iff _ _).2 ⟨d.2, rfl⟩

theorem tgt_mem_face (d : Fin nF × Fin 3) : T.tgt d ∈ T.tables.face d.1 :=
  (T.mem_face_iff _ _).2 ⟨d.2 + 1, rfl⟩

theorem card_sub_one : (T.subFaces.filter fun S => S.card = 1).card = nV := by
  have h : T.subFaces.filter (fun S => S.card = 1) =
      univ.map ⟨fun v : Fin nV => ({v} : Finset (Fin nV)), singleton_injective⟩ := by
    ext S
    simp only [mem_filter, mem_subFaces, mem_map, mem_univ, true_and, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨-, h1⟩
      obtain ⟨v, rfl⟩ := card_eq_one.1 h1
      exact ⟨v, rfl⟩
    · rintro ⟨v, rfl⟩
      obtain ⟨d, rfl⟩ := T.vert_surj v
      exact ⟨⟨singleton_nonempty _, d.1, singleton_subset_iff.2 (T.vert_mem_face d)⟩,
        card_singleton _⟩
  rw [h, card_map, card_univ, Fintype.card_fin]

theorem card_sub_three : (T.subFaces.filter fun S => S.card = 3).card = nF := by
  have hinj : Function.Injective T.tables.face := fun f g h => T.face_eq_of_subset f g h.le
  have h : T.subFaces.filter (fun S => S.card = 3) = univ.map ⟨T.tables.face, hinj⟩ := by
    ext S
    simp only [mem_filter, mem_subFaces, mem_map, mem_univ, true_and, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨⟨-, f, hf⟩, h3⟩
      exact ⟨f, (eq_of_subset_of_card_le hf (by rw [h3, T.card_face])).symm⟩
    · rintro ⟨f, rfl⟩
      refine ⟨⟨?_, f, subset_rfl⟩, T.card_face f⟩
      rw [← card_pos, T.card_face]
      norm_num
  rw [h, card_map, card_univ, Fintype.card_fin]

/-- The vertex pair of an edge. -/
def edgePair (e : T.Edge) : Finset (Fin nV) := {T.vert e.1, T.tgt e.1}

theorem edgePair_injective : Function.Injective T.edgePair := by
  rintro ⟨d, hd⟩ ⟨d', hd'⟩ h
  have h' : ({T.vert d, T.tgt d} : Set (Fin nV)) = {T.vert d', T.tgt d'} := by
    have := congrArg (fun s : Finset (Fin nV) => (s : Set (Fin nV))) h
    simpa [edgePair] using this
  rcases Set.pair_eq_pair_iff.1 h' with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Subtype.ext (T.dart_ext d d' h1 h2)
  · exact absurd (hd.trans (h2 ▸ hd'.trans_eq h1.symm)) (lt_irrefl _)

theorem card_sub_two : (T.subFaces.filter fun S => S.card = 2).card = T.nE := by
  have h : T.subFaces.filter (fun S => S.card = 2) =
      univ.map ⟨T.edgePair, T.edgePair_injective⟩ := by
    ext S
    simp only [mem_filter, mem_subFaces, mem_map, mem_univ, true_and, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨⟨-, f, hf⟩, h2⟩
      obtain ⟨a, b, hab, rfl⟩ := card_eq_two.1 h2
      obtain ⟨i, hi⟩ := (T.mem_face_iff f a).1 (hf (mem_insert_self a {b}))
      obtain ⟨j, hj⟩ := (T.mem_face_iff f b).1 (hf (mem_insert_of_mem (mem_singleton_self b)))
      have hij : i ≠ j := fun e => hab (by rw [← hi, ← hj, e])
      have hd : ∃ d : Fin nF × Fin 3, ({a, b} : Finset (Fin nV)) = {T.vert d, T.tgt d} := by
        have key : ∀ i j : Fin 3, i ≠ j → j = i + 1 ∨ i = j + 1 := by decide
        rcases key i j hij with rfl | rfl
        · exact ⟨(f, i), by rw [← hi, ← hj]; rfl⟩
        · exact ⟨(f, j), by rw [← hi, ← hj, pair_comm]; rfl⟩
      obtain ⟨d, hd⟩ := hd
      rw [hd]
      by_cases hlt : T.vert d < T.tgt d
      · exact ⟨⟨d, hlt⟩, rfl⟩
      · have hlt' : T.vert (T.rev d) < T.tgt (T.rev d) := by
          rw [T.tgt_rev, T.vert_rev]
          exact lt_of_le_of_ne (not_lt.1 hlt) (T.vert_ne_tgt d).symm
        refine ⟨⟨T.rev d, hlt'⟩, ?_⟩
        simp only [edgePair]
        rw [T.tgt_rev, T.vert_rev, pair_comm]
        rfl
    · rintro ⟨⟨d, hd⟩, rfl⟩
      refine ⟨⟨insert_nonempty _ _, d.1, ?_⟩, card_pair (T.vert_ne_tgt d)⟩
      exact insert_subset (T.vert_mem_face d) (singleton_subset_iff.2 (T.tgt_mem_face d))
  rw [h, card_map, card_univ]
  rfl

/-- **The alternating count of the nonempty vertex sets in a face is `nV − nE + nF`.** -/
theorem face_count :
    ∑ S ∈ T.subFaces, (-1 : ℤ) ^ (S.card + 1) = (nV : ℤ) - T.nE + nF := by
  have hmaps : ∀ S ∈ T.subFaces, S.card ∈ ({1, 2, 3} : Finset ℕ) := by
    intro S hS
    obtain ⟨hne, f, hf⟩ := (T.mem_subFaces S).1 hS
    have h1 := card_pos.2 hne
    have h3 := (card_le_card hf).trans_eq (T.card_face f)
    simp only [mem_insert, mem_singleton]
    omega
  rw [← sum_fiberwise_of_maps_to hmaps]
  have hfib : ∀ k : ℕ, ∑ S ∈ T.subFaces.filter (fun S => S.card = k), (-1 : ℤ) ^ (S.card + 1) =
      (T.subFaces.filter fun S => S.card = k).card * (-1 : ℤ) ^ (k + 1) := by
    intro k
    rw [sum_congr rfl fun S hS => by rw [(mem_filter.1 hS).2], sum_const, nsmul_eq_mul]
  rw [sum_insert (by decide), sum_insert (by decide), sum_singleton, hfib, hfib, hfib,
    T.card_sub_one, T.card_sub_two, T.card_sub_three]
  ring

end CentralExtension.Cech.OrientedTriangulation
