/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Disc
import BraidKnotOctonion.Topology.PL.Schoenflies.Surgery
import BraidKnotOctonion.Topology.PL.Seifert.Loops

set_option autoImplicit false

/-!
# Triangulated spheres

A **triangulated sphere** is a connected closed set of triangles of Euler characteristic two
(`IsSphere`).

* `two_balls`: if a part `D` and its complement are both shellable, then the sphere consists of two `2`-balls that meet exactly in their common
  boundary.
* `IsSphere.isStandard_of_body`: a triangulated sphere that is the boundary of a bounded polyhedral body
  is standard. In particular this holds for the boundary of a convex polytope.

## Why the second statement holds

Remove one triangle: the sphere consists of two balls with the same boundary, and so does the boundary
of a simplex. A homeomorphism of the common boundaries extends over all balls, and this gives a
homeomorphism from the sphere to the boundary of the simplex. The body and the simplex are cones from an
interior point over their boundaries, and so are their complements; the extension along rays is a
homeomorphism of the space.
-/

namespace QOU.MathlibExt.PL

open Set Shelling

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

section Body

variable {n : ℕ} {b : AffineBasis (Option (Option (Fin n))) 𝕜 E}

/-- Two balls with the same boundary, which meet only there, and which form the boundary of a bounded
polyhedral body, form a standard sphere. -/
theorem isStandard_of_body [DecidableEq E] {ι : Type} [Fintype ι] {φ : ι → E →ₗ[𝕜] 𝕜} {r : ι → 𝕜}
    (hr : ∀ i, 0 < r i) (hφ : BoundedBody φ) {c : E} {X Y C : Set E} (hX : IsBallPair 𝕜 n X C)
    (hY : IsBallPair 𝕜 n Y C) (hXY : X ∩ Y ⊆ C) (hS : ∀ x, x ∈ X ∪ Y ↔ x - c ∈ gaugeSphere φ r) :
    IsStandard b (X ∪ Y) := by
  obtain ⟨U, V, hU, -⟩ := exists_homeo_of_two_balls hX hY hXY (isBallPair_rest b)
    (isBallPair_facet b) (restBd_inter_facet b).subset
  rw [← simplexBd_eq] at hU
  obtain ⟨c', ψ, s, hs, hψ, hc', -⟩ := exists_body b
  have t := isPLHomeo_addRight (𝕜 := 𝕜) c
  have t' := isPLHomeo_addRight (𝕜 := 𝕜) c'
  have e : Equiv.addRight c '' gaugeSphere φ r = X ∪ Y := by
    ext x
    rw [hS]
    exact ⟨by rintro ⟨y, hy, rfl⟩; simpa using hy, fun hx => ⟨_, hx, by simp⟩⟩
  have e' : Equiv.addRight c' '' gaugeSphere ψ s = simplexBd b := by
    ext x
    rw [hc']
    exact ⟨by rintro ⟨y, hy, rfl⟩; simpa using hy, fun hx => ⟨_, hx, by simp⟩⟩
  have hid : IsPLOn 𝕜 (id : E → E) (X ∪ Y) := by
    have h0 : IsPLOn 𝕜 (id : E → E) univ := IsPL.affine 𝕜 (AffineMap.id 𝕜 E)
    simpa using h0.inter_set hU.isPL
  have h1 := t.plHomeoOn e (isPLOn_id_gaugeSphere 𝕜 hr) hid
  have h2 := t'.plHomeoOn e' (isPLOn_id_gaugeSphere 𝕜 hs) (isPLOn_id_simplexBd b)
  obtain ⟨H, hH, hH', hHe, -, -⟩ := coneExtension hr hs hφ hψ ((h1.trans hU).trans h2.symm)
  refine ⟨((Equiv.addRight c).symm.trans H).trans (Equiv.addRight c'),
    (t.symm.trans ⟨hH, hH'⟩).trans t', ?_⟩
  rw [← hU.image_eq]
  refine image_congr fun x hx => ?_
  have hx' : (Equiv.addRight c).symm x ∈ gaugeSphere φ r := h1.mapsTo_inv hx
  simp only [Equiv.trans_apply]
  rw [hHe hx']
  simp only [Function.comp_apply, Equiv.apply_symm_apply]

end Body

variable {E : Type} [AddCommGroup E] [Module 𝕜 E] [DecidableEq E] {T : Type} [DecidableEq T]

/-- A connected closed set of triangles of Euler characteristic two, no two of which have the same
vertices. (`Shelling.eul` is twice the Euler characteristic.) -/
structure IsSphere (tri : T → Fin 3 → E) (X : Finset T) : Prop where
  conn : Conn tri X
  closed : bd tri X = ∅
  euler : eul tri X = 4
  simple : ∀ t ∈ X, ∀ u ∈ X, range (tri t) = range (tri u) → t = u

variable {tri : T → Fin 3 → E} {X D : Finset T}

omit [IsStrictOrderedRing 𝕜] in
lemma edgeUnion_swap (C : Finset (E × E)) : edgeUnion 𝕜 (C.image Prod.swap) = edgeUnion 𝕜 C := by
  simp only [edgeUnion, Finset.set_biUnion_finset_image, Prod.fst_swap, Prod.snd_swap]
  exact iUnion₂_congr fun e _ => segment_symm 𝕜 _ _

omit [DecidableEq T] [DecidableEq E] [AddCommGroup E] in
/-- Three different vertices of a triangle are all of them. -/
lemma range_subset_of_three {t : T} {x y z : E} (hx : x ∈ range (tri t)) (hy : y ∈ range (tri t))
    (hz : z ∈ range (tri t)) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    range (tri t) ⊆ {x, y, z} := by
  obtain ⟨i, rfl⟩ := hx
  obtain ⟨j, rfl⟩ := hy
  obtain ⟨k, rfl⟩ := hz
  rintro _ ⟨l, rfl⟩
  have key : ∀ i j k l : Fin 3, i ≠ j → i ≠ k → j ≠ k → l = i ∨ l = j ∨ l = k := by decide
  rcases key i j k l (fun h => hxy (h ▸ rfl)) (fun h => hxz (h ▸ rfl)) (fun h => hyz (h ▸ rfl)) with
    rfl | rfl | rfl <;> simp

omit [IsStrictOrderedRing 𝕜] [DecidableEq E] in
lemma area_union_sdiff (hD : D ⊆ X) : area 𝕜 tri D ∪ area 𝕜 tri (X \ D) = area 𝕜 tri X := by
  rw [area, area, area, ← Finset.set_biUnion_union, Finset.union_sdiff_of_subset hD]

/-- **Two complementary parts of a closed surface meet only in the boundary edges.** -/
lemma area_inter_sdiff (h : IsTriangulated 𝕜 tri) (hs : ∀ t ∈ X, ∀ u ∈ X, range (tri t) = range (tri u) → t = u)
    (hD : D ⊆ X)
    (hv : verts tri D ∩ verts tri (X \ D) ⊆ (bd tri D).image Prod.fst) :
    area 𝕜 tri D ∩ area 𝕜 tri (X \ D) ⊆ edgeUnion 𝕜 (bd tri D) := by
  rintro z ⟨h1, h2⟩
  obtain ⟨t, ht, hzt⟩ := mem_iUnion₂.mp h1
  obtain ⟨u, hu, hzu⟩ := mem_iUnion₂.mp h2
  have hz := h.meet t u ⟨hzt, hzu⟩
  have hbd : ∀ {x y}, (x, y) ∈ dirs tri D → (y, x) ∈ dirs tri (X \ D) → (x, y) ∈ bd tri D := by
    intro x y h1 h2
    refine mem_bd.2 ⟨h1, fun h3 => ?_⟩
    obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 h2
    obtain ⟨u, hu, l, hl⟩ := mem_dirs.1 h3
    have : (t, k) = (u, l) := h.coh (hk.trans hl.symm)
    have htu : t = u := (Prod.ext_iff.1 this).1
    exact (Finset.mem_sdiff.1 ht).2 (htu ▸ hu)
  have htu : t ≠ u := fun h => (Finset.mem_sdiff.1 hu).2 (h ▸ ht)
  -- two common vertices are the ends of a boundary edge
  have hpair : ∀ {x y}, x ∈ range (tri t) ∩ range (tri u) → y ∈ range (tri t) ∩ range (tri u) →
      x ≠ y → (x, y) ∈ bd tri D ∨ (y, x) ∈ bd tri D := by
    have key : ∀ {x y}, x ∈ range (tri t) ∩ range (tri u) → y ∈ range (tri t) ∩ range (tri u) →
        x ≠ y → (∃ k, (tri t k, tri t (k + 1)) = (x, y)) → (x, y) ∈ bd tri D := by
      rintro x y hx hy hxy ⟨k, hk⟩
      refine hbd (mem_dirs.2 ⟨t, ht, k, hk⟩) ?_
      rcases edge_of_mem hu hx.2 hy.2 hxy with ⟨l, hl⟩ | h3
      · exact absurd (Prod.ext_iff.1 (h.coh (hk.trans hl.symm) : (t, k) = (u, l))).1 htu
      · exact h3
    intro x y hx hy hxy
    rcases edge_of_mem (Finset.mem_singleton_self t) hx.1 hy.1 hxy with h3 | h3
    · exact Or.inl (key hx hy hxy h3)
    · obtain ⟨t', ht', k, hk⟩ := mem_dirs.1 h3
      rw [Finset.mem_singleton.1 ht'] at hk
      exact Or.inr (key hy hx hxy.symm ⟨k, hk⟩)
  have hseg : ∀ {x y}, ((x, y) ∈ bd tri D ∨ (y, x) ∈ bd tri D) →
      segment 𝕜 x y ⊆ edgeUnion 𝕜 (bd tri D) := by
    rintro x y (h3 | h3) w hw
    · exact mem_iUnion₂.mpr ⟨_, h3, hw⟩
    · exact mem_iUnion₂.mpr ⟨_, h3, segment_symm 𝕜 x y ▸ hw⟩
  by_cases hW : ∃ x ∈ range (tri t) ∩ range (tri u), ∃ y ∈ range (tri t) ∩ range (tri u), x ≠ y
  · obtain ⟨x, hx, y, hy, hxy⟩ := hW
    refine hseg (hpair hx hy hxy) ?_
    rw [← convexHull_pair]
    refine convexHull_mono (fun w hw => ?_) hz
    by_contra hne
    rw [mem_insert_iff, mem_singleton_iff, not_or] at hne
    refine htu (hs t (hD ht) u (Finset.mem_sdiff.1 hu).1 (Subset.antisymm ?_ ?_))
    · refine (range_subset_of_three hx.1 hy.1 hw.1 hxy (Ne.symm hne.1) (Ne.symm hne.2)).trans ?_
      rintro _ (rfl | rfl | rfl)
      exacts [hx.2, hy.2, hw.2]
    · refine (range_subset_of_three hx.2 hy.2 hw.2 hxy (Ne.symm hne.1) (Ne.symm hne.2)).trans ?_
      rintro _ (rfl | rfl | rfl)
      exacts [hx.1, hy.1, hw.1]
  · push_neg at hW
    obtain ⟨x, hx⟩ := convexHull_nonempty_iff.1 ⟨z, hz⟩
    have hz' := convexHull_mono (show range (tri t) ∩ range (tri u) ⊆ {x} from fun w hw => hW w hw x hx) hz
    rw [convexHull_singleton, mem_singleton_iff] at hz'
    subst hz'
    have hx' : z ∈ (bd tri D).image Prod.fst := by
      refine hv (Finset.mem_inter.2 ⟨mem_verts.2 ?_, mem_verts.2 ?_⟩)
      · obtain ⟨k, hk⟩ := hx.1; exact ⟨t, ht, k, hk⟩
      · obtain ⟨k, hk⟩ := hx.2; exact ⟨u, hu, k, hk⟩
    obtain ⟨e, he, rfl⟩ := Finset.mem_image.1 hx'
    exact mem_iUnion₂.mpr ⟨e, he, left_mem_segment 𝕜 _ _⟩

variable [FiniteDimensional 𝕜 E]

/-- **Two complementary discs in a triangulated sphere are balls with the same boundary.** -/
theorem two_balls (h : IsTriangulated 𝕜 tri) (hX : IsSphere tri X) (hD : D ⊆ X)
    (hc : Shell tri D) (hc' : Shell tri (X \ D))
    (hv : verts tri D ∩ verts tri (X \ D) ⊆ (bd tri D).image Prod.fst) :
    IsBallPair 𝕜 2 (area 𝕜 tri D) (edgeUnion 𝕜 (bd tri D)) ∧
      IsBallPair 𝕜 2 (area 𝕜 tri (X \ D)) (edgeUnion 𝕜 (bd tri D)) ∧
      area 𝕜 tri D ∩ area 𝕜 tri (X \ D) ⊆ edgeUnion 𝕜 (bd tri D) := by
  have hb' := bd_sdiff (tri := tri) h.coh hX.closed hD
  refine ⟨(isBallPair_of_shell h hc).2, ?_, area_inter_sdiff h hX.simple hD hv⟩
  have := (isBallPair_of_shell h hc').2
  rwa [hb', edgeUnion_swap] at this

/-- **A triangulated sphere that is the boundary of a bounded polyhedral body is standard.** -/
theorem IsSphere.isStandard_of_body {b : AffineBasis (Option (Option (Fin 2))) 𝕜 E}
    (h : IsTriangulated 𝕜 tri) (hX : IsSphere tri X) {ι : Type} [Fintype ι] {φ : ι → E →ₗ[𝕜] 𝕜}
    {r : ι → 𝕜} (hr : ∀ i, 0 < r i) (hφ : BoundedBody φ) {c : E}
    (hS : ∀ x, x ∈ area 𝕜 tri X ↔ x - c ∈ gaugeSphere φ r) : IsStandard b (area 𝕜 tri X) := by
  obtain ⟨t, ht⟩ := hX.conn.1
  have hinj := fun t => (h.indep t).injective
  obtain ⟨h1, h2⟩ := erase_of_closed (tri := tri) hinj h.coh hX.conn hX.closed ht
  rw [hX.euler] at h2
  have hD : ({t} : Finset T) ⊆ X := Finset.singleton_subset_iff.2 ht
  have hd : ∀ k, (tri t k, tri t (k + 1)) ∈ bd tri {t} := fun k => by
    refine mem_bd.2 ⟨mem_dirs.2 ⟨t, Finset.mem_singleton_self t, k, rfl⟩, fun h3 => ?_⟩
    obtain ⟨u, hu, l, hl⟩ := mem_dirs.1 h3
    rw [Finset.mem_singleton.1 hu] at hl
    obtain ⟨h4, h5⟩ := Prod.ext_iff.1 hl
    have e1 : l = k + 1 := hinj t h4
    have e2 : l + 1 = k := hinj t h5
    have key : ∀ k l : Fin 3, l = k + 1 → l + 1 = k → False := by decide
    exact key k l e1 e2
  have hb : (bd tri {t}).Nonempty := ⟨_, hd 0⟩
  have hs : X \ {t} = X.erase t := Finset.sdiff_singleton_eq_erase t X
  obtain ⟨a1, a2, a3⟩ := two_balls h hX hD (Shell.one t) (by
    rw [hs]
    refine (eul_le_two (tri := tri) hinj h.coh h1 (free_of_bd ?_)).2 (by omega)
    rw [← hs, bd_sdiff (tri := tri) h.coh hX.closed hD]
    exact hb.image _) (fun v hv => by
      obtain ⟨u, hu, k, rfl⟩ := mem_verts.1 (Finset.mem_inter.1 hv).1
      rw [Finset.mem_singleton.1 hu]
      exact Finset.mem_image.2 ⟨_, hd k, rfl⟩)
  rw [← area_union_sdiff hD] at hS ⊢
  exact QOU.MathlibExt.PL.isStandard_of_body hr hφ a1 a2 a3 hS

end QOU.MathlibExt.PL
