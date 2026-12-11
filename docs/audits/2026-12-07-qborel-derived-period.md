# No derived q-holonomic binding period: the derived period has no q-Borel–Laplace sum

Owner card tap 2026-12-07 06:46Z: *"Look for a derived period"* (over a named choice `f_m/[m]_q`
and stopping). Beans `qou-ix0x`, `qou-hok7`. Preregistration
[`computations/probes/qborel_derived_period/PREREGISTRATION.md`](../../computations/probes/qborel_derived_period/PREREGISTRATION.md),
probe [`probe.py`](../../computations/probes/qborel_derived_period/probe.py), witness
`qborel-derived-period.witness.json` (integers, `fmpz_poly`, Fraction). Follows #12706 and #12727.

## Answer

The corpus derives one binding period: `a_D^{(n)} = (1/n) Σ_{λ⊢n} dim_q(λ) = S^bal(n;q)/n`
(`prop:sw-classical-jet-exactness`, `binding-period-statistic-reading`). It is **not**
q-holonomic and has **no** q-Borel–Laplace sum. Every q-holonomic period in the corpus (the carrier
`f_n` with `f_{n+2} = f_{n+1} + [n+1]_q f_n`, summed in #12727; the bridge period `S(n)/[n]_q` of
`KeystoneBridgeC1Binding`) rests on a chosen q-lift of the involution recurrence, which the bridge
file itself calls "a fibre-natural definitional choice". So there is no derived period to sum, and
nothing was summed.

## Results (all as preregistered)

- **D1 (proof; exact check n ≤ 14).** `S^bal(n;q) = Z_n(q) q^{−n(n−1)/2}` is a palindromic Laurent
  polynomial with non-negative coefficients, top degree `n(n+1)/2 − H_min(n)` and top coefficient
  ≥ 1. With the level-1 divisor `q^{n(n−1)/2}`, `b_n = S^bal(n;q)/(n q^{n(n−1)/2}) ≤ I(n) q^{n − H_min(n)}`
  and `≥ q^{n − H_min(n)}/n`, so the #12706 argument applies verbatim (`n² ↦ n(n+1)/2`): the
  q-Borel transform is entire of infinite q-exponential order, the series
  `Σ a_D^{(n)}(q₀) x^n` solves no linear q₀-difference equation (Ramis 1992, Thm 4.8), and its theta
  q-Laplace sum is +∞ for every x > 0. This is a proof of the corpus's own observation
  (`binding-period-statistic-reading`, item 2) that "no fixed-depth q-difference projection closes".
- **D2 (exact).** `S^bal(n;q)/f_n(q)` is not a monomial for any 3 ≤ n ≤ 14 (e.g. `S^bal(3) = q + 2 + q^{−1}`,
  `f_3 = q + 3`). The q-holonomic carrier is a different q-lift of `I(n)`, equal to it only at q = 1.
- **D3 (exact).** No recurrence `γ S(n+2) = α(qⁿ) S(n+1) + β(qⁿ) S(n)` with α, β of degree ≤ 2 in qⁿ
  over ℚ(q): the 13 × 7 linear system has full rank 7 at q = 2 and at q = 3. (A polynomial solution
  normalised to content 1 would survive specialisation, so full rank at one q excludes it.)

## Literature

Ramis 1992 and Di Vizio–Zhang 2009 as in the #12706 audit. For the statistic: by RSK, involutions
correspond to standard tableaux, and `Σ_T q^{maj T}` is Stanley's q-hook-length formula (EC2,
Cor. 7.21.5). Littlewood's identity `Σ_λ s_λ = Π_i (1 − x_i)^{−1} Π_{i<j} (1 − x_i x_j)^{−1}`
(Macdonald, *Symmetric Functions and Hall Polynomials*, Ch. I §5) gives the maj-only version an
infinite-product generating function; it is not used here. For `S^bal` itself, D1 is the proof and
D3 the exact check.

## What remains

Only a named choice can produce a q-holonomic binding period. The two on the table are the carrier
`f_n` with period `f_n/[n]_q` (the bridge's choice), or `f_n/n` (1/n derived, numerator chosen;
its q-Borel transform is `∫ φ_G(t)/t dt`, which has logarithmic singularities, so its lateral sums
are complex). Either needs the owner's ruling.
