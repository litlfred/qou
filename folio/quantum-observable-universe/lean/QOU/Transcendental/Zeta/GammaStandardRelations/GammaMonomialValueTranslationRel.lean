import QOU.Transcendental.Zeta.GammaStandardRelations.SqrtPiSqPrime

/-!
# `GammaStandardRelations`, step 6 of 11: `gammaMonomialValue_translationRel`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 gammaMonomialValue_translationRel
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- Translation evaluates to `a`. -/
theorem gammaMonomialValue_translationRel {a : ℚ} (ha : Admissible a) :
    gammaMonomialValue (translationRel a) = a := by
  have ha0 : (a : ℂ) ≠ 0 := by
    intro h; exact ha 0 (by simpa using h)
  have hG := gamma_ne_zero_of_admissible ha
  have hG1 : Gamma ((a + 1 : ℚ) : ℂ) ≠ 0 := by
    push_cast; rw [Gamma_add_one _ ha0]; exact mul_ne_zero ha0 hG
  rw [gammaMonomialValue_eq_monoEval, monoEval_translationRel (γ := fun a : ℚ => Gamma (a : ℂ)) a hG1 hG]
  push_cast; rw [Gamma_add_one _ ha0]; field_simp

end
end QOU.Transcendental.Zeta.GammaStandard
