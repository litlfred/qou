import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.DNZOfReal

/-!
# `BlochWignerFiveTermInstance`, step 8 of 24: `DNZ_inv`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 DNZ_inv
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

/-- **Inversion.** `D(1/w) = −D(w)` off the real axis. -/
theorem DNZ_inv {w : ℂ} (hw : w.im ≠ 0) : DNZ w⁻¹ = -DNZ w := by
  have hinv : w ∈ invDomain := mem_invDomain_of_im_ne_zero hw
  have hlog1 := log_one_sub_inv_add_log_neg hinv
  have hloginv := Complex.log_inv w (arg_ne_pi_of_im_ne_zero hw)
  have hre : ∀ x : ℂ, Real.log ‖x‖ = (Complex.log x).re := fun x => by simp [Complex.log_re]
  have him : ∀ x : ℂ, Complex.arg x = (Complex.log x).im := fun x => by simp [Complex.log_im]
  unfold DNZ
  rw [hre, hre, him, him]
  have e1 : Complex.log (1 - w⁻¹) = Complex.log (1 - w) - Complex.log (-w) := by
    rw [← hlog1]; ring
  rw [e1, hloginv]
  rcases lt_or_gt_of_ne hw with h | h
  · have hR := cRogersL_add_inv_of_im_neg h
    rw [clog_neg_of_im_neg h] at *
    unfold cRogersL at hR
    try rw [hloginv, e1] at hR
    have := congrArg Complex.im hR
    simp only [Complex.add_im, Complex.sub_im, Complex.mul_im, Complex.mul_re, Complex.div_ofNat_im,
      Complex.div_ofNat_re, Complex.neg_im, Complex.neg_re, Complex.add_re, Complex.sub_re,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im] at this ⊢
    nlinarith [this]
  · have hR := cRogersL_add_inv_of_im_pos h
    rw [clog_neg_of_im_pos h] at *
    unfold cRogersL at hR
    try rw [hloginv, e1] at hR
    have := congrArg Complex.im hR
    simp only [Complex.add_im, Complex.sub_im, Complex.mul_im, Complex.mul_re, Complex.div_ofNat_im,
      Complex.div_ofNat_re, Complex.neg_im, Complex.neg_re, Complex.sub_re,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im] at this ⊢
    nlinarith [this]

end QOU.Archimedean.FiveTermProof
