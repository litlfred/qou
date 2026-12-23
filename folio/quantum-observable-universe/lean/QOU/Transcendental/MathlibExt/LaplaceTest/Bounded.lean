import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp

/-!
# Boundedness on vertical strips

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.bounded
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- On a vertical strip a transform is bounded. -/
theorem IsLaplace.bounded {F : ℂ → ℂ} (hF : IsLaplace F) (B : ℝ) :
    ∃ C, ∀ z : ℂ, |z.re| ≤ B → ‖F z‖ ≤ C := by
  obtain ⟨φ, h1, h2, h3⟩ := hF
  have hi : Integrable fun u : ℝ => ‖φ u‖ * Real.exp (B * |u|) :=
    (h1.continuous.norm.mul (by fun_prop)).integrable_of_hasCompactSupport h2.norm.mul_right
  refine ⟨∫ u : ℝ, ‖φ u‖ * Real.exp (B * |u|), fun z hz => ?_⟩
  rw [h3]
  refine norm_integral_le_of_norm_le hi (Eventually.of_forall fun u => ?_)
  rw [norm_mul, Complex.norm_exp]
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (norm_nonneg _)
  have : (z * u).re = z.re * u := by simp
  rw [this]
  exact (le_abs_self _).trans (by rw [abs_mul]; gcongr)

end LaplaceTest
