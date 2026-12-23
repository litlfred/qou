import QOU.Transcendental.MathlibExt.QGamma.DifferentiablePochInf

/-!
# `QGamma`, step 3 of 16: `norm_q_lt`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 norm_q_lt
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem norm_q_lt (h0 : 0 < q) (h1 : q < 1) : ‖(q : ℂ)‖ < 1 := by
  rwa [norm_real, Real.norm_of_nonneg h0.le]

end MathlibExt.QGamma
