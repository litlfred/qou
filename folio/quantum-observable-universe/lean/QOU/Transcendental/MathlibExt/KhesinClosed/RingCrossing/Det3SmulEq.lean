import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.Det3Expand

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `det3_smul_eq`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 det3_smul_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma det3_smul_eq (p q v N : E3) :
    det3 p q v • N = det3 N q v • p + det3 N v p • q + det3 N p q • v := by
  simp only [det3_expand]
  ext i
  fin_cases i <;> simp <;> ring

end MathlibExt.KhesinClosed
