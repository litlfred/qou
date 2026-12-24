import QOU.Transcendental.MathlibExt.StraightDegree.QuotientMeasure
import QOU.Transcendental.MathlibExt.StraightDegree.SumVolumeFundamental
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeLeSimplicialVolume

/-!
# The volume of a closed quotient from a fundamental cycle

Archimedean step: T3 Quot.exists_fundamental_volume

Let `M` be a closed quotient `p : Y → M` of a geometry of dimension `m + 1` with a measure. Then
`M` has a measure that `p` preserves locally, which gives `M` the volume of any fundamental domain,
and an orientation by small straight simplices of degree `1`, such that for each real cycle `z = ∑
aσ σ` in the fundamental class

* `∑ aσ vol(str σ) = Vol(M)`, where `str σ` is the geodesic simplex on the vertices of a lift of
  `σ`,
* `Vol(M) ≤ v ‖M‖` whenever all geodesic simplices have volume at most `v`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set MeasureTheory MathlibExt.LinearSimplices MathlibExt.CycleClass
  MathlibExt.FundamentalClass

/-- **The volume of a closed quotient from a fundamental cycle.** -/
theorem Geom.Quot.exists_fundamental_volume {m : ℕ} {V : Type*} [NormedAddCommGroup V]
    [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] [T2Space Y]
    [SecondCountableTopology Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y] [BorelSpace Y]
    {ν : Measure Y} {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [MeasurableSpace M] [BorelSpace M] {p : C(Y, M)} (h : g.Quot ν p) (hg : g.Full)
    (hν : g.NullPlanes ν) (hf : g.FinHull ν) :
    ∃ (μ : Measure M) (o : Orientation ℝ M m),
      (∀ S : Set Y, MeasurableSet S → InjOn p S → MeasurableSet (p '' S) → μ (p '' S) = ν S) ∧
      (∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x), o.μ y = H.cls) ∧
      ∀ z : absCyc (X := M) (k := ℝ) m, absCls m z = h.cover.fund hg o →
        (∀ lft : C(Δ (m + 1), M) → C(Δ (m + 1), Y), (∀ σ, p.comp (lft σ) = σ) →
          (z.1.sum fun σ a => a * g.svol ν univ (vts (lft σ))) = (μ univ).toReal ∧ μ univ ≠ ⊤) ∧
        ∀ v : ℝ, 0 ≤ v → (∀ u : Fin (m + 2) → Y, ν (g.hull u) ≤ ENNReal.ofReal v) →
          μ univ ≤ ENNReal.ofReal (v * GromovNorm.gromovNorm (TopCat.of M) (m + 1)
            (GromovSingularChains.toGromov ℝ M (m + 1) z.1)) := by
  obtain ⟨μ, hμ, hS⟩ := h.exists_measure
  obtain ⟨o, ho, -⟩ := h.cover.exists_orientation (k := ℝ) hg
  exact ⟨μ, o, hS, ho, fun z hz => ⟨fun lft hl => h.sum_svol_fund hg hν hf hμ ho hz lft hl,
    fun v hv0 hv => h.volume_le_gromovNorm hg hν hf hμ ho hz hv hv0⟩⟩

end MathlibExt.StraightDegree
