import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtLogNorm

/-!
# `BlochWignerFiveTermInstance`, step 5 of 24: `hasFDerivAt_DNZ`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 hasFDerivAt_DNZ
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem hasFDerivAt_DNZ {z : ℂ} (hz : z ∈ notCut) (hz0 : z ≠ 0) :
    HasFDerivAt DNZ (DLin z) z := by
  have hs : (1 : ℂ) - z ∈ slitPlane := one_sub_mem_slitPlane_iff.2 hz
  have hLi := hasFDerivAt_im_of_hasDerivAt (hasDerivAt_cLiTwoExt' hz hz0)
  have hlog1 : HasDerivAt (fun w : ℂ => Complex.log (1 - w)) ((1 - z)⁻¹ * (-1)) z :=
    (Complex.hasStrictDerivAt_log hs).hasDerivAt.comp z ((hasDerivAt_id z).const_sub 1)
  have harg := hasFDerivAt_im_of_hasDerivAt hlog1
  have hn := hasFDerivAt_log_norm hz0
  have hprod := hn.mul harg
  have hsum := hLi.add hprod
  have hfun : DNZ = fun w => (cLiTwoExt w).im + Real.log ‖w‖ * (Complex.log (1 - w)).im := by
    funext w; simp [DNZ, Complex.log_im]
  rw [hfun]
  convert hsum using 1
  ext v
  have h1z : (1 : ℂ) - z ≠ 0 := Complex.slitPlane_ne_zero hs
  have hlog : Complex.log (1 - z) = ((Real.log ‖1 - z‖ : ℝ) : ℂ) + ((Complex.arg (1 - z) : ℝ) : ℂ) * I := by
    apply Complex.ext <;> simp [Complex.log_re, Complex.log_im]
  simp only [DLin_apply, cD, ContinuousLinearMap.add_apply, ContinuousLinearMap.coe_comp',
    Function.comp_apply, ContinuousLinearMap.mul_apply', Complex.imCLM_apply, Complex.reCLM_apply,
    ContinuousLinearMap.coe_smul', Pi.smul_apply, smul_eq_mul, hlog]
  set a := Real.log ‖z‖
  set b := Real.log ‖1 - z‖
  set t := Complex.arg (1 - z)
  simp only [div_eq_mul_inv]
  simp only [Complex.mul_im, Complex.mul_re, Complex.add_im, Complex.add_re, Complex.neg_im,
    Complex.neg_re, Complex.sub_im, Complex.sub_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im, Complex.one_re, Complex.one_im]
  ring

end QOU.Archimedean.FiveTermProof
