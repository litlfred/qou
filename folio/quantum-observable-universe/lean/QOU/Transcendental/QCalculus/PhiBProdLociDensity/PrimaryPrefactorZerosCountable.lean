import QOU.Transcendental.QCalculus.PhiBProdLociDensity.PhiBProdShiftZerosCountable

/-!
# `PhiBProdLociDensity`, step 7 of 9: `primaryPrefactor_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T1 primaryPrefactor_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- The primary quasi-period prefactor's zero set is countable. -/
theorem primaryPrefactor_zeros_countable (b : ℂ) (hb : b ≠ 0) :
    {z : ℂ | (1 : ℂ) + Complex.exp (I * (Real.pi : ℂ) * b ^ 2)
      * Complex.exp (2 * (Real.pi : ℂ) * b * z) = 0}.Countable := by
  have h2pib : (2 : ℂ) * (Real.pi : ℂ) * b ≠ 0 :=
    mul_ne_zero (mul_ne_zero two_ne_zero (by exact_mod_cast Real.pi_ne_zero)) hb
  refine (Set.countable_range (fun n : ℤ =>
    ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I) - I * (Real.pi : ℂ) * b ^ 2)
      / (2 * (Real.pi : ℂ) * b))).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq] at hz
  have hexp : Complex.exp (I * (Real.pi : ℂ) * b ^ 2)
      * Complex.exp (2 * (Real.pi : ℂ) * b * z) = -1 := by linear_combination hz
  rw [← Complex.exp_add, ← Complex.exp_pi_mul_I, Complex.exp_eq_exp_iff_exists_int] at hexp
  obtain ⟨n, hn⟩ := hexp
  exact ⟨n, by rw [div_eq_iff h2pib]; linear_combination -hn⟩

end QOU.QBeta.PhiBProdLociDensity
