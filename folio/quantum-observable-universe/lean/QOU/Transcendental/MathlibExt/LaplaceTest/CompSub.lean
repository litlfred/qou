import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp

/-!
# Translation

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.comp_sub
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- Translation by `c` multiplies the test function by `exp(-c u)`. -/
theorem IsLaplace.comp_sub {F : ℂ → ℂ} (hF : IsLaplace F) (c : ℂ) :
    IsLaplace fun z => F (z - c) := by
  obtain ⟨φ, h1, h2, h3⟩ := hF
  refine ⟨fun u => φ u * cexp (-c * u), h1.mul (ContDiff.cexp
    (contDiff_const.mul ofRealCLM.contDiff)), h2.mul_right, fun z => ?_⟩
  beta_reduce
  rw [h3]
  exact integral_congr_ae (Eventually.of_forall fun u => by
    simp only [mul_assoc, ← Complex.exp_add]; ring_nf)

end LaplaceTest
