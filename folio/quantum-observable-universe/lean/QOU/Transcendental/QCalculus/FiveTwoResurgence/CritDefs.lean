import QOU.Transcendental.MathlibExt.StateAxis.Defs
import QOU.Transcendental.MathlibExt.StateHeight.Defs

/-!
# The critical data of `5₂`: definitions

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Complex.StateHeight Complex.StateAxis

noncomputable section

/-- The critical point `z` of the mirror image, the real number `p > 1` with `p³ = p + 1`, and the height `c` of the third
saddle. They exist (`exists_isCrit`). -/
structure IsCrit (z : ℂ) (p c : ℝ) : Prop where
  /-- `p` is the plastic number -/
  cubic : p ^ 3 = p + 1
  /-- rational bounds -/
  p1 : 1.32 < p
  /-- rational bounds -/
  p2 : p < 1.33
  /-- the height of the critical point -/
  im : z.im = 3 / (2 * Real.pi) * Real.log p
  /-- rational bounds -/
  re1 : -(7 / 10) < z.re
  /-- rational bounds -/
  re2 : z.re < -(2 / 3)
  /-- `z` is a critical point of the action -/
  crit : actionDer 1 2 0 z = 0
  /-- the height of the third saddle -/
  hc : c = 3 / Real.pi * Real.log p

/-- The exponent of the state integral of the mirror image: `st G' 0 b ≈ e^{expo z/b²}`. For `5₂` it is the complex conjugate. -/
def expo (z : ℂ) : ℂ := action 1 2 0 z - (Real.pi / 8 : ℝ) * I

/-- The exponent at the third saddle: `st G (−1) b ≈ e^{i thirdExpo c/b²}`. -/
def thirdExpo (c : ℝ) : ℝ := upper 2 (-1) (-1 + c * I) - Real.pi / 4

end

end QOU.QCalculus.FiveTwoResurgence
