import QOU.Transcendental.Zeta.GammaRohrlichLang
import QOU.Core.GammaMonomialAlgebra
import QOU.Core.GammaMonomialReduction
import QOU.Core.GammaLikeEvaluation
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.FieldTheory.Minpoly.Field

/-!
# `GammaKnownCases`, step 1 of 14: `sqrtPi_eq`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T3 sqrtPi_eq
-/

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational Complex
open scoped Real

noncomputable section

/-! ### The archimedean step: `(Γ, π^{1/2})` is a Γ-like pair -/

theorem sqrtPi_eq : (π : ℂ) ^ ((1 : ℂ) / 2) = ((√π : ℝ) : ℂ) := by
  rw [Real.sqrt_eq_rpow, Complex.ofReal_cpow (le_of_lt Real.pi_pos)]; push_cast; ring_nf

end
end QOU.Transcendental.Zeta.GammaStandard
