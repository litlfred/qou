import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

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

Archimedean step: T3 whiteheadDen_sq

The other archimedean statements of this file are one per module in the `WhiteheadSharpConstant/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.WhiteheadKashaevEqSqrtMulSumQbinomSq` for all of them.
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The half-product squares to `N`.** For `N = 2M + 1`,
`(∏_{j=1}^{M} 2 sin(jπ/N))² = N`. -/
theorem whiteheadDen_sq (M : ℕ) :
    whiteheadDen (2 * M + 1) M ^ 2 = ((2 * M + 1 : ℕ) : ℝ) := by
  set N := 2 * M + 1 with hNdef
  have hN : N ≠ 0 := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hfull := MathlibExt.prod_two_sin_pi_div N hN
  have hsplit := Finset.prod_Ico_consecutive
    (fun j : ℕ => 2 * Real.sin ((j : ℝ) * Real.pi / N)) (show 1 ≤ M + 1 by omega)
    (show M + 1 ≤ N by omega)
  have hlow : ∏ j ∈ Finset.Ico 1 (M + 1), (2 * Real.sin ((j : ℝ) * Real.pi / N))
      = whiteheadDen N M := by
    unfold whiteheadDen
    rw [show Finset.Ico 1 (M + 1) = Finset.Icc 1 M from rfl]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [mul_div_assoc]
  have hhigh : ∏ j ∈ Finset.Ico (M + 1) N, (2 * Real.sin ((j : ℝ) * Real.pi / N))
      = whiteheadDen N M := by
    rw [← hlow]
    refine Finset.prod_nbij' (fun j => N - j) (fun j => N - j) ?_ ?_ ?_ ?_ ?_
    · intro j hj; simp only [Finset.mem_Ico] at hj ⊢; omega
    · intro j hj; simp only [Finset.mem_Ico] at hj ⊢; omega
    · intro j hj; simp only [Finset.mem_Ico] at hj; (try dsimp only); omega
    · intro j hj; simp only [Finset.mem_Ico] at hj; (try dsimp only); omega
    · intro j hj
      simp only [Finset.mem_Ico] at hj
      have hcast : ((N - j : ℕ) : ℝ) = (N : ℝ) - j := by
        rw [Nat.cast_sub (by omega)]
      rw [hcast]
      have harg : ((N : ℝ) - j) * Real.pi / N = Real.pi - (j : ℝ) * Real.pi / N := by
        field_simp
      rw [harg, Real.sin_pi_sub]
  rw [hlow, hhigh] at hsplit
  rw [sq, hsplit, hfull]

/-! ## The `U_q(su₂)` form: each term is `√N` times a squared quantum binomial -/

/-- The quantum binomial `[k+M choose M]_q` at `q = e^{iπ/N}`, written with the
balanced quantum integers `[j] = sin(jπ/N)/sin(π/N)`; the common factor
`2 sin(π/N)` cancels in the ratio, leaving
`∏_{j=k+1}^{k+M} 2 sin(jπ/N) / ∏_{j=1}^{M} 2 sin(jπ/N)`. -/
noncomputable def whiteheadQBinom (N M k : ℕ) : ℝ :=
  (∏ j ∈ Finset.Icc (k + 1) (k + M), (2 * Real.sin ((j : ℝ) * (π / N))))
    / whiteheadDen N M

end QOU.Knot.FigureEightVolume
