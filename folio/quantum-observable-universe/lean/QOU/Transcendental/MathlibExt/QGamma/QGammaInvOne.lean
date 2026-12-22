import QOU.Transcendental.MathlibExt.QGamma.QGammaMulInv

/-!
# `QGamma`, step 7 of 16: `qGammaInv_one`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 qGammaInv_one
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem qGammaInv_one (h0 : 0 < q) (h1 : q < 1) : qGammaInv q 1 = 1 := by
  have a := pochInf_ne_zero (norm_q_lt h0 h1) (norm_q_lt h0 h1)
  simp [qGammaInv, a]

end MathlibExt.QGamma
