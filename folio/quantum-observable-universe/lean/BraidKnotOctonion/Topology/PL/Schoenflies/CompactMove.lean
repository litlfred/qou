/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.SphereTriangulation
import BraidKnotOctonion.Topology.PL.Schoenflies.SplitFlow
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology.IsPolyhedronIsClosed
import Mathlib.Topology.Baire.CompleteMetrizable

set_option autoImplicit false

/-!
# Alexander's theorem with a homeomorphism that is the identity far away

* `IsPL.isPLHomeo` — a piecewise-linear bijection of space is a piecewise-linear homeomorphism.
* `Triangles.TriSphere.exists_compact` — a homeomorphism with compact support carries a triangulated sphere onto the boundary of a
  simplex, and it carries the two sides of the sphere onto the two sides of that boundary.
* `IsPLSphere.exists_compact` — the same for each piecewise-linear 2-sphere.

The homeomorphism is the identity outside a bounded set. So it extends by the identity to space with a point at infinity. There the
outside of the sphere, with the point at infinity, is a piecewise-linear ball, because this is true for the outside of a simplex.

*Why:* `H` carries the inside onto a simplex `Δ` (`exists_sides`). Take a point `q` inside `Δ` near which `H⁻¹` is affine. A movement with
bounded support shrinks `Δ` towards `q` by a similarity, until `H⁻¹` is affine on the small copy (`exists_shrink`). Apply `H`, then
this movement, then `H⁻¹`. The result has bounded support, and on the inside it is `H` followed by an affine map. So the inside goes to
a simplex.
-/

namespace QOU.MathlibExt.PL

open Set Topology

/-- **Finitely many closed sets that cover space.** Each nonempty open set contains an inner point of one of them. -/
lemma exists_mem_interior {ι : Type} [Finite ι] {K : ι → Set (Fin 3 → ℝ)} (hK : ∀ i, IsClosed (K i)) (hc : ⋃ i, K i = univ)
    {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (h0 : U.Nonempty) : ∃ x ∈ U, ∃ i, x ∈ interior (K i) := by
  have h1 : Dense (⋂ i, (frontier (K i))ᶜ) := dense_iInter_of_isOpen (fun i => isClosed_frontier.isOpen_compl) fun i => by
    rw [← interior_eq_empty_iff_dense_compl]; exact interior_frontier (hK i)
  obtain ⟨x, hxU, hx⟩ := h1.inter_open_nonempty U hU h0
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hc ▸ mem_univ x)
  refine ⟨x, hxU, i, ?_⟩
  by_contra h
  exact mem_iInter.1 hx i ⟨subset_closure hi, h⟩

/-- An affine map that is injective on a nonempty open set is bijective. -/
lemma bijective_of_injOn {A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ)} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) {x : Fin 3 → ℝ} (hx : x ∈ U)
    (h : InjOn A U) : Function.Bijective A := by
  have h1 : Function.Injective A.linear := by
    rw [injective_iff_map_eq_zero]
    intro w hw
    have h2 : ContinuousAt (fun s : ℝ => x + s • w) 0 := (continuous_const.add (continuous_id.smul continuous_const)).continuousAt
    have h3 : ∀ᶠ s in 𝓝 (0 : ℝ), x + s • w ∈ U := h2.eventually_mem (by simpa using hU.mem_nhds hx)
    obtain ⟨δ, hδ, h4⟩ := Metric.eventually_nhds_iff.1 h3
    have h5 : x + (δ / 2) • w ∈ U := h4 (by rw [dist_zero_right, Real.norm_of_nonneg (by positivity)]; linarith)
    have h6 := h h5 hx (by rw [affine_apply_eq ℝ A, affine_apply_eq ℝ A x, map_add, map_smul, hw, smul_zero, add_zero])
    exact (smul_eq_zero.1 (add_eq_left.1 h6)).resolve_left (by positivity)
  have h2 : Function.Bijective A.linear := ⟨h1, LinearMap.injective_iff_surjective.1 h1⟩
  exact ⟨A.linear_injective_iff.1 h2.1, A.linear_surjective_iff.1 h2.2⟩

/-- **A piecewise-linear bijection of space is a piecewise-linear homeomorphism.** The pieces with inner points cover space, and the
map is affine and injective on them. -/
theorem IsPL.isPLHomeo {H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (h : IsPL ℝ H) : IsPLHomeo ℝ H := by
  obtain ⟨ι, _, K, A, hK, hu, hA⟩ := h
  letI : Fintype {i // (interior (K i)).Nonempty} := Fintype.ofFinite _
  refine isPLHomeo_of_pieces (ι := {i // (interior (K i)).Nonempty}) (K := fun i => K i.1) (A := fun i => A i.1) (fun i => hK i.1)
    (fun x => ?_) (fun i x hx => hA i.1 hx) fun i => ?_
  · by_contra hx
    have cl : IsClosed (⋃ i : {i // (interior (K i)).Nonempty}, K i.1) := isClosed_iUnion_of_finite fun i => (hK i.1).isClosed
    obtain ⟨y, hy, i, hi⟩ := exists_mem_interior (fun i => (hK i).isClosed) hu cl.isOpen_compl ⟨x, fun h => hx (mem_iUnion.1 h)⟩
    exact hy (mem_iUnion.2 ⟨⟨i, y, hi⟩, interior_subset hi⟩)
  · obtain ⟨x, hx⟩ := i.2
    exact bijective_of_injOn isOpen_interior hx fun y hy z hz e =>
      H.injective (by rw [hA i.1 (interior_subset hy), hA i.1 (interior_subset hz), e])

/-- A bounded set lies in the hull of a finite set. -/
lemma exists_finite_hull {s : Set (Fin 3 → ℝ)} (hs : Bornology.IsBounded s) : ∃ V : Set (Fin 3 → ℝ), V.Finite ∧ s ⊆ convexHull ℝ V := by
  obtain ⟨R, hR⟩ := hs.exists_norm_le
  refine ⟨univ.pi fun _ => {-|R|, |R|}, Set.Finite.pi fun _ => Set.toFinite _, fun x hx => ?_⟩
  rw [convexHull_pi]
  intro j _
  rw [convexHull_pair, segment_eq_Icc (by linarith [abs_nonneg R])]
  exact abs_le.1 (((norm_le_pi_norm x j).trans (hR x hx)).trans (le_abs_self R))

/-- The image of an affine basis under an affine bijection. -/
def mapBasis {ι : Type} (b : AffineBasis ι ℝ (Fin 3 → ℝ)) (T : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ)) : AffineBasis ι ℝ (Fin 3 → ℝ) :=
  ⟨T ∘ b, b.ind.map' T.toAffineMap T.injective, by
    rw [range_comp]; exact AffineMap.span_eq_top_of_surjective T.toAffineMap T.surjective b.tot⟩

/-- An affine bijection carries a simplex, its boundary and its closed outside to those of the image. -/
lemma image_simplexBd {ι : Type} [Fintype ι] (b : AffineBasis ι ℝ (Fin 3 → ℝ)) (T : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ)) :
    T '' convexHull ℝ (range b) = convexHull ℝ (range (mapBasis b T)) ∧ T '' simplexBd b = simplexBd (mapBasis b T) := by
  have h : ∀ s : Set (Fin 3 → ℝ), T '' convexHull ℝ s = convexHull ℝ (T '' s) := T.toAffineMap.image_convexHull
  have e : ⇑(mapBasis b T) = T ∘ b := rfl
  refine ⟨by rw [h, e, range_comp], ?_⟩
  unfold simplexBd facet
  rw [image_iUnion]
  exact iUnion_congr fun i => by rw [h, e, image_comp]

variable {T : Type} [Fintype T] [DecidableEq T] {Q : Triangles T}

/-- **Alexander's theorem with compact support.** Let `S` be a triangulated sphere in space. Then space is the union of two sets `X` and
`Y` that meet exactly in `S`. One piecewise-linear homeomorphism of space, the identity outside a bounded set, carries `X` onto a
simplex, `Y` onto its closed outside, and `S` onto its boundary. -/
theorem Triangles.TriSphere.exists_compact (hQ : Q.TriSphere) :
    ∃ (X Y : Set (Fin 3 → ℝ)) (K : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)),
      X ∪ Y = univ ∧ X ∩ Y = area ℝ Q.P Finset.univ ∧ IsBallPair ℝ 3 X (area ℝ Q.P Finset.univ) ∧ IsCompactPL ℝ K ∧
        K '' X = convexHull ℝ (range b) ∧ K '' Y = outside b ∧ K '' area ℝ Q.P Finset.univ = simplexBd b := by
  obtain ⟨-, -, b, -⟩ := exists_split ℝ 2
  obtain ⟨X, Y, h1, h2, h3, H, hH, hX, hY, hS⟩ := hQ.exists_sides b
  have cH' := continuous_iff_continuousAt.2 hH.isPL_symm.continuousAt'
  -- a point inside the simplex near which `H⁻¹` is affine
  obtain ⟨q, hqb, A, U, hU, hqU, hA⟩ : ∃ q ∈ (outside b)ᶜ, ∃ (A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ))
      (U : Set (Fin 3 → ℝ)), IsOpen U ∧ q ∈ U ∧ EqOn H.symm A U := by
    obtain ⟨ι, _, K, A, hK, hu, hA⟩ := hH.isPL_symm
    obtain ⟨q, hq, i, hi⟩ := exists_mem_interior (fun i => (hK i).isClosed) hu (isOpen_compl_outside b) ⟨Finset.univ.affineCombination ℝ b fun _ => (1 / 4 : ℝ), fun ⟨i, hi⟩ => by
      rw [b.coord_apply_combination_of_mem (Finset.mem_univ i) (by simp)] at hi
      norm_num at hi⟩
    exact ⟨q, hq, A i, _, isOpen_interior, hi, (hA i).mono interior_subset⟩
  have hqb : q ∈ convexHull ℝ (range b) := by
    have := hull_union_outside b ▸ mem_univ q
    exact this.resolve_right hqb
  have hAb : Function.Bijective A := bijective_of_injOn hU hqU fun x hx y hy e => H.symm.injective (by rw [hA hx, hA hy, e])
  obtain ⟨F, f1, f2, μ, hμ, f3⟩ := exists_shrink b hqb one_pos (hU.mem_nhds hqU)
  -- the affine map on the simplex
  let T := (AffineEquiv.homothetyUnitsMulHom q (Units.mk0 μ hμ.ne')).trans (AffineEquiv.ofBijective hAb)
  have hT : ∀ y, T y = A (q + μ • (y - q)) := fun y => by
    change A (AffineMap.homothety q μ y) = _
    rw [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add, add_comm]
  let K := (H.trans (F 1)).trans H.symm
  have hKT : ∀ s ⊆ X, K '' s = T '' (H '' s) := fun s hs => by
    rw [image_image]
    refine image_congr fun x hx => ?_
    have h4 : H x ∈ convexHull ℝ (range b) := hX ▸ mem_image_of_mem H (hs hx)
    change H.symm (F 1 (H x)) = _
    rw [hA (f2 (mem_image_of_mem _ h4)), f3 _ h4, hT]
  have hKX : K '' X = convexHull ℝ (range (mapBasis b T)) := by rw [hKT X Subset.rfl, hX, (image_simplexBd b T).1]
  have hKS : K '' area ℝ Q.P Finset.univ = simplexBd (mapBasis b T) := by
    rw [hKT _ (h2 ▸ inter_subset_left), hS, (image_simplexBd b T).2]
  refine ⟨X, Y, K, mapBasis b T, h1, h2, h3, ?_, hKX, ?_, hKS⟩
  · have pl : IsPL ℝ K := hH.isPL_symm.comp ((f1.shift 1).isPL.comp hH.isPL)
    -- the support
    have hb := Metric.isCompact_of_isClosed_isBounded (s := {y | ∀ i, -1 ≤ b.coord i y}) (by
        rw [setOf_forall]
        exact isClosed_iInter fun i => isClosed_le continuous_const (b.coord i).continuous_of_finiteDimensional) (by
        refine (isBounded_iff_forall_norm_le.2 ⟨∑ i, 4 * ‖b i‖, fun y hy => ?_⟩)
        have h5 : ∀ i, |b.coord i y| ≤ 4 := fun i => by
          have h6 := b.sum_coord_apply_eq_one y
          have h7 := Finset.add_sum_erase Finset.univ (fun i => b.coord i y) (Finset.mem_univ i)
          have h8 : ∑ j ∈ Finset.univ.erase i, (-1 : ℝ) ≤ ∑ j ∈ Finset.univ.erase i, b.coord j y := Finset.sum_le_sum fun j _ => hy j
          rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ i)] at h8
          simp at h8
          exact abs_le.2 ⟨by linarith [hy i], by linarith⟩
        calc ‖y‖ = ‖∑ i, b.coord i y • b i‖ := by rw [b.linear_combination_coord_eq_self]
          _ ≤ ∑ i, ‖b.coord i y • b i‖ := norm_sum_le _ _
          _ ≤ _ := Finset.sum_le_sum fun i _ => by rw [norm_smul]; exact mul_le_mul_of_nonneg_right (h5 i) (norm_nonneg _))
    obtain ⟨V, hV, hsub⟩ := exists_finite_hull (hb.image cH').isBounded
    refine ⟨pl, pl.isPLHomeo.isPL_symm, V, hV, fun x hx => ?_⟩
    have h5 : ∃ i, b.coord i (H x) ≤ -1 := by
      by_contra hcon
      push_neg at hcon
      exact hx (hsub ⟨H x, fun i => (hcon i).le, H.symm_apply_apply x⟩)
    change H.symm (F 1 (H x)) = x
    rw [f1.fix 1 _ h5, H.symm_apply_apply]
  · have e1 : Y = Xᶜ ∪ area ℝ Q.P Finset.univ := by
      rw [← h2, union_inter_distrib_left, compl_union_self, univ_inter]
      exact (union_eq_self_of_subset_left (compl_subset_iff_union.2 h1)).symm
    have e2 : outside (mapBasis b T) = (convexHull ℝ (range (mapBasis b T)))ᶜ ∪ simplexBd (mapBasis b T) := by
      rw [← hull_inter_outside, union_inter_distrib_left, compl_union_self, univ_inter]
      exact (union_eq_self_of_subset_left (compl_subset_iff_union.2 (hull_union_outside _))).symm
    rw [e1, image_union, K.image_compl, hKX, hKS, e2]

/-- **Alexander's theorem with compact support** for each piecewise-linear 2-sphere in space. -/
theorem IsPLSphere.exists_compact {S : Set (Fin 3 → ℝ)} (hS : IsPLSphere ℝ 2 S) :
    ∃ (X Y : Set (Fin 3 → ℝ)) (K : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)),
      X ∪ Y = univ ∧ X ∩ Y = S ∧ IsBallPair ℝ 3 X S ∧ IsCompactPL ℝ K ∧
        K '' X = convexHull ℝ (range b) ∧ K '' Y = outside b ∧ K '' S = simplexBd b := by
  obtain ⟨T, _, _, Q, hQ, rfl⟩ := hS.exists_triSphere
  exact hQ.exists_compact

end QOU.MathlibExt.PL
