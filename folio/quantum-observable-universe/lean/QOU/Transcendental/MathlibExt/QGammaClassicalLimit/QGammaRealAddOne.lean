import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.QGammaRealOne

/-!
# `QGammaClassicalLimit`, step 7 of 19: `qGammaReal_add_one`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 qGammaReal_add_one
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem qGammaReal_add_one (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) :
    qGammaReal q (x + 1) = qBracket q x * qGammaReal q x := by
  have a := (pochInf_pos h0 h1 (Real.rpow_nonneg h0.le (x + 1))
    (Real.rpow_lt_one h0.le h1 (by linarith : 0 < x + 1))).ne'
  have b : 1 - q ^ x ≠ 0 := (sub_pos.mpr (Real.rpow_lt_one h0.le h1 hx)).ne'
  have c : 1 - q ≠ 0 := by linarith
  have e : (1 - q) ^ (1 - x) = (1 - q) ^ (1 - (x + 1)) * (1 - q) := by
    rw [show 1 - x = (1 - (x + 1)) + 1 by ring, Real.rpow_add (by linarith), Real.rpow_one]
  have s := pochInf_shift (norm_lt h0 h1) (q ^ x)
  rw [← Real.rpow_add_one h0.ne'] at s
  rw [qGammaReal, qGammaReal, qBracket, s, e]
  field_simp

end MathlibExt.QGammaClassicalLimit
