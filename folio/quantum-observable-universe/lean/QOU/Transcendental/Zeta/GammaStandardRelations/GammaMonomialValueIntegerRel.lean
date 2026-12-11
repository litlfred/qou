import QOU.Transcendental.Zeta.GammaStandardRelations.GammaMonomialValueReflectionRel

/-!
# `GammaStandardRelations`, step 8 of 11: `gammaMonomialValue_integerRel`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 gammaMonomialValue_integerRel
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- `Γ(n+1) = n!`. -/
theorem gammaMonomialValue_integerRel (n : ℕ) :
    gammaMonomialValue (integerRel n) = n.factorial := by
  rw [gammaMonomialValue_eq_monoEval, monoEval_integerRel (γ := fun a : ℚ => Gamma (a : ℂ))]
  push_cast; rw [← Gamma_nat_eq_factorial]

end
end QOU.Transcendental.Zeta.GammaStandard
