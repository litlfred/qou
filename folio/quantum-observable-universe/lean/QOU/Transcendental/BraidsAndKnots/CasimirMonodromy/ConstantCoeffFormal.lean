import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalHalfTurn

/-!
# At `h = 0` the formal monodromy is the braided lift

Archimedean step: T3 `BraidedResidues.constantCoeff_formalRep_σ` (the first iterated integral
is `1`).
-/

set_option autoImplicit false

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid PowerSeries

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  (D : BraidedResidues m A)

theorem constantCoeff_formalRep_σ (j : Fin m) :
    constantCoeff (D.formalRep (σ j) : A⟦X⟧) = D.S j := by
  rw [formalRep, Cocycle.rep_σ, formalHalfTurn_eq, Units.val_mul, map_mul]
  show constantCoeff (C (D.S j : A)) * constantCoeff (dysonSeries _ 1) = _
  rw [constantCoeff_C, ← coeff_zero_eq_constantCoeff_apply, dysonSeries, coeff_mk]
  exact mul_one _

end KZHolonomy.BraidedResidues
