import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.ExistsUniqueAngle

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `det3_expand`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 det3_expand
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The determinant of three vectors. -/
def det3 (p q v : E3) : ℝ := p ⬝ᵥ (q ⨯₃ v)

lemma det3_expand (p q v : E3) : det3 p q v = p 0 * (q 1 * v 2 - q 2 * v 1) +
    p 1 * (q 2 * v 0 - q 0 * v 2) + p 2 * (q 0 * v 1 - q 1 * v 0) := by
  simp [det3, cross_apply, dotProduct, Fin.sum_univ_three]

end MathlibExt.KhesinClosed
