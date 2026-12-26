import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The Eichler integral has degree at most `w`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 natDegree_eichler_le
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

/-- The Eichler integral `∫_z^{i∞} f(τ) (X - τ)^w dτ`, a polynomial in `X`. -/
noncomputable def eichler (w : ℕ) (f : ℂ → ℂ) (z : ℂ) : ℂ[X] :=
  ∑ n ∈ Finset.range (w + 1), C ((w.choose n : ℂ) * (-1) ^ n * moment f n z) * X ^ (w - n)

/-- The Eichler integral has degree at most `w`. -/
theorem natDegree_eichler_le (w : ℕ) (f : ℂ → ℂ) (z : ℂ) : (eichler w f z).natDegree ≤ w :=
  natDegree_sum_le_of_forall_le _ _ fun _ _ =>
    (natDegree_C_mul_X_pow_le _ _).trans (Nat.sub_le _ _)

end QOU.Transcendental.Zeta.Haberland
