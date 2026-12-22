# C1's third singular site x = q⁻²: apparent for |q| < 1, not apparent at the sampled q > 1 (bean qou-qbe9x)

**Date:** 2026-12-22. **Preregistration:** [`2026-12-22-c1-third-site-apparent-PREREGISTRATION.md`](2026-12-22-c1-third-site-apparent-PREREGISTRATION.md)
(committed first, 8297266920). **Probe:** [`computations/probes/c1_third_site_apparent_probe.py`](../../computations/probes/c1_third_site_apparent_probe.py)
→ `c1-third-site-apparent.witness.json` (sha256 prefix `11f4340199a8`), all checks pass, exact arithmetic in `ℚ(√D)`.
**Owner authority:** card R1, option A (DR-1166; the preregistration, committed before the renumbering, calls it DR-1162). **Scope:** (b) for `|q| < 1` (a proof, §2); (a) for `q > 1` (four
sample points, §3). No measured value enters; `q₀` is not used.

## 1. Result

`L1 = (q²x − 1)σ² − (q−1)σ − (q−1)`. Evaluating `L1 y = 0` at `x = q⁻²` gives `0 · y(1) = (q−1) ℓ(y)`, with
`ℓ(y) = y(q⁻¹) + y(q⁻²)`. A solution that is holomorphic near `x = 0` stays holomorphic through the identity orbit
exactly when `ℓ(y) = 0`.

| regime | verdict | status |
|---|---|---|
| `0 < q < 1` | **apparent**: both local solutions at 0 are `x^λ` times an entire series, so every solution is holomorphic along the whole identity orbit, and `ℓ ≡ 0` | proved (§2); bound checked exactly at q = 1/2, 1/3 |
| `q ∈ {11/10, 3/2, 2, 3}` | **not apparent**: `ℓ(y₁) ≠ 0` and `ℓ(y₂) = conj ℓ(y₁) ≠ 0`, so both local solutions at 0 have a pole at `x = 1`, and exactly one line, spanned by `ℓ(y₂)y₁ − ℓ(y₁)y₂`, is holomorphic there | exact certificate at each sample `q` (§3) |

Together with the 2026-08-08 gauge-degree argument (the module cannot be normalised at the site for any `q`),
the picture is: **the site is always a genuine singularity of the module; whether solutions see it depends on
which side of the unit circle `q` lies.** For `|q| < 1` it behaves like a classical apparent singularity (the
Casoratian vanishes there; `W(x) ∝ x^μ (q²x; q)_∞`, whose zeros include `x = q⁻²`). At the sampled `q > 1`,
which include the corpus's regime near `q₀`, it is a true pole.

## 2. The |q| < 1 proof

The local exponents at 0 solve `P(t) = t² + (q−1)t + (q−1) = 0`, `t = q^λ`, and the coefficients obey
`a_n = a_{n−1} t² q^{2n} / P(tqⁿ)`. As `n → ∞`, `P(tqⁿ) → q − 1 ≠ 0` while `t²q^{2n} → 0`, so
`a_n / a_{n−1} → 0` and the series is entire. Equivalently, for `|q| < 1` the outward continuation
`y(x) = (q²x − 1) y(q²x)/(q−1) − y(qx)` only multiplies by polynomials, so no pole can appear. Then
`ℓ(y) = 0` follows from the equation at `x = q⁻²` itself.

## 3. The q > 1 certificate

For `1 < q < 5` the exponents are complex conjugates with `|t|² = q − 1`, and the series has radius 1 (the
first pole candidate is `x = 1`). With `N = 60` terms the probe computes the partial sum `S_N` of `ℓ(y₁)` exactly
and a rational tail bound `T` (preregistration §5), and decides by `|S_N|² > T²`:

| q | `|S_N|²` | `T²` |
|---|---|---|
| 11/10 | 1.56 × 10⁸ | 1.77 × 10⁴ |
| 3/2 | 49.68 | 7.3 × 10⁻²⁰ |
| 2 | 4.029 | 3.0 × 10⁻³⁶ |
| 3 | 0.7073 | 2.0 × 10⁻⁵⁸ |

(Float values are for reading only; the decision is the exact comparison.) A non-decisional double-precision
continuation to 3000 terms agrees: `|ℓ|² = 1.5658 × 10⁸, 49.677, 4.0292, 0.70731`.

**Not shown:** `ℓ(y₁) ≠ 0` for every `q > 1`. That is a statement about a transcendental connection value and
needs a closed form for `ℓ` (the local solutions are basic hypergeometric: `a_n = q^{n(n+1)} / ((q;q)_n (q/c;q)_n cⁿ)`
with `c = t̄/t`), which was not attempted.

## 4. What this does to the lane

- It answers the bean's open question ("apparent or genuine?") with a regime split rather than a single answer.
- For the C1-to-curve programme (parked, R1), the third site carries real local data at `q > 1`: any global
  connection datum on `E_q` has to account for a pole on the identity orbit, so the corpus's two-end count is
  incomplete there. This is recorded, not acted on.

## 5. Literature

Abramov, Barkatou, van Hoeij, arXiv:math/0409508 (apparent singularities of difference operators, removable by a
left multiple); Koutschan, Zhang, arXiv:1801.04160 (the q-Weyl analogue); Ramis, Sauloy, Zhang, Astérisque 355
(2013). The left-multiple (desingularisation) test is algebraic and asks about all lattice solutions; this audit
asks the analytic question about the solutions holomorphic at 0, which is the one the parked programme needs.

## Reproduce

    python3 -I computations/probes/c1_third_site_apparent_probe.py   # ~1 s, exact
