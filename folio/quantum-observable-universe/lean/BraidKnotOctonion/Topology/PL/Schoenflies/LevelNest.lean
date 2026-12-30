/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.PlaneDisc

set_option autoImplicit false

/-!
# Discs just below and just above a level

At one level let `δ i` be the curves of a surface just below the level and `γ j` those just above it. They bound discs `U i`
and `L j` of the plane. The curves are the same outside of a connected set `G` of the plane.

* `IsTriDisc.cross_of_disjoint` : if `G` misses the lower curves, and `γ j` has a point inside `U i`, then `L j` is contained
  in `U i`.
* `IsTriDisc.cross_of_swap` : the same if `G` misses the upper curves.
* `IsTriDisc.inner` : if `L j` is contained in `U i`, then `δ i` has no point inside `L j`.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

/-- A union of connected sets over the edges of a loop is connected, if the sets of consecutive edges meet. -/
lemma isPreconnected_biUnion_loop {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hC : IsLoop C)
    {f : (Fin 3 → ℝ) × (Fin 3 → ℝ) → Set (Fin 3 → ℝ)} (hf : ∀ e ∈ C, IsPreconnected (f e))
    (hm : ∀ a b v, (a, b) ∈ C → (b, v) ∈ C → (f (a, b) ∩ f (b, v)).Nonempty) : IsPreconnected (⋃ e ∈ C, f e) := by
  refine IsPreconnected.biUnion_of_reflTransGen (t := {e | e ∈ C}) hf fun e he g hg => ?_
  set R : (Fin 3 → ℝ) × (Fin 3 → ℝ) → (Fin 3 → ℝ) × (Fin 3 → ℝ) → Prop := fun i j => (f i ∩ f j).Nonempty ∧ i ∈ {e | e ∈ C}
  set E := ((Finset.finite_toSet C).subset (fun _ h => h.1 : {g | g ∈ C ∧ Relation.ReflTransGen R e g} ⊆ ↑C)).toFinset with hE
  have mE : ∀ {g}, g ∈ E ↔ g ∈ C ∧ Relation.ReflTransGen R e g := fun {g} => Set.Finite.mem_toFinset _
  have := hC.conn E (fun g h => (mE.1 h).1) ⟨e, mE.2 ⟨he, .refl⟩⟩ fun a b c h1 h2 => mE.2 ⟨h2, (mE.1 h1).2.tail
    ⟨hm a b c (mE.1 h1).1 h2, (mE.1 h1).1⟩⟩
  exact (mE.1 (this ▸ hg : g ∈ E)).2

/-- **A loop of edges is connected.** -/
lemma isPreconnected_loop {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hC : IsLoop C) : IsPreconnected (edgeUnion ℝ C) :=
  isPreconnected_biUnion_loop hC (fun _ _ => (convex_segment _ _).isPreconnected) fun _ b _ _ _ =>
    ⟨b, right_mem_segment ℝ _ _, left_mem_segment ℝ _ _⟩

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ} {c : ℝ} {D J L γ U δ : Set (Fin 3 → ℝ)}

namespace IsTriDisc

lemma bd_subset (h : IsTriDisc D J) : J ⊆ D := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
  exact Δ.edgeUnion_subset fun _ h => (mem_bd.1 h).1

lemma isClosed (h : IsTriDisc D J) : IsClosed D := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
  exact isClosed_area _ _

lemma isClosed_bd (h : IsTriDisc D J) : IsClosed J := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
  refine Set.Finite.isClosed_biUnion (Finset.finite_toSet _) fun e _ => ?_
  rw [← convexHull_pair]
  exact (Set.toFinite _).isClosed_convexHull ℝ

lemma isPreconnected_bd (h : IsTriDisc D J) : IsPreconnected J := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
  exact isPreconnected_loop hΔ.isLoop

lemma isPreconnected_inside (h : IsTriDisc D J) : IsPreconnected (D \ J) := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
  exact Δ.isPreconnected_interior hΔ.conn

lemma subset_closure_inside (h : IsTriDisc D J) : D ⊆ closure (D \ J) := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
  exact Δ.subset_closure_interior

lemma eventually_mem (he : φ e = 1) (h : IsTriDisc D J) (hc : ∀ x ∈ D, φ x = c) {x : Fin 3 → ℝ} (hx : x ∈ D) (hxJ : x ∉ J) :
    ∀ᶠ y in 𝓝 x, φ y = c → y ∈ D \ J := by
  have hcl := h.isClosed_bd
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
  have hlev : ∀ t k, φ (Δ.P t k) = c := fun t k => hc _ (Set.mem_iUnion₂.2 ⟨t, mem_univ _, subset_convexHull ℝ _ ⟨k, rfl⟩⟩)
  filter_upwards [area_nhds he hlev hΔ.simple hx hxJ, hcl.isOpen_compl.mem_nhds hxJ] with y h1 h2 h3
  exact ⟨h1 h3, h2⟩

/-- The boundary of a disc has no point inside a smaller disc. -/
theorem inner (he : φ e = 1) (hU : IsTriDisc U δ) (hUc : ∀ x ∈ U, φ x = c) (hL : IsTriDisc L γ) (hLc : ∀ x ∈ L, φ x = c)
    (h : L ⊆ U) : Disjoint δ (L \ γ) := by
  rw [Set.disjoint_left]
  intro x h1 h2
  refine hU.not_nhds he hUc h1 ?_
  filter_upwards [hL.eventually_mem he hLc h2.1 h2.2] with y h3 h4
  exact h (h3 h4).1

/-- **Curves above and discs below.** The curve `γ` is outside of the closure of `G` a part of the disjoint curves `δ i`, and the
connected set `G` does not meet these curves. If `γ` has a point inside `U i`, the disc of `γ` is contained in `U i`. -/
theorem cross_of_disjoint (he : φ e = 1) {ι : Type} [Finite ι] {U δ : ι → Set (Fin 3 → ℝ)} (hU : ∀ i, IsTriDisc (U i) (δ i))
    (hUc : ∀ i, ∀ x ∈ U i, φ x = c) (hdis : ∀ i j, i ≠ j → Disjoint (δ i) (δ j)) (hL : IsTriDisc L γ) (hLc : ∀ x ∈ L, φ x = c)
    {G : Set (Fin 3 → ℝ)} (hG : IsPreconnected G) (hGc : ∀ x ∈ G, φ x = c) (hGd : ∀ i, Disjoint G (δ i))
    (hout : ∀ x ∈ γ, x ∉ closure G → ∃ i, x ∈ δ i) {i : ι} (h : (γ ∩ (U i \ δ i)).Nonempty) : L ⊆ U i := by
  have hγc : ∀ x ∈ γ, φ x = c := fun x hx => hLc x (hL.bd_subset hx)
  -- near a point of `δ i` there are no other lower curves
  have hloc : ∀ x ∈ δ i, ∀ᶠ y in 𝓝 x, ∀ j, y ∈ δ j → j = i := fun x hx => by
    refine Filter.eventually_all.2 fun j => ?_
    by_cases hj : j = i
    · exact Filter.Eventually.of_forall fun _ _ => hj
    · filter_upwards [(hU j).isClosed_bd.isOpen_compl.mem_nhds fun h' => Set.disjoint_left.1 (hdis j i hj) h' hx] with y h1 h2
      exact absurd h2 h1
  refine (hU i).subset_of_bd he (hUc i) hL hLc ?_
  obtain ⟨x₀, h1, h2, h3⟩ := h
  rcases subset_or_disjoint_of_isClosed hG (hU i).isClosed fun x hx hxU => by
    filter_upwards [(hU i).eventually_mem he (hUc i) hxU (Set.disjoint_left.1 (hGd i) hx)] with y hy h
    exact (hy (hGc y h)).1 with g | g
  · refine (subset_or_disjoint_of_isClosed hL.isPreconnected_bd (hU i).isClosed fun x hx hxU => ?_).resolve_right fun h =>
      Set.disjoint_left.1 h h1 h2
    by_cases hxd : x ∈ δ i
    · filter_upwards [hloc x hxd] with y h4 h5
      by_cases hy : y ∈ closure G
      · exact closure_minimal g (hU i).isClosed hy
      · obtain ⟨j, hj⟩ := hout y h5 hy
        exact (hU i).bd_subset (h4 j hj ▸ hj)
    · filter_upwards [(hU i).eventually_mem he (hUc i) hxU hxd] with y h4 h5
      exact (h4 (hγc y h5)).1
  · -- the points off the inside of `U i`
    have hopen : ∀ x ∈ U i \ δ i, ∀ᶠ y in 𝓝 x, φ y = c → y ∈ U i \ δ i := fun x hx => (hU i).eventually_mem he (hUc i) hx.1 hx.2
    have hcl : IsClosed (closure (γ \ (U i \ δ i))) := isClosed_closure
    have key := subset_or_disjoint_of_isClosed hL.isPreconnected_bd hcl fun x hx hxA => by
      have hxV : x ∉ U i \ δ i := fun h' => by
        obtain ⟨y, h4, h5⟩ := mem_closure_iff_nhds.1 hxA _ (hopen x h')
        exact h5.2 (h4 (hγc y h5.1))
      have : ∀ᶠ y in 𝓝 x, y ∈ γ → y ∉ U i \ δ i := by
        by_cases hxU : x ∈ U i
        · have hxd : x ∈ δ i := by_contra fun h' => hxV ⟨hxU, h'⟩
          filter_upwards [hloc x hxd] with y h4 h5 h6
          have hy : y ∉ closure G := fun h' => by
            obtain ⟨z, h7, h8⟩ := mem_closure_iff_nhds.1 h' _ (hopen y h6)
            exact Set.disjoint_left.1 g h8 (h7 (hGc z h8)).1
          obtain ⟨j, hj⟩ := hout y h5 hy
          exact h6.2 (h4 j hj ▸ hj)
        · filter_upwards [(hU i).isClosed.isOpen_compl.mem_nhds hxU] with y h4 _ h6
          exact h4 h6.1
      filter_upwards [this] with y h4 h5
      exact subset_closure ⟨h5, h4 h5⟩
    refine fun x hx => by_contra fun h' => ?_
    rcases key with key | key
    · obtain ⟨y, h4, h5⟩ := mem_closure_iff_nhds.1 (key h1) _ (hopen x₀ ⟨h2, h3⟩)
      exact h5.2 (h4 (hγc y h5.1))
    · exact Set.disjoint_left.1 key hx (subset_closure ⟨hx, fun h => h' h.1⟩)

/-- **The same when the statement holds with the two sides exchanged.** -/
theorem cross_of_swap (he : φ e = 1) (hU : IsTriDisc U δ) (hUc : ∀ x ∈ U, φ x = c) (hL : IsTriDisc L γ) (hLc : ∀ x ∈ L, φ x = c)
    (hs : (δ ∩ (L \ γ)).Nonempty → U ⊆ L) (h : (γ ∩ (U \ δ)).Nonempty) : L ⊆ U := by
  obtain ⟨x, h1, h2, h3⟩ := h
  have hd : Disjoint (L \ γ) δ := by
    rw [Set.disjoint_right]
    intro y h4 h5
    exact Set.disjoint_left.1 (hL.inner he hLc hU hUc (hs ⟨y, h4, h5⟩)) h1 ⟨h2, h3⟩
  have key := (subset_or_disjoint_of_isClosed hL.isPreconnected_inside hU.isClosed fun y hy hyU => by
    filter_upwards [hU.eventually_mem he hUc hyU (Set.disjoint_left.1 hd hy)] with z h4 h5
    exact (h4 (hLc z h5.1)).1).resolve_right fun g => by
      obtain ⟨z, h4, h5⟩ := mem_closure_iff_nhds.1 (hL.subset_closure_inside (hL.bd_subset h1)) _ (hU.eventually_mem he hUc h2 h3)
      exact Set.disjoint_left.1 g h5 (h4 (hLc z h5.1)).1
  exact hL.subset_closure_inside.trans (closure_minimal key hU.isClosed)

end IsTriDisc

end QOU.MathlibExt.PL
