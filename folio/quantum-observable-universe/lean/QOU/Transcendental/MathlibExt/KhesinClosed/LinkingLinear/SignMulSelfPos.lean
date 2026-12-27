import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.GaussIntSigns

/-!
# Gauss's linking integral under a linear map: `sign_mul_self_pos`

One step towards `Gauss's`; see `LinkingLinear.lean`.

Archimedean step: T2 sign_mul_self_pos
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real Matrix
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma sign_mul_self_pos {x : ℝ} (hx : x ≠ 0) : 0 < SignType.sign x * x := by
  rw [sign_mul_self]; exact abs_pos.2 hx

end MathlibExt.KhesinClosed
