/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.Glue
import Mathlib.Topology.LocallyFinite

/-!
# Locally finite triangulations

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, the non-compact case.

A **triangulation** of a space `X` is a set `V` of vertices, a family of triangles (three-element
subsets of `V`) such that every vertex lies in at least one and at most finitely many triangles,
and a homeomorphism onto `X` from the realization: the union, inside `V → ℝ` with the product
topology, of the closed simplices of the triangles. For a finite family this is a
`FiniteTriangulation`.

The gluing lemma `Triangulation.ofPieces` builds one from a map `F` that is continuous on each
closed triangle, bijective from the realization onto `X`, and whose images of the triangles form
a locally finite family in `X`. Continuity on the realization follows because near a point with
coordinate `x v > 0` only the finitely many triangles containing `v` matter. The inverse is
continuous because `F` is a closed map: the image of a closed set is a locally finite union of
compact pieces.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Topology

variable {V : Type} [DecidableEq V]

/-- The realization of a (possibly infinite) family of simplices. -/
noncomputable def realizationS (K : Set (Finset V)) : Set (V → ℝ) := ⋃ s ∈ K, simplex s

/-- A triangulation of `X`: triangles over a vertex type, each vertex in finitely many triangles,
and a homeomorphism from the realization onto `X`. -/
structure Triangulation (X : Type*) [TopologicalSpace X] where
  /-- The vertex type. -/
  V : Type
  [decEqV : DecidableEq V]
  /-- The triangles. -/
  faces : Set (Finset V)
  /-- Each triangle has three vertices. -/
  card_face : ∀ t ∈ faces, t.card = 3
  /-- Every vertex lies in some triangle. -/
  vertex_mem : ∀ v : V, ∃ t ∈ faces, v ∈ t
  /-- Every vertex lies in finitely many triangles. -/
  locFin : ∀ v : V, {t | t ∈ faces ∧ v ∈ t}.Finite
  /-- The realization is homeomorphic to `X`. -/
  homeo : realizationS faces ≃ₜ X

theorem isCompact_simplex' (s : Finset V) : IsCompact (simplex s) := by
  unfold simplex
  exact ((s : Set V).toFinite.image vertexVec).isCompact_convexHull ℝ

/-- The coordinates of a point of a simplex: nonnegative, zero off the simplex, summing to one. -/
theorem simplex_subset (s : Finset V) :
    simplex s ⊆ {y | (∀ w, 0 ≤ y w) ∧ (∀ w ∉ s, y w = 0) ∧ ∑ w ∈ s, y w = 1} := by
  unfold simplex
  refine convexHull_min ?_ ?_
  · rintro _ ⟨v, hv, rfl⟩
    refine ⟨fun w => ?_, fun w hw => ?_, ?_⟩
    · unfold vertexVec; by_cases h : w = v
      · subst h; simp
      · simp [h]
    · unfold vertexVec
      have : w ≠ v := fun h => hw (h ▸ hv)
      simp [this]
    · unfold vertexVec
      rw [Finset.sum_eq_single v (fun b _ hb => by simp [hb]) (fun h => absurd hv h)]
      simp
  · intro x hx y hy a b ha hb hab
    refine ⟨fun w => ?_, fun w hw => ?_, ?_⟩
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      exact add_nonneg (mul_nonneg ha (hx.1 w)) (mul_nonneg hb (hy.1 w))
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hx.2.1 w hw, hy.2.1 w hw]; ring
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
        ← Finset.mul_sum, hx.2.2, hy.2.2]
      linarith

theorem mem_of_pos {s : Finset V} {y : V → ℝ} (hy : y ∈ simplex s) {v : V} (hv : 0 < y v) :
    v ∈ s := by
  by_contra h
  exact hv.ne' ((simplex_subset s hy).2.1 v h)

theorem exists_pos {s : Finset V} {y : V → ℝ} (hy : y ∈ simplex s) : ∃ v, 0 < y v := by
  by_contra h
  push Not at h
  have := (simplex_subset s hy).2.2
  rw [Finset.sum_eq_zero fun w _ => le_antisymm (h w) ((simplex_subset s hy).1 w)] at this
  exact zero_ne_one this

/-- Membership in a closed simplex, with the coordinate sum taken over the simplex only, so no
finiteness of the vertex type is needed. -/
theorem mem_simplex_iff' (t : Finset V) (x : V → ℝ) :
    x ∈ simplex t ↔ (∀ v, 0 ≤ x v) ∧ (∀ v ∉ t, x v = 0) ∧ ∑ v ∈ t, x v = 1 := by
  refine ⟨fun hx => simplex_subset t hx, ?_⟩
  rintro ⟨h0, hout, hsum⟩
  have hx : x = ∑ v ∈ t, x v • vertexVec v := by
    funext w
    simp only [Finset.sum_apply, Pi.smul_apply, vertexVec, Pi.single_apply, smul_eq_mul,
      mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq]
    split_ifs with hw
    · rfl
    · exact hout w hw
  rw [hx]
  exact (convex_convexHull ℝ _).sum_mem (fun v _ => h0 v) hsum
    (fun v hv => subset_convexHull ℝ _ ⟨v, hv, rfl⟩)

/-- **Gluing, locally finite.** -/
noncomputable def Triangulation.ofPieces {X : Type*} [TopologicalSpace X] [T2Space X]
    (K : Set (Finset V)) (hcard : ∀ t ∈ K, t.card = 3) (hcov : ∀ v : V, ∃ t ∈ K, v ∈ t)
    (hlf : ∀ v : V, {t | t ∈ K ∧ v ∈ t}.Finite)
    (F : (V → ℝ) → X) (hcont : ∀ s ∈ K, ContinuousOn F (simplex s))
    (hinj : InjOn F (realizationS K)) (hsurj : SurjOn F (realizationS K) univ)
    (hloc : LocallyFinite fun s : K => F '' simplex (s : Finset V)) :
    Triangulation X where
  V := V
  faces := K
  card_face := hcard
  vertex_mem := hcov
  locFin := hlf
  homeo :=
    let f : realizationS K → X := fun x => F x
    have hf : Function.Bijective f := by
      refine ⟨fun x y h => Subtype.ext (hinj x.2 y.2 h), fun y => ?_⟩
      obtain ⟨x, hx, rfl⟩ := hsurj (mem_univ y)
      exact ⟨⟨x, hx⟩, rfl⟩
    -- continuity on the realization
    have hcR : ContinuousOn F (realizationS K) := by
      intro x hx
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
      obtain ⟨v, hv⟩ := exists_pos hxs
      set T := {t | t ∈ K ∧ v ∈ t}
      have hT : ContinuousOn F (⋃ t ∈ T, simplex t) := by
        have key : ∀ (L : Finset (Finset V)), (↑L : Set (Finset V)) ⊆ T →
            ContinuousOn F (⋃ t ∈ L, simplex t) := by
          intro L
          induction L using Finset.induction_on with
          | empty => simp
          | insert a L _ ih =>
            intro hL
            rw [Finset.coe_insert, insert_subset_iff] at hL
            rw [Finset.set_biUnion_insert]
            exact (hcont a hL.1.1).union_of_isClosed (ih hL.2) (isCompact_simplex' a).isClosed
              (isClosed_biUnion_finset fun t _ => (isCompact_simplex' t).isClosed)
        have := key (hlf v).toFinset (by rw [Set.Finite.coe_toFinset])
        rwa [show (⋃ t ∈ (hlf v).toFinset, simplex t) = ⋃ t ∈ T, simplex t by
          ext y; simp only [mem_iUnion, Set.Finite.mem_toFinset, exists_prop]; rfl] at this
      have hU : {y : V → ℝ | 0 < y v} ∈ 𝓝 x :=
        (isOpen_lt continuous_const (continuous_apply v)).mem_nhds hv
      have hsub : realizationS K ∩ {y | 0 < y v} ⊆ ⋃ t ∈ T, simplex t := by
        rintro y ⟨hy, hyv⟩
        obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.1 hy
        exact mem_iUnion₂.2 ⟨t, ⟨ht, mem_of_pos hyt hyv⟩, hyt⟩
      have hxT : x ∈ ⋃ t ∈ T, simplex t := hsub ⟨hx, hv⟩
      refine ((hT x hxT).mono hsub).mono_of_mem_nhdsWithin ?_
      exact inter_mem_nhdsWithin _ hU
    have hc : Continuous f := hcR.restrict
    -- `f` is a closed map
    have hclosed : ∀ A : Set (realizationS K), IsClosed A → IsClosed (f '' A) := by
      intro A hA
      obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.1 hA
      have heq : f '' (Subtype.val ⁻¹' C) = ⋃ s : K, F '' (C ∩ simplex (s : Finset V)) := by
        ext y
        constructor
        · rintro ⟨⟨x, hx⟩, hxC, rfl⟩
          obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
          exact mem_iUnion.2 ⟨⟨s, hs⟩, x, ⟨hxC, hxs⟩, rfl⟩
        · intro hy
          obtain ⟨⟨s, hs⟩, x, ⟨hxC, hxs⟩, rfl⟩ := mem_iUnion.1 hy
          exact ⟨⟨x, mem_iUnion₂.2 ⟨s, hs, hxs⟩⟩, hxC, rfl⟩
      rw [heq]
      refine (hloc.subset fun s => image_mono inter_subset_right).isClosed_iUnion fun s => ?_
      exact (((isCompact_simplex' _).inter_left hC).image_of_continuousOn
        ((hcont s.1 s.2).mono inter_subset_right)).isClosed
    { toEquiv := Equiv.ofBijective f hf
      continuous_toFun := hc
      continuous_invFun := by
        rw [continuous_iff_isClosed]
        intro A hA
        have : (Equiv.ofBijective f hf).invFun ⁻¹' A = f '' A := by
          ext y
          constructor
          · intro hy
            exact ⟨_, hy, Equiv.ofBijective_apply_symm_apply f hf y⟩
          · rintro ⟨x, hx, rfl⟩
            show (Equiv.ofBijective f hf).symm (f x) ∈ A
            rwa [show f x = Equiv.ofBijective f hf x from rfl, Equiv.symm_apply_apply]
        rw [this]
        exact hclosed A hA }

/-- A finite triangulation is a triangulation. -/
noncomputable def FiniteTriangulation.toTriangulation {X : Type*} [TopologicalSpace X]
    (T : FiniteTriangulation X) : Triangulation X :=
  letI := T.decEqV
  { V := T.V
    faces := (T.faces : Set (Finset T.V))
    card_face := T.card_face
    vertex_mem := T.vertex_mem
    locFin := fun _ => (T.faces.finite_toSet).subset fun _ h => h.1
    homeo := (Homeomorph.setCongr (by simp [realizationS, realization])).trans T.homeo }

/-- A triangulation with finitely many triangles is a finite triangulation. -/
noncomputable def Triangulation.toFinite {X : Type*} [TopologicalSpace X] (T : Triangulation X)
    (h : T.faces.Finite) : FiniteTriangulation X :=
  letI := T.decEqV
  haveI : Finite T.V := by
    refine Set.finite_univ_iff.1 ((h.biUnion fun t _ => t.finite_toSet).subset fun v _ => ?_)
    obtain ⟨t, ht, hv⟩ := T.vertex_mem v
    exact mem_iUnion₂.2 ⟨t, ht, hv⟩
  { V := T.V
    fintypeV := Fintype.ofFinite _
    decEqV := T.decEqV
    faces := h.toFinset
    card_face := fun t ht => T.card_face t ((Set.Finite.mem_toFinset h).1 ht)
    vertex_mem := fun v => by
      obtain ⟨t, ht, hv⟩ := T.vertex_mem v
      exact ⟨t, (Set.Finite.mem_toFinset h).2 ht, hv⟩
    homeo := (Homeomorph.setCongr (by ext; simp [realizationS, realization])).trans T.homeo }

end MathlibExt.Rado
