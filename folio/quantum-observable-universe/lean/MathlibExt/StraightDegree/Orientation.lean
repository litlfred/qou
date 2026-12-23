import MathlibExt.StraightDegree.LocalDegree
import MathlibExt.StraightDegree.Cover
import MathlibExt.EmbeddingLocalHomology
import MathlibExt.FundamentalClass
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsSmall
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsChart

/-!
# The orientation of a quotient of a geometry

Let `Y` be a Hausdorff space with a geometry of dimension `m + 1` that fills its hyperplane
locally, `p : Y → M` a quotient, and `k` any commutative ring.

* The class of a marking simplex generates `H_{m+1}(M, M ∖ y; k)` (`Geom.Marks.span_cls`).
* It depends only on `y` (`Geom.Marks.cls_eq`).
* So `M` has exactly one orientation over `k` whose class at each point is that of the marking
  simplices (`Geom.Cover.exists_orientation`).

**Why.** In an open set `U ⊆ Y` on which `p` is injective, the local degree (`Geom.isUnit_class`,
`Geom.class_eq`) says that a straight simplex of degree `1` at `x` generates the local homology,
and that two of them have the same class. `U → M` is an open embedding, so its map of local
homology is an isomorphism. Marking simplices at different points of a fibre differ by a symmetry.
The same simplex marks all points near `y`, so the classes are locally consistent.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Topology CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.SingularAffine MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.RelativeChains MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.CycleClass MathlibExt.EmbeddingLocalHomology MathlibExt.FundamentalClass
  MathlibExt.LocalSections

/-- An open subset of a geometry that fills its hyperplane locally does so too. -/
theorem Geom.Full.on {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom d V Y} (hg : g.Full)
    {U : Set Y} (hU : IsOpen U) : (g.on U).Full := fun y => by
  obtain ⟨W, hW, hyW, h⟩ := hg y
  obtain ⟨V, hV, rfl⟩ := g.ind.isOpen_iff.1 hU
  refine ⟨W ∩ V, hW.inter hV, ⟨hyW, y.2⟩, fun w hw h1 => ?_⟩
  obtain ⟨z, rfl⟩ := h w hw.1 h1
  exact ⟨⟨z, hw.2⟩, rfl⟩

variable {k : Type} [CommRing k] {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y}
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
theorem Geom.Marks.cls_eq_push {U : Set Y} (hi : InjOn p U) {τ : C(Δ (m + 1), Y)}
    (hτU : range τ ⊆ U) {x : U} (H : g.Marks p (p x) τ x) :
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
  obtain ⟨W, hW, hxW, -, ⟨e⟩⟩ := hg.exists_chart (x : Y) isOpen_univ (mem_univ _)
  obtain ⟨i⟩ := manifold_local_top k hW hxW e (n := m) (by simp)
  haveI := isIso_pushHS k (patch (ContinuousMap.id Y) U)
    (patch_isOpenEmbedding (Homeomorph.refl Y).isLocalHomeomorph hU (injOn_id U)) x
    (patch_mapsTo (injOn_id U) x) (m + 1)
  exact ⟨asIso (pushHS k (patch (ContinuousMap.id Y) U) (patch_mapsTo (injOn_id U) x) (m + 1)) ≪≫ i⟩

variable (hg : g.Full)

include hg in
/-- Two marking simplices around the same point in one patch have the same class. -/
theorem Geom.Marks.cls_eq_of_patch {U : Set Y} (hU : IsOpen U) (hi : InjOn p U)
    {τ τ₀ : C(Δ (m + 1), Y)} (hτU : range τ ⊆ U) (hτU₀ : range τ₀ ⊆ U) {x : U}
    (H : g.Marks p (p x) τ x) (H₀ : g.Marks p (p x) τ₀ x) : H.cls (k := k) = H₀.cls := by
  obtain ⟨e⟩ := hg.exists_iso (k := k) hU x
  have h1 : (g.on U).dg (vts (corestrict τ hτU)) x = 1 := H.pos
  have h2 : (g.on U).dg (vts (corestrict τ₀ hτU₀)) x = 1 := H₀.pos
  have := Geom.class_eq (k := k) (hg.on hU) (H₀.straight.on hτU₀)
    (fun j => H₀.off j) (by rw [h2]; exact isUnit_one) (H.straight.on hτU) (fun j => H.off j) e
  rw [h1, h2, mul_one, one_smul] at this
  rw [H.cls_eq_push hi hτU, H₀.cls_eq_push hi hτU₀, this]

include hg in
/-- **A marking simplex generates the local homology of `M`.** -/
theorem Geom.Marks.span_cls [T1Space M] (hp : IsLocalHomeomorph p) {y : M} {τ : C(Δ (m + 1), Y)}
    {x : Y} (H : g.Marks p y τ x) : Submodule.span k {H.cls (k := k)} = ⊤ := by
  obtain rfl := H.map_eq
  obtain ⟨U, hU, hi, hτU, hvU⟩ := H.nbhd
  let x' : U := ⟨x, hvU H.mem_hull⟩
  obtain ⟨e⟩ := hg.exists_iso (k := k) hU x'
  have h1 : (g.on U).dg (vts (corestrict τ hτU)) x' = 1 := H.pos
  have hu := Geom.isUnit_class (k := k) (x := x') (hg.on hU) (H.straight.on hτU)
    (fun j => H.off j) (by rw [h1]; exact isUnit_one) e
  haveI := isIso_pushHS k (patch p U) (patch_isOpenEmbedding hp hU hi) x'
    (patch_mapsTo hi x') (m + 1)
  have hbij := ConcreteCategory.bijective_of_isIso
    (pushHS k (patch p U) (patch_mapsTo hi x') (m + 1))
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

omit [T2Space Y] in
include hg in
/-- Marking simplices exist. -/
theorem Geom.Full.exists_marks (hp : IsLocalHomeomorph p) (x : Y) {N : Set Y} (hN : IsOpen N)
    (hxN : x ∈ N) :
    ∃ τ, g.Marks p (p x) τ x ∧ range τ ⊆ N := by
  obtain ⟨e, hx, he⟩ := hp x
  obtain ⟨τ, h1, h2, h3, h4, h5⟩ := hg.exists_small x (e.open_source.inter hN) ⟨hx, hxN⟩
  exact ⟨τ, ⟨h1, rfl, ⟨e.source, e.open_source, by rw [he]; exact e.injOn,
    h4.trans inter_subset_left, h5.trans inter_subset_left⟩, h2, h3⟩, h4.trans inter_subset_right⟩

include hg in
/-- **The class of a marking simplex depends only on the point of `M`.** -/
theorem Geom.Marks.cls_eq (h : g.Cover p) {y : M} {τ τ' : C(Δ (m + 1), Y)} {x x' : Y}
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
    (hU.inter hU') ⟨hxU, hxU'⟩
  rw [Geom.Marks.cls_eq_of_patch (x := ⟨f x, hxU⟩) hg hU hi hτU
      (h₀.trans inter_subset_left) (H.trans hf hpf) H₀,
    Geom.Marks.cls_eq_of_patch (x := ⟨f x, hxU'⟩) hg hU' hi' hτU'
      (h₀.trans inter_subset_right) H' H₀]

end

/-- **The orientation of a quotient.** Over any commutative ring there is exactly one orientation of
`M = Γ\Y` whose class at each point is that of the small positively oriented straight simplices. -/
theorem Geom.Cover.exists_orientation [T2Space Y] [T1Space M] (h : g.Cover p) (hg : g.Full) :
    ∃! o : Orientation k M m, ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      o.μ y = H.cls := by
  have hex : ∀ y : M, ∃ (τ : C(Δ (m + 1), Y)) (x : Y), g.Marks p y τ x := fun y => by
    obtain ⟨x, rfl⟩ := h.surj y
    obtain ⟨τ, H, -⟩ := hg.exists_marks h.cov.isLocalHomeomorph x isOpen_univ (mem_univ _)
    exact ⟨τ, x, H⟩
  choose τ x H using hex
  have key : ∀ (y : M) (τ' : C(Δ (m + 1), Y)) (x' : Y) (H' : g.Marks p y τ' x'),
      (H y).cls (k := k) = H'.cls := fun y τ' x' H' => Geom.Marks.cls_eq hg h (H y) H'
  refine ⟨⟨fun y => (H y).cls, fun y => Geom.Marks.span_cls hg h.cov.isLocalHomeomorph (H y),
    fun y => ?_⟩, key, fun o ho => ?_⟩
  · obtain ⟨B, hB, hyB, hBm, hc⟩ := (H y).exists_nhds (k := k) h.cov.isLocalHomeomorph
    refine ⟨B, hB, hyB, relCls _ m ⟨_, hc⟩, fun z hz => ?_⟩
    obtain ⟨x', H'⟩ := hBm z hz
    refine Eq.trans ?_ (key z _ _ H').symm
    exact homologyMap_cls m _ _
  · have : o.μ = fun y => (H y).cls := funext fun y => ho y _ _ (H y)
    cases o
    cases this
    rfl

end MathlibExt.StraightDegree
