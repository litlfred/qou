import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp

/-!
# Scalar multiples of transforms

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.const_mul
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- Scalar multiples of transforms are transforms. -/
theorem IsLaplace.const_mul {F : ℂ → ℂ} (hF : IsLaplace F) (c : ℂ) :
    IsLaplace fun z => c * F z := by
  obtain ⟨φ, h1, h2, h3⟩ := hF
  refine ⟨fun u => c * φ u, contDiff_const.mul h1, h2.mul_left, fun z => ?_⟩
  beta_reduce
  rw [h3, ← integral_const_mul]
  simp only [mul_assoc]

end LaplaceTest
