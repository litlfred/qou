import QOU.Transcendental.Zeta.GammaStandardRelations.GaussMultiplicationFormula

/-!
# `GammaStandardRelations`, step 10 of 11: `gammaMonomialValue_multiplicationRel`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T3 gammaMonomialValue_multiplicationRel
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- The multiplication relation evaluates to `2^{(n−1)/2} n^{1/2 − na}`. -/
theorem gammaMonomialValue_multiplicationRel {n : ℕ} (hn : 1 ≤ n) {a : ℚ}
    (ha : Admissible (n * a)) (hk : ∀ k < n, Admissible (a + k / n)) :
    gammaMonomialValue (multiplicationRel n a) =
      (2 : ℂ) ^ (((n : ℂ) - 1) / 2) * (n : ℂ) ^ ((1 : ℂ) / 2 - n * a) := by
  have hG := gamma_ne_zero_of_admissible ha
  have hGk : ∀ k < n, Gamma (((a + k / n : ℚ)) : ℂ) ≠ 0 := fun k h =>
    gamma_ne_zero_of_admissible (hk k h)
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [gammaMonomialValue_eq_monoEval,
    monoEval_multiplicationRel (γ := fun a : ℚ => Gamma (a : ℂ)) n a hGk hG]
  have hgm := GammaMultiplication.gauss_multiplication n hn (a : ℂ)
  push_cast at hgm ⊢
  have hG' : Gamma ((n : ℂ) * a) ≠ 0 := by exact_mod_cast hG
  rw [hgm, show (2 * π : ℂ) = ((2 : ℝ) : ℂ) * (π : ℂ) by push_cast; rfl,
    mul_cpow_ofReal_nonneg (by norm_num) Real.pi_pos.le]
  have hs : ((π : ℂ) ^ ((1 : ℂ) / 2)) ≠ 0 := by
    rw [Ne, cpow_eq_zero_iff]; exact fun h => hpi h.1
  have hpw : (π : ℂ) ^ (((n : ℂ) - 1) / 2) ≠ 0 := by
    rw [Ne, cpow_eq_zero_iff]; exact fun h => hpi h.1
  have hz : ((π : ℂ) ^ ((1 : ℂ) / 2)) ^ (-((n : ℤ) - 1)) = ((π : ℂ) ^ (((n : ℂ) - 1) / 2))⁻¹ := by
    rw [← cpow_neg, cpow_def_of_ne_zero hpi, ← Complex.exp_int_mul, cpow_def_of_ne_zero hpi]
    congr 1; push_cast; ring
  rw [hz]
  field_simp
  push_cast
  ring

end
end QOU.Transcendental.Zeta.GammaStandard
