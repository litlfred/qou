import QOU.Transcendental.Zeta.NegativeIntegerAlgebraic.RiemannZetaZeroFromRootsOfUnity
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import MathlibExt.NegativePolylogRational

/-!
# `NegativeIntegerAlgebraic`, step 4 of 4: `riemannZeta_neg_nat_from_roots_of_unity`

Split from `QOU.Transcendental.Zeta.NegativeIntegerAlgebraic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `NegativeIntegerAlgebraic.lean`, which holds step 1.

Archimedean step: T2 riemannZeta_neg_nat_from_roots_of_unity
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
open PowerSeries NegativePolylog

/-- **`ζ(−k)` from roots of unity, every `k`.** For any `N > 0` and primitive `N`-th root of unity
`ζ ∈ ℂ`, `(N^{k+1} − 1) · riemannZeta (−k) = Σ_{a=1}^{N−1} Li_{−k}(ζ^a)`, a finite sum of values
of the rational function `Li_{−k}(z) = z A_k(z)/(1 − z)^{k+1}`. The proof is the Bost–Connes
orthogonality (`distributionRelation`); no analytic continuation enters on the right. -/
theorem riemannZeta_neg_nat_from_roots_of_unity (k N : ℕ) (ζ : ℂ) (hN : 0 < N)
    (hζ : IsPrimitiveRoot ζ N) :
    ((N : ℂ) ^ (k + 1) - 1) * riemannZeta (-k) =
      ∑ a ∈ Finset.Ico 1 N, negPolylogValue ℂ k (ζ ^ a) := by
  rw [distributionRelation ℂ k N ζ hN hζ, riemannZeta_neg_nat_eq_bernoulli]

end QOU.Transcendental.Zeta.NegativeIntegerAlgebraic
