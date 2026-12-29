import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.ChartGaugeOfMem

/-!
# Gauges: ways to measure the speed of a curve: `contDiffAt_change`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 contDiffAt_change
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The change of charts is of class `C¹`. -/
lemma contDiffAt_change {k k' : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hk' : SmoothChart I k') {z : R3} (hz : k'.symm z ∈ k.source) :
    ContDiffAt ℝ 1 (fun z => k (k'.symm z)) z :=
  contMDiffAt_iff_contDiffAt.1 ((hk.smooth.contMDiffAt (k.open_source.mem_nhds hz)).comp z
    hk'.smooth_symm.contMDiffAt)

end

end MathlibExt.KhesinClosed
