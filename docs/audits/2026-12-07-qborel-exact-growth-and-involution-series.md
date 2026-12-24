# q-Borel follow-ups: the exact-growth divisor has no positive Laplace kernel; the involution series G is not Habiro-convergent but is q-Borel–Laplace summable

Issue #12723 (follow-up to #12704, PR #12706). Beans `qou-hok7`, `qou-ix0x`. Preregistration:
[`computations/probes/qborel_open_items/PREREGISTRATION.md`](../../computations/probes/qborel_open_items/PREREGISTRATION.md).
Probe [`probe.py`](../../computations/probes/qborel_open_items/probe.py), witness
`qborel-open-items.witness.json` (integers, `fmpz_poly`, Arb balls, q₀ from
`qou_substrate.exact.q0_ball`). Diagnostic only; nothing is wired; no content block changes.

## Summary

| item | result |
|---|---|
| A, deuteron-wall series, divisor `q₀^{deg Z_n}` | positive real direction singular (proof); `t_n = q₀^{deg Z_n}` is **not** the moment sequence of any positive measure (order-3 Hankel determinant = −0.04853, certified). No positive-kernel Laplace transform exists for this divisor. |
| B, involution series `G(X) = Σ f_m X^m`, Habiro route | `f_m(−1) = 2^{⌊m/2⌋}` (proof), so `G(x)` does **not** converge in the Habiro ring for any `x ∈ ℤ[q^{±1}]` with `x(−1) ≠ 0`, including `ℏ_q` and `ℏ_q²`. |
| B, involution series, q-Borel–Laplace | `G` solves a q-difference equation; its q-Borel transform is meromorphic with poles on `±R Q^k` (Q = q₀^{1/2}, R = 0.3230914085196…); the theta q-Laplace sum at `X = ℏ_q` is **finite, real, solves G's equation**, and equals **1.12418675–1.12418716** as the summation spiral λ runs over one period: a q-Stokes spread of 3.6 × 10⁻⁷ (relative). |

Together with PR #12706: the deuteron-wall series has no q-Borel–Laplace sum at either divisor,
while the involution series has one, unique up to its q-Stokes ambiguity.

## Literature

- J.-P. Ramis 1992, AFST (6) 1, 53–94; L. Di Vizio, C. Zhang, *On q-summation and confluence*,
  Ann. Inst. Fourier 59 (2009), arXiv:0709.1610 (q-Borel §4.1, discrete theta q-Laplace Def. 4.12,
  singular directions Def. 4.6, Thm 4.7, Thm 4.14); J.-P. Ramis, C. Zhang, C. R. Math. 335 (2002);
  Ramis–Sauloy–Zhang, Astérisque 355 (2013). As in the #12706 audit.
- K. Habiro, *Cyclotomic completions of polynomial rings*, Publ. RIMS 40 (2004) 1127–1146: the
  ring `Ẑ[q] = lim ℤ[q]/((q;q)_n)`. A series `Σ t_m` converges there iff for every n the terms lie
  in `(q;q)_n ℤ[q]` for m large; in particular `t_m(ζ) = 0` for large m at every root of unity ζ
  of order ≤ n. (The criterion is the definition of the inverse-limit topology.)
- Stieltjes / Hamburger moment problem: a real sequence is the moment sequence of a positive
  measure on ℝ only if every Hankel matrix `(t_{i+j})` is positive semidefinite (Akhiezer, *The
  Classical Moment Problem*, 1965, Thm 2.1.1 for the Hamburger case).

## Item A: the divisor `q₀^{deg Z_n}`

`t_n = q₀^{n² − H_min(n)}` (PR #12706, P1–P2), `b_n = Z_n(q₀)/(n t_n) = e^{REV_n}/n`.

- **A1 (proof).** Coefficients of `Z_n` are non-negative with top coefficient ≥ 1, so
  `b_n ≥ 1/n`; the radius of `φ_t = Σ b_n ξ^n` is at most 1 and, all `b_n` being positive, the
  point ξ = radius is singular (Pringsheim). The positive real direction is singular.
- **A2 (exact, preregistered: decreasing).** `REV_n/n`: 0.7295 (n = 20), 0.7190, 0.7015, 0.6822,
  0.6659, 0.6457 (n = 45): decreasing, **pass**. `REV_n/√n` still rises (3.26 → 4.33) on this range,
  so this range cannot settle `REV_n = Θ(√n)`; the radius of `φ_t` is 1 exactly if `REV_n = o(n)`.
- **A3 (exact, preregistered: all positive) — miss.** `det(t_{i+j})_{0≤i,j<3} = −0.0485320 ± 3·10⁻⁸`
  (also negative at k = 4–7 and 10; shifted Hankel negative at k = 4, 5, 10). So `t_n` is not a
  moment sequence of any positive measure on ℝ, and no positive theta-type q-Laplace kernel
  reproduces this divisor. Scope (b) for positive kernels; a signed or complex kernel is not
  excluded, but it is not a q-Gevrey level and lies outside the cited theory.

## Item B: the involution series

`f_0 = f_1 = 1`, `f_{m+2} = f_{m+1} + [m+1]_q f_m` (the recurrence of
`QCalculus.QDifferenceConfluentObstruction.qlift_normalized_kernel_exists`), `f_m(1) = I(m)`.
Summing the recurrence gives the q-difference equation
`q X² G(qX)/(q − 1) = G(X)(1 − X + X²/(q − 1)) − 1`.

- **B1 (proof; exact check m ≤ 400).** At q = −1, `[k]_{−1}` is 1 for k odd and 0 for k even, so
  the recurrence becomes `f_{2j+2} = f_{2j+1} + f_{2j}`, `f_{2j+3} = f_{2j+2}`, whence
  `f_{2j} = f_{2j+1} = 2^j`. For `x ∈ ℤ[q^{±1}]` with `x(−1) ≠ 0` the terms `f_m x^m` never vanish
  at q = −1, so they never lie in `(q;q)_2 ℤ[q^{±1}]` and the series does not converge in `Ẑ[q]`.
  `ℏ_q(−1) = 2`, `ℏ_q²(−1) = 4`. The Habiro route of `qou-ix0x` therefore fails at its first gate
  for the substrate couplings.
- **B2 (exact, preregistered: no zero) — pass.** For N = 3..12, `f_m mod Φ_N` is nonzero for every
  m ≤ 400. So a coupling divisible by `1 + q` still fails at the first ζ_N, N ≤ 12, where it does
  not vanish (measured, not proved, for N ≥ 3).
- **B3 (proof; exact check) — pass.** With `Q = q^{1/2}` and `c_m = f_m Q^{−m(m−1)/2}`,
  `Q c_{m+2} = Q^{−m} c_{m+1} + (Q² − Q^{−2m}) c_m/(Q² − 1)`, so
  `φ_G(ξ) = Σ c_m ξ^m` satisfies
  `(Q − Q²ξ²/(Q² − 1)) φ_G(ξ) = Q + Qξ φ_G(ξ/Q) − ξ² φ_G(ξ/Q²)/(Q² − 1)`.
  Its radius is `R = ((Q² − 1)/Q)^{1/2} = 0.323091408519604…` (`c_m R^m → 0.030695`), it continues
  meromorphically to ℂ by the equation with poles only on `±R Q^k`, k ≥ 0, and the residue at
  ξ = R is nonzero (numerator 0.06467462316). This continuation is the "located cut" use of a
  q-difference equation that the bean scan proposed; it works here because `G`, unlike the
  deuteron-wall series, has such an equation.
- **B4 (exact) — threshold missed, dependence confirmed.** Discrete theta q-Laplace
  `S^{[λ]}(X) = Σ_k w_k φ_G(λXQ^k)`, `w_k = Q^{−k(k−1)/2}(λQ)^{−k}/θ(1/(λQ))`, which carries
  `Q^{m(m−1)/2}` as its exact m-th moment. At `X = ℏ_q` with `λX = R Q^{i/8}`, i = 1..7:
  `1.1241867514601, …, 1.1241871581625` (radii ≤ 4·10⁻¹⁴ as printed). Each solves G's equation
  (residuals contain 0 at 10⁻¹⁰⁷). The dependence on λ is certified nonzero; its relative size
  3.6177·10⁻⁷ is **below** the preregistered 10⁻⁶. The k-sum is truncated at |k| ≤ 220, where the
  weights are below 10⁻³⁰⁰; φ_G is bounded away from its poles for large ξ by the equation (the
  ξ² terms dominate), so the tail is below the working precision.

## What this settles, and what it does not

- **Settled.** No q-Borel–Laplace sum of the deuteron-wall series exists with a positive kernel,
  at the q-Gevrey divisor q₀^{n²} (#12706) or at the exact-growth divisor q₀^{deg Z_n} (here). The
  Habiro route for `G` fails at the substrate couplings. The q-Borel–Laplace route for `G` works and
  gives one number up to a q-Stokes spread of 3.6·10⁻⁷.
- **Not a binding prediction.** `G` has coefficients `f_m`, not the binding period `f_m/m`, and no
  energy scale. `1/m` is not q-holonomic, so the period itself has no q-difference equation; a
  q-holonomic substitute such as `f_m/[m]_q` would be a named choice for the owner. For orientation
  only, with the 2026-08-21 probe's reading `B = m_e·S`: 0.5745 MeV, 25.8 % of B_D. This is not a
  result.
