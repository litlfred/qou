/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.FlatRegion

set_option autoImplicit false

/-!
# Flat discs on a sphere: free or filled

Let `Σ` be a triangulated sphere.

* `TriSphere.not_flat` : `Σ` is not contained in a plane.
* `TriSphere.free_or_filled` : let the boundary of a flat disc lie on `Σ`, and let `Σ` be contained in the plane of the disc near
  each common point inside the disc. Then `Σ` contains the disc, or it contains no point inside the disc.
* `TriSphere.eq_of_drum` : if `Σ` contains two flat discs at different levels and a wall between them, then this is all of `Σ`.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {S T : Type} [Fintype S] [DecidableEq S] [Fintype T] [DecidableEq T] {Q : Triangles S} {Δ : Triangles T}
  {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e : Fin 3 → ℝ}

lemma level_hull {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {s : Set (Fin 3 → ℝ)} (h : ∀ y ∈ s, φ y = c) :
    ∀ y ∈ convexHull ℝ s, φ y = c := fun _ hy => (convexHull_min (t := {y | φ y = c}) h (convex_hyperplane φ.isLinear c)) hy

/-- Two triangles of a disc do not have the same vertices. -/
lemma Triangles.TriDisc.simple (hΔ : Δ.TriDisc) : ∀ t ∈ (univ : Finset T), ∀ u ∈ (univ : Finset T),
    Set.range (Δ.P t) = Set.range (Δ.P u) → t = u := by
  intro t _ u _ h
  by_contra hne
  obtain ⟨L, R, hL, hs, hc, he, hA, hR⟩ := hΔ.exists_surface
  have hE := Δ.eq_pair_of_range_eq hΔ.conn hne h
  -- every directed edge of one of the two triangles is an opposite edge of the other
  obtain ⟨⟨a, b⟩, hab⟩ := hΔ.bdne
  obtain ⟨h1, h2⟩ := mem_bd.1 hab
  have key : ∀ {t u}, t ≠ u → Set.range (Δ.P t) = Set.range (Δ.P u) → ∀ k, (Δ.P t (k + 1), Δ.P t k) ∈ dirs Δ.P univ := by
    intro t u hne h k
    obtain ⟨i, hi⟩ : Δ.P t k ∈ Set.range (Δ.P u) := h ▸ ⟨k, rfl⟩
    obtain ⟨j, hj⟩ : Δ.P t (k + 1) ∈ Set.range (Δ.P u) := h ▸ ⟨k + 1, rfl⟩
    have hij : i ≠ j := by
      rintro rfl
      exact absurd (Δ.injective t (hi.symm.trans hj)) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
    rcases (by decide : ∀ i j : Fin 3, i ≠ j → j = i + 1 ∨ i = j + 1) i j hij with rfl | rfl
    · exact (hne (congrArg Prod.fst (@Δ.coh (t, k) (u, i) (Prod.ext hi.symm hj.symm)))).elim
    · exact mem_dirs.2 ⟨u, mem_univ _, j, Prod.ext hj hi⟩
  obtain ⟨v, -, k, hk⟩ := mem_dirs.1 h1
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
  have hv := mem_univ v
  rw [← hE, mem_insert, mem_singleton] at hv
  rcases hv with rfl | rfl
  exacts [h2 (key hne h k), h2 (key (Ne.symm hne) h.symm k)]

/-- A point of a disc is a limit of points inside. -/
lemma Triangles.subset_closure_interior (Δ : Triangles T) :
    area ℝ Δ.P univ ⊆ closure (area ℝ Δ.P univ \ edgeUnion ℝ (bd Δ.P univ)) := by
  intro x hx
  obtain ⟨t, -, hx⟩ := Set.mem_iUnion₂.1 hx
  refine closure_mono (Set.subset_diff.2 ⟨?_, Δ.openTri_disjoint_edgeUnion t fun e h => (mem_bd.1 h).1⟩) (hull_subset_closure _ hx)
  exact (openTri_subset _).trans (Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Δ.P j))) (mem_univ t))

omit [Fintype S] [DecidableEq S] in
/-- The area of a part. -/
lemma Triangles.area_part (X : Finset S) : area ℝ (Q.part X).P univ = area ℝ Q.P X := by
  ext x
  simp only [area, Set.mem_iUnion, exists_prop]
  exact ⟨fun ⟨s, _, h⟩ => ⟨s.1, s.2, h⟩, fun ⟨s, hs, h⟩ => ⟨⟨s, hs⟩, mem_univ _, h⟩⟩

omit [Fintype S] in
lemma Triangles.bd_part (X : Finset S) : bd (Q.part X).P univ = bd Q.P X := by
  rw [show (Q.part X).P = att X Q.P from rfl, bd_att, image_univ_att]

omit [DecidableEq S] in
/-- A closed surface is not flat. -/
theorem Triangles.TriSphere.not_flat (hQ : Q.TriSphere) (he : φ e = 1) : ¬ ∀ t k, φ (Q.P t k) = c := by
  intro h
  obtain ⟨X, Y, hXY⟩ := exists_flat_coords he
  obtain ⟨t, -⟩ := hQ.conn.1
  obtain ⟨z, hz, -, hφz, hg⟩ := exists_generic_mem hXY h (Q.frame t) (h _ _) (h _ _) (h _ _)
    (subset_convexHull ℝ _ (Or.inl rfl)) one_pos
  have := (mem_area_iff_cross hXY h (fun t _ u _ => hQ.simple t u) hφz hg).1
    (Set.mem_iUnion₂.2 ⟨t, mem_univ _, by rw [Triangles.range_eq]; exact hz⟩)
  rw [hQ.closed] at this
  exact this rfl

omit [DecidableEq S] in
/-- A triangle at a point near which the surface is flat is flat. -/
lemma Triangles.level_of_near {x : Fin 3 → ℝ} (hx : ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → φ y = c) {t : S}
    (ht : x ∈ convexHull ℝ (Set.range (Q.P t))) : ∀ y ∈ convexHull ℝ (Set.range (Q.P t)), φ y = c := by
  intro y hy
  have hA : convexHull ℝ (Set.range (Q.P t)) ⊆ area ℝ Q.P univ :=
    Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ t)
  have hφx : φ x = c := hx.self_of_nhds (hA ht)
  have hcl : x ∈ closure (openSegment ℝ x y) := by rw [closure_openSegment]; exact left_mem_segment ℝ _ _
  obtain ⟨z, hz, a, b, ha, hb, hab, rfl⟩ := mem_closure_iff_nhds.1 hcl _ hx
  have := hz (hA ((convex_convexHull ℝ _) ht hy ha.le hb.le hab))
  rw [map_add, map_smul, map_smul, hφx, smul_eq_mul, smul_eq_mul] at this
  obtain rfl : a = 1 - b := by linarith
  have h2 : b * (φ y - c) = 0 := by linear_combination this
  linarith [(mul_eq_zero.1 h2).resolve_left hb.ne']

/-- **Free or filled.** -/
theorem Triangles.TriSphere.free_or_filled (hQ : Q.TriSphere) (hΔ : Δ.TriDisc) (he : φ e = 1) (hlev : ∀ t k, φ (Δ.P t k) = c)
    (hopen : ∀ t, Disjoint (openTri (Q.P t)) (edgeUnion ℝ (bd Δ.P univ)))
    (hnear : ∀ x ∈ area ℝ Q.P univ, x ∈ area ℝ Δ.P univ → x ∉ edgeUnion ℝ (bd Δ.P univ) →
      ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → φ y = c) :
    area ℝ Q.P univ ∩ area ℝ Δ.P univ ⊆ edgeUnion ℝ (bd Δ.P univ) ∨ area ℝ Δ.P univ ⊆ area ℝ Q.P univ := by
  set J := edgeUnion ℝ (bd Δ.P univ) with hJ
  set D := area ℝ Δ.P univ with hD
  have hclD : IsClosed D := isClosed_area _ _
  have hDc : ∀ x ∈ D, φ x = c := fun x hx => by
    obtain ⟨t, -, hx⟩ := Set.mem_iUnion₂.1 hx
    exact level_hull (by rintro _ ⟨k, rfl⟩; exact hlev t k) x hx
  -- a triangle with a point inside the disc is in the disc
  have key : ∀ {x t}, x ∈ D → x ∉ J → x ∈ convexHull ℝ (Set.range (Q.P t)) → convexHull ℝ (Set.range (Q.P t)) ⊆ D := by
    intro x t hx hxJ ht
    have hA : convexHull ℝ (Set.range (Q.P t)) ⊆ area ℝ Q.P univ :=
      Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ t)
    have hl := Triangles.level_of_near (hnear x (hA ht) hx hxJ) ht
    have hl' : ∀ y ∈ openTri (Q.P t), φ y = c := fun y hy => hl y (openTri_subset _ hy)
    refine (hull_subset_closure _).trans (closure_minimal ?_ hclD)
    refine (subset_or_disjoint he hlev hΔ.simple (convex_openTri _).isPreconnected hl' (hopen t)).resolve_right fun h => ?_
    obtain ⟨z, h1, h2⟩ := mem_closure_iff_nhds.1 (hull_subset_closure _ ht) _ (area_nhds he hlev hΔ.simple hx hxJ)
    exact Set.disjoint_left.1 h h2 (h1 (hl' z h2))
  set X : Finset S := (Set.toFinite {t | convexHull ℝ (Set.range (Q.P t)) ⊆ D}).toFinset with hX
  have mX : ∀ {t}, t ∈ X ↔ convexHull ℝ (Set.range (Q.P t)) ⊆ D := fun {t} => Set.Finite.mem_toFinset _
  have hbd : edgeUnion ℝ (bd Q.P X) ⊆ J := by
    intro y hy
    obtain ⟨f, hf, hy⟩ := Set.mem_iUnion₂.1 hy
    obtain ⟨h1, h2⟩ := mem_bd.1 hf
    obtain ⟨t, ht, k, rfl⟩ := mem_dirs.1 h1
    by_contra hyJ
    have hyt : y ∈ convexHull ℝ (Set.range (Q.P t)) := by
      simp only at hy
      rw [← convexHull_pair] at hy
      exact convexHull_mono (by rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩]) hy
    have h3 : (Q.P t (k + 1), Q.P t k) ∈ dirs Q.P univ := by
      by_contra h
      have : (Q.P t k, Q.P t (k + 1)) ∈ bd Q.P univ := mem_bd.2 ⟨mem_dirs.2 ⟨t, mem_univ _, k, rfl⟩, h⟩
      rw [hQ.closed] at this
      exact notMem_empty _ this
    obtain ⟨u, -, l, hl⟩ := mem_dirs.1 h3
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 hl
    refine h2 (mem_dirs.2 ⟨u, mX.2 (key (mX.1 ht hyt) hyJ ?_), l, hl⟩)
    simp only at hy e1 e2
    rw [← e1, ← e2, segment_symm, ← convexHull_pair] at hy
    exact convexHull_mono (by rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩]) hy
  have hlX : ∀ (t : {t // t ∈ X}) k, φ ((Q.part X).P t k) = c := fun t k =>
    hDc _ (mX.1 t.2 (subset_convexHull ℝ _ ⟨k, rfl⟩))
  have hsub : area ℝ Q.P X ⊆ area ℝ Q.P univ := Set.biUnion_mono (fun _ _ => mem_univ _) fun _ _ => subset_rfl
  rcases subset_or_disjoint (Q := Q.part X) (D := univ) he hlX (fun t _ u _ h => Subtype.ext (hQ.simple _ _ h))
    (Δ.isPreconnected_interior hΔ.conn) (fun x hx => hDc x hx.1) (by
      rw [Triangles.bd_part]; exact Set.disjoint_left.2 fun x hx h => hx.2 (hbd h)) with h | h
  · right
    rw [Triangles.area_part] at h
    exact Δ.subset_closure_interior.trans (closure_minimal (h.trans hsub) (isClosed_area _ _))
  · left
    rintro x ⟨hx, hxD⟩
    by_contra hxJ
    obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
    refine Set.disjoint_left.1 h ⟨hxD, hxJ⟩ ?_
    rw [Triangles.area_part]
    exact Set.mem_iUnion₂.2 ⟨t, mX.2 (key hxD hxJ ht), ht⟩

/-- **A sphere that contains a drum is this drum.** Let the closed set `B` be contained in the sphere, and let `γ` and `δ` be parts
of `B` at two different levels that no open triangle meets. Off `γ` and `δ` the set `B` is open in the sphere. Each point of `γ` or `δ`
is a limit of other points of `B` at the same level and of points of `B` at other levels. Then `B` is the whole sphere. -/
theorem Triangles.TriSphere.eq_of_drum (hQ : Q.TriSphere) {B γ δ : Set (Fin 3 → ℝ)} {s t : ℝ} (hst : s < t) (hB : IsClosed B)
    (hBQ : B ⊆ area ℝ Q.P univ) (hγ : ∀ x ∈ γ, φ x = s) (hδ : ∀ x ∈ δ, φ x = t)
    (hopen : ∀ u, Disjoint (openTri (Q.P u)) (γ ∪ δ)) (hloc : ∀ x ∈ B, x ∉ γ ∪ δ → ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → y ∈ B)
    (lγ : ∀ x ∈ γ, x ∈ closure {y ∈ B \ γ | φ y = s}) (wγ : ∀ x ∈ γ, x ∈ closure {y ∈ B | φ y ≠ s ∧ φ y ≠ t})
    (lδ : ∀ x ∈ δ, x ∈ closure {y ∈ B \ δ | φ y = t}) (wδ : ∀ x ∈ δ, x ∈ closure {y ∈ B | φ y ≠ s ∧ φ y ≠ t})
    (hne : (B \ (γ ∪ δ)).Nonempty) : area ℝ Q.P univ = B := by
  have hA : ∀ u, convexHull ℝ (Set.range (Q.P u)) ⊆ area ℝ Q.P univ := fun u =>
    Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ u)
  -- a triangle with a point of `B` off the two curves is in `B`
  have key : ∀ {x u}, x ∈ B → x ∉ γ ∪ δ → x ∈ convexHull ℝ (Set.range (Q.P u)) → convexHull ℝ (Set.range (Q.P u)) ⊆ B := by
    intro x u hx hxJ hu
    have hpre := isPreconnected_tri_diff (hopen u)
    have hop : IsOpen {x | ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ → y ∈ B} := isOpen_iff_eventually.2 fun x hx => hx.eventually_nhds
    have h1 : convexHull ℝ (Set.range (Q.P u)) \ (γ ∪ δ) ⊆ B := by
      intro z hz
      by_contra hzB
      obtain ⟨w, hw, h3, h4⟩ := hpre _ _ hop hB.isOpen_compl (fun w hw => by
        by_cases h : w ∈ B
        exacts [Or.inl (hloc w h hw.2), Or.inr h]) ⟨x, ⟨hu, hxJ⟩, hloc x hx hxJ⟩ ⟨z, hz, hzB⟩
      exact h4 (h3.self_of_nhds (hA u hw.1))
    exact (hull_subset_closure _).trans (closure_minimal ((Set.subset_diff.2 ⟨openTri_subset _, hopen u⟩).trans h1) hB)
  set X : Finset S := (Set.toFinite {t | convexHull ℝ (Set.range (Q.P t)) ⊆ B}).toFinset with hX
  have mX : ∀ {t}, t ∈ X ↔ convexHull ℝ (Set.range (Q.P t)) ⊆ B := fun {t} => Set.Finite.mem_toFinset _
  have hXu : X = univ := by
    refine hQ.conn.2 X (subset_univ _) ?_ ?_
    · obtain ⟨x, hx, hxJ⟩ := hne
      obtain ⟨u, -, hu⟩ := Set.mem_iUnion₂.1 (hBQ hx)
      exact ⟨u, mX.2 (key hx hxJ hu)⟩
    intro a ha b _ hab
    by_contra hb
    obtain ⟨k, l, h⟩ := hab
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
    simp only at h1 h2
    set p := Q.P a k with hp
    set q := Q.P a (k + 1) with hq
    have ha1 : segment ℝ p q ⊆ convexHull ℝ (Set.range (Q.P a)) := by
      rw [← convexHull_pair]; exact convexHull_mono (by rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩])
    have hb1 : segment ℝ p q ⊆ convexHull ℝ (Set.range (Q.P b)) := by
      rw [← convexHull_pair]; exact convexHull_mono (by rintro _ (rfl | rfl); exacts [⟨_, h1.symm⟩, ⟨_, h2.symm⟩])
    -- the edge is on the two curves
    have hJ : segment ℝ p q ⊆ γ ∪ δ := fun y hy => by
      by_contra hyJ
      exact hb (mX.2 (key (mX.1 ha (ha1 hy)) hyJ (hb1 hy)))
    have noB : ∀ y ∈ convexHull ℝ (Set.range (Q.P b)), y ∉ γ ∪ δ → y ∉ B := fun y hy hyJ hyB => hb (mX.2 (key hyB hyJ hy))
    -- near the middle there are only the two triangles
    have hm := midpoint_mem_segment (𝕜 := ℝ) p q
    have hnear : ∀ᶠ y in 𝓝 (midpoint ℝ p q), y ∈ area ℝ Q.P univ →
        y ∈ convexHull ℝ (Set.range (Q.P a)) ∨ y ∈ convexHull ℝ (Set.range (Q.P b)) := by
      have : ∀ᶠ y in 𝓝 (midpoint ℝ p q), ∀ v ∈ (univ : Finset S), v ≠ a → v ≠ b → y ∉ convexHull ℝ (Set.range (Q.P v)) := by
        rw [Filter.eventually_all_finset]
        intro v _
        by_cases hva : v = a
        · exact Filter.Eventually.of_forall fun _ h => (h hva).elim
        by_cases hvb : v = b
        · exact Filter.Eventually.of_forall fun _ _ h => (h hvb).elim
        have hv : midpoint ℝ p q ∉ convexHull ℝ (Set.range (Q.P v)) := fun hv => by
          obtain ⟨⟨i, hi⟩, ⟨j, hj⟩, -⟩ := Q.midpoint_mem_edge (l := 0) hv
          have hij : i ≠ j := by
            rintro rfl
            exact absurd (Q.injective a (hi.symm.trans hj)) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
          rcases (by decide : ∀ i j : Fin 3, i ≠ j → j = i + 1 ∨ i = j + 1) i j hij with rfl | rfl
          · exact hva (congrArg Prod.fst (@Q.coh (v, i) (a, k) (Prod.ext hi hj)))
          · exact hvb (congrArg Prod.fst (@Q.coh (v, j) (b, l) (Prod.ext (hj.trans h2) (hi.trans h1))))
        have hcl : IsClosed (convexHull ℝ (Set.range (Q.P v))) := ((Set.finite_range _).isCompact_convexHull ℝ).isClosed
        filter_upwards [hcl.isOpen_compl.mem_nhds hv] with y hy _ _ using hy
      filter_upwards [this] with y hy hyA
      obtain ⟨v, -, hv⟩ := Set.mem_iUnion₂.1 hyA
      by_contra hcon
      rw [not_or] at hcon
      exact hy v (mem_univ _) (fun h => hcon.1 (h ▸ hv)) (fun h => hcon.2 (h ▸ hv)) hv
    -- one level: a horizontal point and a wall point in the same triangle
    have fin : ∀ (g : Set (Fin 3 → ℝ)) (r : ℝ), segment ℝ p q ⊆ g → (∀ x ∈ g, φ x = r) → (r = s ∨ r = t) →
        (∀ y, φ y = r → y ∉ g → y ∉ γ ∪ δ) →
        (∀ x ∈ g, x ∈ closure {y ∈ B \ g | φ y = r}) → (∀ x ∈ g, x ∈ closure {y ∈ B | φ y ≠ s ∧ φ y ≠ t}) → False := by
      intro g r hg hlev hr hout hl hw
      obtain ⟨y, y1, ⟨y2, y3⟩, y4⟩ := mem_closure_iff_nhds.1 (hl _ (hg hm)) _ hnear
      obtain ⟨z, z1, z2, z3, z4⟩ := mem_closure_iff_nhds.1 (hw _ (hg hm)) _ hnear
      have hya := (y1 (hBQ y2)).resolve_right fun h => noB y h (hout y y4 y3) y2
      have hza := (z1 (hBQ z2)).resolve_right fun h => noB z h (fun h' => h'.elim (fun h => z3 (hγ z h)) fun h => z4 (hδ z h)) z2
      have lp : φ p = r := hlev _ (hg (left_mem_segment ℝ _ _))
      have lq : φ q = r := hlev _ (hg (right_mem_segment ℝ _ _))
      have hl3 : φ (Q.P a (k + 1 + 1)) = r := by
        by_contra h3
        refine y3 (hg ?_)
        have h4 : y ∈ convexHull ℝ {v ∈ Set.range (Q.P a) | φ v = r} := by
          refine mem_hull_side ?_ hya y4
          rcases le_total (φ (Q.P a (k + 1 + 1))) r with h | h
          · left
            rintro _ ⟨i, rfl⟩
            rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k i with rfl | rfl | rfl
            exacts [lp.le, lq.le, h]
          · right
            rintro _ ⟨i, rfl⟩
            rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k i with rfl | rfl | rfl
            exacts [lp.ge, lq.ge, h]
        rw [← convexHull_pair]
        refine convexHull_mono ?_ h4
        rintro _ ⟨⟨i, rfl⟩, h⟩
        rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k i with rfl | rfl | rfl
        exacts [Or.inl rfl, Or.inr rfl, (h3 h).elim]
      have hz : φ z = r := level_hull (by
        rintro _ ⟨i, rfl⟩
        rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k i with rfl | rfl | rfl
        exacts [lp, lq, hl3]) z hza
      rcases hr with rfl | rfl
      exacts [z3 hz, z4 hz]
    -- the edge does not go from one level to the other
    have hpJ := hJ (left_mem_segment ℝ _ _)
    have hqJ := hJ (right_mem_segment ℝ _ _)
    have hmJ := hJ hm
    have emid : φ (midpoint ℝ p q) = (φ p + φ q) / 2 := by
      rw [midpoint_eq_smul_add, map_smul, map_add, smul_eq_mul, invOf_eq_inv]; ring
    have lv : ∀ y ∈ segment ℝ p q, φ p = φ q → φ y = φ p := fun y hy h => by
      rw [← convexHull_pair] at hy
      exact level_hull (by rintro _ (rfl | rfl); exacts [rfl, h.symm]) y hy
    rcases hpJ with h3 | h3 <;> rcases hqJ with h4 | h4
    · have e0 : φ p = φ q := (hγ _ h3).trans (hγ _ h4).symm
      refine fin γ s (fun y hy => (hJ hy).resolve_right fun h => ?_) hγ (Or.inl rfl)
        (fun y hy hy' h => h.elim hy' fun h => by linarith [hδ y h]) lγ wγ
      linarith [lv y hy e0, hγ _ h3, hδ _ h]
    · rcases hmJ with h | h
      · linarith [hγ _ h, hγ _ h3, hδ _ h4]
      · linarith [hδ _ h, hγ _ h3, hδ _ h4]
    · rcases hmJ with h | h
      · linarith [hγ _ h, hγ _ h4, hδ _ h3]
      · linarith [hδ _ h, hγ _ h4, hδ _ h3]
    · have e0 : φ p = φ q := (hδ _ h3).trans (hδ _ h4).symm
      refine fin δ t (fun y hy => (hJ hy).resolve_left fun h => ?_) hδ (Or.inr rfl)
        (fun y hy hy' h => h.elim (fun h => by linarith [hγ y h]) hy') lδ wδ
      linarith [lv y hy e0, hδ _ h3, hγ _ h]
  refine Set.Subset.antisymm (Set.iUnion₂_subset fun u _ => mX.1 (hXu ▸ mem_univ u)) hBQ

end QOU.MathlibExt.PL
