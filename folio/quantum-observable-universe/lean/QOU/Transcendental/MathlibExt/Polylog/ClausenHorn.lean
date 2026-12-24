import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HornNNonneg

/-!
# The Clausen / Lobachevsky "horn" series

Lewin, *Polylogarithms and Associated Functions*, §4.2 (eqs. (4.24)–(4.28)) and §7.1:
for `0 < θ < 2π`

    Cl₂(θ) = θ − θ log θ + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n}),

and, with `Λ(θ) = Cl₂(2θ)/2`, for `0 < θ < π`

    Λ(θ) = θ − θ log(2θ) + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) π^{2n}).

The input is the **log-sinc power series** (Lewin (4.23)): for `|x| < π`

    log(sin x / x) = − Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n}).

## Route

1. *Log-sinc series.* Euler's sine product (`Real.tendsto_euler_sin_prod`) gives
   `sin x / x = Π_k (1 − x²/(k²π²))`; take logs, expand each
   `−log(1 − a) = Σ_n aⁿ/n`, and swap the double sum (all terms `≥ 0`,
   `summable_prod_of_nonneg`). The inner sum over `k` is `ζ(2n)`.
2. *Horn series.* The corpus proves `Cl₂'(θ) = −log(2 sin(θ/2))` on `(0, 2π)`
   (`QOU.Knot.hasDerivAt_Cl_2_series`). Since
   `−log(2 sin(θ/2)) = −log θ − log(sin(θ/2)/(θ/2))`, the right-hand side has the
   same derivative (termwise differentiation, `hasDerivAt_tsum_of_isPreconnected`,
   with the geometric bound `ζ(2n) ≤ ζ(2)`, `(θ/2π)^{2n}`). Both sides are `0` at
   `θ = 0` and continuous on `[0, θ]` (`θ log θ → 0`), so the mean value theorem
   identifies them.
3. *Two-sided bounds.* Every series term is `≥ 0` for `θ > 0`, so partial sums are
   lower bounds; the tail after `N` terms is at most a geometric series with ratio
   `(θ/2π)²`, giving a closed-form upper bound.

## Conventions

* `zetaR s = Σ_{k≥0} 1/k^s` (the `k = 0` term is `1/0 = 0` for `s ≠ 0`), the
  real Riemann zeta value at a natural number; `riemannZeta_natCast_eq_zetaR` and
  `zetaR_two_mul_eq_bernoulli` relate it to Mathlib's `riemannZeta` and to the
  rational Bernoulli form `ζ(2n) = (−1)^{n+1} B_{2n} (2π)^{2n} / (2 (2n)!)`.
* All series are indexed by `n : ℕ`; the `n = 0` term carries the factor `1/n = 1/0 = 0`
  in Lean, so it vanishes and the sums are the `n ≥ 1` sums of the literature.
* `log(sin x) − log x` is `QOU.Knot.FigureEightVolume.logSinc x`
  (`KashaevEndpointSplit.lean`); `hasSum_log_sin_sub_log` is stated in that
  unfolded form so it can be used there without importing this file's cone.

-- Ref: [lewin1981] Polylogarithms and Associated Functions, §4.2, §7.1

The other archimedean statements of this file are one per module in the `ClausenHorn/` chain; import `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.LobEqHorn` for all of them.

The earlier steps of this file are a chain of modules under `ClausenHorn/`, one
archimedean step each (issue #12834).

Archimedean step: T3 horn_partial_le_clausenTwo
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Lower bound.** For `0 < θ < 2π` and every `N`, the truncated horn series is a lower
bound: `θ − θ log θ + Σ_{n=1}^{N} ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n}) ≤ Cl₂(θ)`
(the sum is written over `n < N+1`; its `n = 0` term is `0`). -/
theorem horn_partial_le_clausenTwo {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) (N : ℕ) :
    θ - θ * Real.log θ +
        ∑ n ∈ Finset.range (N + 1),
          zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) ≤
      Clausen.clausenTwo θ := by
  have := sum_le_hasSum (Finset.range (N + 1)) (fun n _ => hornN_nonneg h0 n)
    (hasSum_clausenTwo_horn h0 h2)
  linarith

end Polylog.ClausenHorn
