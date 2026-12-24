import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffOneSq
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwist

/-!
# The coefficient of `h` in the square of the formal Casimir monodromy

`casimirCoeff_sq`: the coefficient of `h` in the square of the formal Casimir monodromy of `σ_j` is `4πi (x_ab x_ba + x_ba x_ab) S_j²`, with `a = j`, `b = j+1`.

Archimedean step: T3 `casimirCoeff_sq`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws PowerSeries

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem casimirCoeff_sq (hx : GLRelations x) (j : Fin m) : casimirCoeff hx j 0 * casimirCoeff hx j 1 + casimirCoeff hx j 1 * casimirCoeff hx j 0 =
    (4 * (Real.pi * Complex.I)) • (casimirK x j.castSucc j.succ * (titsEnd x j * titsEnd x j)) := by
  exact coeff_one_sq_sum (casimirBraided hx) j

end KZHolonomy
