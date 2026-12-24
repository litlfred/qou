import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Distribution.FourierSchwartz

/-!
# The Fourier transform of a convolution

The Fourier transform of a convolution of two integrable functions on the line is the product of their transforms.

Archimedean step: T3 `fourier_conv`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Convolution
open scoped ComplexConjugate

/-- The Fourier transform of a convolution on the line. -/
theorem fourier_conv {f g : ℝ → ℂ} (hf : Integrable f) (hg : Integrable g) (u : ℝ) :
    𝓕 (f ⋆[ContinuousLinearMap.mul ℂ ℂ] g) u = 𝓕 f u * 𝓕 g u := by
  have hi : ∀ {f : ℝ → ℂ}, Integrable f → Integrable fun v => cexp (↑(-2 * Real.pi * v * u) * I) • f v := fun h => by
    have := (Real.fourierIntegral_convergent_iff (V := ℝ) (μ := volume) (f := _) u).2 h
    refine this.congr (Filter.Eventually.of_forall fun v => ?_)
    show Real.fourierChar (-(inner ℝ v u)) • _ = _
    rw [Circle.smul_def, Real.fourierChar_apply]
    congr 3
    simp [mul_comm]; ring
  rw [Real.fourierIntegral_real_eq_integral_exp_smul, Real.fourierIntegral_real_eq_integral_exp_smul,
    Real.fourierIntegral_real_eq_integral_exp_smul]
  have h := integral_convolution (L := ContinuousLinearMap.mul ℂ ℂ) (hi hf) (hi hg)
  rw [ContinuousLinearMap.mul_apply'] at h
  rw [← h]
  refine integral_congr_ae (Filter.Eventually.of_forall fun v => ?_)
  show _ • (∫ t, f t * g (v - t)) = ∫ t, (cexp (↑(-2 * Real.pi * t * u) * I) • f t) *
    (cexp (↑(-2 * Real.pi * (v - t) * u) * I) • g (v - t))
  rw [smul_eq_mul, ← integral_const_mul]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  have h1 : cexp (↑(-2 * Real.pi * v * u) * I) =
      cexp (↑(-2 * Real.pi * t * u) * I) * cexp (↑(-2 * Real.pi * (v - t) * u) * I) := by
    rw [← Complex.exp_add]; congr 1; push_cast; ring
  show _ * (f t * g (v - t)) = _ • _ * _ • _
  rw [h1, smul_eq_mul, smul_eq_mul]; ring

end Tauberian
