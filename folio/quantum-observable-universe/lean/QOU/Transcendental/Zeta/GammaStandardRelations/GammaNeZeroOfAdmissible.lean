import QOU.Transcendental.Zeta.GammaStandardRelations.GammaMonomialValueEqMonoEval

/-!
# `GammaStandardRelations`, step 2 of 11: `gamma_ne_zero_of_admissible`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 gamma_ne_zero_of_admissible
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

theorem gamma_ne_zero_of_admissible {a : ℚ} (ha : Admissible a) : Gamma (a : ℂ) ≠ 0 := by
  apply Gamma_ne_zero; intro m hm
  exact ha m (by exact_mod_cast hm)

end
end QOU.Transcendental.Zeta.GammaStandard
