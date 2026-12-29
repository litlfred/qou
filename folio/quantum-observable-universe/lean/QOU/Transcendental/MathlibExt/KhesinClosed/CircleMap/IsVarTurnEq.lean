import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.IsVarContinuousOn

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `IsVar.turn_eq`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 IsVar.turn_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma IsVar.turn_eq {f : ℝ → Circle} {s t w : ℝ} (hst : s ≤ t) (h : IsVar f s t w) :
    turn f s t = w := (isVar_turn hst h.continuousOn).unique hst h

end MathlibExt.KhesinClosed
