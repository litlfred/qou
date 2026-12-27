import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.AbsDet3MapLe

/-!
# Estimates under a change of charts: `det3_add₃`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 det3_add₃
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- What is used of a change of charts `f` at the points `x`, `y`: `X = f x`, `Y = f y`, and the
derivatives `A`, `B`. -/
structure Change (C : ℝ) (x y X Y : E3) (A B : E3 →L[ℝ] E3) : Prop where
  nonneg : 0 ≤ C
  low : ‖x - y‖ ≤ C * ‖X - Y‖
  dA : ‖A‖ ≤ C
  dB : ‖B‖ ≤ C
  dAB : ‖A - B‖ ≤ C * ‖x - y‖
  taylor : ‖X - Y - A (x - y)‖ ≤ C * ‖x - y‖ ^ 2

lemma det3_add₃ (a a' b c c' : E3) :
    det3 (a + a') b (c - c') = det3 a b c - det3 a b c' + det3 a' b (c - c') := by
  simp only [det3_expand, Pi.add_apply, Pi.sub_apply]; ring

end MathlibExt.KhesinClosed
