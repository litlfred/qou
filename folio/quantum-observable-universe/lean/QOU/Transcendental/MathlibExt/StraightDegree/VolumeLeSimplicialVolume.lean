import QOU.Transcendental.MathlibExt.StraightDegree.VolumeLeFundamental
import QOU.Transcendental.MathlibExt.GromovSeminorm
import MathlibExt.GromovSingularChains

/-!
# Volume and simplicial volume

Archimedean step: T3 Quot.volume_le_gromovNorm

If every geodesic simplex of `Y` has volume at most `v`, a closed oriented quotient `M` has `Vol(M)
≤ v ‖M‖`, where `‖M‖` is the simplicial volume of Gromov.

**Why.** Take the infimum over the cycles in the fundamental class.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass
  MathlibExt.FundamentalClass

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y]
  [BorelSpace Y] {ν : Measure Y}
  {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [MeasurableSpace M]
  [BorelSpace M] {p : C(Y, M)}
  (h : g.Quot ν p) (hg : g.Full) (hν : g.NullPlanes ν) (hf : g.FinHull ν)
  {μ : Measure M} (hμ : Descends p ν μ)
  {o : Orientation ℝ M m} (ho : ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
    o.μ y = H.cls) {z : absCyc (X := M) (k := ℝ) m} (hz : absCls m z = h.cover.fund hg o)

include hν hf hμ ho hz in
/-- **Volume and simplicial volume.** If every geodesic simplex of `Y` has volume at most `v`, a
closed oriented quotient `M` has `Vol(M) ≤ v · ‖M‖`. -/
theorem Geom.Quot.volume_le_gromovNorm {v : ℝ}
    (hv : ∀ u : Fin (m + 2) → Y, ν (g.hull u) ≤ ENNReal.ofReal v) (hv0 : 0 ≤ v) :
    μ univ ≤ ENNReal.ofReal
      (v * GromovNorm.gromovNorm (TopCat.of M) (m + 1)
        (GromovSingularChains.toGromov ℝ M (m + 1) z.1)) := by
  have hfin : μ univ ≠ ⊤ := ((h.volume_le_fund hg hν hf hμ ho hz hv hv0).trans_lt
    ENNReal.ofReal_lt_top).ne
  rw [← ENNReal.ofReal_toReal hfin]
  refine ENNReal.ofReal_le_ofReal ?_
  rw [GromovNorm.gromovNorm, Real.mul_iInf_of_nonneg hv0]
  refine le_ciInf fun b => ?_
  obtain ⟨c, hc⟩ := GromovSingularChains.exists_sbd_of_mem_boundaries b.2
  have hb : sbd (m + 1) c ∈ absCyc (X := M) (k := ℝ) m := sbd_sbd _ _
  have hz' : absCls m (z + ⟨_, hb⟩) = h.cover.fund hg o := by
    rw [map_add, hz, add_eq_left]
    refine (cls_eq_zero_iff _ m _).2 ⟨c, ?_⟩
    rw [fullCpx_d]; rfl
  rw [← hc, ← map_add, GromovSingularChains.l1_toGromov]
  refine ENNReal.toReal_le_of_le_ofReal (mul_nonneg hv0
    (Finset.sum_nonneg fun _ _ => abs_nonneg _)) ?_
  exact h.volume_le_fund hg hν hf hμ ho hz' hv hv0

end MathlibExt.StraightDegree
