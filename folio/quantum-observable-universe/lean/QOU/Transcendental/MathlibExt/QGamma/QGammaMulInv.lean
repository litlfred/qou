import QOU.Transcendental.MathlibExt.QGamma.NormCpowQLt

/-!
# `QGamma`, step 6 of 16: `qGamma_mul_inv`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 qGamma_mul_inv
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem qGamma_mul_inv (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    qGamma q s * qGammaInv q s = 1 := by
  have a := pochInf_ne_zero (norm_q_lt h0 h1) (norm_q_lt h0 h1)
  have b := pochInf_ne_zero (norm_q_lt h0 h1) (norm_cpow_q_lt h0 h1 hs)
  have c : ((1 - q : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by linarith)
  have d : ((1 - q : ℝ) : ℂ) ^ (1 - s) * ((1 - q : ℝ) : ℂ) ^ (s - 1) = 1 := by
    rw [← cpow_add _ _ c]; simp
  rw [qGamma, qGammaInv]
  field_simp
  linear_combination d

end MathlibExt.QGamma
