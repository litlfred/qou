import QOU.Transcendental.MathlibExt.QGamma.NormCpowQ

/-!
# `QGamma`, step 5 of 16: `norm_cpow_q_lt`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 norm_cpow_q_lt
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem norm_cpow_q_lt (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    ‖(q : ℂ) ^ s‖ < 1 := by
  rw [norm_cpow_q h0]; exact Real.rpow_lt_one h0.le h1 hs

end MathlibExt.QGamma
