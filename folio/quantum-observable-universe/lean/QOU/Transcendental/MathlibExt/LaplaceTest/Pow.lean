import QOU.Transcendental.MathlibExt.LaplaceTest.Mul

/-!
# Powers of transforms

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.pow
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- Positive powers of transforms are transforms. -/
theorem IsLaplace.pow {F : ℂ → ℂ} (hF : IsLaplace F) (n : ℕ) :
    IsLaplace fun z => F z ^ (n + 1) := by
  induction n with
  | zero => simpa using hF
  | succ n ih => simpa only [pow_succ _ (n + 1)] using ih.mul hF

end LaplaceTest
