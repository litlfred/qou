import MathlibExt.PeriodPolynomialCocycle
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The Eichler integral represents integration against polynomials

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 pairing_eichler
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {k w : ℕ} {f g : ℂ → ℂ}

/-- **The Eichler integral represents integration against polynomials.** -/
theorem pairing_eichler (hf : IsLevelOneCuspForm k f) {p : ℂ[X]} (hp : p.natDegree ≤ w) {z : ℂ}
    (hz : 0 < z.im) : pairing w p (eichler w f z) = prim (fun τ => f τ * p.eval τ) z := by
  rw [prim_mul_poly hf hp hz, pairing]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' : n ≤ w := Nat.lt_succ_iff.mp (Finset.mem_range.mp hn)
  rw [eichler, coeff_sum_rev _ hn']
  have hc : (w.choose n : ℂ) * Ring.inverse (w.choose n : ℂ) = 1 :=
    Ring.mul_inverse_cancel _ (isUnit_choose (Finset.mem_range.mp hn))
  have h1 : ((-1 : ℂ) ^ n) * (-1) ^ n = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
  linear_combination (p.coeff n * moment f n z) * ((-1) ^ n * (-1) ^ n * hc + h1)

end QOU.Transcendental.Zeta.Haberland
