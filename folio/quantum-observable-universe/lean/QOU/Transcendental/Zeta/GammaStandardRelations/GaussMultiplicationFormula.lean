import QOU.Transcendental.Zeta.GammaStandardRelations.GammaMonomialValueIntegerRel

/-!
# `GammaStandardRelations`, step 9 of 11: `gaussMultiplicationFormula`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 gaussMultiplicationFormula
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- **Gauss's multiplication formula** (Gauss 1812; e.g. Artin, *The Gamma Function*): for
`n ≥ 1`, `∏_{k<n} Γ(z + k/n) = (2π)^{(n−1)/2} n^{1/2 − nz} Γ(nz)`. Proved below as
`gaussMultiplicationFormula`. -/
def GaussMultiplicationFormula : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ z : ℂ,
    ∏ k ∈ Finset.range n, Gamma (z + k / n) =
      (2 * π) ^ (((n : ℂ) - 1) / 2) * (n : ℂ) ^ ((1 : ℂ) / 2 - n * z) * Gamma (n * z)

/-- Gauss's multiplication formula holds (proved in `GammaMultiplication`). -/
theorem gaussMultiplicationFormula : GaussMultiplicationFormula :=
  fun n hn z => GammaMultiplication.gauss_multiplication n hn z

end
end QOU.Transcendental.Zeta.GammaStandard
