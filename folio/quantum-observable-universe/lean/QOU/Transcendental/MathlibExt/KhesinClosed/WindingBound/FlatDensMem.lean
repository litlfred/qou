import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.ContinuousFlatDens

/-!
# A bound for the winding number: `flatDens_mem`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 flatDens_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

lemma flatDens_mem (u : ℝ) : 0 ≤ flatDens u ∧ flatDens u ≤ 4 := by
  have h1 : 0 ≤ max 0 (-Real.cos u) := le_max_left _ _
  have h2 : max 0 (-Real.cos u) ≤ 1 := max_le zero_le_one (by linarith [Real.neg_one_le_cos u])
  unfold flatDens
  constructor
  · positivity
  · nlinarith

end MathlibExt.KhesinClosed
