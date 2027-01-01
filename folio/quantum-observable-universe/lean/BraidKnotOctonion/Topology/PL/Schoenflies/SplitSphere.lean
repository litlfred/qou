/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ClosureLinkingNumber
import BraidKnotOctonion.Topology.PL.Schoenflies.ShiftDelta
import BraidKnotOctonion.Topology.PL.Schoenflies.SplitFlow

set_option autoImplicit false

/-!
# A link with parts on both sides of a polyhedral sphere is split

* `Triangles.TriSphere.isSplitLink` — a polygonal link misses a triangulated sphere in space and has points on both sides of it. Then the
  link is split: it is Δ-equivalent to a link that a horizontal plane divides.

*Why:* the sphere bounds a ball `X` (Alexander). Each edge of the link misses the sphere, so it lies inside `X` or outside `X`. Take a
height `c` above all vertices of the link. A movement of space carries `X` above `c` and keeps the edges outside `X` fixed
(`exists_split_flow`). The end map of the movement is a shift, so the moved link is Δ-equivalent to the old one (`IsShift.deltaEquiv`).
The moved link misses the plane at height `c`. Each component is connected, so it lies entirely above or entirely below.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- A connected set in two disjoint open sets lies in one of them. -/
lemma sub_or {E : Type} [TopologicalSpace E] {s A B : Set E} (hs : IsPreconnected s) (hA : IsOpen A) (hB : IsOpen B) (hd : Disjoint A B)
    (h : s ⊆ A ∪ B) : s ⊆ A ∨ s ⊆ B := by
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact Or.inl (empty_subset _)
  rcases h hx with h1 | h1
  · exact Or.inl (hs.subset_left_of_subset_union hA hB hd h ⟨x, hx, h1⟩)
  · exact Or.inr (hs.subset_right_of_subset_union hA hB hd h ⟨x, hx, h1⟩)

/-- A polygon that misses a horizontal plane lies on one side of it. -/
lemma Polygon.above_or_below (P : Polygon ℝ (Fin 3 → ℝ)) {c : ℝ} (h : ∀ x ∈ P.carrier, x 2 < c ∨ c < x 2) :
    (∀ a, P.v a 2 < c) ∨ ∀ a, c < P.v a 2 := by
  have step : ∀ i, (P.v i 2 < c → P.v (P.next i) 2 < c) ∧ (c < P.v i 2 → c < P.v (P.next i) 2) := fun i => by
    have h1 : P.edge i ⊆ {x | x 2 < c} ∪ {x | c < x 2} := fun x hx => h x (P.edge_subset_carrier i hx)
    have h2 := sub_or (convex_segment (𝕜 := ℝ) (P.v i) (P.v (P.next i))).isPreconnected (isOpen_lt (continuous_apply 2) continuous_const)
      (isOpen_lt continuous_const (continuous_apply 2)) (Set.disjoint_left.2 fun x (h3 : x 2 < c) (h4 : c < x 2) => lt_asymm h3 h4) h1
    have m1 := left_mem_segment ℝ (P.v i) (P.v (P.next i))
    have m2 := right_mem_segment ℝ (P.v i) (P.v (P.next i))
    rcases h2 with h2 | h2
    · exact ⟨fun _ => h2 m2, fun h3 => absurd (h2 m1) (lt_asymm h3)⟩
    · exact ⟨fun h3 => absurd (h2 m1) (lt_asymm h3), fun _ => h2 m2⟩
  have all : ∀ p : Fin (P.n + 1) → Prop, (∀ i, p i → p (P.next i)) → p 0 → ∀ a, p a := fun p hp h0 a => by
    induction a using Fin.induction with
    | zero => exact h0
    | succ k ih => exact P.next_castSucc_lt k ▸ hp _ ih
  rcases h _ (P.vertex_mem_carrier 0) with h0 | h0
  · exact Or.inl (all _ (fun i => (step i).1) h0)
  · exact Or.inr (all _ (fun i => (step i).2) h0)

/-- A link that misses a horizontal plane and has points on both sides of it is split by a horizontal plane. -/
lemma isPlaneSplitLink_of {M : PolygonalLink ℝ (Fin 3 → ℝ)} {c : ℝ} (h : ∀ x ∈ M.carrier, x 2 < c ∨ c < x 2)
    (h1 : ∃ x ∈ M.carrier, x 2 < c) (h2 : ∃ x ∈ M.carrier, c < x 2) : IsPlaneSplitLink M := by
  have side : ∀ i, (∀ a, (M.comp i).v a 2 < c) ∨ ∀ a, c < (M.comp i).v a 2 := fun i =>
    (M.comp i).above_or_below fun x hx => h x (M.comp_carrier_subset i hx)
  have low : Convex ℝ {x : Fin 3 → ℝ | x 2 < c} := (convex_Iio c).linear_preimage (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2)
  have high : Convex ℝ {x : Fin 3 → ℝ | c < x 2} := (convex_Ioi c).linear_preimage (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2)
  have sub : ∀ i, ∀ W : Set (Fin 3 → ℝ), Convex ℝ W → (∀ a, (M.comp i).v a ∈ W) → (M.comp i).carrier ⊆ W := fun i W hW hv =>
    iUnion_subset fun j => hW.segment_subset (hv _) (hv _)
  refine ⟨Finset.univ.filter fun i => (M.comp i).v 0 2 < c, ?_, ?_, c, fun i hi a => ?_, fun i hi a => ?_⟩
  · obtain ⟨x, hx, hxc⟩ := h1
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    refine ⟨i, Finset.mem_filter.2 ⟨Finset.mem_univ i, (side i).elim (fun h => h 0) fun h3 => ?_⟩⟩
    exact absurd (sub i _ high h3 hi) (lt_asymm hxc)
  · obtain ⟨x, hx, hxc⟩ := h2
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    refine ⟨i, Finset.mem_compl.2 fun h4 => ?_⟩
    rcases side i with h3 | h3
    · exact lt_asymm hxc (sub i _ low h3 hi)
    · exact lt_asymm (h3 0) (Finset.mem_filter.1 h4).2
  · rcases side i with h3 | h3
    · exact (h3 a).le
    · exact absurd (h3 0) (lt_asymm (Finset.mem_filter.1 hi).2)
  · rcases side i with h3 | h3
    · exact absurd (Finset.mem_filter.2 ⟨Finset.mem_univ i, h3 0⟩) hi
    · exact h3 a

variable {T : Type} [Fintype T] [DecidableEq T] {Q : Triangles T}

/-- **A link with parts on both sides of a polyhedral sphere is split.** Let `S` be a triangulated sphere in space, and let the
complement of `S` be the union of two disjoint open sets `A` and `B`. A polygonal link that misses `S` and has points in `A` and in `B`
is split. -/
theorem Triangles.TriSphere.isSplitLink (hQ : Q.TriSphere) {A B : Set (Fin 3 → ℝ)} (hA : IsOpen A) (hB : IsOpen B) (hd : Disjoint A B)
    (hAB : A ∪ B = (area ℝ Q.P Finset.univ)ᶜ) {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : Disjoint L.carrier (area ℝ Q.P Finset.univ))
    (hLA : (L.carrier ∩ A).Nonempty) (hLB : (L.carrier ∩ B).Nonempty) : IsSplitLink L := by
  obtain ⟨X, Y, h1, h2, -, ⟨oX, cX⟩, ⟨oY, cY⟩, move⟩ := hQ.exists_split_flow
  have cover : ∀ {x}, x ∈ L.carrier → x ∈ Xᶜ ∪ Yᶜ := fun {x} hx => by
    rw [← compl_inter, h2]; exact Set.disjoint_left.1 hL hx
  have disj : Disjoint Xᶜ Yᶜ := by
    rw [Set.disjoint_iff_inter_eq_empty, ← compl_union, h1, compl_univ]
  -- the link has points on both sides
  have both : (L.carrier ∩ Xᶜ).Nonempty ∧ (L.carrier ∩ Yᶜ).Nonempty := by
    obtain ⟨x, hx, xA⟩ := hLA
    obtain ⟨y, hy, yB⟩ := hLB
    have apart : ∀ W : Set (Fin 3 → ℝ), IsPreconnected W → W ⊆ Xᶜ ∪ Yᶜ → x ∈ W → y ∈ W → False := fun W hW hs hx hy => by
      rw [← compl_inter, h2, ← hAB] at hs
      rcases sub_or hW hA hB hd hs with h | h
      · exact Set.disjoint_left.1 hd (h hy) yB
      · exact Set.disjoint_left.1 hd xA (h hx)
    rcases cover hx with h3 | h3 <;> rcases cover hy with h4 | h4
    · exact (apart _ cX subset_union_left h3 h4).elim
    · exact ⟨⟨x, hx, h3⟩, ⟨y, hy, h4⟩⟩
    · exact ⟨⟨y, hy, h4⟩, ⟨x, hx, h3⟩⟩
    · exact (apart _ cY subset_union_right h3 h4).elim
  -- a height above the link
  obtain ⟨c, hc⟩ : ∃ c : ℝ, ∀ x ∈ L.carrier, x 2 < c := by
    obtain ⟨c, hc⟩ := ((vset_finite L).image fun x : Fin 3 → ℝ => x 2).bddAbove
    refine ⟨c + 1, fun x hx => ?_⟩
    obtain ⟨e, he, hx⟩ := mem_carrier.1 hx
    have low : Convex ℝ {x : Fin 3 → ℝ | x 2 < c + 1} :=
      (convex_Iio _).linear_preimage (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2)
    have hv : ∀ x ∈ vset L, x 2 < c + 1 := fun x hx => lt_of_le_of_lt (hc ⟨x, hx, rfl⟩) (lt_add_one c)
    exact low.segment_subset (hv _ ⟨e, he, rfl⟩) (hv _ (end_mem_vset he)) hx
  -- the edges outside of `X` stay
  have : Finite {e // e ∈ L.dedges ∧ Disjoint X (segment ℝ e.1 e.2)} := (L.dedges_finite.subset fun e he => he.1).to_subtype
  obtain ⟨F, V, -, hV, hF, up⟩ := move {e // e ∈ L.dedges ∧ Disjoint X (segment ℝ e.1 e.2)} (fun e => e.1.1) (fun e => e.1.2)
    (fun e => e.2.2) c
  have stay : ∀ x ∈ L.carrier, x ∈ Xᶜ → F 1 x = x := fun x hx hxX => by
    obtain ⟨e, he, hxe⟩ := mem_carrier.1 hx
    have h3 := sub_or (convex_segment (𝕜 := ℝ) e.1 e.2).isPreconnected oX oY disj fun y hy => cover (mem_carrier.2 ⟨e, he, hy⟩)
    rcases h3 with h3 | h3
    · exact hF.fix 1 x (hV ⟨e, he, Set.disjoint_right.2 h3⟩ hxe)
    · exact (Set.disjoint_left.1 disj hxX (h3 hxe)).elim
  have rise : ∀ x ∈ Yᶜ, c < F 1 x 2 := fun x hx => up x (by
    by_contra h; exact Set.disjoint_left.1 disj h hx)
  obtain ⟨M, hM⟩ := exists_mapsLink (hF.shift 1).isPL (F 1).injective L
  have hMc : M.carrier = F 1 '' L.carrier := by
    obtain ⟨K, h3, h4⟩ := id hM
    rw [h4.carrier, h3.carrier_eq]
  refine ⟨M, (hF.shift 1).deltaEquiv hM, isPlaneSplitLink_of (c := c) ?_ ?_ ?_⟩
  · rw [hMc]
    rintro _ ⟨x, hx, rfl⟩
    rcases cover hx with h3 | h3
    · exact Or.inl (by rw [stay x hx h3]; exact hc x hx)
    · exact Or.inr (rise x h3)
  · obtain ⟨x, hx, h3⟩ := both.1
    exact ⟨F 1 x, hMc ▸ ⟨x, hx, rfl⟩, by rw [stay x hx h3]; exact hc x hx⟩
  · obtain ⟨x, hx, h3⟩ := both.2
    exact ⟨F 1 x, hMc ▸ ⟨x, hx, rfl⟩, rise x h3⟩

end QOU.MathlibExt.PL
