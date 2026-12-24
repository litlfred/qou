import QOU.Transcendental.QCalculus.PhiBProdLociDensity.NumFactorZerosCountable

/-!
# `PhiBProdLociDensity`, step 2 of 9: `denFactor_zeros_countable`

Split from `QOU.Transcendental.QCalculus.PhiBProdLociDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdLociDensity.lean`.

Archimedean step: T1 denFactor_zeros_countable
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdLociDensity

/-- Each denominator factor's zero set is countable. -/
theorem denFactor_zeros_countable (b : ℂ) (hb : b ≠ 0) (k : ℕ) :
    {z : ℂ | denFactor b z k = 0}.Countable := by
  have hb2 : b ^ 2 ≠ 0 := pow_ne_zero 2 hb
  have h2pi : (2 : ℂ) * (Real.pi : ℂ) ≠ 0 :=
    mul_ne_zero two_ne_zero (by exact_mod_cast Real.pi_ne_zero)
  refine (Set.countable_range (fun n : ℤ =>
    (((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)
      + (Real.pi : ℂ) * I / b ^ 2 * (2 * (k : ℂ) + 1)) * b) / (2 * (Real.pi : ℂ)))).mono ?_
  intro z hz
  simp only [Set.mem_setOf_eq, denFactor] at hz
  have hexp : Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * z / b) = -1 := by linear_combination hz
  rw [← Complex.exp_pi_mul_I, Complex.exp_eq_exp_iff_exists_int] at hexp
  obtain ⟨n, hn⟩ := hexp
  refine ⟨n, ?_⟩
  have hb2 : b ^ 2 ≠ 0 := pow_ne_zero 2 hb
  show (((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)
      + (Real.pi : ℂ) * I / b ^ 2 * (2 * (k : ℂ) + 1)) * b) / (2 * (Real.pi : ℂ)) = z
  field_simp [hb, hb2] at hn ⊢
  linear_combination -hn

end QOU.QBeta.PhiBProdLociDensity
