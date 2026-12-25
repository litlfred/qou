import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ScaledCoeff

/-!
# The coefficients of the Casimir monodromy

* **`scaledCoeff_casimir`**: for the coupling `h` the coefficients `scaledCoeff` of the Casimir connection are the coefficients `casimirCoeff`.

*Proof.* The scale is `1`. ∎

Archimedean step: T3 `scaledCoeff_casimir`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.BraidsAndKnots.CasimirFlatness

theorem scaledCoeff_casimir {m : ℕ} {ι : Type} [Fintype ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x) (j : Fin m) :
    scaledCoeff (casimirEnd hx) 1 j = casimirCoeff hx j := funext fun i => by
  rw [scaledCoeff, one_pow, one_smul]; rfl

end KZHolonomy
