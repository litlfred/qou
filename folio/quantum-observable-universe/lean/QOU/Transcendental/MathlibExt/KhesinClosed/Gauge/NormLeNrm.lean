import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.NrmSmul

/-!
# Gauges: ways to measure the speed of a curve: `norm_le_nrm`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 norm_le_nrm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma norm_le_nrm (z : R3) : ‖z‖ ≤ nrm z :=
  (pi_norm_le_iff_of_nonneg (nrm_nonneg _)).2 fun i => abs_apply_le_nrm z i

end

end MathlibExt.KhesinClosed
