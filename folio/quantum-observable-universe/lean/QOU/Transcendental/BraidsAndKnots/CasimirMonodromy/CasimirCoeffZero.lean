import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffZero
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwist

/-!
# The constant term of the formal Casimir monodromy

`casimirCoeff_zero`: the constant term of the formal Casimir monodromy of `σ_j` is the Tits lift `S_j`.

Archimedean step: T3 `casimirCoeff_zero`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws PowerSeries

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem casimirCoeff_zero (hx : GLRelations x) (j : Fin m) : casimirCoeff hx j 0 = titsEnd x j :=
  coeff_zero_formalRep (casimirBraided hx) j

end KZHolonomy
