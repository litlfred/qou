import QOU.Transcendental.MathlibExt.StraightDegree.Orientation
import QOU.Transcendental.MathlibExt.StraightDegree.Scratch4
import MathlibExt.FundamentalClass
import MathlibExt.GromovSingularChains
import QOU.Transcendental.MathlibExt.GromovSeminorm

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.SingularAffine MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.RelativeChains MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.CycleClass MathlibExt.FundamentalClass MathlibExt.LocalSections
  MathlibExt.CompactVanishing

variable {k : Type} [CommRing k] {m : ℕ} {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) Y}
  {M : Type} [TopologicalSpace M] {p : C(Y, M)}

/-- Near a marked point, all points are marked by the same simplex. -/
theorem Geom.Marks.exists_nhds (hp : IsLocalHomeomorph p) {y : M} {τ : C(Δ (m + 1), Y)} {x : Y}
    (H : g.Marks p y τ x) : ∃ B : Set M, IsOpen B ∧ y ∈ B ∧ (∀ z ∈ B, ∃ x', g.Marks p z τ x') ∧
      sg k (p.comp τ) ∈ relCyc (onSetCpx k (inS Bᶜ)) m := by
  obtain ⟨U, hU, hi, hτU, hvU⟩ := H.nbhd
  let V := {x | (∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) ∧ g.dg (vts τ) x = 1}
  refine ⟨p '' (U ∩ V), hp.isOpenMap _ (hU.inter (Geom.isOpen_inside _)),
    ⟨x, ⟨hvU H.mem_hull, H.off, H.pos⟩, H.map_eq⟩, ?_, ?_⟩
  · rintro _ ⟨x', ⟨_, h1, h2⟩, rfl⟩
    exact ⟨x', H.straight, rfl, ⟨U, hU, hi, hτU, hvU⟩, h1, h2⟩
  · show sbd m (sg k (p.comp τ)) ∈ (onSetCpx k (inS (p '' (U ∩ V))ᶜ)).N m
    rw [sbd_single]
    refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨(), ?_⟩)
    rintro _ ⟨t, rfl⟩ ⟨x', ⟨hx', h1, _⟩, hy⟩
    have h2 := H.straight j t
    have h3 : x' = τ (lin (fv m j) t) := hi hx' (hτU ⟨_, rfl⟩) hy
    exact h1 j (h3 ▸ h2)

/-- The quotient of a geometry is locally Euclidean. -/
theorem Geom.Full.exists_chart_quot [T2Space Y] (hg : g.Full) (hp : IsLocalHomeomorph p)
    (hs : Function.Surjective p) (y : M) :
    ∃ U : Set M, IsOpen U ∧ y ∈ U ∧ Nonempty (U ≃ₜ EuclideanSpace ℝ (Fin (m + 1))) := by
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨e, hx, he⟩ := hp x
  obtain ⟨U, hU, hxU, hUe, ⟨c⟩⟩ := hg.exists_chart x (e.open_source.mem_nhds hx)
  have h := patch_isOpenEmbedding hp hU (by rw [he]; exact e.injOn.mono hUe)
  exact ⟨range (patch p U), h.isOpen_range, ⟨⟨x, hxU⟩, rfl⟩,
    ⟨h.isEmbedding.toHomeomorph.symm.trans c⟩⟩

variable [T2Space Y] [MeasurableSpace Y] [BorelSpace Y] {ν : Measure Y}

/-- **The orientation of a quotient.** Over any commutative ring there is exactly one orientation of
`M = Γ\Y` whose class at each point is that of the small positively oriented straight simplices. -/
theorem Geom.Quot.exists_orientation [T1Space M] (h : g.Quot ν p) (hg : g.Full)
    (hν : g.NullPlanes ν) (h0 : ∀ x : Y, ∀ V ∈ 𝓝 x, ν V ≠ 0) :
    ∃! o : Orientation k M m, ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      o.μ y = H.cls := by
  have hex : ∀ y : M, ∃ (τ : C(Δ (m + 1), Y)) (x : Y), g.Marks p y τ x := fun y => by
    obtain ⟨x, rfl⟩ := h.surj y
    obtain ⟨τ, H, -⟩ := hg.exists_marks h.cov.isLocalHomeomorph x univ_mem
    exact ⟨τ, x, H⟩
  choose τ x H using hex
  have key : ∀ (y : M) (τ' : C(Δ (m + 1), Y)) (x' : Y) (H' : g.Marks p y τ' x'),
      (H y).cls (k := k) = H'.cls := fun y τ' x' H' => Geom.Marks.cls_eq hg hν h0 h (H y) H'
  refine ⟨⟨fun y => (H y).cls, fun y => Geom.Marks.span_cls hg hν h0 h.cov.isLocalHomeomorph (H y),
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

section compact

variable [MeasurableSpace M] [BorelSpace M] [T2Space M] [CompactSpace M] (h : g.Quot ν p)
  (hg : g.Full) (hν : g.NullPlanes ν) (hf : g.FinHull ν) (h0 : ∀ x : Y, ∀ V ∈ 𝓝 x, ν V ≠ 0)
  {μ : Measure M} (hμ : Descends p ν μ)

/-- The fundamental class of the quotient for an orientation. -/
abbrev Geom.Quot.fund (h : g.Quot ν p) (hg : g.Full) (o : Orientation k M m) :
    (fullCpx k (singular M)).homology (m + 1) :=
  fundamentalClass (E := EuclideanSpace ℝ (Fin (m + 1))) (by simp)
    (hg.exists_chart_quot h.cov.isLocalHomeomorph h.surj) o

variable {o : Orientation ℝ M m} (ho : ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y)
  (H : g.Marks p y τ x), o.μ y = H.cls) {z : absCyc (X := M) (k := ℝ) m}
  (hz : absCls m z = h.fund hg o)

include ho hz in
omit [BorelSpace Y] [MeasurableSpace M] [BorelSpace M] in
theorem Geom.Quot.marks_of_fund (y : M) : ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
    (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls := by
  obtain ⟨x, rfl⟩ := h.surj y
  obtain ⟨τ, H, -⟩ := hg.exists_marks h.cov.isLocalHomeomorph x univ_mem
  refine ⟨τ, x, H, ?_⟩
  rw [hz, ← ho _ _ _ H]
  exact toPoint_fundamentalClass _ _ o _

include hν hf hμ ho hz in
/-- **The signed volumes of the straightened simplices of a fundamental cycle sum to the volume of
the manifold**: `Σ aσ · vol(str σ) = Vol(M)`. -/
theorem Geom.Quot.sum_svol_fund (lft : C(Δ (m + 1), M) → C(Δ (m + 1), Y))
    (hl : ∀ σ, p.comp (lft σ) = σ) :
    μ univ = ENNReal.ofReal (z.1.sum fun σ a => a * g.svol ν univ (vts (lft σ))) :=
  h.sum_svol_eq hν hf hμ z (h.marks_of_fund hg ho hz) lft hl

include hν hf hμ ho hz in
/-- **Volume and the `ℓ¹` norm of a fundamental cycle.** -/
theorem Geom.Quot.volume_le_fund {v : ℝ} (hv : ∀ u : Fin (m + 2) → Y, ν (g.hull u) ≤ ENNReal.ofReal v)
    (hv0 : 0 ≤ v) : μ univ ≤ ENNReal.ofReal (v * z.1.sum fun _ a => |a|) :=
  h.volume_le hν hf hμ hv hv0 z (h.marks_of_fund hg ho hz)

include hν hf hμ ho hz in
/-- **Volume and simplicial volume.** If every geodesic simplex of `Y` has volume at most `v`, a
closed oriented quotient `M` has `Vol(M) ≤ v · ‖M‖`. -/
theorem Geom.Quot.volume_le_gromovNorm {v : ℝ}
    (hv : ∀ u : Fin (m + 2) → Y, ν (g.hull u) ≤ ENNReal.ofReal v) (hv0 : 0 ≤ v) :
    μ univ ≤ ENNReal.ofReal
      (v * GromovNorm.gromovNorm (TopCat.of M) (m + 1) (GromovSingularChains.toGromov ℝ M (m + 1) z.1)) := by
  have hfin : μ univ ≠ ⊤ := ((h.volume_le_fund hg hν hf hμ ho hz hv hv0).trans_lt
    ENNReal.ofReal_lt_top).ne
  rw [← ENNReal.ofReal_toReal hfin]
  refine ENNReal.ofReal_le_ofReal ?_
  rw [GromovNorm.gromovNorm, Real.mul_iInf_of_nonneg hv0]
  refine le_ciInf fun b => ?_
  obtain ⟨c, hc⟩ := GromovSingularChains.exists_sbd_of_mem_boundaries b.2
  have hb : sbd (m + 1) c ∈ absCyc (X := M) (k := ℝ) m := sbd_sbd _ _
  have hz' : absCls m (z + ⟨_, hb⟩) = h.fund hg o := by
    rw [map_add, hz, add_eq_left]
    refine (cls_eq_zero_iff _ m _).2 ⟨c, ?_⟩
    rw [fullCpx_d]; rfl
  rw [← hc, ← map_add, GromovSingularChains.l1_toGromov]
  refine ENNReal.toReal_le_of_le_ofReal (mul_nonneg hv0
    (Finset.sum_nonneg fun _ _ => abs_nonneg _)) ?_
  exact h.volume_le_fund hg hν hf hμ ho hz' hv hv0

end compact

end MathlibExt.StraightDegree
