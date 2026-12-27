import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem.LargePos

/-!
# Khesin's Theorem 2.5 for suitable paths: `khesinPaths_metric`

One step towards `khesin_paths`; see `PathsTheorem.lean`.

Archimedean step: T3 khesinPaths_metric
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {ξ : Field I M} {g : ℝ → M → M}

theorem khesinPaths_metric [CompactSpace M] [SimplyConnectedSpace M] [MeasurableSpace M]
    [BorelSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) : KhesinPaths I M := by
  intro μ ν ξ g hs
  have h : IsFieldOn I μ ξ := ⟨hs.volume, hs.smooth, hs.potential, hI⟩
  haveI := isFiniteMeasure_volume hI hs.volume hs.measure
  obtain ⟨c, Q, hc, hQ, hQi, hex, hlim⟩ := exists_unit_limit h hs.measure hs.flow
  have hiff := fun {T : ℝ × ℝ} (hT : 0 < T.1 ∧ 0 < T.2) =>
    orbitLinking_iff (T := T) h hs.flow hc.path hT.1 hT.2
  refine ⟨Q, hQ, hQi, c, hc, ?_, fun N hN => ?_⟩
  · filter_upwards [hex, large_pos] with T h1 hT
    filter_upwards [h1] with p ⟨n, hn⟩ using ⟨n, (hiff hT p n).2 hn⟩
  · obtain ⟨h1, h2⟩ := hlim (fun T p => (N T p : ℝ)) (by
      filter_upwards [hN, large_pos] with T h1 hT
      filter_upwards [h1] with p hp n hn
      exact congrArg _ (Link.unique hI hs.volume (isLoop_orbit h hs.flow hc.path hT.2 _)
        ((hiff hT p _).1 hp) hn))
    exact ⟨h1, h2⟩

end

end

end MathlibExt.KhesinClosed
