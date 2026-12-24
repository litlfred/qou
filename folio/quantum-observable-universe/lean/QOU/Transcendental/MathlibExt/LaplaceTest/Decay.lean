import QOU.Transcendental.MathlibExt.LaplaceTest.Bounded
import QOU.Transcendental.MathlibExt.LaplaceTest.PolynomialMul

/-!
# Rapid decay on vertical strips

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.decay
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- On a vertical strip a transform decays faster than every power. -/
theorem IsLaplace.decay {F : ℂ → ℂ} (hF : IsLaplace F) (B : ℝ) (k : ℕ) :
    ∃ C, ∀ z : ℂ, |z.re| ≤ B → (1 + ‖z‖ ^ k) * ‖F z‖ ≤ C := by
  obtain ⟨C₀, h0⟩ := hF.bounded B
  obtain ⟨C₁, h1⟩ := (hF.polynomial_mul (Polynomial.X ^ k)).bounded B
  refine ⟨C₀ + C₁, fun z hz => ?_⟩
  have := h1 z hz
  simp only [Polynomial.eval_pow, Polynomial.eval_X, norm_mul, norm_pow] at this
  linarith [h0 z hz]

end LaplaceTest
