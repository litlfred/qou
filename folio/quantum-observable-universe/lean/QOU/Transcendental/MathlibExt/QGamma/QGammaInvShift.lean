import QOU.Transcendental.MathlibExt.QGamma.QGammaInvOne

/-!
# `QGamma`, step 8 of 16: `qGammaInv_shift`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 qGammaInv_shift
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

/-- `1/Γ_q(s) = [s]_q · 1/Γ_q(s+1)`, `[s]_q = (1 − q^s)/(1 − q)`. -/
theorem qGammaInv_shift (h0 : 0 < q) (h1 : q < 1) (s : ℂ) :
    qGammaInv q s = (1 - (q : ℂ) ^ s) / (1 - q) * qGammaInv q (s + 1) := by
  have c : (1 - (q : ℂ)) ≠ 0 := by
    have : ((1 - q : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by linarith)
    simpa using this
  have hq0 : (q : ℂ) ≠ 0 := ofReal_ne_zero.mpr h0.ne'
  have a := pochInf_ne_zero (norm_q_lt h0 h1) (norm_q_lt h0 h1)
  have e : ((1 - q : ℝ) : ℂ) ^ (s + 1 - 1) = ((1 - q : ℝ) : ℂ) ^ (s - 1) * (1 - q) := by
    rw [show s + 1 - 1 = (s - 1) + 1 by ring, cpow_add _ _ (by simpa using c), cpow_one]; simp
  rw [qGammaInv, qGammaInv, e, pochInf_shift (norm_q_lt h0 h1), cpow_add _ _ hq0, cpow_one]
  field_simp

end MathlibExt.QGamma
