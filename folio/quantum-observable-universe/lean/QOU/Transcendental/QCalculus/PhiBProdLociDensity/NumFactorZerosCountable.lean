import QOU.Transcendental.QCalculus.PhiBProdUniquenessComplete
import QOU.Transcendental.QCalculus.PhiBProdDivisor
import QOU.Transcendental.MathlibExt.PeriodicDenseReal
import QOU.Transcendental.MathlibExt.PeriodicDenseReal.DensePrimaryPoleCompl
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# `PhiBProdLociDensity`, step 1 of 9: `numFactor_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T1 numFactor_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- Each numerator factor's zero set is countable (a discrete `ℤ`-lattice). -/
theorem numFactor_zeros_countable (b : ℂ) (hb : b ≠ 0) (k : ℕ) :
    {z : ℂ | numFactor b z k = 0}.Countable := by
  have h2pib : (2 : ℂ) * (Real.pi : ℂ) * b ≠ 0 :=
    mul_ne_zero (mul_ne_zero two_ne_zero (by exact_mod_cast Real.pi_ne_zero)) hb
  refine (Set.countable_range (fun n : ℤ =>
    ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)
      - (Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)) / (2 * (Real.pi : ℂ) * b))).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq, numFactor] at hz
  have hexp : Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * b * z) = -1 := by linear_combination hz
  rw [← Complex.exp_pi_mul_I, Complex.exp_eq_exp_iff_exists_int] at hexp
  obtain ⟨n, hn⟩ := hexp
  exact ⟨n, by rw [div_eq_iff h2pib]; linear_combination -hn⟩

end QOU.QBeta.PhiBProdLociDensity
