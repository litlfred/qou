import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.HasDerivAtFlat

/-!
# A bound for the winding number: `flat_sub`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 flat_sub
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

lemma flat_sub (x y : ℝ) : flat y - flat x = ∫ u in x..y, flatDens u :=
  intervalIntegral.integral_interval_sub_left (intervalIntegrable_flatDens _ _)
    (intervalIntegrable_flatDens _ _)

end MathlibExt.KhesinClosed
