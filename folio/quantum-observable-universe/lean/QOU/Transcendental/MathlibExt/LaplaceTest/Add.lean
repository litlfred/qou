import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp

/-!
# Sums of transforms

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.add
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- Sums of transforms are transforms. -/
theorem IsLaplace.add {F G : ℂ → ℂ} (hF : IsLaplace F) (hG : IsLaplace G) :
    IsLaplace fun z => F z + G z := by
  obtain ⟨φ, h1, h2, h3⟩ := hF
  obtain ⟨ψ, k1, k2, k3⟩ := hG
  refine ⟨fun u => φ u + ψ u, h1.add k1, h2.add k2, fun z => ?_⟩
  beta_reduce
  rw [h3, k3, ← integral_add (integrable_mul_exp h1.continuous h2 z)
    (integrable_mul_exp k1.continuous k2 z)]
  simp only [add_mul]

end LaplaceTest
