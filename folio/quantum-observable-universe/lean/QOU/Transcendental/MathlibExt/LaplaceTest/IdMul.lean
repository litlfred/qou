import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Multiplication by the variable

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.id_mul
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- Multiplication by the variable is minus the derivative of the test function. -/
theorem IsLaplace.id_mul {F : ℂ → ℂ} (hF : IsLaplace F) : IsLaplace fun z => z * F z := by
  obtain ⟨φ, h1, h2, h3⟩ := hF
  have hd : ContDiff ℝ (⊤ : ℕ∞) (deriv φ) := h1.deriv'
  refine ⟨fun u => -deriv φ u, hd.neg, h2.deriv.neg, fun z => ?_⟩
  have hv : ∀ u : ℝ, HasDerivAt (fun u : ℝ => cexp (z * u)) (z * cexp (z * u)) u := fun u => by
    have := ((hasDerivAt_id (u : ℂ)).const_mul z).cexp.comp_ofReal
    simpa [mul_comm] using this
  have := integral_mul_deriv_eq_deriv_mul_of_integrable (u := φ) (u' := deriv φ)
    (v := fun u : ℝ => cexp (z * u)) (v' := fun u : ℝ => z * cexp (z * u))
    (fun u _ => (h1.differentiable (by simp) u).hasDerivAt) (fun u _ => hv u)
    (((integrable_mul_exp h1.continuous h2 z).const_mul z).congr
      (Eventually.of_forall fun u => by simp only [Pi.mul_apply]; ring))
    (integrable_mul_exp hd.continuous h2.deriv z) (integrable_mul_exp h1.continuous h2 z)
  beta_reduce
  rw [h3, ← integral_const_mul]
  simp only [neg_mul, integral_neg, ← this]
  exact integral_congr_ae (Eventually.of_forall fun u => by ring)

end LaplaceTest
