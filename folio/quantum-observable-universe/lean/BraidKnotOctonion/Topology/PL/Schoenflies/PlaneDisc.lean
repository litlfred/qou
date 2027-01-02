/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.PrismSphere
import BraidKnotOctonion.Topology.PL.Schoenflies.Tubes
import BraidKnotOctonion.Topology.PL.Seifert.PlaneMesh

set_option autoImplicit false

/-!
# Discs in a plane are determined by their boundaries

Let `D` be a triangulated disc with the boundary `J` in a plane.

* `IsTriDisc.subset_of_bd` : a disc of the plane whose boundary is in `D` is contained in `D`.
* `IsTriDisc.eq_of_bd` : two discs of the plane with the same boundary are equal.
* `IsTriDisc.not_nhds` : near each point of `J` there are points of the plane that are not in `D`.

**Why.** Put `D` in the interior of the top of a prism. The curve `J` has two sides on the boundary of the prism, and one of
them is `D`. So the other side is connected, and it contains the bottom of the prism.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

/-- A connected set is inside a closed set or disjoint from it, if its part in the closed set is open in it. -/
lemma subset_or_disjoint_of_isClosed {E : Type*} [TopologicalSpace E] {S A : Set E} (hS : IsPreconnected S) (hA : IsClosed A)
    (h : ∀ x ∈ S, x ∈ A → ∀ᶠ y in 𝓝 x, y ∈ S → y ∈ A) : S ⊆ A ∨ Disjoint S A := by
  by_contra hcon
  rw [not_or, Set.not_subset, Set.not_disjoint_iff] at hcon
  obtain ⟨⟨a, h1, h2⟩, b, h3, h4⟩ := hcon
  obtain ⟨z, hz, h5, h6⟩ := hS Aᶜ (interior {y | y ∈ S → y ∈ A}) hA.isOpen_compl isOpen_interior
    (fun x hx => or_iff_not_imp_left.2 fun h' => mem_interior_iff_mem_nhds.2 (h x hx (not_not.1 h'))) ⟨a, h1, h2⟩
    ⟨b, h3, mem_interior_iff_mem_nhds.2 (h b h3 h4)⟩
  exact h5 (interior_subset h6 hz)

/-- A point of a triangle that is on no edge is an inner point. -/
lemma mem_openTri {p : Fin 3 → Fin 3 → ℝ} {x : Fin 3 → ℝ} (hx : x ∈ convexHull ℝ (Set.range p))
    (h : ∀ k, x ∉ segment ℝ (p k) (p (k + 1))) : x ∈ openTri p := by
  obtain ⟨w, h0, h1, rfl⟩ := mem_hull_range.1 hx
  rw [Fin.sum_univ_three] at h1 h
  refine ⟨w, fun k => lt_of_le_of_ne (h0 k) fun e => ?_, by rw [Fin.sum_univ_three]; exact h1, rfl⟩
  fin_cases k
  · exact h 1 ⟨w 1, w 2, h0 1, h0 2, by change 0 = w 0 at e; linarith, by
      change 0 = w 0 at e
      change w 1 • p 1 + w 2 • p 2 = _
      rw [← e]; module⟩
  · exact h 2 ⟨w 2, w 0, h0 2, h0 0, by change 0 = w 1 at e; linarith, by
      change 0 = w 1 at e
      change w 2 • p 2 + w 0 • p 0 = _
      rw [← e]; module⟩
  · exact h 0 ⟨w 0, w 1, h0 0, h0 1, by change 0 = w 2 at e; linarith, by
      change 0 = w 2 at e
      change w 0 • p 0 + w 1 • p 1 = _
      rw [← e]; module⟩

/-- The edges of a set of triangles are in these triangles. -/
lemma Triangles.edgeUnion_subset {S : Type} [DecidableEq S] (Q : Triangles S) {X : Finset S} {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
    (hC : C ⊆ dirs Q.P X) : edgeUnion ℝ C ⊆ area ℝ Q.P X := fun x hx => by
  obtain ⟨a, ha, hx⟩ := Set.mem_iUnion₂.1 hx
  obtain ⟨t, ht, k, rfl⟩ := mem_dirs.1 (hC ha)
  exact Set.mem_iUnion₂.2 ⟨t, ht, (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (Set.mem_range_self k))
    (subset_convexHull ℝ _ (Set.mem_range_self (k + 1))) hx⟩

/-- Near an inner point of a triangle the surface is this triangle. -/
lemma Triangles.near_openTri {S : Type} [Fintype S] (Q : Triangles S) {t : S} {x : Fin 3 → ℝ} (hx : x ∈ openTri (Q.P t)) :
    ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → y ∈ convexHull ℝ (Set.range (Q.P t)) := by
  have h1 : ∀ u, ∀ᶠ y in 𝓝 x, y ∈ convexHull ℝ (Set.range (Q.P u)) → y ∈ convexHull ℝ (Set.range (Q.P t)) := fun u => by
    by_cases hu : x ∈ convexHull ℝ (Set.range (Q.P u))
    · have h2 := Q.range_subset_of_mem hx hu
      have h3 : Set.range (Q.P t) = Set.range (Q.P u) := Set.eq_of_subset_of_ncard_le h2 (by
        rw [← Set.image_univ, ← Set.image_univ, Set.ncard_image_of_injective _ (Q.injective u),
          Set.ncard_image_of_injective _ (Q.injective t)]) (Set.finite_range _)
      rw [h3]; exact Filter.Eventually.of_forall fun _ h => h
    · filter_upwards [((Set.finite_range (Q.P u)).isClosed_convexHull ℝ).isOpen_compl.mem_nhds hu] with y h1 h2
      exact absurd h2 h1
  filter_upwards [Filter.eventually_all.2 h1] with y hy h
  obtain ⟨u, -, hu⟩ := Set.mem_iUnion₂.1 h
  exact hy u hu

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ} {c : ℝ} {D J D' J' : Set (Fin 3 → ℝ)}

/-- **The outside of a disc in a face of a prism is connected.** -/
theorem IsTriDisc.exists_outside (he : φ e = 1) (hD : IsTriDisc D J) (hc : ∀ x ∈ D, φ x = c) {Z : Set (Fin 3 → ℝ)}
    (hZ : Z.Finite) (hZc : ∀ z ∈ Z, φ z = c) :
    ∃ M : Set (Fin 3 → ℝ), IsPreconnected (M \ D) ∧ D ⊆ M ∧ convexHull ℝ Z ⊆ M ∧ (∃ x ∈ M, φ x ≠ c) ∧ J ⊆ closure (M \ D) ∧
      (∀ x ∈ D, ∀ᶠ y in 𝓝 x, y ∈ M → φ y = c) ∧ ∀ x ∈ convexHull ℝ Z, ∀ᶠ y in 𝓝 x, y ∈ M → φ y = c := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := hD
  have hfin : (Z ∪ ⋃ t, Set.range (Δ.P t)).Finite := hZ.union (Set.finite_iUnion fun t => Set.finite_range _)
  have hDs : area ℝ Δ.P univ ⊆ convexHull ℝ (Z ∪ ⋃ t, Set.range (Δ.P t)) := Set.iUnion₂_subset fun t _ =>
    convexHull_mono ((Set.subset_iUnion (fun t => Set.range (Δ.P t)) t).trans Set.subset_union_right)
  have hlev : ∀ t k, φ (Δ.P t k) = c := fun t k => hc _ (Set.mem_iUnion₂.2 ⟨t, mem_univ _, subset_convexHull ℝ _ ⟨k, rfl⟩⟩)
  obtain ⟨p, hp, hpc, hin⟩ := exists_bigTriangle he hfin (c := c) (by
    rintro z (hz | hz)
    · exact hZc z hz
    · obtain ⟨t, k, rfl⟩ := Set.mem_iUnion.1 hz
      exact hlev t k)
  obtain ⟨Q, hQ, hQP⟩ := exists_prism_sphere he hpc hp one_ne_zero
  have q0 : Q.P 0 0 = p 0 := by rw [hQP]; rfl
  have q1 : Q.P 0 1 = p 2 := by rw [hQP]; rfl
  have q2 : Q.P 0 2 = p 1 := by rw [hQP]; rfl
  have hr : Set.range (Q.P 0) = Set.range p := by
    rw [Q.range_eq, q0, q1, q2]
    ext x
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_range, Fin.exists_fin_succ, Fin.exists_fin_zero]
    constructor
    · rintro (rfl | rfl | rfl) <;> simp
    · rintro (h | h | h | h) <;> simp_all
  have hop : ∀ {x}, x ∈ convexHull ℝ (Z ∪ ⋃ t, Set.range (Δ.P t)) → x ∈ openTri (Q.P 0) := fun {x} hx =>
    openTri_congr hp hr.symm (mem_openTri (hin x hx).1 (hin x hx).2)
  have hsub : openTri (Q.P 0) ⊆ area ℝ Q.P univ := (openTri_subset _).trans
    (Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ 0))
  have hnear : ∀ {x}, x ∈ convexHull ℝ (Z ∪ ⋃ t, Set.range (Δ.P t)) → ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → φ y = c := fun hx => by
    filter_upwards [Q.near_openTri (hop hx)] with y hy h
    refine level_hull ?_ y (hy h)
    rw [hr]; rintro _ ⟨k, rfl⟩; exact hpc k
  have hDM : area ℝ Δ.P univ ⊆ area ℝ Q.P univ := fun x hx => hsub (hop (hDs hx))
  have hb : ∃ x ∈ area ℝ Q.P univ, φ x ≠ c := by
    refine ⟨Q.P 1 0, Set.mem_iUnion₂.2 ⟨1, mem_univ _, subset_convexHull ℝ _ ⟨0, rfl⟩⟩, ?_⟩
    rw [hQP]
    change φ (p 0 + (1 : ℝ) • e) ≠ c
    rw [map_add, map_smul, he, hpc]; simp
  have hJD : edgeUnion ℝ (bd Δ.P univ) ⊆ area ℝ Δ.P univ := Δ.edgeUnion_subset fun _ h => (mem_bd.1 h).1
  obtain ⟨S', T', _, _, _, _, Q', Δ', hQ', hΔ', hA, hB, hC, hed, -, -⟩ := hQ.exists_sync hΔ (hJD.trans hDM)
  have hlev' : ∀ t k, φ (Δ'.P t k) = c := fun t k => hc _ (by
    rw [← hB]; exact Set.mem_iUnion₂.2 ⟨t, mem_univ _, subset_convexHull ℝ _ ⟨k, rfl⟩⟩)
  have hin' : ∀ x ∈ area ℝ Q.P univ, x ∈ area ℝ Δ.P univ → x ∉ edgeUnion ℝ (bd Δ.P univ) →
      ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → y ∈ area ℝ Δ.P univ := fun x _ hx hxJ => by
    filter_upwards [hnear (hDs hx), area_nhds he hlev hΔ.simple hx hxJ] with y h1 h2 h3
    exact h2 (h1 h3)
  suffices h : IsPreconnected (area ℝ Q.P univ \ area ℝ Δ.P univ) ∧
      edgeUnion ℝ (bd Δ.P univ) ⊆ closure (area ℝ Q.P univ \ area ℝ Δ.P univ) from
    ⟨area ℝ Q.P univ, h.1, hDM, fun x hx => hsub (hop (convexHull_mono Set.subset_union_left hx)), hb, h.2,
      fun x hx => hnear (hDs hx), fun x hx => hnear (convexHull_mono Set.subset_union_left hx)⟩
  have hclD : IsClosed (area ℝ Δ.P univ) := isClosed_area _ _
  -- the two sides of the boundary
  rw [← hA] at hin' hDM hb ⊢
  rw [← hC] at hin' hJD ⊢
  obtain ⟨t₀, -⟩ := hΔ.conn.1
  obtain ⟨d, hd, hdJ⟩ : ∃ d ∈ area ℝ Δ.P univ, d ∉ edgeUnion ℝ (bd Δ'.P univ) := by
    rw [hC]
    exact ⟨_, Set.mem_iUnion₂.2 ⟨t₀, mem_univ _, openTri_subset _ (center_mem _)⟩,
      Set.disjoint_left.1 (Δ.openTri_disjoint_edgeUnion t₀ fun e h => (mem_bd.1 h).1) (center_mem _)⟩
  set A := area ℝ Δ.P univ
  clear hsub hop hr q0 q1 q2 hQP hin hnear hB
  set C := bd Δ'.P univ with hCdef
  have hCl : IsLoop C := hΔ'.isLoop
  obtain ⟨X, hbX, hcX, -, hcY, -, -⟩ := Q'.exists_sides hQ'.conn hQ'.closed hQ'.euler hCl
    (fun e he => (hed e.1 e.2 he).1) fun a b h h' => (mem_bd.1 h).2 (mem_bd.1 h').1
  have hbY : edgeUnion ℝ (bd Q'.P (univ \ X)) = edgeUnion ℝ C := by
    rw [bd_sdiff Q'.coh hQ'.closed (subset_univ _), hbX, edgeUnion_swap]
  have hU : area ℝ Q'.P univ = area ℝ Q'.P X ∪ area ℝ Q'.P (univ \ X) := by
    ext x
    simp only [area, Set.mem_union, Set.mem_iUnion, exists_prop, mem_univ, true_and, mem_sdiff]
    constructor
    · rintro ⟨t, h⟩
      by_cases h' : t ∈ X
      exacts [Or.inl ⟨t, h', h⟩, Or.inr ⟨t, h', h⟩]
    · rintro (⟨t, -, h⟩ | ⟨t, -, h⟩) <;> exact ⟨t, h⟩
  have sides : ∀ Y : Finset S', Conn Q'.P Y → edgeUnion ℝ (bd Q'.P Y) = edgeUnion ℝ C →
      (area ℝ Q'.P Y \ edgeUnion ℝ C ⊆ A ∨ Disjoint (area ℝ Q'.P Y \ edgeUnion ℝ C) A) ∧
        IsPreconnected (area ℝ Q'.P Y \ edgeUnion ℝ C) ∧ edgeUnion ℝ C ⊆ closure (area ℝ Q'.P Y \ edgeUnion ℝ C) := by
    intro Y hY hb
    have hYM : area ℝ Q'.P Y ⊆ area ℝ Q'.P univ := Set.iUnion₂_subset fun t _ =>
      Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q'.P j))) (mem_univ t)
    have h1 := Q'.isPreconnected_interior hY
    rw [hb] at h1
    refine ⟨subset_or_disjoint_of_isClosed h1 hclD fun x hx hxD => ?_, h1, ?_⟩
    · filter_upwards [hin' x (hYM hx.1) hxD hx.2] with y hy h
      exact hy (hYM h.1)
    · have h2 := (Q'.part Y).subset_closure_interior
      rw [Triangles.area_part, Triangles.bd_part, hb] at h2
      refine Set.Subset.trans ?_ h2
      rw [← hb]
      exact Q'.edgeUnion_subset fun _ h => (mem_bd.1 h).1
  -- the side that is not the disc
  have fin : ∀ Y Y' : Finset S', area ℝ Q'.P univ = area ℝ Q'.P Y ∪ area ℝ Q'.P Y' →
      area ℝ Q'.P Y \ edgeUnion ℝ C ⊆ A → Disjoint (area ℝ Q'.P Y' \ edgeUnion ℝ C) A →
        area ℝ Q'.P univ \ A = area ℝ Q'.P Y' \ edgeUnion ℝ C := by
    intro Y Y' hU h1 h2
    ext x
    constructor
    · rintro ⟨hx, hxA⟩
      have hxJ : x ∉ edgeUnion ℝ C := fun h => hxA (hJD h)
      rw [hU] at hx
      exact hx.elim (fun h => absurd (h1 ⟨h, hxJ⟩) hxA) fun h => ⟨h, hxJ⟩
    · intro hx
      exact ⟨by rw [hU]; exact Or.inr hx.1, fun h => Set.disjoint_left.1 h2 hx h⟩
  obtain ⟨a1, a2, a3⟩ := sides X hcX (by rw [hbX])
  obtain ⟨b1, b2, b3⟩ := sides (univ \ X) hcY hbY
  rcases a1 with a1 | a1
  · rcases b1 with b1 | b1
    · obtain ⟨x, hx, hxc⟩ := hb
      refine absurd (hc x ?_) hxc
      by_cases hxJ : x ∈ edgeUnion ℝ C
      · exact hJD hxJ
      · rw [hU] at hx
        exact hx.elim (fun h => a1 ⟨h, hxJ⟩) fun h => b1 ⟨h, hxJ⟩
    · rw [fin _ _ hU a1 b1]; exact ⟨b2, b3⟩
  · rcases b1 with b1 | b1
    · rw [fin _ _ (hU.trans (Set.union_comm _ _)) b1 a1]; exact ⟨a2, a3⟩
    · have := hDM hd
      rw [hU] at this
      exact (this.elim (fun h => Set.disjoint_left.1 a1 ⟨h, hdJ⟩ hd) fun h => Set.disjoint_left.1 b1 ⟨h, hdJ⟩ hd).elim

/-- **A disc in the plane whose boundary is in `D` is contained in `D`.** -/
theorem IsTriDisc.subset_of_bd (he : φ e = 1) (hD : IsTriDisc D J) (hc : ∀ x ∈ D, φ x = c) (hD' : IsTriDisc D' J')
    (hc' : ∀ x ∈ D', φ x = c) (h : J' ⊆ D) : D' ⊆ D := by
  obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := hD'
  have hlev : ∀ t k, φ (Δ.P t k) = c := fun t k => hc' _ (Set.mem_iUnion₂.2 ⟨t, mem_univ _, subset_convexHull ℝ _ ⟨k, rfl⟩⟩)
  obtain ⟨M, h1, -, h3, ⟨b, hb, hbc⟩, -, -, h6⟩ := hD.exists_outside he hc (Z := ⋃ t, Set.range (Δ.P t))
    (Set.finite_iUnion fun t => Set.finite_range _) (by
      rintro z hz
      obtain ⟨t, k, rfl⟩ := Set.mem_iUnion.1 hz
      exact hlev t k)
  have hs : area ℝ Δ.P univ ⊆ convexHull ℝ (⋃ t, Set.range (Δ.P t)) := Set.iUnion₂_subset fun t _ =>
    convexHull_mono (Set.subset_iUnion (fun t => Set.range (Δ.P t)) t)
  have := (subset_or_disjoint_of_isClosed h1 (isClosed_area Δ univ) fun x hx hx' => by
    filter_upwards [h6 x (hs hx'), area_nhds he hlev hΔ.simple hx' fun h' => hx.2 (h h')] with y g1 g2 g3
    exact g2 (g1 g3.1)).resolve_left fun h' => hbc (hc' b (h' ⟨hb, fun h => hbc (hc b h)⟩))
  intro x hx
  by_contra hxD
  exact Set.disjoint_left.1 this ⟨h3 (hs hx), hxD⟩ hx

/-- **Two discs in the plane with the same boundary are equal.** -/
theorem IsTriDisc.eq_of_bd (he : φ e = 1) (hD : IsTriDisc D J) (hc : ∀ x ∈ D, φ x = c) (hD' : IsTriDisc D' J)
    (hc' : ∀ x ∈ D', φ x = c) : D' = D := by
  have hs : ∀ {D}, IsTriDisc D J → J ⊆ D := fun {D} h => by
    obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := h
    exact Δ.edgeUnion_subset fun _ h => (mem_bd.1 h).1
  exact (hD.subset_of_bd he hc hD' hc' (hs hD)).antisymm (hD'.subset_of_bd he hc' hD hc (hs hD'))

/-- **A boundary point of a disc is not an inner point in the plane.** -/
theorem IsTriDisc.not_nhds (he : φ e = 1) (hD : IsTriDisc D J) (hc : ∀ x ∈ D, φ x = c) {x : Fin 3 → ℝ} (hx : x ∈ J) :
    ¬ ∀ᶠ y in 𝓝 x, φ y = c → y ∈ D := by
  intro h
  have hs : J ⊆ D := by
    obtain ⟨T, _, _, Δ, hΔ, rfl, rfl⟩ := hD
    exact Δ.edgeUnion_subset fun _ h => (mem_bd.1 h).1
  obtain ⟨M, -, -, -, -, h5, h6, -⟩ := hD.exists_outside he hc Set.finite_empty (by simp)
  obtain ⟨y, h1, h2⟩ := mem_closure_iff_nhds.1 (h5 hx) _ (h.and (h6 x (hs hx)))
  exact h2.2 (h1.1 (h1.2 h2.1))

end QOU.MathlibExt.PL
