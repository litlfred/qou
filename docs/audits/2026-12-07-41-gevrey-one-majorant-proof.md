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
absorbed. Each `w_i` is at most `M · τ^{o_i}` for explicit rationals `M`, `τ` (§3).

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

## 4. What is left before Lean

1. Pin `M`, `τ` and `R` as explicit rationals. This is bookkeeping in §2–3. I expect a crude
   `r₀` of order 10⁻³, against the true radius `2.344`. Any explicit `r₀` is a Gevrey-1
   bound.
2. Lean the V1–V3 bounds. They are direct from `gPrime_bound` and `sinv_bound`, plus a lemma
   for the derivative factorials.
3. Lean the exponential recursion bound. The cleanest route is the majorant series: compare
   `e_n` with the coefficients of `exp(Σ_m M τ^m 2^m y-weight)` by induction on
   `e_n = (1/n)Σ m p_m e_{n−m}`.
4. Lean the Gaussian sum, and the factorial inequalities `(a)!(b)! ≤ (a+b)!` and
   `(k+s)!/s! ≤ 2^{k+s}k!`, both in Mathlib.

No measured value enters.
