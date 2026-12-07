# Preregistration: is there a derived q-holonomic binding period?

Owner card tap 2026-12-07 06:46Z: "Look for a derived period" (over "Yes, as a named choice" for
`f_m/[m]_q` and "Stop here"). Beans `qou-ix0x`, `qou-hok7`. Follows PRs #12706 and #12727.
Written before any computation below.

## Corpus finding (read, not computed)

The derived binding period is `a_D^{(n)} = (1/n) Σ_{λ⊢n} dim_q(λ) = S^bal(n;q)/n`
(`prop:sw-classical-jet-exactness`, `binding-period-statistic-reading`), with
`S^bal(n;q) = Z_n(q) q^{−n(n−1)/2}`, the statistic `2 maj + content` on involutions. The
q-holonomic carrier `f_n` (`f_{n+2} = f_{n+1} + [n+1]_q f_n`, used in #12727 and in
`KeystoneBridgeC1Binding`) is a q-lift of the involution recurrence; the bridge file calls its
period `S(n)/[n]_q` "a fibre-natural definitional choice".

## Claims (outcome stated in advance)

- **D1 (proof + exact check).** `deg S^bal(n) = n(n+1)/2 − H_min(n)` with non-negative integer
  coefficients and top coefficient ≥ 1 (checked n ≤ 14). Hence the level-1 q-Borel transform of
  `Σ a_D^{(n)}(q₀) x^n` (divisor `q₀^{n(n−1)/2}`) is entire of infinite q-exponential order, the
  series solves no linear q₀-difference equation (Ramis 1992 Thm 4.8), and its theta q-Laplace
  sum is +∞ for every x > 0. **Expected: proved** (the #12706 argument with `n² ↦ n(n+1)/2`).
- **D2 (exact).** The derived numerator is not the q-holonomic carrier: for 3 ≤ n ≤ 14,
  `S^bal(n;q)/f_n(q)` is **not a monomial** `c·q^k`. **Expected: not a monomial for every such n.**
- **D3 (exact).** `S^bal(n;q)` satisfies **no** recurrence
  `S(n+2) = α(q^n) S(n+1) + β(q^n) S(n)` with α, β of degree ≤ 2 in `q^n` over ℚ(q), tested by
  exact linear algebra on n ≤ 14. **Expected: no such recurrence.**

If D1–D3 hold as expected, the answer is: the derived period is not q-holonomic and has no
q-Borel–Laplace sum, and every q-holonomic period in the corpus rests on a chosen q-lift. Nothing is
summed in that case.
