import QOU.Transcendental.MathlibExt.KhesinClosed.Legs.SpeedCongr

/-!
# Paths from all points into an open set: `cut_mem`

One step towards `exists_legs`; see `Legs.lean`.

Archimedean step: T1 cut_mem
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

/-- The time, cut off to the unit interval. -/
def cut (t : ℝ) : ℝ := max 0 (min 1 t)

lemma cut_mem (t : ℝ) : cut t ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

end

end MathlibExt.KhesinClosed
