import QOU.Transcendental.Zeta.GammaStandardRelations.IsAlgebraicSinPiRat

/-!
# `GammaStandardRelations`, step 5 of 11: `sqrtPi_sq'`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 sqrtPi_sq'
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

theorem sqrtPi_sq' : ((π : ℂ) ^ ((1 : ℂ) / 2)) ^ 2 = (π : ℂ) := by
  rw [one_div]; exact_mod_cast Complex.cpow_ofNat_inv_pow (π : ℂ) 2

end
end QOU.Transcendental.Zeta.GammaStandard
