# Preregistration: F/Λ from a Jackson–Pagels–Stokar integral (draft, NOT runnable)

Written 2026-12-13, before any code for this test exists. Owner "1 2 3" (2026-12-13 17:20Z) asked for
steps 1–3 of CAL audit §12. This is step 3. Bean qou-jpyb.

## Status: blocked. Running it now would not be a test.

The pieces, each with its tier:

- **D1 (Reading).** f_π² is the Pagels–Stokar integral with `∫dk²` replaced by a Jackson integral
  on the lattice `k² = μ² p^{-j}`, `p = q₀⁻¹`, `j ∈ ℤ`.
- **Σ, the mass function.** No derived source exists. The corpus has no chiral gap equation
  (CAL audit §12). The literature's q-deformed gap equations are q-NJL models (nucl-th/9902026,
  nucl-th/9905041, nucl-th/0012091, nucl-th/0509089). They deform the fermion operator algebra,
  not the momentum integration, and they keep NJL's cutoff and coupling as fitted parameters. A
  q-difference Schwinger–Dyson equation for QCD was not found. The arXiv searches were
  "q-difference" + "Schwinger-Dyson", "Jackson integral" + "gap equation", "Schwinger-Dyson" +
  "quantum group", and "Pagels-Stokar" + "lattice".
- **I2 + H1 (one free integer n, CAL audit §12a).** The q-Mehler–Heine limit carries no length, so
  the ratio of the hard edge to the q-Bessel scale is `q₀^{±n}` with `n` free.

**Why it is not a test.** Consecutive values of `q₀^n` differ by 11 %. Any target value of F/Λ
therefore lies within about 5.5 % of some `q₀^n`, whatever the true dynamics. A scan over `n`
cannot fail at that resolution. Picking the best `n` would be a fit, which the no-fitting rule
forbids.

## What would make it runnable

All three must be written here, dated, before any code:

1. `n` fixed from corpus structure, with the theorem or ruling that fixes it. "It matches" is not a
   reason.
2. Σ(k²) from a derived equation (a q-difference gap equation), or an external ansatz labelled as
   one, with its single scale tied to `n` by item 1.
3. `n_f` (2 or 3 light flavours), from gap S2, and the scheme matching Λ_q → Λ_MS‾ (one-loop
   constant).

## Checks, once unblocked (fixed now)

- **L1:** F/Λ^{(n_f)} within the literature band. For n_f = 2 the comparison is Kneur–Neveu
  (arXiv:1108.3501), Λ^{(2)} ≈ 255 (−15, +40) MeV with the measured F. Lattice values are a second
  comparison. Score only, never tune.
- **L2:** the result is reported for `n − 1`, `n` and `n + 1` beside the chosen `n`, so the reader
  sees the 11 % granularity.

Nothing is tuned after a run.
