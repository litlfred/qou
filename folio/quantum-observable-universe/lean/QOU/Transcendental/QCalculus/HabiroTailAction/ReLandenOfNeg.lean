import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden.LandenComboOfRealEqZero

/-!
# Landen's identity on the negative reals, in real parts

Reads `landenCombo_ofReal_eq_zero` as an identity between real numbers.

Archimedean step: T1 re_landen_of_neg
-/

namespace QOU.QBeta.HabiroTailAction

open Real QOU.MathlibExt

/-- Landen's identity `Li₂(t) + Li₂(t/(t-1)) + ln²(1-t)/2 = 0` for real `t < 0`, in real parts. -/
theorem re_landen_of_neg {t : ℝ} (ht : t < 0) :
    (cLiTwoExt (t : ℂ)).re + (cLiTwoExt ((t / (t - 1) : ℝ) : ℂ)).re
      + Real.log (1 - t) ^ 2 / 2 = 0 := by
  have h := congrArg Complex.re (landenCombo_ofReal_eq_zero ht)
  have h1 : (1 : ℂ) - (t : ℂ) = ((1 - t : ℝ) : ℂ) := by push_cast; ring
  have h2 : Complex.log (1 - (t : ℂ)) ^ 2 / 2 = ((Real.log (1 - t) ^ 2 / 2 : ℝ) : ℂ) := by
    rw [h1, ← Complex.ofReal_log (by linarith)]; push_cast; ring
  rw [landenCombo, h2, Complex.add_re, Complex.add_re, Complex.ofReal_re, Complex.zero_re] at h
  push_cast
  exact h

end QOU.QBeta.HabiroTailAction
