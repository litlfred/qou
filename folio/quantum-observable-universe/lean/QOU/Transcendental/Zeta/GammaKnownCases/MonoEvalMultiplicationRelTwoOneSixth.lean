import QOU.Transcendental.Zeta.GammaKnownCases.SqrtPiNeZero

/-!
# `GammaKnownCases`, step 3 of 14: `monoEval_multiplicationRel_two_one_sixth`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 monoEval_multiplicationRel_two_one_sixth
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- Legendre duplication at `1/6`: `π^{−1/2} Γ(1/6) Γ(2/3) Γ(1/3)^{−1} = 2^{2/3}`. -/
theorem monoEval_multiplicationRel_two_one_sixth :
    monoEval (fun a : ℚ => Gamma (a : ℂ)) ((π : ℂ) ^ ((1 : ℂ) / 2))
      (multiplicationRel 2 (1 / 6)) = (2 : ℂ) ^ ((2 : ℂ) / 3) := by
  have hs : ((π : ℂ) ^ ((1 : ℂ) / 2)) ≠ 0 := by rw [sqrtPi_eq]; exact sqrtPi_ne_zero
  have hγ : ∀ a : ℚ, Admissible a → Gamma (a : ℂ) ≠ 0 := fun a ha =>
    gamma_ne_zero_of_admissible ha
  have A1 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 1 / 6 by norm_num))
  have A2 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 2 / 3 by norm_num))
  have A3 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 1 / 3 by norm_num))
  have A12 := IsAdmissible.add A1 A2
  have A123 := IsAdmissible.add A12 (IsAdmissible.neg A3)
  rw [multiplicationRel_two_one_sixth, sub_eq_add_neg, sub_eq_add_neg,
    monoEval_add hs hγ A123 (IsAdmissible.neg isAdmissible_sqrtPiBasis),
    monoEval_add hs hγ A12 (IsAdmissible.neg A3), monoEval_add hs hγ A1 A2,
    monoEval_neg, monoEval_neg, monoEval_gammaBasis, monoEval_gammaBasis,
    monoEval_gammaBasis, monoEval_sqrtPiBasis, sqrtPi_eq]
  have hdup := Complex.Gamma_mul_Gamma_add_half (1 / 6 : ℂ)
  have e1 : (1 / 6 : ℂ) + 1 / 2 = 2 / 3 := by norm_num
  have e2 : (2 : ℂ) * (1 / 6) = 1 / 3 := by norm_num
  have e3 : (1 : ℂ) - 1 / 3 = 2 / 3 := by norm_num
  rw [e1, e2, e3] at hdup
  have hG3 : Gamma (1 / 3 : ℂ) ≠ 0 := by
    have := gamma_ne_zero_of_admissible (admissible_of_pos (show (0 : ℚ) < 1 / 3 by norm_num))
    simpa using this
  push_cast
  rw [hdup]
  field_simp [sqrtPi_ne_zero]

end
end QOU.Transcendental.Zeta.GammaStandard
