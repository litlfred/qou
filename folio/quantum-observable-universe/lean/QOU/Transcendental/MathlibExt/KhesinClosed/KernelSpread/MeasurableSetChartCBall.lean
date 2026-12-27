import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.ExistsDensityLe

/-!
# The kernel `1/r²` against a spread measure: `measurableSet_chartCBall`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 measurableSet_chartCBall
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurableSet_chartCBall (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    MeasurableSet (chartCBall k R) := by
  obtain ⟨U, hU, h1⟩ := (continuousOn_iff_isClosed.1 k.continuousOn) _
    (isClosed_le continuous_nrm continuous_const : IsClosed {z : R3 | nrm z ≤ R})
  rw [chartCBall, inter_comm, h1]
  exact hU.measurableSet.inter k.open_source.measurableSet

end

end MathlibExt.KhesinClosed
