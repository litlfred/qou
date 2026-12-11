/-
  WHY THE WHITEHEAD SUM HAS NO POWER OF `N` IN FRONT — the exact half-product.

  For `N = 2M + 1`,

      ∏_{j=1}^{M} 2 sin(jπ/N) = √N            (`whiteheadDen_eq_sqrt`).

  Proof: the full product `∏_{j=1}^{N−1} 2 sin(jπ/N) = N`
  (`RootsOfUnityProduct.prod_two_sin_pi_div`, norms of `1 − ζ^j`) splits at
  `M` into two halves exchanged by `j ↦ N − j`, and `sin(π − θ) = sin θ`.

  In van der Veen's Whitehead-chain sum `P_M = Σ_k S_{M,k}`, the denominator of
  every term is exactly this product, so the term-log is
  `log S_{M,k} = 2·(s_{k+M} − s_k) − ½·log N` with no remainder.  In the
  Laplace evaluation the `−½·log N` cancels the `+½·log N` of the Gaussian width
  `√(N/2)`, which is why (numerically and formally)

      log P_M = 2NG/π − log 2 + π/(6N) + 17π³/(1440 N³) + O(N⁻⁴),

  with no `N^α` prefactor, unlike 4₁'s `N^{3/2}`.  The expansion is derived
  formally (Euler–Maclaurin + Laplace) in
  `docs/audits/2026-12-04-octahedral-error-jets-and-level-cuts.md`; only the
  exact half-product is proved here.

  Archimedean (ℝ).
-/
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.WhiteheadTermEqSqrtMulQbinomSq

/-!
# WhiteheadSharpConstant

Archimedean step: T2 whiteheadKashaev_eq_sqrt_mul_sum_qbinom_sq

The earlier statements of this file are a chain of modules under
`WhiteheadSharpConstant/`, one archimedean statement each (`qou-lean-rules` §7e).
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- The Whitehead-chain sum in `U_q(su₂)` form:
`P_M = √N · Σ_{k=0}^{M} [k+M choose M]_q²`, `N = 2M + 1`. -/
theorem whiteheadKashaev_eq_sqrt_mul_sum_qbinom_sq (M : ℕ) :
    whiteheadKashaev (2 * M + 1) M
      = Real.sqrt ((2 * M + 1 : ℕ) : ℝ)
        * ∑ k ∈ Finset.range (M + 1), whiteheadQBinom (2 * M + 1) M k ^ 2 := by
  unfold whiteheadKashaev
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => whiteheadTerm_eq_sqrt_mul_qbinom_sq M k

end QOU.Knot.FigureEightVolume
