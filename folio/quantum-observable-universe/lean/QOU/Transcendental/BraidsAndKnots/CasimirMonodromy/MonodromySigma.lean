import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RepZero
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep

/-!
# The generators of the monodromy representation

`monodromyRep_σ`: the monodromy of `σ_j` is the lift `S_j` times the transport of the KZ equation along the half-turn.

Archimedean step: T3 `BraidedResidues.monodromyRep_σ`
-/

set_option autoImplicit false

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem monodromyRep_σ (D : BraidedResidues m A) (κ : ℂ) (j : Fin m) :
    (D.monodromyRep κ (σ j) : A) = D.S j * genFundOf D.fourT κ j 1 := by
  rw [monodromyRep, Cocycle.rep_σ, Units.val_mul, D.halfTurn_eq κ j (genFundOf_spec D.fourT κ j)]

end KZHolonomy.BraidedResidues
