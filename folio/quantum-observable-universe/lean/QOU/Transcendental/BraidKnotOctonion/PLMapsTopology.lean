/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLStar
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.Normed.Module.FiniteDimension

set_option autoImplicit false

/-!
# Topological and finite-dimensional Archimedean properties of PL maps and complexes (`qou-dk7p`)

Transcendental/topological companion of the ordered-field PL core (`PLMaps`, `PLTriangulation`,
`PLRegularNbhd`, `PLConeMap`, `PLStar`), isolating all `TopologicalSpace`, `NormedSpace ℝ`,
`IsClosed`, `IsCompact`, `nhds`, `Continuous`, and `Homeomorph` constructions behind
`QOU/Transcendental/BraidKnotOctonion/`.
-/

namespace QOU.MathlibExt.PL

open Set Geometry Finset Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- Every affine map on a finite-dimensional real normed space is continuous. -/
lemma continuous_affineMap [FiniteDimensional ℝ E] (A : E →ᵃ[ℝ] F) : Continuous A := by
  have heq : (A : E → F) = fun x => A.linear x + A 0 := funext (affine_apply_eq ℝ A)
  rw [heq]
  exact A.linear.continuous_of_finiteDimensional.add continuous_const

lemma IsPolyhedron.isClosed [FiniteDimensional ℝ E] {K : Set E} (hK : IsPolyhedron ℝ K) :
    IsClosed K := by
  obtain ⟨ι, _, φ, r, rfl⟩ := hK
  simp only [setOf_forall]
  exact isClosed_iInter fun i =>
    isClosed_le (φ i).continuous_of_finiteDimensional continuous_const

protected lemma IsPL.continuous [FiniteDimensional ℝ E] {f : E → F} (hf : IsPL ℝ f) :
    Continuous f := by
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  exact LocallyFinite.continuous (locallyFinite_of_finite K) hKu (fun i => (hK i).isClosed)
    (fun i => (continuous_affineMap (A i)).continuousOn.congr (hfA i))

omit [NormedSpace ℝ E] in
/-- A finite union of closed sets with empty interior has empty interior. -/
lemma interior_biUnion_eq_empty {ι : Type*} (s : Finset ι) (K : ι → Set E)
    (hc : ∀ i ∈ s, IsClosed (K i)) (he : ∀ i ∈ s, interior (K i) = ∅) :
    interior (⋃ i ∈ s, K i) = ∅ := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    have hcl : IsClosed (⋃ i ∈ s, K i) :=
      s.finite_toSet.isClosed_biUnion fun i hi => hc i (Finset.mem_insert_of_mem hi)
    rw [Finset.set_biUnion_insert, union_comm,
      interior_union_isClosed_of_interior_empty hcl (he j (Finset.mem_insert_self _ _))]
    exact ih (fun i hi => hc i (Finset.mem_insert_of_mem hi))
      (fun i hi => he i (Finset.mem_insert_of_mem hi))

/-- **The inverse of a PL bijection is PL** (finite dimension). -/
theorem IsPL.of_leftInverse [FiniteDimensional ℝ E] {f g : E → E} (hf : IsPL ℝ f)
    (hgf : Function.LeftInverse g f) (hfg : Function.RightInverse g f) : IsPL ℝ g := by
  classical
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  have hfinj : Function.Injective f := hgf.injective
  have hcover : ∀ x, ∃ i, (interior (K i)).Nonempty ∧ x ∈ K i := by
    by_contra h
    push_neg at h
    obtain ⟨x, hx⟩ := h
    set S := Finset.univ.filter (fun i => (interior (K i)).Nonempty)
    set T := Finset.univ.filter (fun i => ¬ (interior (K i)).Nonempty)
    have hSc : IsClosed (⋃ i ∈ S, K i) :=
      S.finite_toSet.isClosed_biUnion fun i _ => (hK i).isClosed
    have hxV : x ∈ (⋃ i ∈ S, K i)ᶜ := by
      simp only [mem_compl_iff, mem_iUnion, not_exists]
      intro i hi hxi
      exact hx i (Finset.mem_filter.mp hi).2 hxi
    have hsub : (⋃ i ∈ S, K i)ᶜ ⊆ ⋃ i ∈ T, K i := by
      intro y hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hKu ▸ mem_univ y)
      by_cases hfat : (interior (K i)).Nonempty
      · exact absurd (mem_iUnion₂.mpr ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hfat⟩, hi⟩) hy
      · exact mem_iUnion₂.mpr ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hfat⟩, hi⟩
    have hT := interior_biUnion_eq_empty T K (fun i _ => (hK i).isClosed)
      (fun i hi => not_nonempty_iff_eq_empty.mp (Finset.mem_filter.mp hi).2)
    have : x ∈ interior (⋃ i ∈ T, K i) :=
      interior_mono hsub (hSc.isOpen_compl.interior_eq.symm ▸ hxV)
    rw [hT] at this
    exact this
  have hinj : ∀ i, (interior (K i)).Nonempty → Function.Injective (A i).linear := by
    rintro i ⟨p, hp⟩
    refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior p hp
    set t := ε / (2 * (‖v‖ + 1))
    have ht : 0 < t := by positivity
    have hq : p + t • v ∈ K i := by
      refine interior_subset (hball ?_)
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul,
        Real.norm_of_nonneg ht.le]
      calc t * ‖v‖ ≤ t * (‖v‖ + 1) := by nlinarith [norm_nonneg v]
        _ = ε / 2 := by simp only [t]; field_simp
        _ < ε := half_lt_self hε
    have hpK : p ∈ K i := interior_subset hp
    have heq : f (p + t • v) = f p := by
      rw [hfA i hq, hfA i hpK, affine_apply_eq ℝ (A i) (p + t • v), affine_apply_eq ℝ (A i) p,
        map_add, map_smul, hv, smul_zero, add_zero]
    have h1 : t • v = 0 := by
      have := hfinj heq
      rwa [add_eq_left] at this
    exact (smul_eq_zero.mp h1).resolve_left ht.ne'
  let Linv : ∀ i, (interior (K i)).Nonempty → E →ₗ[ℝ] E := fun i hi =>
    (LinearEquiv.ofInjectiveEndo (A i).linear (hinj i hi)).symm.toLinearMap
  have hLinv1 : ∀ i hi (y : E), (A i).linear (Linv i hi y) = y := fun i hi y =>
    (LinearEquiv.ofInjectiveEndo (A i).linear (hinj i hi)).apply_symm_apply y
  have hLinv2 : ∀ i hi (x : E), Linv i hi ((A i).linear x) = x := fun i hi x =>
    (LinearEquiv.ofInjectiveEndo (A i).linear (hinj i hi)).symm_apply_apply x
  let B : ∀ i, (interior (K i)).Nonempty → E →ᵃ[ℝ] E := fun i hi =>
    (Linv i hi).toAffineMap + AffineMap.const ℝ E (-(Linv i hi (A i 0)))
  have hB : ∀ i hi (y : E), B i hi y = Linv i hi y - Linv i hi (A i 0) := by
    intro i hi y
    simp [B, sub_eq_add_neg]
  have hAB : ∀ i hi (y : E), A i (B i hi y) = y := by
    intro i hi y
    rw [affine_apply_eq ℝ, hB i hi, map_sub, hLinv1 i hi, hLinv1 i hi, sub_add_cancel]
  have hBA : ∀ i hi (x : E), B i hi (A i x) = x := by
    intro i hi x
    rw [hB i hi, affine_apply_eq ℝ (A i) x, map_add, hLinv2 i hi, add_sub_cancel_right]
  refine ⟨{i // (interior (K i)).Nonempty}, inferInstance, fun j => B j.1 j.2 ⁻¹' K j.1,
    fun j => B j.1 j.2, fun j => (hK j.1).preimage _, ?_, ?_⟩
  · refine eq_univ_of_forall fun y => ?_
    obtain ⟨i, hi, hx⟩ := hcover (g y)
    refine mem_iUnion.mpr ⟨⟨i, hi⟩, ?_⟩
    show B i hi y ∈ K i
    have : y = A i (g y) := by rw [← hfA i hx, hfg y]
    rw [this, hBA i hi]
    exact hx
  · rintro ⟨i, hi⟩ y hy
    change B i hi y ∈ K i at hy
    show g y = B i hi y
    have : f (B i hi y) = y := by rw [hfA i hy, hAB i hi]
    conv_lhs => rw [← this]
    exact hgf _

/-- **A triangulated set in a real normed space is compact.** -/
theorem Triangulates.isCompact {K : SimplicialComplex ℝ E} {P : Set E} (h : Triangulates K P) :
    IsCompact P := by
  obtain ⟨hfin, rfl⟩ := h
  have : K.space = ⋃ s ∈ K.faces, convexHull ℝ (s : Set E) := by
    ext x; simp [SimplicialComplex.mem_space_iff]
  rw [this]
  exact hfin.isCompact_biUnion fun s _ => s.finite_toSet.isCompact_convexHull (𝕜 := ℝ)

theorem IsCompactPolyhedron.isCompact {P : Set E} (h : IsCompactPolyhedron ℝ P) : IsCompact P :=
  let ⟨_, hK⟩ := h; hK.isCompact

/-- **The simplicial neighbourhood is a topological neighbourhood.** -/
theorem simplicialNbhd_mem_nhdsWithin {K L : SimplicialComplex ℝ E} (hK : K.faces.Finite)
    {x : E} (hx : x ∈ L.space) : simplicialNbhd K L ∈ 𝓝[K.space] x := by
  set Z := ⋃ s ∈ {s | s ∈ K.faces ∧ convexHull ℝ (s : Set E) ∩ L.space = ∅},
    convexHull ℝ (s : Set E) with hZ
  have hZc : IsClosed Z := (hK.subset fun s hs => hs.1).isClosed_biUnion fun s _ =>
    s.finite_toSet.isCompact_convexHull (𝕜 := ℝ) |>.isClosed
  have hxZ : x ∉ Z := by
    rw [hZ, mem_iUnion₂]
    rintro ⟨s, hs, hxs⟩
    exact (Set.eq_empty_iff_forall_notMem.mp hs.2) x ⟨hxs, hx⟩
  refine Filter.mem_of_superset (inter_mem_nhdsWithin K.space (hZc.isOpen_compl.mem_nhds hxZ))
    ?_
  rintro y ⟨hy, hyZ⟩
  obtain ⟨s, hs, hys⟩ := SimplicialComplex.mem_space_iff.mp hy
  rcases (convexHull ℝ (s : Set E) ∩ L.space).eq_empty_or_nonempty with he | hne
  · refine absurd ?_ hyZ
    rw [hZ]
    exact Set.mem_iUnion₂.mpr ⟨s, ⟨hs, he⟩, hys⟩
  · exact Set.mem_biUnion (x := s) ⟨hs, hne⟩ hys

/-- **A regular neighbourhood of `P` is a topological neighbourhood of `P` in `M`.** -/
theorem IsRegularNbhd.mem_nhdsWithin {N P M : Set E} (h : IsRegularNbhd ℝ N P M) {x : E}
    (hx : x ∈ P) : N ∈ 𝓝[M] x := by
  obtain ⟨K, K', K'', L'', hK, -, hd', hK', hd'', hK'', -, hP, rfl⟩ := h
  rw [← hK.2, ← hK'.1, ← hK''.1]
  exact simplicialNbhd_mem_nhdsWithin ((hd''.faces_finite (hd'.faces_finite hK.1))) (hP ▸ hx)

/-- A map linear on every face of a finite complex in finite dimension is continuous on its space. -/
theorem IsLinearOn.continuousOn [FiniteDimensional ℝ E]
    {K : SimplicialComplex ℝ E} {f : E → F} (hf : IsLinearOn K f)
    (hK : K.faces.Finite) : ContinuousOn f K.space := by
  have : Finite K.faces := hK.to_subtype
  have hsp : K.space = ⋃ s : K.faces, convexHull ℝ ((s : Finset E) : Set E) := by
    ext x
    simp [SimplicialComplex.space]
  rw [hsp]
  refine (locallyFinite_of_finite _).continuousOn_iUnion
    (fun s => s.1.finite_toSet.isCompact_convexHull (𝕜 := ℝ) |>.isClosed) fun s => ?_
  obtain ⟨A, hA⟩ := hf s.1 s.2
  exact (continuous_affineMap A).continuousOn.congr hA

/-- **The cone of a PL map is continuous on the cone.** -/
theorem continuousOn_coneFun [DecidableEq E] [FiniteDimensional ℝ E]
    {K : SimplicialComplex ℝ E} {p q : E} (hp : p ∉ K.space)
    (hray : RaysMeetOnce ℝ p K.space) {f : E → E} (hf : IsLinearOn K f) (hK : K.faces.Finite) :
    ContinuousOn (coneFun ℝ p q K.space f) (pointCone ℝ p K.space) := by
  rw [pointCone_eq ℝ, ← coneComplex_space (hp := hp) (hray := hray)]
  exact (isLinearOn_coneComplex (q := q) hp hray hf).continuousOn
    (coneComplex_faces_finite (hp := hp) (hray := hray) hK)

/-- **The cone of a simplicial-linear bijection is a homeomorphism of the cones.** -/
noncomputable def coneHomeomorph [DecidableEq E] [FiniteDimensional ℝ E]
    {K K' : SimplicialComplex ℝ E} {p q : E} (hp : p ∉ K.space) (hray : RaysMeetOnce ℝ p K.space)
    (hq : q ∉ K'.space) (hray' : RaysMeetOnce ℝ q K'.space) (hK : K.faces.Finite)
    (hK' : K'.faces.Finite) {f g : E → E} (hfl : IsLinearOn K f) (hgl : IsLinearOn K' g)
    (hf : MapsTo f K.space K'.space) (hg : MapsTo g K'.space K.space)
    (hinv : InvOn g f K.space K'.space) :
    pointCone ℝ p K.space ≃ₜ pointCone ℝ q K'.space where
  toFun := (coneFun_mapsTo hray hp hf).restrict _ _ _
  invFun := (coneFun_mapsTo hray' hq hg).restrict _ _ _
  left_inv x := Subtype.ext ((coneFun_invOn hray hp hray' hq hf hg hinv).1 x.2)
  right_inv y := Subtype.ext ((coneFun_invOn hray hp hray' hq hf hg hinv).2 y.2)
  continuous_toFun := (continuousOn_coneFun hp hray hfl hK).mapsToRestrict _
  continuous_invFun := (continuousOn_coneFun hq hray' hgl hK').mapsToRestrict _

lemma coneHomeomorph_apply [DecidableEq E] [FiniteDimensional ℝ E]
    {K K' : SimplicialComplex ℝ E} {p q : E} (hp : p ∉ K.space) (hray : RaysMeetOnce ℝ p K.space)
    (hq : q ∉ K'.space) (hray' : RaysMeetOnce ℝ q K'.space) (hK : K.faces.Finite)
    (hK' : K'.faces.Finite) {f g : E → E} (hfl : IsLinearOn K f) (hgl : IsLinearOn K' g)
    (hf : MapsTo f K.space K'.space) (hg : MapsTo g K'.space K.space)
    (hinv : InvOn g f K.space K'.space) (x : pointCone ℝ p K.space) :
    (coneHomeomorph hp hray hq hray' hK hK' hfl hgl hf hg hinv x : E) =
      coneFun ℝ p q K.space f x := rfl

end QOU.MathlibExt.PL
