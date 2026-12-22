import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.QGammaRealPos

/-!
# `QGammaClassicalLimit`, step 5 of 19: `qBracket_pos`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 qBracket_pos
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem qBracket_pos (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) : 0 < qBracket q x :=
  div_pos (sub_pos.mpr (Real.rpow_lt_one h0.le h1 hx)) (by linarith)

end MathlibExt.QGammaClassicalLimit
