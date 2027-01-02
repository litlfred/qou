import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Analysis.Calculus.ContDiff.Convolution

/-!
# Products of transforms

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.mul
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- The product of two transforms is the transform of the convolution. -/
theorem IsLaplace.mul {F G : ℂ → ℂ} (hF : IsLaplace F) (hG : IsLaplace G) :
    IsLaplace fun z => F z * G z := by
  obtain ⟨φ, h1, h2, h3⟩ := hF
  obtain ⟨ψ, k1, k2, k3⟩ := hG
  refine ⟨convolution φ ψ (ContinuousLinearMap.mul ℝ ℂ) volume,
    h2.contDiff_convolution_left _ h1 k1.continuous.locallyIntegrable, h2.convolution _ k2,
    fun z => ?_⟩
  beta_reduce
  rw [h3, k3]
  have := integral_convolution (L := ContinuousLinearMap.mul ℝ ℂ) (μ := volume) (ν := volume)
    (integrable_mul_exp h1.continuous h2 z) (integrable_mul_exp k1.continuous k2 z)
  rw [ContinuousLinearMap.mul_apply'] at this
  rw [← this]
  refine integral_congr_ae (Eventually.of_forall fun u => ?_)
  simp only [convolution, ContinuousLinearMap.mul_apply', ← integral_mul_const]
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  have : cexp (z * u) = cexp (z * t) * cexp (z * (u - t : ℝ)) := by
    rw [← Complex.exp_add]; push_cast; ring_nf
  simp only [this]; ring

end LaplaceTest
