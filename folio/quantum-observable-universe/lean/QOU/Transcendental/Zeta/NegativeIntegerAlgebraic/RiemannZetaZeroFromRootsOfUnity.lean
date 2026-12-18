import QOU.Transcendental.Zeta.NegativeIntegerAlgebraic.RiemannZetaNegNatEqConstTermComplex
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import MathlibExt.NegativePolylogRational

/-!
# `NegativeIntegerAlgebraic`, step 3 of 4: `riemannZeta_zero_from_roots_of_unity`

Split from `QOU.Transcendental.Zeta.NegativeIntegerAlgebraic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `NegativeIntegerAlgebraic.lean`, which holds step 1.

Archimedean step: T2 riemannZeta_zero_from_roots_of_unity
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
open PowerSeries NegativePolylog

/-- **`ζ(0)` from roots of unity.** For any `N > 0` and primitive `N`-th root of unity `ζ ∈ ℂ`,
`(N − 1) · riemannZeta 0 = Σ_{a=1}^{N−1} ζ^a/(1 − ζ^a)`, a finite sum of values of the rational
function `Li_0(z) = z/(1 − z)`. -/
theorem riemannZeta_zero_from_roots_of_unity (N : ℕ) (ζ : ℂ) (hN : 0 < N)
    (hζ : IsPrimitiveRoot ζ N) :
    ((N : ℂ) - 1) * riemannZeta 0 = ∑ a ∈ Finset.Ico 1 N, negPolylogValue ℂ 0 (ζ ^ a) := by
  rw [distributionRelation_zero ℂ N ζ hN hζ, riemannZeta_zero]
  simp

end QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
