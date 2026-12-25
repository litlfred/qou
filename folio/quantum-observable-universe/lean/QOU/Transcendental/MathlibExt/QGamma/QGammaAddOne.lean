import QOU.Transcendental.MathlibExt.QGamma.QGammaEqInv

/-!
# `QGamma`, step 14 of 16: `qGamma_add_one`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 qGamma_add_one
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem qGamma_add_one (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    qGamma q (s + 1) = (1 - (q : ℂ) ^ s) / (1 - q) * qGamma q s := by
  have h2 := qGamma_mul_inv h0 h1 hs
  have h3 := qGamma_mul_inv h0 h1 (s := s + 1) (by simp; linarith)
  rw [qGammaInv_shift h0 h1 s] at h2
  linear_combination (-(qGamma q (s + 1))) * h2 +
    (1 - (q : ℂ) ^ s) / (1 - q) * qGamma q s * h3

end MathlibExt.QGamma
