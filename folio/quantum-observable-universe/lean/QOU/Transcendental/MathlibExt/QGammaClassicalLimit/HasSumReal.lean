import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.QGammaRealAddOne

/-!
# `QGammaClassicalLimit`, step 8 of 18: `hasSum_real`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 hasSum_real
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

/-- The Jackson sum with weights `(q^{n+1};q)_∞ > 0`. -/
theorem hasSum_real (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) :
    HasSum (fun n : ℕ => (q ^ x) ^ n * pochInf q (q ^ (n + 1)))
      (pochInf q q / pochInf q (q ^ x)) :=
  hasSum_jackson (norm_lt h0 h1) (rpow_norm_lt h0 h1 hx)

end MathlibExt.QGammaClassicalLimit
