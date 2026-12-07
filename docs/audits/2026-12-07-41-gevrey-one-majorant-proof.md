# Gevrey-1 bound for the 4₁ saddle series: the majorant proof on paper

2026-12-07. Owner: "do Gevrey-1 bound with an explicit r₀", then "Keep going lean proof what
you can". Steps 1–2 are proved in Lean:
- `FigureEightFormalSaddleChecks.tan_bound`: `|T_n| ≤ 1`;
- `FigureEightGevreyMajorants.sinv_bound`: `ν(g_k) ≤ 3^k`;
- `FigureEightGevreyMajorants.gPrime_bound`: `ν(G′_k) ≤ 5·3^k`.

This note is the paper argument for the remaining stages. Lean follows it. Every bound is
rational, and no limit appears.

`ν(a + b√3) = |a| + 2|b|` is subadditive and submultiplicative (Lean: `nu_add_le`,
`nu_mul_le`). Write `Z(λ) = Σ_k Z_k λ^{−k}` and `D_k = Z_k (√3/2)^k`
(`FigureEightFormalSaddleSeries`).

## 1. Vertex bounds

The exponent is a sum of monomials `c · λ^e v^j`. Under the Gaussian, `λ^e v^j` has order
`o = j/2 − e` in `1/λ`.

| vertex | `e` | `j` | `ν(c)` bound | order `o` |
|---|---|---|---|---|
| V1: `G_{j−1}/j` (cubic and higher) | 1 | ≥ 3 | `5·3^{j−2}/(j(j−1)) ≤ 3^j` | `j/2 − 1 ≥ 1/2` |
| V2: `½ G_j` (Euler–Maclaurin half term) | 0 | ≥ 1 | `(5/2)·3^{j−1}/j ≤ 3^j` | `j/2 ≥ 1/2` |
| V3: `b_{2r} (G^{(2r−1)})_j` | `1 − 2r` | ≥ 0 | `9^r · 5·3^{j+2r−2}·(j+2r−2)!/j!` | `j/2 + 2r − 1 ≥ 1` |

- **V1, V2.** `G_n = G′_{n−1}/n`, combined with `gPrime_bound`.
- **V3, the Todd factor.** `|b_n| ≤ 3^n`, so `|b_{2r}| ≤ 9^r`. This is `sinv_bound` applied to
  `(e^x − 1)/x`, whose coefficients `1/(n+1)!` are at most 2. It is crude, against the true
  `2/(2π)^{2r}`, but rational.
- **V3, the derivative factor.** `(j+2r−1)!/j!` multiplies `G_{j+2r−1}`. Then
  `(j+2r−2)!/j! ≤ 2^{j+2r−2}·(2r−2)!`.

## 2. Gaussian and the exponential

A product of `s` vertices, divided by `s!` (from `exp`), with total order `k` and total
`v`-degree `D`, contributes `(D−1)!!/(2√3)^{D/2}` times the product of the vertex
coefficients.

- **The double factorial.** `D/2 = k + Σ_i e_i ≤ k + s₁ − Σ_{V3}(2r_i − 1)`, where `s₁` is the
  number of V1 vertices. Then `(D−1)!! ≤ 2^{D/2}(D/2)!`.
- **Factorials combine.** `(D/2)! · Π_{V3}(2r_i − 2)! ≤ (k + s)!`, because the arguments sum
  to at most `k + s₁ ≤ k + s`.
- **The `1/s!` from `exp`.** `(k + s)!/s! = k! · C(k+s, k) ≤ k! · 2^{k+s}`.

So every product contributes at most `k! · 2^{k+s} · Π_i w_i`, where `w_i` is the vertex
coefficient bound with its geometric factors (`3^j`, `2^{j/2}`, `2^{2r}`, `(2√3)^{−j/2}`)
absorbed. The explicit weights are pinned in §4.

## 3. Counting

- **Vertices per order.** At order `o` there are at most `2o + 2` vertex choices: V1 has one,
  V2 has one, and V3 has at most `o` choices of `r`.
- **Products.** Summing over ordered `s`-tuples with `Σ o_i = k` gives at most
  `[t^k] (2M W(t))^s`, with `W(t) = Σ_{o ∈ ½ℕ, o ≥ 1/2} (2o + 2) τ^o t^o`.
- **Number of factors.** `s ≤ 2k`, so
  `|Z_k| ≤ k! · 2^k · [t^k] 1/(1 − 2M W(t)) ≤ k! · C · R^k`. Here `R` is the inverse of the
  smallest positive root of `2M W(t) = 1`, an algebraic number with a rational upper bound.

**The Gevrey-1 statement.** `ν(D_k) ≤ C · k! · r₀^{−k}`, with `r₀ = 2/(√3·R)`, bounded below
by an explicit rational.

## 4. The constants, pinned

**Vertex weights per ε-order `m`.** These are the coefficient bounds with the V3 factorial
`(2r−2)!` removed, and the `2^{j+2r−2}` from §1 included.

- **V1** (`j = m + 2`): `|G_{m+1}|/(m+2) ≤ 5·3^m/((m+1)(m+2)) ≤ 3^{m+1}`.
- **V2** (`j = m`): `½|G_m| ≤ (5/2)·3^{m−1}/m ≤ 3^m`.
- **V3** (`j = m − 4r + 2`): `5·9^r·3^{j+2r−2}·2^{j+2r−2} = 5·6^m·4^{−r}`. Summed over
  `r ≥ 1`, this is at most `(5/3)·6^m`.

So `w_m ≤ 3^{m+1} + 3^m + (5/3)6^m ≤ 4·6^m`, and `W(ε) ≤ 24ε/(1 − 6ε)`.

**Assembly.** For an ordered `s`-tuple of vertices with `Σ m_i = 2k`:

- **Degree.** The `y`-degree `d` satisfies `d/2 = k + s₁ − Σ_{V3}(2r_i − 1)`. So
  `d/2 + Σ_{V3}(2r_i − 2) ≤ k + s`, and `2^{d/2} ≤ 2^{k+s}`.
- **Gaussian moment.** `ν(⟨y^d⟩) = ν((d−1)!!/(2√3)^{d/2}) ≤ (d−1)!! ≤ 2^{d/2}(d/2)!`.
- **Factorials.** `(d/2)!·Π(2r_i − 2)! ≤ (k+s)! ≤ k!·s!·2^{k+s}`.

The `s!` cancels the `1/s!` of `exp`. So

    ν(Z_k) ≤ k!·4^k·[ε^{2k}] 1/(1 − 4W(ε)) ≤ k!·4^k·[ε^{2k}] (1 − 6ε)/(1 − 102ε) ≤ k!·(4·102²)^k.

**Theorem (Gevrey-1, explicit).** For every `k ≥ 1`, `|D_k| ≤ k!·41616^k`, that is
`r₀ = 1/41616` in `x = 2π/(√3N)`. Here `√3/2 < 1` absorbs the change from `Z_k` to `D_k`.
The true radius is `2Vol/√3 ≈ 2.344`. This bound is crude, and any explicit `r₀` is a
Gevrey-1 bound.

**Exact sanity check** (`computations/probes/formal_41_series/check_majorants.py`, exact
fractions). On the computed range, `ν(G′_k) ≤ 5·3^k`, `|b_n| ≤ 3^n`, `w_m ≤ 4·6^m` and
`|D_k| ≤ k!·41616^k` (`k ≤ 24`) all hold.

## 5. Lean status

| Step | Lean |
|---|---|
| `|T_n| ≤ 1` | `FigureEightFormalSaddleChecks.tan_bound` |
| inverse series `ν ≤ 3^k` | `FigureEightGevreyMajorants.sinv_bound` |
| `ν(G′_k) ≤ 5·3^k` | `FigureEightGevreyMajorants.gPrime_bound` |
| Todd `|b_n| ≤ 3^n`, `ν(G_n) ≤ 5·3^{n−1}/n` | `todd_bound`, `g_bound` |
| vertex weights `w_m ≤ 4·6^m` | to do |
| exponential majorant, Gaussian, factorial assembly | to do |

No measured value enters.
