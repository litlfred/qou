import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.NormLt

/-!
# `QGammaClassicalLimit`, step 2 of 19: `rpow_norm_lt`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 rpow_norm_lt
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem rpow_norm_lt (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) : ‖q ^ x‖ < 1 := by
  rw [Real.norm_of_nonneg (Real.rpow_nonneg h0.le x)]; exact Real.rpow_lt_one h0.le h1 hx

end MathlibExt.QGammaClassicalLimit
