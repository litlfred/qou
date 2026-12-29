import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.ImAbsLtOfNormLe

/-!
# `TwistFillingNZ`, step 13 of 17: `norm_ell_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistFillingNZ.lean`.

Archimedean step: T3 norm_ell_sub_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- `ℓ(y) = iπ/2 + iy + O(|y|³)`: `|ℓ(y) − iπ/2 − iy| ≤ 4|y|³` for `|y| ≤ 1/4`. -/
theorem norm_ell_sub_le {y : ℂ} (hy : ‖y‖ ≤ 1 / 4) :
    ‖ell y - I * (Real.pi / 2 : ℝ) - I * y‖ ≤ 4 * ‖y‖ ^ 3 := by
  set ψ : ℝ → ℂ := fun t => ell ((t : ℂ) * y) - I * (Real.pi / 2 : ℝ) - I * ((t : ℂ) * y)
  have hderiv : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      HasDerivWithinAt ψ (I * sch ((t : ℂ) * y) * y - I * y) (Set.Icc 0 1) t := by
    intro t ht
    have hty := norm_ofReal_mul_le ht y
    have hc : HasDerivAt (fun u : ℂ => ell (u * y)) (I * sch ((t : ℂ) * y) * y) (t : ℂ) := by
      have := (hasDerivAt_ell (im_abs_lt_of_norm_le (hty.trans hy))).comp (t : ℂ)
        ((hasDerivAt_id (t : ℂ)).mul_const y)
      simpa [Function.comp_def] using this
    have h1 := hc.comp_ofReal
    have h2 : HasDerivAt (fun s : ℝ => I * ((s : ℂ) * y)) (I * y) t := by
      have := ((hasDerivAt_id (t : ℂ)).mul_const y).const_mul I
      simpa using this.comp_ofReal
    exact ((h1.sub_const _).sub h2).hasDerivWithinAt
  have hbound : ∀ t ∈ Set.Ico (0 : ℝ) 1,
      ‖I * sch ((t : ℂ) * y) * y - I * y‖ ≤ 4 * ‖y‖ ^ 3 := by
    intro t ht
    have hty := norm_ofReal_mul_le (Set.Ico_subset_Icc_self ht) y
    have e : I * sch ((t : ℂ) * y) * y - I * y = I * y * (sch ((t : ℂ) * y) - 1) := by ring
    rw [e, norm_mul, norm_mul, Complex.norm_I, one_mul]
    have hs := norm_sch_sub_one_le (hty.trans hy)
    have : ‖sch ((t : ℂ) * y) - 1‖ ≤ 4 * ‖y‖ ^ 2 :=
      hs.trans (by nlinarith [norm_nonneg ((t : ℂ) * y), norm_nonneg y])
    nlinarith [norm_nonneg y]
  have := norm_image_sub_le_of_norm_deriv_le_segment' hderiv hbound 1 (by simp)
  have hψ0 : ψ 0 = 0 := by
    simp only [ψ, Complex.ofReal_zero, zero_mul, ell_zero, mul_zero, sub_self]
  have hψ1 : ψ 1 = ell y - I * (Real.pi / 2 : ℝ) - I * y := by simp [ψ]
  rw [hψ0, hψ1, sub_zero] at this
  simpa using this

end QOU.Transcendental.TwistFillingNZ
