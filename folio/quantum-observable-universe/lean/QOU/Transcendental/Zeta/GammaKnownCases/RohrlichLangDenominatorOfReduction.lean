import QOU.Transcendental.Zeta.GammaKnownCases.RohrlichLangDenominatorOfConjecture

/-!
# `GammaKnownCases`, step 7 of 14: `rohrlichLangDenominator_of_reduction`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T3 rohrlichLangDenominator_of_reduction
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- The reduction step: `RohrlichLangDenominator N` from a single `Γ(g)` independent of `π` to
which all `Γ(k/N)`, `1 ≤ k ≤ N`, reduce. -/
theorem rohrlichLangDenominator_of_reduction {g : ℚ} (hg : 0 < g) {N : ℕ} (hN : 0 < N)
    (hind : AlgebraicIndependent ℚ ![(π : ℂ), Gamma (g : ℂ)])
    (hunit : ∀ k : ℤ, 0 < k → k ≤ N → gammaBasis (k / N) ∈ reducibleTo (goodRel gammaLike) g) :
    RohrlichLangDenominator N := by
  refine rlDenominator_of_reduction hg hN ?_ hunit
  have : (![gammaLike.s ^ 2, gammaLike.γ g] : Fin 2 → ℂ) = ![(π : ℂ), Gamma (g : ℂ)] := by
    rw [gammaLike_s_sq]; rfl
  rw [this]; exact hind

end
end QOU.Transcendental.Zeta.GammaStandard
