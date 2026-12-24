import MathlibExt.PeriodPolynomialCocycle
import QOU.Transcendental.Zeta.HaberlandPairing.MomentSub
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Inversion

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 slashS_eichler
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **Inversion**: `E(-1/z) | S = E(z) - r_f`. -/
theorem slashS_eichler (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f) {z : ℂ} (hz : 0 < z.im) :
    slashS w (eichler w f (-1 / z)) = eichler w f z - periodPolynomial (w + 2) f := by
  conv_rhs => rw [eichler, periodPolynomial, Nat.add_sub_cancel]
  rw [slashS, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' : n ≤ w := Nat.lt_succ_iff.mp (Finset.mem_range.mp hn)
  rw [← sub_mul, ← C_sub, ← moment_sub hw hf hn' hz]
  congr 2
  have := coeff_sum_rev (w := w) (fun m => (w.choose m : ℂ) * (-1) ^ m * moment f m (-1 / z))
    (Nat.sub_le w n)
  rw [Nat.sub_sub_self hn'] at this
  rw [eichler, this]
  beta_reduce
  rw [Nat.choose_symm hn']
  have h1 : ((-1 : ℂ)) ^ (w - n) * (-1) ^ n = 1 := by
    rw [← pow_add, Nat.sub_add_cancel hn', hw.neg_one_pow]
  have h2 : ((-1 : ℂ) ^ n) * (-1) ^ n = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
  linear_combination (w.choose n : ℂ) * moment f (w - n) (-1 / z) * (h1 - h2)

end QOU.Transcendental.Zeta.Haberland
