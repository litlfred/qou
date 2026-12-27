import QOU.Transcendental.MathlibExt.KhesinClosed.Legs.CutMem

/-!
# Paths from all points into an open set: `cut_eq`

One step towards `exists_legs`; see `Legs.lean`.

Archimedean step: T1 cut_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} {P : Type*}

lemma cut_eq {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : cut t = t := by
  rw [cut, min_eq_right ht.2, max_eq_right ht.1]

end

end MathlibExt.KhesinClosed
