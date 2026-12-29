import QOU.Transcendental.MathlibExt.CompactSurface.CauchyTransform.LocallyIntegrableInv
import Mathlib.Analysis.Calculus.ContDiff.Convolution

/-!
# The Cauchy transform on the plane: `cauchy_hasFDerivAt`

One step towards `dzbar_cauchy`; see `CauchyTransform.lean`.

Archimedean step: T3 cauchy_hasFDerivAt
-/

set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real

namespace Dolbeault

/-- The Cauchy transform. -/
noncomputable def cauchy (g : ℂ → ℂ) (z : ℂ) : ℂ := (π : ℂ)⁻¹ * ∫ w, w⁻¹ * g (z - w)

theorem cauchy_hasFDerivAt {g : ℂ → ℂ} (hg : ContDiff ℝ 1 g) (hc : HasCompactSupport g) (z v : ℂ) :
    DifferentiableAt ℝ (cauchy g) z ∧
      fderiv ℝ (cauchy g) z v = (π : ℂ)⁻¹ * ∫ w, w⁻¹ * fderiv ℝ g (z - w) v := by
  have h := (hc.hasFDerivAt_convolution_right (ContinuousLinearMap.mul ℝ ℂ) locallyIntegrable_inv
    hg z).const_mul (π : ℂ)⁻¹
  have h' : HasFDerivAt (cauchy g) _ z := h
  refine ⟨h'.differentiableAt, ?_⟩
  rw [h'.fderiv, ContinuousLinearMap.smul_apply, smul_eq_mul]
  congr 1
  have hi := (hc.fderiv ℝ).convolutionExists_right ((ContinuousLinearMap.mul ℝ ℂ).precompR ℂ)
    locallyIntegrable_inv (hg.continuous_fderiv one_ne_zero) z
  exact (ContinuousLinearMap.integral_apply hi v)

end Dolbeault
