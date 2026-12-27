import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.NrmLe

/-!
# Gauges: ways to measure the speed of a curve: `nrm_smul`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 nrm_smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma nrm_smul (c : ℝ) (z : R3) : nrm (c • z) = |c| * nrm z := by
  simp [nrm, norm_smul]

end

end MathlibExt.KhesinClosed
