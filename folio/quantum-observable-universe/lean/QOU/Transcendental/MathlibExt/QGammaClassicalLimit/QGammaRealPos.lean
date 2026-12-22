import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.PochInfPos

/-!
# `QGammaClassicalLimit`, step 4 of 19: `qGammaReal_pos`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 qGammaReal_pos
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem qGammaReal_pos (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) : 0 < qGammaReal q x :=
  mul_pos (Real.rpow_pos_of_pos (by linarith) _)
    (div_pos (pochInf_pos h0 h1 h0.le h1)
      (pochInf_pos h0 h1 (Real.rpow_nonneg h0.le x) (Real.rpow_lt_one h0.le h1 hx)))

end MathlibExt.QGammaClassicalLimit
