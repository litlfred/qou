import QOU.Transcendental.MathlibExt.QGamma.QGammaOne

/-!
# `QGamma`, step 13 of 16: `qGamma_eq_inv`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 qGamma_eq_inv
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem qGamma_eq_inv (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    qGamma q s = (qGammaInv q s)⁻¹ := eq_inv_of_mul_eq_one_left (qGamma_mul_inv h0 h1 hs)

end MathlibExt.QGamma
