import Mathlib.Analysis.Convolution
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Complex.RealDeriv

/-!
# Two-sided Laplace transforms of test functions

`F(z) = ∫ φ(u) exp(z u) du` for a smooth compactly supported `φ`. These transforms form an
algebra that is stable under translation and multiplication by polynomials, and they decay faster
than every power on vertical strips; the modules of this directory prove one property each.

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 integrable_mul_exp
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- `F` is the two-sided Laplace transform of a smooth function with compact support. -/
def IsLaplace (F : ℂ → ℂ) : Prop :=
  ∃ φ : ℝ → ℂ, ContDiff ℝ (⊤ : ℕ∞) φ ∧ HasCompactSupport φ ∧
    ∀ z, F z = ∫ u : ℝ, φ u * cexp (z * u)

/-- The integrand of the transform is integrable. -/
theorem integrable_mul_exp {φ : ℝ → ℂ} (h : Continuous φ) (hc : HasCompactSupport φ) (z : ℂ) :
    Integrable fun u : ℝ => φ u * cexp (z * u) :=
  (h.mul (by fun_prop)).integrable_of_hasCompactSupport hc.mul_right

end LaplaceTest
