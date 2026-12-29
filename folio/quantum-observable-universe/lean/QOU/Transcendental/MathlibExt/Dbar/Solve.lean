import Mathlib.Analysis.Convolution
import QOU.Transcendental.MathlibExt.Dbar.CauchyKernel
import QOU.Transcendental.MathlibExt.Dbar.KernelIntegrable
import Mathlib.Analysis.Calculus.ContDiff.Convolution

/-!
# The inhomogeneous Cauchy–Riemann equation with compactly supported right side

For `g : ℂ → ℂ` of class `C¹` with compact support there is a `C¹` function `u` on `ℂ` with
`dbar u = g` (Cauchy–Pompeiu). The solution is the convolution of `g` with `(2π w)⁻¹`; its
derivative falls on `g`, and `integral_inv_mul_dbar` evaluates the result.

Archimedean step: T3 exists_dbar_eq

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open MeasureTheory Complex
open scoped Convolution

namespace MathlibExt.Dbar

/-- **`dbar u = g` has a `C¹` solution on `ℂ`** when `g` is `C¹` with compact support. -/
theorem exists_dbar_eq {g : ℂ → ℂ} (hg : ContDiff ℝ 1 g) (hc : HasCompactSupport g) :
    ∃ u : ℂ → ℂ, ContDiff ℝ 1 u ∧ ∀ z, dbar u z = g z := by
  let L := ContinuousLinearMap.mul ℝ ℂ
  have hinv : LocallyIntegrable (fun w : ℂ => w⁻¹) := locallyIntegrable_iff.2 fun K hK =>
    integrableOn_inv hK
  let v : ℂ → ℂ := (fun w : ℂ => w⁻¹) ⋆[L, volume] g
  have hv : ContDiff ℝ 1 v := by
    exact_mod_cast hc.contDiff_convolution_right (n := 1) L hinv
      (by exact_mod_cast hg)
  have hdv : ∀ z, dbar v z = (2 * Real.pi : ℝ) * g z := by
    intro z
    have hd := (hc.hasFDerivAt_convolution_right L hinv hg z).fderiv
    have hex : ConvolutionExistsAt (fun w : ℂ => w⁻¹) (fderiv ℝ g) z (L.precompR ℂ) volume :=
      (hc.fderiv (𝕜 := ℝ)).convolutionExists_right _ hinv
        (hg.continuous_fderiv one_ne_zero) z
    have hap : ∀ a : ℂ, fderiv ℝ v z a = ∫ w, w⁻¹ * fderiv ℝ g (z - w) a := by
      intro a
      rw [hd]
      exact ContinuousLinearMap.integral_apply hex a
    have hi : ∀ a : ℂ, Integrable fun w : ℂ => w⁻¹ * fderiv ℝ g (z - w) a := fun a =>
      hex.apply_continuousLinearMap a
    let h : ℂ → ℂ := fun w => g (z - w)
    have hh : ContDiff ℝ 1 h := hg.comp (contDiff_const.sub contDiff_id)
    have hhc : HasCompactSupport h := hc.comp_homeomorph (Homeomorph.subLeft z)
    have hdh : ∀ w, dbar h w = -(fderiv ℝ g (z - w) 1 + I * fderiv ℝ g (z - w) I) := by
      intro w
      have h1 : HasFDerivAt h (-(fderiv ℝ g (z - w))) w := by
        have h2 := ((hg.differentiable one_ne_zero (z - w)).hasFDerivAt).comp w
          ((hasFDerivAt_id w).const_sub z)
        refine h2.congr_fderiv ?_
        ext; · simp
      rw [dbar, h1.fderiv]
      simp only [ContinuousLinearMap.neg_apply]
      ring
    have hk := integral_inv_mul_dbar hh hhc
    rw [dbar, hap, hap, ← integral_const_mul, ← integral_add (hi 1) ((hi I).const_mul I)]
    simp only [hdh] at hk
    rw [show h 0 = g z by simp [h]] at hk
    rw [← neg_inj, ← integral_neg, ← neg_mul, ← hk]
    refine integral_congr_ae (Filter.Eventually.of_forall fun w => ?_)
    dsimp only
    ring
  have hpi : ((2 * Real.pi : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (by positivity : (2 * Real.pi) ≠ 0)
  refine ⟨fun z => ((2 * Real.pi : ℝ) : ℂ)⁻¹ * v z, contDiff_const.mul hv, fun z => ?_⟩
  have h1 := ((hv.differentiable one_ne_zero z).hasFDerivAt).const_mul ((2 * Real.pi : ℝ) : ℂ)⁻¹
  rw [dbar, h1.fderiv]
  have h2 := hdv z
  rw [dbar] at h2
  simp only [ContinuousLinearMap.smul_apply, smul_eq_mul]
  rw [mul_left_comm, ← mul_add, h2, ← mul_assoc, inv_mul_cancel₀ hpi, one_mul]

end MathlibExt.Dbar
