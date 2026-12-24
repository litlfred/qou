import QOU.Transcendental.QCalculus.PhiBProdLociDensity.PrimaryPrefactorZerosCountable

/-!
# `PhiBProdLociDensity`, step 8 of 9: `dualPrefactor_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T1 dualPrefactor_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- The dual quasi-period prefactor's zero set is countable. -/
theorem dualPrefactor_zeros_countable (b : ℂ) (hb : b ≠ 0) :
    {z : ℂ | (1 : ℂ)
      + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) = 0}.Countable := by
  have hπ : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h2pi : (2 : ℂ) * (Real.pi : ℂ) ≠ 0 := by simp [hπ]
  refine (Set.countable_range (fun n : ℤ =>
    ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)) * b
      / (2 * (Real.pi : ℂ)) - I / (2 * b))).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq] at hz
  have hexp : Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) = -1 := by
    linear_combination hz
  rw [← Complex.exp_pi_mul_I, Complex.exp_eq_exp_iff_exists_int] at hexp
  obtain ⟨n, hn⟩ := hexp
  refine ⟨n, ?_⟩
  show ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)) * b
      / (2 * (Real.pi : ℂ)) - I / (2 * b) = z
  rw [div_eq_iff hb] at hn
  have hz2 : z + I / (2 * b)
      = ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)) * b / (2 * (Real.pi : ℂ)) := by
    rw [eq_div_iff h2pi]; linear_combination hn
  rw [← hz2]; ring

end QOU.QBeta.PhiBProdLociDensity
