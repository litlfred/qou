import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.IntervalIntegrableFlatDens

/-!
# A bound for the winding number: `hasDerivAt_flat`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 hasDerivAt_flat
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

/-- A map of the line of degree one that is constant where the cosine is not negative. -/
noncomputable def flat (x : ℝ) : ℝ := ∫ u in (0 : ℝ)..x, flatDens u

lemma hasDerivAt_flat (x : ℝ) : HasDerivAt flat (flatDens x) x :=
  intervalIntegral.integral_hasDerivAt_right (intervalIntegrable_flatDens _ _)
    (continuous_flatDens.stronglyMeasurableAtFilter _ _) continuous_flatDens.continuousAt

end MathlibExt.KhesinClosed
