import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.FlatDensEqZero

/-!
# A bound for the winding number: `intervalIntegrable_flatDens`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 intervalIntegrable_flatDens
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

lemma intervalIntegrable_flatDens (x y : ℝ) : IntervalIntegrable flatDens volume x y :=
  continuous_flatDens.intervalIntegrable x y

end MathlibExt.KhesinClosed
