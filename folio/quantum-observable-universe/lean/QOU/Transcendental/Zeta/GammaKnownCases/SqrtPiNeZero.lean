import QOU.Transcendental.Zeta.GammaKnownCases.SqrtPiEq

/-!
# `GammaKnownCases`, step 2 of 14: `sqrtPi_ne_zero`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T3 sqrtPi_ne_zero
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

theorem sqrtPi_ne_zero : ((√π : ℝ) : ℂ) ≠ 0 := by
  exact_mod_cast (Real.sqrt_pos.mpr Real.pi_pos).ne'

end
end QOU.Transcendental.Zeta.GammaStandard
