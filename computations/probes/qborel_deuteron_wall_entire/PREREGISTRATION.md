# Preregistration: is the q-Borel transform of the deuteron-wall series entire, and does its q-Laplace sum exist?

Issue #12704. Beans `qou-hok7`, `qou-ix0x`. Written 2026-12-07 before any number below was computed.

## Object

`Z_n(q) = Σ_{λ ⊢ n} q^{n(λ') − n(λ)} Σ_{T ∈ SYT(λ)} q^{2 maj T}` (the transfer-operator
statistic of `deuteron_wall_qborel_resummation_probe.py`, `Z_n(1) = I(n)`, the involution
numbers). The deuteron-wall series is `f(x) = Σ_n a_n x^n` with `a_n = Z_n(q₀)/n` (the probe's
convention) or `a_n = Z_n(q₀)`. The q-Borel transform with divisor `q₀^{n²}` (bean `qou-hok7`,
correction of 2026-09-06) is `φ(ξ) = Σ_n b_n ξ^n`, `b_n = a_n / q₀^{n²}`. The theta q-Laplace
is `S(x) = Σ_{k∈ℤ} p_k φ(x q₀^{2k})`, `p_k = q₀^{−k²}/Θ`, `Θ = Σ_k q₀^{−k²}`, which carries
`q₀^{n²}` as its exact n-th moment.

## Claims to settle (proof or exact computation), with the outcome stated in advance

- **P1 (closed form of the minimum hook sum).** For every n,
  `H_min(n) = min_{λ⊢n} Σ_c h(c) = n + (m−1)m(m+1)/3 + m(n − T_m)`, with `T_m = m(m+1)/2` and
  `m` the largest integer with `T_m ≤ n` (fill the antidiagonals of the diagram greedily).
  Exact check against brute-force minimisation over partitions for n ≤ 30 and against the bean's
  formula `2n − 1 + Σ_{k≥2, T_k ≤ n−1}(n − T_k)` for n ≤ 2000. **Expected: all equal.**
- **P2 (degree).** `deg Z_n = n² − H_min(n)` and the top coefficient is a positive integer:
  proved from Stanley's q-hook-length formula; exact integer-polynomial check for n ≤ 14 against
  the transfer operator. **Expected: equal.**
- **P3 (entire).** For every real q > 1, `b_n ≤ I(n) q^{−H_min(n)}`, and
  `log I(n) − H_min(n) log q` falls faster than any multiple of n, so `φ` is **entire**. The
  2026-08-21 "Borel radius ≈ 0.955" is then a truncation artefact. **Expected: proved.**
- **P4 (infinite q-order).** `b_n ≥ q^{−H_min(n)}`, so `log M_φ(r) ≥ c (log r)³` for large r:
  `φ` is not of finite q-exponential order. **Expected: proved.**
- **P5 (no q-difference equation).** By the q-Borel intertwining
  (`B(x g)(ξ) = ξ B(g)(ξ/q²)`, `B(σ g) = σ B(g)`) and Ramis 1992 Thm 4.8 (an entire solution of
  a linear q-difference equation is a polynomial or has finite q-exponential order equal to a
  slope), f satisfies **no** linear q₀-difference equation with polynomial coefficients.
  **Expected: proved, conditional only on the cited theorem.**
- **P6 (the q-Laplace sum diverges).** All `b_n > 0` and `φ` is entire, so by Tonelli
  `S(x) = Σ_n b_n x^n q₀^{n²} = Σ_n a_n x^n = +∞` for every x > 0. **Expected: proved.**
  Exact certificate at the three couplings of the 2026-08-21 probe (`x = ℏ_q²`, `ℏ_q`, `ln q₀`,
  q₀ the proton pin as an Arb ball): the smallest n with the certified lower bound
  `q₀^{n² − H_min(n)} x^n / n ≥ 10⁶` lies in **[50, 62] for ℏ_q²** and in **[28, 38] for ℏ_q and
  ln q₀**. (A miss of these windows is recorded as a miss; it does not change P6.)
- **P7 (where the old radius came from).** With exact `Z_n(q₀)` (Arb balls), the root test
  `b_n^{1/n}` **decreases on 20 ≤ n ≤ 40** and falls **below 1/0.955 = 1.047 by n = 40**.

## What would change the plan

If P1 or P2 fails, stop and record it: the bean's degree formula would be wrong. If P7 misses,
record the miss; P3–P6 are proofs and do not depend on it.

## Rules

Exact only: integers, `fractions.Fraction`, python-flint `fmpz_poly`, and Arb balls with proved
radii. No float64, no mpmath sums, no Padé, no fit. Nothing is wired; no content block changes.
