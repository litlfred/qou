/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Crossing
import BraidKnotOctonion.Topology.PL.Schoenflies.SimplexBoundary

set_option autoImplicit false

/-!
# Surgery on a sphere along a disc

`IsStandard b S`: some piecewise-linear homeomorphism of the space carries `S` onto the boundary of
the simplex on `b`.

`IsStandard.surgery`: let `X`, `Y` and `D` be `n`-balls in an `(n+1)`-dimensional space with the same
boundary sphere, any two of which meet only there. If `X ∪ D` and `Y ∪ D` are standard, then so is
`X ∪ Y`.

## Why it holds

Carry `X ∪ D` onto the boundary of the simplex `Δ`, with `D` on a facet. The interior of `Y` misses
the boundary of `Δ`, so it lies entirely outside or entirely inside `Δ`. If it lies outside, then the
facet can be pushed across `Δ` onto the other facets without moving `Y`; this carries `Y ∪ D` onto
`Y ∪ X`. The same argument with `X` and `Y` exchanged leaves the case that each of the two balls is
inside the ball that the other one bounds with `D`. This cannot happen: a ray that leaves `Δ` through
an interior point of `X` starts inside the ball bounded by `Y ∪ D` and never meets `Y ∪ D`, so the
whole ray would lie in this ball, which is bounded.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- `S` is **standard**: a piecewise-linear homeomorphism of the space carries it onto the boundary
of the simplex on `b`. -/
def IsStandard {ι : Type} [Fintype ι] (b : AffineBasis ι 𝕜 E) (S : Set E) : Prop :=
  ∃ H : E ≃ E, IsPLHomeo 𝕜 H ∧ H '' S = simplexBd b

section Gauge

variable {ι : Type} [Fintype ι] [Nonempty ι] [DecidableEq ι] (b : AffineBasis ι 𝕜 E)

/-- A piecewise-linear function that is `1` on the boundary of the simplex, less than `1` inside and
greater than `1` outside, and linear along the rays from a point `c` inside. -/
lemma exists_gauge : ∃ (G : E → 𝕜) (c : E), IsPL 𝕜 G ∧ (∀ x, G x = 1 ↔ x ∈ simplexBd b) ∧
    (∀ x, G x ≤ 1 ↔ x ∈ convexHull 𝕜 (range b)) ∧
      ∀ x t, 0 ≤ t → G (c + t • (x - c)) = t * G x := by
  obtain ⟨c, φ, r, hr, hb, hc, hc'⟩ := exists_body b
  refine ⟨fun x => polyGauge φ r (x - c), c, ?_, fun x => (hc x).symm, fun x => ?_, fun x t ht => ?_⟩
  · exact isPL_polyGauge.comp ((IsPL.id 𝕜).sub (IsPL.const 𝕜 c))
  · rw [hc', ← mem_polySet_iff hr]
  · simp only [add_sub_cancel_left]
    exact polyGauge_smul ht _

end Gauge

section Surgery

variable {n : ℕ} {b : AffineBasis (Option (Option (Fin n))) 𝕜 E}

/-- The interior of an `n`-ball stays on one side of a piecewise-linear level set that it misses. -/
lemma IsBallPair.lt_of_ne {F : Type*} [AddCommGroup F] [Module 𝕜 F] {Y C : Set F}
    (b : AffineBasis (Option (Option (Fin n))) 𝕜 E) (hY : IsBallPair 𝕜 n Y C) {G : F → 𝕜} {a : 𝕜}
    (hG : IsPL 𝕜 G) (hne : ∀ y ∈ Y, y ∉ C → G y ≠ a) {x y : F} (hx : x ∈ Y) (hxC : x ∉ C)
    (hy : y ∈ Y) (hyC : y ∉ C) (hxa : G x < a) : G y < a := by
  obtain ⟨f, g, h1, h2⟩ := (isBallPair_facet b)
  obtain ⟨f', g', h1', h2'⟩ := hY
  have h := h1.symm.trans h1'
  have hC := h2.symm.trans h2'
  set u := f' ∘ g
  set v := f ∘ g'
  -- the open facet is convex
  have hopen : ∀ z, z ∈ facet b none ∧ z ∉ facetBd b ↔
      b.coord none z = 0 ∧ ∀ j, 0 < b.coord (some j) z := by
    intro z
    simp only [facetBd, mem_iUnion, mem_inter_iff, not_exists, not_and, mem_facet_iff]
    constructor
    · rintro ⟨hz, hz'⟩
      exact ⟨hz.1, fun j => lt_of_le_of_ne (hz.2 _) fun h => hz' j hz h.symm hz.2⟩
    · rintro ⟨hz, hz'⟩
      refine ⟨⟨hz, ?_⟩, fun j _ h _ => (hz' j).ne' h⟩
      rintro (_ | j)
      exacts [hz.ge, (hz' j).le]
  have hv : ∀ z ∈ Y, z ∉ C → v z ∈ facet b none ∧ v z ∉ facetBd b := fun z hz hzC =>
    ⟨h.mapsTo_inv hz, fun hcon => hzC (by have := hC.mapsTo hcon; rwa [h.invOn.2 hz] at this)⟩
  obtain ⟨hx0, hx1⟩ := (hopen _).mp (hv x hx hxC)
  obtain ⟨hy0, hy1⟩ := (hopen _).mp (hv y hy hyC)
  let σ : 𝕜 →ᵃ[𝕜] E := AffineMap.lineMap (v x) (v y)
  have hσ : ∀ t ∈ Icc (0 : 𝕜) 1, σ t ∈ facet b none ∧ σ t ∉ facetBd b := by
    intro t ht
    have e : ∀ k, b.coord k (σ t) = (1 - t) * b.coord k (v x) + t * b.coord k (v y) := fun k => by
      change b.coord k (AffineMap.lineMap (v x) (v y) t) = _
      rw [AffineMap.apply_lineMap, AffineMap.lineMap_apply_module]
      rfl
    refine (hopen _).mpr ⟨by rw [e, hx0, hy0]; ring, fun j => ?_⟩
    rw [e]
    rcases ht.1.eq_or_lt with h | h
    · rw [← h]; simpa using hx1 j
    · exact add_pos_of_nonneg_of_pos (mul_nonneg (by linarith [ht.2]) (hx1 j).le) (mul_pos h (hy1 j))
  have hI : IsPolyhedron 𝕜 (Icc (0 : 𝕜) 1) := by
    have := (IsPolyhedron.affine_le (AffineMap.const 𝕜 𝕜 (0 : 𝕜)) (AffineMap.id 𝕜 𝕜)).inter
      (IsPolyhedron.affine_le (AffineMap.id 𝕜 𝕜) (AffineMap.const 𝕜 𝕜 (1 : 𝕜)))
    exact this
  have hpl : IsPLOn 𝕜 (G ∘ u ∘ σ) (Icc 0 1) :=
    IsPLOn.comp (Q := univ) hG (h.isPL.comp (IsPLOn.affine σ hI) fun t ht => (hσ t ht).1)
      (mapsTo_univ _ _)
  have e0 : u (σ 0) = x := by simp only [σ, AffineMap.lineMap_apply_zero]; exact h.invOn.2 hx
  have e1 : u (σ 1) = y := by simp only [σ, AffineMap.lineMap_apply_one]; exact h.invOn.2 hy
  have := hpl.lt_of_ne (c := a) (by simp only [Function.comp_apply, e0]; exact hxa) fun t ht => by
    obtain ⟨h3, h4⟩ := hσ t ht
    refine hne _ (h.mapsTo h3) fun hcon => h4 ?_
    have : v (u (σ t)) ∈ facetBd b := hC.mapsTo_inv hcon
    rwa [h.invOn.1 h3] at this
  simpa only [Function.comp_apply, e1] using this

variable [DecidableEq E]

/-- If `Y` is outside the simplex, then pushing the facet across the simplex does not move `Y`. -/
lemma isStandard_of_outside {X Y D : Set E} {K : E ≃ E} (hK : IsPLHomeo 𝕜 K) {C : Set E}
    (hY : IsBallPair 𝕜 n Y C) (hKX : K '' X = restBd b) (hKD : K '' D = facet b none)
    (hout : K '' Y ∩ convexHull 𝕜 (range b) ⊆ facetBd b) (hs : IsStandard b (Y ∪ D)) :
    IsStandard b (X ∪ Y) := by
  obtain ⟨f, g, h1, -⟩ := isBallPair_facet b
  obtain ⟨f', g', h1', -⟩ := hY
  have h := h1.symm.trans h1'
  -- `K '' Y` is a finite union of polytopes
  have hV : facet b none = convexHull 𝕜 (((Finset.univ.erase none).image b : Finset E) : Set E) := by
    rw [facet]; congr 1; ext z; simp
  have hpl : IsPLOn 𝕜 (K ∘ f' ∘ g) (facet b none) :=
    IsPLOn.comp (Q := univ) hK.isPL h.isPL (mapsTo_univ _ _)
  rw [hV] at hpl
  obtain ⟨P, hP⟩ := hpl.exists_image_eq
  rw [← hV, image_comp, h.image_eq] at hP
  obtain ⟨k, hk, hfix, hF⟩ := exists_facetPush (b := b) none P fun V hVP x hx => by
    have hx' := hout ⟨hP.symm.subset (mem_iUnion₂.mpr ⟨V, hVP, hx.1⟩), hx.2⟩
    rw [restBd_eq]
    exact ((restBd_inter_facet b).symm.subset hx').symm
  rw [restBd_eq] at hF
  have hkY : k '' (K '' Y) = K '' Y := by
    have : EqOn k id (K '' Y) := fun x hx => by
      obtain ⟨V, hVP, hxV⟩ := mem_iUnion₂.mp (hP.subset hx)
      exact hfix V hVP x hxV
    rw [this.image_eq, image_id]
  obtain ⟨H, hH, hHS⟩ := hs
  -- first back from `X ∪ Y` to `D ∪ Y`
  refine ⟨((K.trans k.symm).trans K.symm).trans H,
    ((hK.trans hk.isPLHomeo.symm).trans hK.symm).trans hH, ?_⟩
  have e1 : k.symm '' (K '' (X ∪ Y)) = K '' (Y ∪ D) := by
    rw [image_union, hKX, ← hF, ← hkY, ← image_union, k.symm_image_image,
      image_union, hKD, union_comm]
  rw [Equiv.coe_trans, image_comp, Equiv.coe_trans, image_comp, Equiv.coe_trans, image_comp, e1,
    K.symm_image_image, hHS]

/-- **Surgery.** Let `X`, `Y`, `D` be `n`-balls with the same boundary, any two of which meet only
there. If `X ∪ D` and `Y ∪ D` are standard, then so is `X ∪ Y`. -/
theorem IsStandard.surgery {X Y D C : Set E} (hX : IsBallPair 𝕜 n X C) (hY : IsBallPair 𝕜 n Y C)
    (hD : IsBallPair 𝕜 n D C) (hXY : X ∩ Y ⊆ C) (hXD : X ∩ D ⊆ C) (hYD : Y ∩ D ⊆ C)
    (h₁ : IsStandard b (X ∪ D)) (h₂ : IsStandard b (Y ∪ D)) : IsStandard b (X ∪ Y) := by
  obtain ⟨G, c, hG, hG1, hGle, hGray⟩ := exists_gauge b
  obtain ⟨H, hH, hHS⟩ := h₁
  obtain ⟨H', hH', hHS'⟩ := h₂
  obtain ⟨K, hK, hKX, hKD⟩ := exists_move_to_facet hX hD hXD hH hHS
  obtain ⟨L, hL, hLY, hLD⟩ := exists_move_to_facet hY hD hYD hH' hHS'
  -- the common boundary goes to the boundary of the facet
  have hbd : ∀ {A : Set E} {M : E ≃ E}, A ∩ D ⊆ C → C ⊆ A → M '' A = restBd b →
      M '' D = facet b none → M '' C = facetBd b := by
    intro A M h1 h2 h3 h4
    rw [← restBd_inter_facet, ← h3, ← h4, ← image_inter M.injective]
    exact congrArg _ (Subset.antisymm (subset_inter h2 hD.subset) h1)
  have hKC := hbd hXD hX.subset hKX hKD
  have hLC := hbd hYD hY.subset hLY hLD
  have hsub : simplexBd b ⊆ convexHull 𝕜 (range b) := fun x hx =>
    (hGle x).mp ((hG1 x).mpr hx).le
  -- one of the balls against the simplex bounded by the other one and `D`
  have hcase : ∀ {A B : Set E} {M : E ≃ E}, IsPLHomeo 𝕜 M → IsBallPair 𝕜 n B C → A ∩ B ⊆ C →
      B ∩ D ⊆ C → M '' A = restBd b → M '' D = facet b none → M '' C = facetBd b →
      (M '' B ∩ convexHull 𝕜 (range b) ⊆ facetBd b) ∨ ∀ y ∈ B, y ∉ C → G (M y) < 1 := by
    intro A B M hM hB hAB hBD hA hD' hC'
    by_cases hall : M '' B ∩ convexHull 𝕜 (range b) ⊆ facetBd b
    · exact Or.inl hall
    · obtain ⟨_, ⟨⟨x, hx, rfl⟩, hxΔ⟩, hxC⟩ := not_subset.mp hall
      have hne : ∀ y ∈ B, y ∉ C → (G ∘ M) y ≠ 1 := by
        intro y hy hyC h
        have h' := (hG1 _).mp h
        rw [simplexBd_eq, ← hA, ← hD', ← image_union, M.injective.mem_set_image] at h'
        exact hyC (h'.elim (fun h => hAB ⟨h, hy⟩) fun h => hBD ⟨hy, h⟩)
      have hxC' : x ∉ C := fun h => hxC (hC' ▸ mem_image_of_mem M h)
      exact Or.inr fun y hy hyC => hB.lt_of_ne b (hG.comp hM.isPL) hne hx hxC' hy hyC
        (lt_of_le_of_ne ((hGle _).mpr hxΔ) (hne x hx hxC'))
  rcases hcase hK hY hXY hYD hKX hKD hKC with hout | hin
  · exact isStandard_of_outside hK hY hKX hKD hout ⟨H', hH', hHS'⟩
  rcases hcase hL hX (by rwa [inter_comm]) hXD hLY hLD hLC with hout | hin'
  · rw [union_comm]
    exact isStandard_of_outside hL hX hLY hLD hout ⟨H, hH, hHS⟩
  -- each ball would lie inside the other
  exfalso
  -- a point `p` of the open ball `X`, seen in the simplex
  obtain ⟨p, hp, hpC⟩ : ∃ p, p ∈ restBd b ∧ p ∉ facetBd b := by
    refine ⟨b none, mem_iUnion.mpr ⟨none, ?_⟩, fun h => ?_⟩
    · refine (mem_facet_iff b _ _).mpr ⟨b.coord_apply_ne (by simp), fun j => ?_⟩
      rw [b.coord_apply]
      split_ifs <;> norm_num
    · obtain ⟨j, hj, -⟩ := mem_iUnion.mp h
      have := ((mem_facet_iff b _ _).mp hj).1
      rw [b.coord_apply_eq] at this
      exact one_ne_zero this
  obtain ⟨x, hx, rfl⟩ := hKX.symm.subset hp
  have hxC : x ∉ C := fun h => hpC (hKC ▸ mem_image_of_mem K h)
  have hpG : G (K x) = 1 := (hG1 _).mpr (by rw [simplexBd_eq]; exact Or.inl hp)
  let N : E ≃ E := K.symm.trans L
  have hN : IsPLHomeo 𝕜 N := hK.symm.trans hL
  have hNp : G (N (K x)) < 1 := by
    simp only [N, Equiv.trans_apply, K.symm_apply_apply]
    exact hin' x hx hxC
  -- the whole ray through `p` stays inside the ball bounded by `Y ∪ D`
  have hray : ∀ T : 𝕜, 1 ≤ T → G (N (c + T • (K x - c))) < 1 := by
    intro T hT
    let σ : 𝕜 →ᵃ[𝕜] E := AffineMap.lineMap (K x) (c + T • (K x - c))
    have hσ : ∀ t, σ t = c + (1 + t * (T - 1)) • (K x - c) := fun t => by
      simp only [σ, AffineMap.lineMap_apply_module]; module
    have hI : IsPolyhedron 𝕜 (Icc (0 : 𝕜) 1) := by
      have := (IsPolyhedron.affine_le (AffineMap.const 𝕜 𝕜 (0 : 𝕜)) (AffineMap.id 𝕜 𝕜)).inter
        (IsPolyhedron.affine_le (AffineMap.id 𝕜 𝕜) (AffineMap.const 𝕜 𝕜 (1 : 𝕜)))
      exact this
    have hpl : IsPLOn 𝕜 ((G ∘ N) ∘ σ) (Icc 0 1) :=
      IsPLOn.comp (Q := univ) (hG.comp hN.isPL) (IsPLOn.affine σ hI) (mapsTo_univ _ _)
    have e0 : σ 0 = K x := by simp only [σ, AffineMap.lineMap_apply_zero]
    have e1 : σ 1 = c + T • (K x - c) := by simp only [σ, AffineMap.lineMap_apply_one]
    have := hpl.lt_of_ne (c := 1) (by simp only [Function.comp_apply, e0]; exact hNp) fun t ht h => ?_
    · simpa only [Function.comp_apply, e1] using this
    · -- a point of the ray on `Y ∪ D` is in the simplex, so it is the first point of the ray
      have h' := (hG1 _).mp h
      simp only [N, Equiv.trans_apply] at h'
      rw [simplexBd_eq, ← hLY, ← hLD, ← image_union, L.injective.mem_set_image] at h'
      have hs0 : 0 ≤ t * (T - 1) := mul_nonneg ht.1 (by linarith)
      have hle : G (σ t) ≤ 1 := by
        have e : σ t = K (K.symm (σ t)) := (K.apply_symm_apply _).symm
        rcases h' with h' | h'
        · by_cases hyC : K.symm (σ t) ∈ C
          · have : σ t ∈ facetBd b := by rw [e, ← hKC]; exact mem_image_of_mem K hyC
            refine (hGle _).mpr (hsub ?_)
            rw [simplexBd_eq]
            exact Or.inl ((restBd_inter_facet b).symm.subset this).1
          · rw [e]; exact (hin _ h' hyC).le
        · refine (hGle _).mpr (hsub ?_)
          rw [simplexBd_eq]
          exact Or.inr (by rw [← hKD, e]; exact mem_image_of_mem K h')
      rw [hσ, hGray _ _ (by linarith), hpG, mul_one] at hle
      have hz : t * (T - 1) = 0 := le_antisymm (by linarith) hs0
      have hσp : σ t = K x := by rw [hσ, hz]; simp
      simp only [Function.comp_apply, hσp] at h
      exact absurd h hNp.ne
  -- but that ball is bounded
  have hV : convexHull 𝕜 (range b) = convexHull 𝕜 ((Finset.univ.image b : Finset E) : Set E) := by
    simp
  have hbounded : IsPLOn 𝕜 (G ∘ N.symm) (convexHull 𝕜 ((Finset.univ.image b : Finset E) : Set E)) := by
    have hpoly : IsPolyhedron 𝕜 (convexHull 𝕜 (range b)) := by
      rw [b.convexHull_eq_nonneg_coord]
      have : {x | ∀ i, 0 ≤ b.coord i x} = ⋂ i, {x | (AffineMap.const 𝕜 E (0 : 𝕜)) x ≤ b.coord i x} := by
        ext; simp
      rw [this]
      exact IsPolyhedron.iInter fun i => IsPolyhedron.affine_le _ _
    rw [← hV]
    exact IsPLOn.comp (Q := univ) (g := G ∘ N.symm) (hG.comp hN.isPL_symm) (IsPLOn.affine (AffineMap.id 𝕜 E) hpoly)
      (mapsTo_univ _ _)
  obtain ⟨M, hM⟩ := hbounded.exists_bound
  have hT := hray (1 + |M|) (by linarith [abs_nonneg M])
  have := hM _ (hV ▸ (hGle _).mp hT.le)
  rw [Function.comp_apply, N.symm_apply_apply, hGray _ _ (by positivity), hpG, mul_one] at this
  linarith [le_abs_self M]

end Surgery

end QOU.MathlibExt.PL
