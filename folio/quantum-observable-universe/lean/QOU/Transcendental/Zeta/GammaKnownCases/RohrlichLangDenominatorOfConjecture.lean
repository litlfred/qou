import QOU.Transcendental.Zeta.GammaKnownCases.GammaLikeSSq

/-!
# `GammaKnownCases`, step 6 of 14: `rohrlichLangDenominator_of_conjecture`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 rohrlichLangDenominator_of_conjecture
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-! ### Rohrlich–Lang with bounded denominators -/

/-- **Rohrlich–Lang for denominator `N`**: an admissible monomial in `π` and the `Γ(a)` with
`a ∈ (1/N)ℤ` whose value is algebraic lies in the saturation of the standard relations. -/
def RohrlichLangDenominator (N : ℕ) : Prop := RLDenominator gammaLike N

/-- The full conjecture implies every denominator instance. -/
theorem rohrlichLangDenominator_of_conjecture (h : RohrlichLangConjecture) (N : ℕ) :
    RohrlichLangDenominator N :=
  fun v hv _ halg => h v hv (by rw [gammaMonomialValue_eq_monoEval]; exact halg)

end
end QOU.Transcendental.Zeta.GammaStandard
