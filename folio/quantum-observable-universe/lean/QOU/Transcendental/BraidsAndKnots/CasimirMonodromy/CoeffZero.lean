import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffFormalRep

/-!
# The constant term of the formal monodromy

`coeff_zero_formalRep`: the constant term of the formal monodromy of `σ_j` is the lift `S_j`.

Archimedean step: T3 `coeff_zero_formalRep`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid PowerSeries

variable {m : ℕ}

theorem coeff_zero_formalRep {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] (D : BraidedResidues m A) (j : Fin m) :
    coeff 0 (D.formalRep (σ j) : A⟦X⟧) = D.S j := by rw [BraidedResidues.coeff_formalRep]; exact mul_one _

end KZHolonomy
