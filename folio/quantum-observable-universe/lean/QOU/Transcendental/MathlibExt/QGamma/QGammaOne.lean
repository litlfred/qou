import QOU.Transcendental.MathlibExt.QGamma.QWielandt

/-!
# `QGamma`, step 12 of 16: `qGamma_one`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 qGamma_one
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem qGamma_one (h0 : 0 < q) (h1 : q < 1) : qGamma q 1 = 1 := by
  have h := qGamma_mul_inv h0 h1 (s := 1) (by simp)
  rwa [qGammaInv_one h0 h1, mul_one] at h

end MathlibExt.QGamma
