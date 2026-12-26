import QOU.Transcendental.MathlibExt.LaplaceTest.Add
import QOU.Transcendental.MathlibExt.LaplaceTest.ConstMul
import QOU.Transcendental.MathlibExt.LaplaceTest.IdMul
import Mathlib.Algebra.Polynomial.Eval.SMul

/-!
# Multiplication by a polynomial

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 IsLaplace.polynomial_mul
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- Multiplication by a polynomial preserves transforms. -/
theorem IsLaplace.polynomial_mul {F : ℂ → ℂ} (hF : IsLaplace F) (p : Polynomial ℂ) :
    IsLaplace fun z => p.eval z * F z := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simpa only [Polynomial.eval_add, add_mul] using hp.add hq
  | monomial n a =>
    induction n with
    | zero => simpa using hF.const_mul a
    | succ n ih =>
      convert ih.id_mul using 2 with z
      simp only [Polynomial.eval_monomial, pow_succ]; ring

end LaplaceTest
