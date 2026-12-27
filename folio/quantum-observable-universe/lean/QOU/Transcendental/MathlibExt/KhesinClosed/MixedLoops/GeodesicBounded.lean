import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.GeodesicShortest

/-!
# The loops of an orbit that is closed by a shortest geodesic: `geodesic_bounded`

One step towards `mix_err`; see `MixedLoops.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type u} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z : Type*} [MeasurableSpace Z] {P : Measure Z} {ν : Measure M} {S : Type*} {G : Metric2 I M}
  {D : ℝ} {a c : S → Z → ℝ → M}
variable [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {c' : M → M → ℝ → M}

omit [IsManifold I ∞ M] [CompactSpace M] in
/-- The geodesics have bounded length. -/
lemma geodesic_bounded [IsManifold I ∞ M] [CompactSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hG : IsMetric G)
    (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hc : IsGeodesicSystem G c') :
    ∃ D : ℝ, 0 ≤ D ∧ ∀ x y, (curveLength G (c' x y)).toReal ≤ D := by
  have h1 := isPathSystem_midPath (ν := ν) hI hk hρ 0 0
  obtain ⟨C, hC, h2⟩ := h1.bounded G hG
  exact ⟨C.toReal, ENNReal.toReal_nonneg, fun x y => ENNReal.toReal_mono hC
    ((hc.shortest x y _ (h1.path x y)).trans (h2 x y))⟩

end

end MathlibExt.KhesinClosed
