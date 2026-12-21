# Preregistration: the q-beta single-x tower test on the current braid word (2026-12-20)

Written and committed before the probe below exists or runs. Owner card, 2026-12-20 (21:05Z):
"Preregistered re-test first", on the question "How should the q-beta (2,1) harness follow the
restated formula?".

## Background

PR #16461 restated the (2,1) character difference `χ_(2,1)(β_n − β_p)` for the canonical
alternating-core words (word ruling 2026-09-05). Its bar-odd `sinh(kη)` coefficients changed from
`{1: 1/2, 3: −1/2}` (grouped word) to `{1: 10, 3: −17/2, 5: 6, 7: −7/2, 9: 1}`. The (3) and (1,1,1)
coefficients `{3: −1/4, 5: −1/4}` are unchanged, because both are one-dimensional and depend only on
the exponent sum.

The §4a test (`docs/audits/2026-06-13-reeb-phase-qbessel-identification.md`, run in
`computations/qbeta/qbeta_reeb_tower_jacobi_anger_physical_weight.py`) asks whether the physical
Wenzl-weighted tower `W_k(q₀) = Σ_λ y_λ(q₀)·coeff_{λ,k}` is a Jacobi–Anger row `W_k ∝ J_k(x)` at a
single `x`. On the grouped word its over-determination residual was 6.84 % (it never met its own
1 % gate). On the current word, with the same three orders, the proton-anchor residual is already
known to be 255.57 % (`bn-minus-bp-brane-tower-parity` witness). This re-test asks whether that is the
end, or whether a reading that uses the whole current-word tower fits.

## Fixed inputs

- Bar-odd coefficients: exactly the table above, recomputed in the probe from
  `atom_canonical_crossings` and `chi_lambda_symbolic` and asserted equal to it.
- Weights: `y_λ(q)` from `wedderburn_jones_markov.y_lambda_at(3, q)` (convention D).
- Anchors: `q_at()` (proton pin) and `q_muon_at()` (muon pin, CODATA 2022). No other `q`.
- Orders: `k ∈ {1, 3, 5, 7, 9}`. `x` is solved from `W_3/W_1` only; `W_5/W_1`, `W_7/W_1` and `W_9/W_1`
  are predictions. Nothing else is solved for and nothing is fitted.

## Readings (the complete list; no other is tried)

- **R1, classical Jacobi–Anger.** `W_k / W_1 = J_k(x) / J_1(x)`, with `J` the Bessel function.
- **R2, Hahn–Exton q-Bessel.** The same with `J_k(x; p)` in the Gasper–Rahman normalisation quoted in
  the audit §2, at base `p = q₀⁻²` (so `|p| < 1`, the base of `U_q(sl₂)` with `q₀ = e^η`). The base is
  fixed here; no other base is tried.

For each reading the root `x` is the smallest positive real root of the `W_3/W_1` equation. If there
is none, the reading fails at that anchor.

## Predictions

- **P1.** R1 fails: at each anchor some over-determined residual is at least 1 %.
- **P2.** R2 fails in the same way.
- **P3.** `W_1, …, W_9` alternate in sign at both anchors, as the (2,1) coefficients do; a classical
  Jacobi–Anger row at small `x` has `|J_{k+2}/J_k|` falling like `x²/(4(k+1)(k+2))`, which the
  slowly falling magnitudes 10, 17/2, 6, 7/2, 1 do not.

## Pass rule and what would count against

A reading **passes** only if, at both anchors, every over-determined residual
`|pred − actual| / |actual|` is below 1 % and the two roots `x` differ by less than 1 % (no
per-anchor refit). This is the harness's own 1 % gate, extended to the new orders. A pass of R1 or
R2 would contradict P1 or P2.

## What follows from each outcome

- Both fail: the single-x q-Bessel reading of the bar-odd tower is refuted on the current word.
  The q-beta harness files are then migrated to the current word with the failure recorded, after an
  owner card.
- Either passes: reported as a candidate identification only. Nothing is wired, `c_3` stays
  calibration-anchored, and no paper content changes without an owner card.

## What this does not test

It does not test other generating functions (for example modified Bessel `I_k` or the little
q-Jacobi polynomials), other bases, or levels `n > 3`. It does not touch any mass row.

## Literature

- L.L. Vaksman, L.I. Korogodsky, Soviet Math. Dokl. 39 (1989) 173–177: E_q(2) matrix coefficients are
  q-Bessel functions.
- H.T. Koelink, Duke Math. J. 76 (1994) 483–508, doi:10.1215/S0012-7094-94-07617-0: the Hahn–Exton
  q-Bessel function as the matrix coefficient of the quantum group of plane motions.
- H.T. Koelink, R.F. Swarttouw, J. Math. Anal. Appl. 186 (1994) 690–710,
  doi:10.1006/jmaa.1994.1330: zeros and q-Lommel polynomials.
- G. Gasper, M. Rahman, Basic Hypergeometric Series, 2nd ed., CUP 2004,
  doi:10.1017/CBO9780511526251: the normalisation used in R2.
- G.N. Watson, A Treatise on the Theory of Bessel Functions, 2nd ed., CUP 1944, §2.22: the
  Jacobi–Anger expansion and the small-argument ratio `J_{k+2}/J_k` used in P3.
