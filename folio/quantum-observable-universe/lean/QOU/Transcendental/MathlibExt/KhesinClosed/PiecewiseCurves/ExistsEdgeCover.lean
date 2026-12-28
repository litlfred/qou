import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.PregOfPiecewise

/-!
# Piecewise `C¹` curves as finitely many edges: `exists_edge_cover`

One step towards `exists_crossing_disc`; see `PiecewiseCurves.lean`.

Archimedean step: T1 exists_edge_cover
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section edges

variable [IsManifold I ∞ M]

/-- **A piecewise `C¹` curve is covered by finitely many edges.** -/
theorem exists_edge_cover (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {b : ℝ → M}
    (hb : PiecewiseC1 I b 1) : ∃ F : Set (ℝ × ℝ), F.Finite ∧ (∀ p ∈ F, 0 ≤ p.1 ∧ p.1 < p.2 ∧
      p.2 ≤ 1 ∧ ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧
        (∀ t ∈ Icc p.1 p.2, b t ∈ k.source) ∧ ContDiffOn ℝ 1 (fun t => k (b t)) (Icc p.1 p.2)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∃ p ∈ F, t ∈ Icc p.1 p.2 := by
  have hbc := continuousOn_of_piecewise hb
  refine exists_interval_cover hb (P := fun u v => ∃ k : OpenPartialHomeomorph M R3,
    SmoothChart I k ∧ (∀ t ∈ Icc u v, b t ∈ k.source) ∧
      ContDiffOn ℝ 1 (fun t => k (b t)) (Icc u v)) fun t ht => ?_
  obtain ⟨k, hk, hx, -⟩ := exists_smoothChart (hI (b t)) univ_mem
  obtain ⟨ε, hε, h1⟩ := Metric.mem_nhdsWithin_iff.1
    ((hbc t ht).preimage_mem_nhdsWithin (k.open_source.mem_nhds hx))
  refine ⟨ε / 2, by linarith, fun u v hu _ hv h2 h3 h4 => ?_⟩
  have h5 : ∀ r ∈ Icc u v, b r ∈ k.source := fun r hr => h1 ⟨by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have a1 := (abs_le.1 h2).1
    have a2 := (abs_le.1 h3).2
    exact ⟨by linarith [hr.1], by linarith [hr.2]⟩, hu.trans hr.1, hr.2.trans hv⟩
  exact ⟨k, hk, h5, contDiffOn_chart hk h4 h5⟩

end edges

end MathlibExt.KhesinClosed
