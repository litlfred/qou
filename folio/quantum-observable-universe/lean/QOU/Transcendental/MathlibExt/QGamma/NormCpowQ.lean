import QOU.Transcendental.MathlibExt.QGamma.NormQLt

/-!
# `QGamma`, step 4 of 16: `norm_cpow_q`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 norm_cpow_q
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem norm_cpow_q (h0 : 0 < q) (s : ℂ) : ‖(q : ℂ) ^ s‖ = q ^ s.re :=
  norm_cpow_eq_rpow_re_of_pos h0 s

end MathlibExt.QGamma
