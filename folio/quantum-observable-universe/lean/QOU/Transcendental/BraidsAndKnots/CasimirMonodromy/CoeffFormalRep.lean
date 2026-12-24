import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalHalfTurn
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.MonodromySigma

/-!
# The coefficients of the formal monodromy representation

`coeff_formalRep`: the coefficient of `hⁿ` in the formal monodromy of `σ_j` is the lift `S_j` times the `n`-th iterated integral of the connection along the half-turn.

Archimedean step: T3 `coeff_formalRep`
-/

set_option autoImplicit false

open Set

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid PowerSeries

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem coeff_formalRep (D : BraidedResidues m A) (j : Fin m) (n : ℕ) : coeff n (D.formalRep (σ j) : A⟦X⟧) =
    D.S j * dyson (fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t)) n 1 := by
  rw [formalRep, Cocycle.rep_σ, formalHalfTurn_eq, Units.val_mul]
  change coeff n (C (D.S j : A) * dysonSeries _ 1) = _
  rw [coeff_C_mul, dysonSeries, coeff_mk]

end KZHolonomy.BraidedResidues
