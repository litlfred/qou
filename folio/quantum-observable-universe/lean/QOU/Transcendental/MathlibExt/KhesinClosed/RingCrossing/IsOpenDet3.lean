import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.LineCrossing

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `isOpen_det3`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 isOpen_det3
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma isOpen_det3 (v p : E3) : IsOpen {N : E3 | det3 N v p ≠ 0} := by
  have : Continuous fun N : E3 => det3 N v p := by simp only [det3_expand]; fun_prop
  exact isOpen_ne.preimage this

end MathlibExt.KhesinClosed
