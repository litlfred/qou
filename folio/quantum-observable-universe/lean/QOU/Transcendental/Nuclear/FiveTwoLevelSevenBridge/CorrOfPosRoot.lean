import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge.LogOfRealPos
import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Core.FiveTwoLevelSevenBridge

/-!
# `FiveTwoLevelSevenBridge`, step 4 of 6: `corr_of_pos_root`

Split from `QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 corr_of_pos_root
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex

/-- **At the positive root the correction is `−π²`** — and all of it comes from
`arg(−t) = π`, since the logarithms cancel by `log_rel_of_root`. -/
theorem corr_of_pos_root {y : ℝ} (hy : y ^ 3 + 2 * y ^ 2 - y - 1 = 0)
    (h0 : 0 < y) (h1 : y < 1) : corr y = -π ^ 2 := by
  have e₁ : Complex.log (-(y : ℂ)) = ((Real.log y : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I :=
    log_neg_ofReal h0
  have e₂ : Complex.log (1 + (y : ℂ)) = ((Real.log (1 + y) : ℝ) : ℂ) := by
    have : (1 : ℂ) + (y : ℂ) = ((1 + y : ℝ) : ℂ) := by push_cast; ring
    rw [this, log_ofReal_pos (by linarith)]
  have e₃ : Complex.log (y : ℂ) = ((Real.log y : ℝ) : ℂ) := log_ofReal_pos h0
  have e₄ : Complex.log (1 - (y : ℂ)) = ((Real.log (1 - y) : ℝ) : ℂ) := by
    have : (1 : ℂ) - (y : ℂ) = ((1 - y : ℝ) : ℂ) := by push_cast; ring
    rw [this, log_ofReal_pos (by linarith)]
  have hrel := log_rel_of_root hy (by linarith) (by linarith)
  unfold corr
  rw [e₁, e₂, e₃, e₄]
  simp only [Complex.sub_re, Complex.div_re, Complex.mul_re, Complex.mul_im, Complex.add_re,
    Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    Complex.normSq_apply, pow_two]
  norm_num
  linear_combination (Real.log y / 2) * hrel
end QOU.QBeta.FiveTwoDeformedSaddle
