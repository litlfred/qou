import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs.CsegSelf

/-!
# Short segments to a fixed point: `near_of_source`

One step towards `rung_misses`; see `Rungs.lean`.

Archimedean step: T2 near_of_source
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {Q : Type*} {m : M} {μ : ThreeForm I M}
variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
  (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {ρ ε : ℝ}
  {x₀ p : M} (hkε : k.source ⊆ Metric.ball x₀ ε) {u : Q → M → M} (hum : ∀ q, Measurable (u q))
  (hur : ∀ q y, u q y ∈ k.source ∧ nrm (k (u q y)) ≤ ρ) {c : ℝ≥0∞} (hc0 : c ≠ ⊤)
  (hc : ∀ q, ∀ A, MeasurableSet A → A ⊆ Metric.ball m (3 * ε) → p ∉ A →
    ν {y | u q y ∈ A} ≤ c * ν A)
  (hp : p ∈ k.source ∧ nrm (k p) ≤ ρ) (hpm : p ≠ m)

include hkε in
omit [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M] in
lemma near_of_source {x y : M} (hx : x ∈ k.source) (hy : y ∈ k.source)
    (h : dist y m < ε) : x ∈ Metric.ball m (3 * ε) := by
  have h1 := Metric.mem_ball.1 (hkε hx)
  have h2 := Metric.mem_ball'.1 (hkε hy)
  rw [Metric.mem_ball]
  linarith [dist_triangle4 x x₀ y m]

end

end MathlibExt.KhesinClosed
