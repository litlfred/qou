import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ScaledCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffZero

/-!
# The constant term of a monodromy

* **`scaledCoeff_zero`**: the constant term of the monodromy of `σ_j` is the lift `S_j` of the exchange of `j` and `j+1`, for every scale of the coupling.

*Proof.* `coeff_zero_formalRep`, and the zeroth power of the scale is `1`. ∎

Archimedean step: T3 `scaledCoeff_zero`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.KZ.AssociatorLaws PowerSeries

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

theorem scaledCoeff_zero {m : ℕ} {ι : Type} [Fintype ι] (D : BraidedResidues m (Module.End ℂ (ι → ℂ))) (s : ℂ) (j : Fin m) : scaledCoeff D s j 0 = D.S j := by
  rw [scaledCoeff, pow_zero, one_smul]; exact coeff_zero_formalRep D j

end KZHolonomy
