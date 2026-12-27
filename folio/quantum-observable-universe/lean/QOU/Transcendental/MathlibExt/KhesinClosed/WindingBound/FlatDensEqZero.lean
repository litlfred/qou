import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.FlatDensMem

/-!
# A bound for the winding number: `flatDens_eq_zero`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 flatDens_eq_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

lemma flatDens_eq_zero {u : ℝ} (h : 0 ≤ Real.cos u) : flatDens u = 0 := by
  rw [flatDens, max_eq_left (by linarith)]; ring

end MathlibExt.KhesinClosed
