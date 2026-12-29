import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.NormLeNrm

/-!
# Gauges: ways to measure the speed of a curve: `gauge_congr`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 gauge_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma gauge_congr (ℓ : Gauge I M) {p q : M} (h : p = q) (v : KhesinCorrected.E3) :
    ℓ p (v : TangentSpace I p) = ℓ q (v : TangentSpace I q) := by subst h; rfl

end

end MathlibExt.KhesinClosed
