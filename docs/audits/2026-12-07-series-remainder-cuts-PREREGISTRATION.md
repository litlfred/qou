# Preregistration: exact remainders for three truncated-series families (bean qou-sdx9)

Written 2026-12-07, before any probe or proof in this branch is run. Bean `qou-sdx9`
(parent `qou-sdx0`, the non-exact compute strangler). Branch
`claude/series-remainder-cuts-2026-12-07`.

## Goal

A truncated series becomes a **located cut**: a rational partial sum plus an exact rational
remainder bound, so the output is an interval with proved endpoints, not a float. Three families
named in the bean's 2026-12-07 note.

## Literature (read first)

- J. Sondow, *Analytic continuation of Riemann's zeta function and values at negative integers via
  Euler's transformation of series*, Proc. AMS 120 (1994) 421–424, §3: the box-integral form of the
  forward differences of `(x + l)^{−s}` (on the Hasse branch as `SondowIdentity`).
- H. Hasse, *Ein Summierungsverfahren für die Riemannsche ζ-Reihe*, Math. Z. 32 (1930) 458–464:
  the globally convergent series `η(s) = Σ_n 2^{−n−1} Σ_{i≤n} (−1)^i C(n,i) (i+1)^{−s}`.
- D. V. Widder, *The Laplace Transform* (1941), Ch. IV: completely monotone sequences; the
  differences `(−1)^n Δ^n a_0` of a completely monotone sequence are nonnegative and
  nonincreasing in `n`.
- G. Gasper, M. Rahman, *Basic Hypergeometric Series*, 2nd ed. (2004), (1.3.16), (II.2): Euler's
  expansion of `(w; q)_∞` (already cited by `Core/QExpEulerStep.lean`).

## Fixed inputs

No measured value and no fitted constant enters. Inputs are a rational `s`, `q`, `w`, `ρ`, an
index `N`, and the summand of the series. Exact arithmetic (`fractions.Fraction`) only.

## Expected outcomes

1. **Hasse / Knopp series for `η(s)`, real `s > 0`.** Expected: every difference
   `D_n(s) = Σ_{i≤n} (−1)^i C(n,i) (i+1)^{−s}` is real, `0 ≤ D_{n+1}(s) ≤ D_n(s) ≤ 1`, so
   `η(s) − S_N(s) ∈ [0, 2^{−N} D_N(s)]`. This is geometric in `N`; the existing `C/(N+1)`
   rate (`HasseRate`) is valid for every complex `s` but needs `N ~ 10^{15}` for one part in
   `10^{15}`, so it is not a compute remainder. Proof route: Sondow's identity with a real,
   nonnegative box integral, then `D_{n+1}(x) = D_n(x) − D_n(x+1)`.
   For integer `s ≥ 1` the partial sums and `D_N` are rational, so the cut is a rational interval.
2. **Renewal and slot sums.** Expected: from `observation_renewal`, for `0 ≤ ρ < 1` and
   `|c_r| ≤ B`, `|obs(N+j) − obs(N)| ≤ ρ^N (1 − ρ^j) B ≤ ρ^N B`. From `slot_renewal`, with
   `|F(y)| ≤ K|y|` and `0 ≤ qi < 1`, `|slot(N+j) − slot(N)| ≤ |h| K |x| qi^{2N+1}/(1 − qi²)`.
3. **Euler q-exponential.** Already proved (`eulerStepAll`, rate `eRate`): with a halving index
   `N₀` (`q^{N₀}|w| ≤ (1−q)/2`), the tail after `n ≥ N₀` is at most `2·|c_n wⁿ|`. Only the
   Python side (computing `N₀` and the rate exactly) is new.

## What would refute it

- (1) A rational `s > 0` and `n` with `D_{n+1}(s) > D_n(s)` or `D_n(s) < 0` (checked exactly at
  integer `s`, and to 60 digits at non-integer `s`), or an `N` where `η(s)` (mpmath, check only)
  falls outside the cut.
- (2), (3) Any `N` where the exact cut misses the reference value computed to a far higher order.

## Deliverables

- Lean: the geometric Hasse cut for real `s > 0`; the renewal and slot tail bounds. No `sorry`,
  standard axioms only.
- Python: `qou_substrate.series_cuts` with exact cut helpers for the three families, each citing
  its Lean theorem; tests.
- Converted call sites where a truncation matches a family exactly; the
  `nonexact-compute-audit.py` baseline only drains.
