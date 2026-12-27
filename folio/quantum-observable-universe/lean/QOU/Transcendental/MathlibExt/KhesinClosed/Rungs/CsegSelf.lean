import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs.CsegNear

/-!
# Short segments to a fixed point: `cseg_self`

One step towards `rung_misses`; see `Rungs.lean`.

Archimedean step: T2 cseg_self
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

omit [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [MetricSpace M] in
lemma cseg_self [TopologicalSpace M] (k : OpenPartialHomeomorph M R3) (p : R3) (t : ℝ) :
    cseg k p p t = k.symm p := by simp [cseg]

end

end MathlibExt.KhesinClosed
