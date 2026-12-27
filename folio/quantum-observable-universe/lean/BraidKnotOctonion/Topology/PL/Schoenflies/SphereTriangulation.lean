/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLBall
import BraidKnotOctonion.Topology.PL.Schoenflies.Alexander

set_option autoImplicit false

/-!
# Every piecewise-linear 2-sphere in space is a triangulated sphere

`IsPLSphere ℝ 2 S` says that `S` is piecewise-linearly homeomorphic to the boundary of a tetrahedron. `Triangles.TriSphere` is a list of
conditions on finitely many triangles. This file goes from the first to the second.

* `exists_tetra_sphere` — the boundary of a tetrahedron is a triangulated sphere.
* `Triangles.TriSphere.exists_image` — the image of a triangulated sphere under an injective piecewise-linear map is a triangulated sphere.
* `IsPLSphere.exists_triSphere` — each piecewise-linear 2-sphere in space is a triangulated sphere.
* `IsPLSphere.exists_sides` — Alexander's theorem for piecewise-linear 2-spheres.

*Why the image is a triangulated sphere:* the map is affine on each of finitely many polyhedra. Subdivide the sphere until no plane of
these polyhedra crosses a triangle. Now the map is affine on each triangle. It is injective, so the images of the triangles
meet as the triangles do.
-/

namespace QOU.MathlibExt.PL

open Set Shelling

variable {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S}

/-- An affine map carries the hull of a triangle to the hull of the images of the vertices. -/
lemma image_hull {g : (Fin 3 → ℝ) → Fin 3 → ℝ} {A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ)} {s t : Set (Fin 3 → ℝ)} (h : EqOn g A (convexHull ℝ t))
    (hs : s ⊆ t) : g '' convexHull ℝ s = convexHull ℝ (g '' s) := by
  have h1 := h.mono (convexHull_mono hs)
  rw [h1.image_eq, (h1.mono (subset_convexHull ℝ s)).image_eq]
  exact A.image_convexHull s

/-- **The image of a triangulated sphere** under an injective piecewise-linear map is a triangulated sphere. -/
theorem Triangles.TriSphere.exists_image (hQ : Q.TriSphere) {g : (Fin 3 → ℝ) → Fin 3 → ℝ} (hg : IsPLOn ℝ g (area ℝ Q.P Finset.univ))
    (hi : InjOn g (area ℝ Q.P Finset.univ)) :
    ∃ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S'), Q'.TriSphere ∧
      area ℝ Q'.P Finset.univ = g '' area ℝ Q.P Finset.univ := by
  obtain ⟨ι, _, K, A, hK, hu, hA⟩ := hg
  choose κ _ φ r hr using hK
  obtain ⟨S', _, _, R, hR, e, side⟩ := hQ.exists_sided
    ((Finset.univ : Finset (Σ i, κ i)).toList.map fun j : Σ i, κ i => (φ j.1 j.2, r j.1 j.2))
  rw [← e] at hi hu ⊢
  have mem : ∀ t, convexHull ℝ (range (R.P t)) ⊆ area ℝ R.P Finset.univ := fun t => by
    unfold area; exact subset_biUnion_of_mem (u := fun t => convexHull ℝ (range (R.P t))) (Finset.mem_univ t)
  -- the map is affine on each triangle
  have aff : ∀ t, ∃ A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ), EqOn g A (convexHull ℝ (range (R.P t))) := fun t => by
    have hv : ∀ k, R.P t k ∈ convexHull ℝ (range (R.P t)) := fun k => subset_convexHull ℝ _ ⟨k, rfl⟩
    have hc : (1 / 3 : ℝ) • R.P t 0 + (1 / 3 : ℝ) • R.P t 1 + (1 / 3 : ℝ) • R.P t 2 ∈ convexHull ℝ (range (R.P t)) := by
      have := (convex_convexHull ℝ (range (R.P t))).sum_mem (t := Finset.univ) (w := fun _ : Fin 3 => (1 / 3 : ℝ)) (z := R.P t)
        (fun _ _ => by norm_num) (by norm_num) fun k _ => hv k
      rwa [Fin.sum_univ_three] at this
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hu ▸ mem t hc)
    have key : ∀ k, R.P t k ∈ K i := fun k => by
      rw [hr i] at hi ⊢
      intro m
      have h1 := hi m
      simp only [map_add, map_smul, smul_eq_mul] at h1
      rcases side _ (List.mem_map.2 ⟨⟨i, m⟩, Finset.mem_toList.2 (Finset.mem_univ _), rfl⟩) t with h2 | h2
      · exact h2 k
      · have a0 := h2 0
        have a1 := h2 1
        have a2 := h2 2
        simp only at a0 a1 a2
        fin_cases k
        · change φ i m (R.P t 0) ≤ r i m; linarith
        · change φ i m (R.P t 1) ≤ r i m; linarith
        · change φ i m (R.P t 2) ≤ r i m; linarith
    have cv : Convex ℝ (K i) := IsPolyhedron.convex ⟨_, inferInstance, φ i, r i, hr i⟩
    exact ⟨A i, (hA i).mono (convexHull_min (range_subset_iff.2 key) cv)⟩
  have vin : ∀ t k, R.P t k ∈ area ℝ R.P Finset.univ := fun t k => mem t (subset_convexHull ℝ _ ⟨k, rfl⟩)
  have inj : ∀ {t k u l}, g (R.P t k) = g (R.P u l) → R.P t k = R.P u l := fun h => hi (vin _ _) (vin _ _) h
  have hin : ∀ x ∈ verts R.P Finset.univ, ∀ y ∈ verts R.P Finset.univ, g x = g y → x = y := by
    intro x hx y hy h
    obtain ⟨t, -, k, rfl⟩ := mem_verts.1 hx
    obtain ⟨u, -, l, rfl⟩ := mem_verts.1 hy
    exact inj h
  have hrange : ∀ t, range (fun k => g (R.P t k)) = g '' range (R.P t) := fun t => range_comp g (R.P t)
  have him : ∀ t, g '' convexHull ℝ (range (R.P t)) = convexHull ℝ (range fun k => g (R.P t k)) := fun t => by
    obtain ⟨A, hA⟩ := aff t
    rw [hrange]; exact image_hull hA Subset.rfl
  let Q' : Triangles S' :=
    { P := fun t k => g (R.P t k)
      frame := fun t u v h => by
        obtain ⟨A, hA⟩ := aff t
        have hv : ∀ k, g (R.P t k) = A (R.P t k) := fun k => hA (subset_convexHull ℝ _ ⟨k, rfl⟩)
        rw [hv, hv, hv, affine_apply_eq ℝ A (R.P t 0), affine_apply_eq ℝ A (R.P t 1), affine_apply_eq ℝ A (R.P t 2)] at h
        -- a small multiple of the relation moves the centre inside the triangle
        obtain ⟨k, hk, h1, h2, h3⟩ : ∃ k : ℝ, 0 < k ∧ 0 ≤ 1 / 3 + k * u ∧ 0 ≤ 1 / 3 + k * v ∧ 0 ≤ 1 / 3 - k * (u + v) := by
          refine ⟨1 / (3 * (1 + |u| + |v|)), by positivity, ?_, ?_, ?_⟩
          all_goals
            have h0 : 0 < 1 + |u| + |v| := by positivity
            have e1 : 1 / (3 * (1 + |u| + |v|)) * (1 + |u| + |v|) = 1 / 3 := by
              rw [one_div, mul_inv, mul_assoc, inv_mul_cancel₀ h0.ne']; norm_num
            have hk : 0 < 1 / (3 * (1 + |u| + |v|)) := by positivity
            nlinarith [neg_abs_le u, neg_abs_le v, le_abs_self u, le_abs_self v]
        have mm : ∀ a b c : ℝ, 0 ≤ a → 0 ≤ b → 0 ≤ c → a + b + c = 1 →
            a • R.P t 0 + b • R.P t 1 + c • R.P t 2 ∈ convexHull ℝ (range (R.P t)) := fun a b c ha hb hc habc => by
          have := (convex_convexHull ℝ (range (R.P t))).sum_mem (t := Finset.univ) (w := ![a, b, c]) (z := R.P t)
            (fun k _ => by fin_cases k <;> simpa) (by rw [Fin.sum_univ_three]; exact habc)
            fun k _ => subset_convexHull ℝ _ ⟨k, rfl⟩
          rwa [Fin.sum_univ_three] at this
        have m1 := mm (1 / 3 - k * (u + v)) (1 / 3 + k * u) (1 / 3 + k * v) h3 h1 h2 (by ring)
        have m2 := mm (1 / 3) (1 / 3) (1 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
        have h4 := hi (mem t m1) (mem t m2) (by
          rw [hA m1, hA m2, affine_apply_eq ℝ A, affine_apply_eq ℝ A ((1 / 3 : ℝ) • R.P t 0 + _ + _), add_left_inj, ← sub_eq_zero, ← map_sub]
          have h5 : A.linear (u • (R.P t 1 - R.P t 0) + v • (R.P t 2 - R.P t 0)) = 0 := by
            rw [map_add, map_smul, map_smul, map_sub, map_sub, ← h]; module
          rw [show (1 / 3 - k * (u + v)) • R.P t 0 + (1 / 3 + k * u) • R.P t 1 + (1 / 3 + k * v) • R.P t 2 -
            ((1 / 3 : ℝ) • R.P t 0 + (1 / 3 : ℝ) • R.P t 1 + (1 / 3 : ℝ) • R.P t 2) =
              k • (u • (R.P t 1 - R.P t 0) + v • (R.P t 2 - R.P t 0)) by module, map_smul, h5, smul_zero])
        refine R.frame t u v ?_
        have h6 : k • (u • (R.P t 1 - R.P t 0) + v • (R.P t 2 - R.P t 0)) = 0 := by rw [← sub_eq_zero.2 h4]; module
        exact (smul_eq_zero.1 h6).resolve_left hk.ne'
      meet := fun t u x h1 h2 => by
        rw [← him] at h1 h2
        obtain ⟨y, hy, rfl⟩ := h1
        obtain ⟨z, hz, h⟩ := h2
        obtain rfl := hi (mem u hz) (mem t hy) h
        obtain ⟨A, hA⟩ := aff t
        have h3 := image_hull hA (inter_subset_left (t := range (R.P u))) ▸ mem_image_of_mem g (R.meet t u z hy hz)
        rw [hrange, hrange]
        exact convexHull_mono (image_inter_subset _ _ _) h3
      coh := fun x y h => R.coh (Prod.ext (inj (Prod.ext_iff.1 h).1) (inj (Prod.ext_iff.1 h).2)) }
  refine ⟨S', inferInstance, inferInstance, Q', ⟨conn_map (f := g) hR.conn, ?_, (eul_map hin).trans hR.euler, fanOn_map (f := g) hin hR.fan,
    fun t u h => hR.simple t u ?_⟩, ?_⟩
  · change bd (fun t k => g (R.P t k)) Finset.univ = ∅
    rw [bd_map hin, hR.closed, Finset.image_empty]
  · change range (fun k => g (R.P t k)) = range fun k => g (R.P u k) at h
    rw [hrange, hrange] at h
    exact (hi.image_eq_image_iff ((subset_convexHull ℝ _).trans (mem t)) ((subset_convexHull ℝ _).trans (mem u))).1 h
  · unfold area
    rw [image_iUnion₂]
    exact iUnion₂_congr fun t _ => (him t).symm

/-- The four faces of a tetrahedron, with coherent orientations. -/
def tetraTri : Fin 4 → Fin 3 → Fin 4 := ![![1, 2, 3], ![0, 3, 2], ![0, 1, 3], ![0, 2, 1]]

private instance (v i j : Fin 4) : Decidable (FanAdj tetraTri v i j) := by unfold FanAdj; infer_instance

private lemma tetra_fan_aux : ∀ (v : Fin 4) (Y : Finset (Fin 4)), (∃ t ∈ Y, ∃ k, tetraTri t k = v) →
    (∀ i ∈ Y, ∀ j, FanAdj tetraTri v i j → j ∈ Y) → ∀ t, (∃ k, tetraTri t k = v) → t ∈ Y := by
  decide +kernel

private lemma tetra_fan (v : Fin 4) : FanOn tetraTri Finset.univ v :=
  fun Y _ h1 h2 t _ ht => tetra_fan_aux v Y h1 (fun i hi j h => h2 i hi j (Finset.mem_univ _) h) t ht

private lemma tetra_conn : Conn tetraTri Finset.univ := by
  unfold Conn Adj; decide +kernel

/-- **The boundary of a tetrahedron is a triangulated sphere.** -/
theorem exists_tetra_sphere (b : AffineBasis (Fin 4) ℝ (Fin 3 → ℝ)) :
    ∃ Q : Triangles (Fin 4), Q.TriSphere ∧ area ℝ Q.P Finset.univ = simplexBd b := by
  have co : ∀ w : Fin 4 → ℝ, ∑ v, w v = 1 → ∀ i, b.coord i (realize b w) = w i := fun w hw i => by
    unfold realize
    rw [← Finset.univ.affineCombination_eq_linear_combination b w hw, b.coord_apply_combination_of_mem (Finset.mem_univ i) hw]
  obtain ⟨Q, hP, inj⟩ := exists_triangles (f := b) (tri := tetraTri) (by decide +kernel) (by decide +kernel)
    fun t u w w' hw hw' h => funext fun i => by rw [← co w hw.2.1, ← co w' hw'.2.1, h]
  have hin : ∀ x ∈ verts tetraTri Finset.univ, ∀ y ∈ verts tetraTri Finset.univ, b x = b y → x = y := fun x _ y _ h => b.ind.injective h
  have hrange : ∀ t, range (Q.P t) = b '' {t}ᶜ := fun t => by
    rw [hP]
    change range (b ∘ tetraTri t) = _
    rw [range_comp]
    congr 1
    ext i
    exact (by decide +kernel : ∀ t i : Fin 4, (∃ k, tetraTri t k = i) ↔ ¬ i = t) t i
  refine ⟨Q, ⟨?_, ?_, ?_, ?_, fun t u h => ?_⟩, ?_⟩
  · rw [hP]; exact conn_map (f := b) tetra_conn
  · rw [hP, bd_map hin, show bd tetraTri Finset.univ = ∅ by decide +kernel, Finset.image_empty]
  · rw [hP, eul_map hin]
    decide +kernel
  · rw [hP]; exact fanOn_map (f := b) hin tetra_fan
  · rw [hrange, hrange] at h
    exact singleton_injective (compl_injective (b.ind.injective.image_injective h))
  · unfold area simplexBd facet
    simp only [Finset.mem_univ, iUnion_true, hrange]

/-- The hull of an affinely independent set is a polyhedron. -/
lemma isPolyhedron_hull {s : Finset (Fin 3 → ℝ)} (hs : AffineIndependent ℝ ((↑) : s → Fin 3 → ℝ)) :
    IsPolyhedron ℝ (convexHull ℝ (s : Set (Fin 3 → ℝ))) := by
  obtain ⟨t, h1, h2, h3⟩ := exists_subset_affineIndependent_affineSpan_eq_top hs
  haveI : Fintype t := (finite_set_of_fin_dim_affineIndependent ℝ h2).fintype
  let b : AffineBasis t ℝ (Fin 3 → ℝ) := ⟨(↑), h2, by rw [Subtype.range_coe]; exact h3⟩
  letI := (Fintype.equivFin t).decidableEq
  have e : convexHull ℝ (s : Set (Fin 3 → ℝ)) = (⋂ i, {x | (0 : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) x ≤ b.coord i x}) ∩
      ⋂ i : {i : t // i.1 ∉ s}, {x | b.coord i.1 x ≤ (0 : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) x} := by
    have cv : Convex ℝ ((⋂ i, {x | (0 : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) x ≤ b.coord i x}) ∩
        ⋂ i : {i : t // i.1 ∉ s}, {x | b.coord i.1 x ≤ (0 : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) x}) :=
      (convex_iInter fun i => (IsPolyhedron.affine_le _ _).convex).inter (convex_iInter fun i => (IsPolyhedron.affine_le _ _).convex)
    refine (convexHull_min (fun x hx => ?_) cv).antisymm fun x hx => ?_
    · have hx' : b ⟨x, h1 hx⟩ = x := rfl
      refine ⟨mem_iInter.2 fun i => ?_, mem_iInter.2 fun i => ?_⟩
      · change (0 : ℝ) ≤ b.coord i x
        rw [← hx', b.coord_apply]; split_ifs <;> norm_num
      · change b.coord i.1 x ≤ 0
        rw [← hx', b.coord_apply_ne fun h => i.2 (by rw [h]; exact hx)]
    · have p1 : ∀ i, 0 ≤ b.coord i x := fun i => mem_iInter.1 hx.1 i
      have p2 : ∀ i : t, i.1 ∉ s → b.coord i x = 0 := fun i hi => le_antisymm (mem_iInter.1 hx.2 ⟨i, hi⟩) (p1 i)
      have h4 : ∑ i ∈ Finset.univ.filter fun i : t => i.1 ∈ s, b.coord i x = 1 := by
        rw [← b.sum_coord_apply_eq_one x]
        exact Finset.sum_subset (Finset.filter_subset _ _) fun i _ hi => p2 i fun h => hi (Finset.mem_filter.2 ⟨Finset.mem_univ i, h⟩)
      have h5 : ∑ i ∈ Finset.univ.filter fun i : t => i.1 ∈ s, b.coord i x • b i = x := by
        conv_rhs => rw [← b.linear_combination_coord_eq_self x]
        exact Finset.sum_subset (Finset.filter_subset _ _) fun i _ hi => by
          rw [p2 i fun h => hi (Finset.mem_filter.2 ⟨Finset.mem_univ i, h⟩), zero_smul]
      rw [← h5]
      exact (convex_convexHull ℝ _).sum_mem (fun i _ => p1 i) h4 fun i hi => subset_convexHull ℝ _ (Finset.mem_filter.1 hi).2
  rw [e]
  haveI : Fintype {i : t // i.1 ∉ s} := Fintype.ofFinite _
  exact (IsPolyhedron.iInter fun i => IsPolyhedron.affine_le _ _).inter (IsPolyhedron.iInter fun i => IsPolyhedron.affine_le _ _)

/-- A map that is linear on a finite complex is piecewise linear on its space. -/
lemma isPLOn_of_linear {K : Geometry.SimplicialComplex ℝ (Fin 3 → ℝ)} (hK : K.faces.Finite) {f : (Fin 3 → ℝ) → Fin 3 → ℝ} (hf : IsLinearOn K f) :
    IsPLOn ℝ f K.space := by
  haveI := hK.to_subtype
  let e := Finite.equivFin K.faces
  choose A hA using hf
  refine ⟨Fin (Nat.card K.faces), inferInstance, fun i => convexHull ℝ ((e.symm i).1 : Set (Fin 3 → ℝ)), fun i => A _ (e.symm i).2,
    fun i => isPolyhedron_hull (K.indep (e.symm i).2), ?_, fun i => hA _ _⟩
  ext x
  rw [mem_iUnion, Geometry.SimplicialComplex.mem_space_iff]
  exact ⟨fun ⟨i, hi⟩ => ⟨_, (e.symm i).2, hi⟩, fun ⟨s, hs, hx⟩ => ⟨e ⟨s, hs⟩, by rwa [e.symm_apply_apply]⟩⟩

/-- The boundary of a tetrahedron, written with a set of vertices and with a basis. -/
lemma exists_basis_boundary {τ : Finset (Fin 3 → ℝ)} (hc : τ.card = 4) (hτ : AffineIndependent ℝ ((↑) : τ → Fin 3 → ℝ)) :
    ∃ b : AffineBasis (Fin 4) ℝ (Fin 3 → ℝ), simplexBoundarySet ℝ τ = simplexBd b := by
  let e : Fin 4 ≃ τ := (τ.equivFinOfCardEq hc).symm
  have h1 : AffineIndependent ℝ fun i => (e i).1 := hτ.comp_embedding e.toEmbedding
  have h2 : affineSpan ℝ (range fun i => (e i).1) = ⊤ := by
    rw [h1.affineSpan_eq_top_iff_card_eq_finrank_add_one]; simp
  let b : AffineBasis (Fin 4) ℝ (Fin 3 → ℝ) := ⟨fun i => (e i).1, h1, h2⟩
  have hb : ∀ i, b i ∈ τ := fun i => (e i).2
  refine ⟨b, subset_antisymm (iUnion₂_subset fun s hs => ?_) (iUnion_subset fun i => ?_)⟩
  · obtain ⟨x, hx, hxs⟩ := Finset.exists_of_ssubset hs.2
    refine subset_iUnion_of_subset (e.symm ⟨x, hx⟩) (convexHull_mono fun y hy => ?_)
    have hy' := hs.2.subset hy
    refine ⟨e.symm ⟨y, hy'⟩, fun h => ?_, congrArg Subtype.val (e.apply_symm_apply _)⟩
    have := congrArg Subtype.val (e.symm.injective h)
    exact hxs ((show y = x from this) ▸ hy)
  · refine subset_iUnion₂_of_subset (τ.erase (b i)) ⟨?_, Finset.erase_ssubset (hb i)⟩ (convexHull_mono ?_)
    · rw [← Finset.card_pos, Finset.card_erase_of_mem (hb i), hc]; norm_num
    · rintro _ ⟨j, hj, rfl⟩
      exact Finset.mem_erase.2 ⟨fun h => hj (h1.injective h), hb j⟩

/-- **Every piecewise-linear 2-sphere in space is a triangulated sphere.** -/
theorem IsPLSphere.exists_triSphere {X : Set (Fin 3 → ℝ)} (hX : IsPLSphere ℝ 2 X) :
    ∃ (S : Type) (_ : Fintype S) (_ : DecidableEq S) (Q : Triangles S), Q.TriSphere ∧ area ℝ Q.P Finset.univ = X := by
  obtain ⟨τ, hc, hτ, K, L, f, g, -, hL, -, hLs, -, hg, hf', hg', hi⟩ := hX
  obtain ⟨b, hb⟩ := exists_basis_boundary hc hτ
  obtain ⟨Q, hQ, ha⟩ := exists_tetra_sphere b
  have e : area ℝ Q.P Finset.univ = simplexBoundarySet ℝ τ := ha.trans hb.symm
  obtain ⟨S, i1, i2, Q', hQ', h⟩ := hQ.exists_image (g := g) (by rw [e, ← hLs]; exact isPLOn_of_linear hL hg)
    (by rw [e]; exact hi.2.injOn)
  exact ⟨S, i1, i2, Q', hQ', by rw [h, e]; exact (hi.symm.bijOn hg' hf').image_eq⟩

/-- **Alexander's theorem** (1924): a piecewise-linear 2-sphere `S` in space bounds a ball. Space is the union of two sets `X` and `Y`
that meet exactly in `S`, and `X` is a ball with boundary `S`. One piecewise-linear homeomorphism of space carries `X` onto a given
simplex, `Y` onto its closed outside, and `S` onto its boundary. -/
theorem IsPLSphere.exists_sides {S : Set (Fin 3 → ℝ)} (hS : IsPLSphere ℝ 2 S) (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)) :
    ∃ X Y : Set (Fin 3 → ℝ), X ∪ Y = univ ∧ X ∩ Y = S ∧ IsBallPair ℝ 3 X S ∧
      ∃ H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsPLHomeo ℝ H ∧ H '' X = convexHull ℝ (range b) ∧ H '' Y = outside b ∧ H '' S = simplexBd b := by
  obtain ⟨T, _, _, Q, hQ, rfl⟩ := hS.exists_triSphere
  exact hQ.exists_sides b

end QOU.MathlibExt.PL
