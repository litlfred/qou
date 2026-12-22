import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge.CorrOfPosRoot
import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Core.FiveTwoLevelSevenBridge

/-!
# `FiveTwoLevelSevenBridge`, step 5 of 6: `corr_of_neg_root`

Split from `QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 corr_of_neg_root
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex

/-- **At a negative root the correction is `0`.** Every argument drops out of the
real part, and the logarithms cancel by the same relation. -/
theorem corr_of_neg_root {y : ℝ} (hy : y ^ 3 + 2 * y ^ 2 - y - 1 = 0)
    (h0 : y < 0) (h1 : 1 + y ≠ 0) : corr y = 0 := by
  have hny : 0 < -y := by linarith
  have e₁ : Complex.log (-(y : ℂ)) = ((Real.log (-y) : ℝ) : ℂ) := by
    have : -(y : ℂ) = ((-y : ℝ) : ℂ) := by push_cast; ring
    rw [this, log_ofReal_pos hny]
  have e₃ : Complex.log (y : ℂ) = ((Real.log (-y) : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
    have : (y : ℂ) = -((-y : ℝ) : ℂ) := by push_cast; ring
    rw [this, log_neg_ofReal hny]
  have e₄ : Complex.log (1 - (y : ℂ)) = ((Real.log (1 - y) : ℝ) : ℂ) := by
    have : (1 : ℂ) - (y : ℂ) = ((1 - y : ℝ) : ℂ) := by push_cast; ring
    rw [this, log_ofReal_pos (by linarith)]
  have hrel := log_rel_of_root hy h1 (by linarith)
  have hlogeq : Real.log (-y) = Real.log y := Real.log_neg_eq_log y
  rcases lt_trichotomy (1 + y) 0 with hs | hs | hs
  · -- `1 + y < 0`: its argument is `π`, but `log(−y)` is real so it drops out
    have e₂ : Complex.log (1 + (y : ℂ))
        = ((Real.log (-(1 + y)) : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
      have : (1 : ℂ) + (y : ℂ) = -((-(1 + y) : ℝ) : ℂ) := by push_cast; ring
      rw [this, log_neg_ofReal (by linarith)]
    have h2 : Real.log (-y + -1) = Real.log (1 + y) := by
      rw [show (-y + -1 : ℝ) = -(1 + y) by ring]
      exact Real.log_neg_eq_log (1 + y)
    unfold corr
    rw [e₁, e₂, e₃, e₄]
    simp only [Complex.sub_re, Complex.div_re, Complex.mul_re, Complex.mul_im, Complex.add_re,
      Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      Complex.normSq_apply, pow_two]
    norm_num
    linear_combination (Real.log y / 2) * hrel - Real.log y * h2
  · exact absurd hs h1
  · have e₂ : Complex.log (1 + (y : ℂ)) = ((Real.log (1 + y) : ℝ) : ℂ) := by
      have : (1 : ℂ) + (y : ℂ) = ((1 + y : ℝ) : ℂ) := by push_cast; ring
      rw [this, log_ofReal_pos hs]
    unfold corr
    rw [e₁, e₂, e₃, e₄]
    simp only [Complex.sub_re, Complex.div_re, Complex.mul_re, Complex.mul_im, Complex.add_re,
      Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      Complex.normSq_apply, pow_two]
    norm_num
    linear_combination (Real.log y / 2) * hrel
end QOU.QBeta.FiveTwoDeformedSaddle
