import QOU.Transcendental.MathlibExt.StraightDegree.Symmetry
import QOU.Transcendental.MathlibExt.StraightDegree.Small
import MathlibExt.EmbeddingLocalHomology

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.SingularAffine MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.RelativeChains MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.CycleClass MathlibExt.EmbeddingLocalHomology

section restrict

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y]

/-- The geometry of a subspace. -/
def Geom.on (g : Geom d Y) (U : Set Y) : Geom d U :=
  ⟨g.L ∘ Subtype.val, g.φ, fun y => g.φ_L y, g.ind.comp IsInducing.subtypeVal⟩

/-- Hyperplanes stay null on a measurable subspace. -/
theorem Geom.NullPlanes.on {g : Geom d Y} [MeasurableSpace Y] {ν : Measure Y} (hν : g.NullPlanes ν)
    {U : Set Y} (hU : MeasurableSet U) : (g.on U).NullPlanes (ν.comap Subtype.val) := fun ψ hψ => by
  rw [(MeasurableEmbedding.subtype_coe hU).comap_apply]
  refine measure_mono_null ?_ (hν ψ hψ)
  rintro _ ⟨y, hy, rfl⟩
  exact hy

theorem neBot_ae_nhds [MeasurableSpace Y] {ν : Measure Y} {x : Y} (h : ∀ V ∈ 𝓝 x, ν V ≠ 0) :
    NeBot (ae ν ⊓ 𝓝 x) := by
  refine inf_neBot_iff.2 fun {s} hs {t} ht => ?_
  by_contra hn
  refine h t ht (measure_mono_null (fun z hz => ?_) (mem_ae_iff.1 hs))
  exact fun hzs => hn ⟨z, hzs, hz⟩

theorem neBot_on [MeasurableSpace Y] {ν : Measure Y} {U : Set Y} (hUo : IsOpen U)
    (hU : MeasurableSet U) (h : ∀ x, ∀ V ∈ 𝓝 x, ν V ≠ 0) (x : U) :
    NeBot (ae (ν.comap Subtype.val) ⊓ 𝓝 x) := by
  refine neBot_ae_nhds fun V hV h0 => ?_
  rw [(MeasurableEmbedding.subtype_coe hU).comap_apply] at h0
  exact h x _ (hUo.isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds hV) h0

end restrict

variable {k : Type} [CommRing k] {m : ℕ} {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) Y}
  {M : Type} [TopologicalSpace M] {p : C(Y, M)}

/-- `p` restricted to an open set on which it is injective. -/
def patch (p : C(Y, M)) (U : Set Y) : C(U, M) := ⟨fun u => p u, by fun_prop⟩

theorem patch_isOpenEmbedding (hp : IsLocalHomeomorph p) {U : Set Y} (hU : IsOpen U)
    (hi : InjOn p U) : IsOpenEmbedding (patch p U) :=
  .of_continuous_injective_isOpenMap (patch p U).continuous
    (fun a b h => Subtype.ext (hi a.2 b.2 h))
    (hp.isOpenMap.comp hU.isOpenEmbedding_subtypeVal.isOpenMap)

theorem patch_mapsTo {U : Set Y} (hi : InjOn p U) (x : U) :
    MapsTo (patch p U) {x}ᶜ {patch p U x}ᶜ := fun a ha h => ha (Subtype.ext (hi a.2 x.2 h))

/-- A simplex with image in `U`, as a simplex of `U`. -/
def corestrict {n : ℕ} (τ : C(Δ n, Y)) {U : Set Y} (h : range τ ⊆ U) : C(Δ n, U) :=
  ⟨fun t => ⟨τ t, h ⟨t, rfl⟩⟩, by fun_prop⟩

theorem Geom.FaceStraight.on {τ : C(Δ (m + 1), Y)} (hτ : g.FaceStraight τ) {U : Set Y}
    (h : range τ ⊆ U) : (g.on U).FaceStraight (corestrict τ h) := fun j t => hτ j t

/-- The class of a marking simplex comes from a patch. -/
theorem Geom.Marks.cls_eq_push {U : Set Y} (hi : InjOn p U) {τ : C(Δ (m + 1), Y)} (hτU : range τ ⊆ U)
    {x : U} (H : g.Marks p (p x) τ x) :
    H.cls (k := k) = pushHS k (patch p U) (patch_mapsTo hi x) (m + 1)
      (relCls (StraightDegree.off k x) m ((H.straight.on hτU).cyc fun j => H.off j)) := by
  refine Eq.trans ?_ (pushHS_relCls k (patch p U) (patch_mapsTo hi x) _).symm
  refine congrArg (relCls _ m) (Subtype.ext ?_)
  exact (Finsupp.mapDomain_single (M := k) (α := (singular U).S (m + 1))
    (f := (MathlibExt.SingularSubspace.compHom (patch p U)).f (n := m + 1))
    (a := corestrict τ hτU) (b := 1)).symm

section

variable [T2Space Y]

/-- The local homology of an open subset is free of rank one. -/
theorem Geom.Full.exists_iso (hg : g.Full) {U : Set Y} (hU : IsOpen U) (x : U) :
    Nonempty (relHS k U {x}ᶜ (m + 1) ≅ ModuleCat.of k k) := by
  obtain ⟨W, hW, hxW, -, ⟨e⟩⟩ := hg.exists_chart (x : Y) univ_mem
  obtain ⟨i⟩ := manifold_local_top k hW hxW e (n := m) (by simp)
  haveI := isIso_pushHS k (patch (ContinuousMap.id Y) U)
    (patch_isOpenEmbedding (Homeomorph.refl Y).isLocalHomeomorph hU (injOn_id U)) x
    (patch_mapsTo (injOn_id U) x) (m + 1)
  exact ⟨asIso (pushHS k (patch (ContinuousMap.id Y) U) (patch_mapsTo (injOn_id U) x) (m + 1)) ≪≫ i⟩

variable [MeasurableSpace Y] [BorelSpace Y] {ν : Measure Y} (hg : g.Full) (hν : g.NullPlanes ν)
  (h0 : ∀ x : Y, ∀ V ∈ 𝓝 x, ν V ≠ 0)

include hg hν h0 in
/-- Two marking simplices around the same point in one patch have the same class. -/
theorem Geom.Marks.cls_eq_of_patch {U : Set Y} (hU : IsOpen U) (hi : InjOn p U)
    {τ τ₀ : C(Δ (m + 1), Y)} (hτU : range τ ⊆ U) (hτU₀ : range τ₀ ⊆ U) {x : U}
    (H : g.Marks p (p x) τ x) (H₀ : g.Marks p (p x) τ₀ x) : H.cls (k := k) = H₀.cls := by
  obtain ⟨e⟩ := hg.exists_iso (k := k) hU x
  haveI := neBot_on hU hU.measurableSet h0 x
  have h1 : (g.on U).dg (vts (corestrict τ hτU)) x = 1 := H.pos
  have h2 : (g.on U).dg (vts (corestrict τ₀ hτU₀)) x = 1 := H₀.pos
  have := Geom.class_eq (k := k) (hν.on hU.measurableSet) (H₀.straight.on hτU₀)
    (fun j => H₀.off j) (by rw [h2]; exact isUnit_one) (H.straight.on hτU) (fun j => H.off j) e
  rw [h1, h2, mul_one, one_smul] at this
  rw [H.cls_eq_push hi hτU, H₀.cls_eq_push hi hτU₀, this]

include hg hν h0 in
/-- **A marking simplex generates the local homology of `M`.** -/
theorem Geom.Marks.span_cls [T1Space M] (hp : IsLocalHomeomorph p) {y : M} {τ : C(Δ (m + 1), Y)}
    {x : Y} (H : g.Marks p y τ x) : Submodule.span k {H.cls (k := k)} = ⊤ := by
  obtain rfl := H.map_eq
  obtain ⟨U, hU, hi, hτU, hvU⟩ := H.nbhd
  let x' : U := ⟨x, hvU H.mem_hull⟩
  obtain ⟨e⟩ := hg.exists_iso (k := k) hU x'
  haveI := neBot_on hU hU.measurableSet h0 x'
  have h1 : (g.on U).dg (vts (corestrict τ hτU)) x' = 1 := H.pos
  have hu := Geom.isUnit_class (k := k) (x := x') (hν.on hU.measurableSet) (H.straight.on hτU)
    (fun j => H.off j) (by rw [h1]; exact isUnit_one) e
  haveI := isIso_pushHS k (patch p U) (patch_isOpenEmbedding hp hU hi) x'
    (patch_mapsTo hi x') (m + 1)
  have hbij := ConcreteCategory.bijective_of_isIso (pushHS k (patch p U) (patch_mapsTo hi x') (m + 1))
  rw [Geom.Marks.cls_eq_push (x := x') hi hτU H, eq_top_iff]
  rintro z -
  obtain ⟨w, rfl⟩ := hbij.2 z
  obtain ⟨u, hu⟩ := hu
  refine Submodule.mem_span_singleton.2 ⟨(e.hom.hom w : k) * (↑u⁻¹ : k), ?_⟩
  refine (map_smul (pushHS k (patch p U) (patch_mapsTo hi x') (m + 1)).hom _ _).symm.trans
    (congrArg _ ?_)
  apply e.toLinearEquiv.injective
  show e.hom.hom _ = e.hom.hom _
  rw [map_smul, ← hu, smul_eq_mul, mul_assoc, Units.inv_mul, mul_one]

omit [T2Space Y] [BorelSpace Y] [MeasurableSpace Y] in
include hg in
/-- Marking simplices exist. -/
theorem Geom.Full.exists_marks (hp : IsLocalHomeomorph p) (x : Y) {V : Set Y} (hV : V ∈ 𝓝 x) :
    ∃ τ, g.Marks p (p x) τ x ∧ range τ ⊆ V := by
  obtain ⟨e, hx, he⟩ := hp x
  obtain ⟨τ, h1, h2, h3, h4, h5⟩ := hg.exists_small x (inter_mem (e.open_source.mem_nhds hx) hV)
  exact ⟨τ, ⟨h1, rfl, ⟨e.source, e.open_source, by rw [he]; exact e.injOn,
    h4.trans inter_subset_left, h5.trans inter_subset_left⟩, h2, h3⟩, h4.trans inter_subset_right⟩

omit [T2Space Y] in
/-- The inverse of a symmetry is a symmetry. -/
theorem Geom.Sym.symm {f : Y ≃ₜ Y} (hf : g.Sym ν f) : g.Sym ν f.symm :=
  ⟨hf.1.symm f.toMeasurableEquiv, fun v y => by
    rw [← hf.2]
    congr 1
    · funext i; simp
    · simp⟩

omit [T2Space Y] in
/-- The image of a marking simplex under a symmetry over `M` is a marking simplex. -/
theorem Geom.Marks.trans {y : M} {τ : C(Δ (m + 1), Y)} {x : Y} (H : g.Marks p y τ x) {f : Y ≃ₜ Y}
    (hf : g.Sym ν f) (hpf : ∀ z, p (f z) = p z) : g.Marks p y ((f : C(Y, Y)).comp τ) (f x) where
  straight j t := hf.hull_face H.det_ne_zero (H.straight j t)
  map_eq := (hpf x).trans H.map_eq
  nbhd := by
    obtain ⟨U, hU, hi, hτU, hvU⟩ := H.nbhd
    refine ⟨f '' U, f.isOpenMap _ hU, ?_, ?_, fun z hz => ?_⟩
    · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ h
      rw [hpf, hpf] at h
      rw [hi ha hb h]
    · rintro _ ⟨t, rfl⟩; exact ⟨τ t, hτU ⟨t, rfl⟩, rfl⟩
    · refine ⟨f.symm z, hvU ?_, f.apply_symm_apply z⟩
      by_contra hn
      have h1 : g.dg (vts τ) (f.symm z) = 0 := deg_of_notMem hn
      have h2 := hf.2 (vts τ) (f.symm z)
      rw [h1, f.apply_symm_apply, Geom.dg] at h2
      exact deg_ne_zero ((hf.det_eq_zero_iff _).not.2 H.det_ne_zero) hz h2
  off j hj := by
    have h1 := hf.symm.hull_face (v := f ∘ vts τ) ((hf.det_eq_zero_iff _).not.2 H.det_ne_zero) hj
    refine H.off j ?_
    convert h1 using 2
    · funext i; simp
    · simp
  pos := (hf.2 _ _).trans H.pos

include hg hν h0 in
/-- **The class of a marking simplex depends only on the point of `M`.** -/
theorem Geom.Marks.cls_eq (h : g.Quot ν p) {y : M} {τ τ' : C(Δ (m + 1), Y)} {x x' : Y}
    (H : g.Marks p y τ x) (H' : g.Marks p y τ' x') : H.cls (k := k) = H'.cls := by
  obtain ⟨f, hf, hpf, rfl⟩ := h.deck x x' (H.map_eq.trans H'.map_eq.symm)
  have e : H.cls (k := k) = (H.trans hf hpf).cls := by
    refine congrArg (relCls _ m) (Subtype.ext ?_)
    exact congrArg (sg k) (ContinuousMap.ext fun t => (hpf _).symm)
  rw [e]
  obtain rfl := H'.map_eq
  obtain ⟨U, hU, hi, hτU, hvU⟩ := (H.trans hf hpf).nbhd
  obtain ⟨U', hU', hi', hτU', hvU'⟩ := H'.nbhd
  have hxU := hvU (H.trans hf hpf).mem_hull
  have hxU' := hvU' H'.mem_hull
  obtain ⟨τ₀, H₀, h₀⟩ := hg.exists_marks h.cov.isLocalHomeomorph (f x)
    (inter_mem (hU.mem_nhds hxU) (hU'.mem_nhds hxU'))
  rw [Geom.Marks.cls_eq_of_patch (x := ⟨f x, hxU⟩) hg hν h0 hU hi hτU
      (h₀.trans inter_subset_left) (H.trans hf hpf) H₀,
    Geom.Marks.cls_eq_of_patch (x := ⟨f x, hxU'⟩) hg hν h0 hU' hi' hτU'
      (h₀.trans inter_subset_right) H' H₀]

end

end MathlibExt.StraightDegree
