import QOU.Transcendental.Zeta.GammaStandardRelations.GammaMonomialValueTranslationRel

/-!
# `GammaStandardRelations`, step 7 of 11: `gammaMonomialValue_reflectionRel`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 gammaMonomialValue_reflectionRel
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- Reflection evaluates to `1/sin(πa)`. -/
theorem gammaMonomialValue_reflectionRel {a : ℚ} (ha : Admissible a) (h1 : Admissible (1 - a)) :
    gammaMonomialValue (reflectionRel a) = (sin (π * a))⁻¹ := by
  have hG := gamma_ne_zero_of_admissible ha
  have hG1 := gamma_ne_zero_of_admissible h1
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [gammaMonomialValue_eq_monoEval, monoEval_reflectionRel (γ := fun a : ℚ => Gamma (a : ℂ)) a hG hG1,
    sqrtPi_sq']
  push_cast
  rw [Gamma_mul_Gamma_one_sub]
  field_simp

end
end QOU.Transcendental.Zeta.GammaStandard
