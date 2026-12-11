# Gevrey-1 bound for the 4₁ saddle series: the majorant proof on paper

2026-12-07. Owner: "do Gevrey-1 bound with an explicit r₀", then "Keep going lean proof what
you can", then "Do both lean and paper at the same time". The Lean status of each step is
in §5.

This note is the paper argument. Lean follows it. Every bound is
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

## 2. The exponential, by induction on its recursion

This section replaces the tuple count of the first version (`|D_k| ≤ k!·41616^k`). The
recursion `e_n = (1/n) Σ_{m=1}^{n} m·p_m·e_{n−m}`, `e_0 = 1` (Lean `expCoeffs`) is used
directly, so the Lean proof is one induction on `n`. Write `e_n = Σ_d e_{n,d} y^d` and
`h(x) = ⌊x/2⌋!`.

**Support.** `p_{m,j} ≠ 0` only for `j = m + 2` (V1), `j = m` (V2) and `j = m + 2 − 4r` (V3).
So `j ≤ m + 2 ≤ 3m` and `j ≡ m (mod 2)`. By induction, `e_{n,d} = 0` unless `d ≤ 3n` and
`d ≡ n (mod 2)`.

**Invariant.** With `C = 52`, for every `n` and `d`,

    ν(e_{n,d}) · h(d) ≤ C^n · h(n).

**Step.** Fix `n ≥ 1` and `d` in the support. Write `N = ⌊n/2⌋`, `D = ⌊d/2⌋`, and for a term
`(m, j)`, `N' = ⌊(n−m)/2⌋`, `D' = ⌊(d−j)/2⌋`, `c = N − N' ≤ ⌈m/2⌉`. Parity gives the exact
relation `D − D' = c + (j − m)/2`. The ratio to bound is

    R = (D!/D'!) / (N!/N'!) .

One pairing fact does all the work. Since `d − j ≤ 3(n − m)`, we have `D' + 1 ≤ 3(N' + 1)`,
so `(D'+1+i) ≤ 3(N'+1+i)` for every `i`. That is, the ascending products satisfy
`(D'+1)⋯(D'+c) ≤ 3^c·(N'+1)⋯(N'+c)`.

- **V1** (`D − D' = c + 1`). Pair `c` factors, and the one factor left over is `D ≤ 3n/2`.
  So `(m/n)·R ≤ (3/2)·m·3^c`. With `ν(p) ≤ 5·3^m/((m+1)(m+2))` and `m/((m+1)(m+2)) ≤ 1/6`,
  the V1 term is at most `(5/4)·3^m·3^c`.
- **V2** (`D − D' = c`). `R ≤ 3^c`, and `ν(p) ≤ 5·3^{m−1}/(2m) ≤ (5/6)·3^m`.
- **V3** (`D − D' = c + 1 − 2r`). Pair the `c + 1 − 2r` numerator factors. That leaves
  `2r − 1` denominator factors `N − 2r + 2, …, N`, each at least 1. Pair the vertex product
  `(j+1)⋯(j+2r−2)` with the top `2r − 2` of them. Since `n ≥ m = j + 4r − 2`, we have
  `N − 2r + 3 ≥ (j+3)/2`, so each ratio is at most 2. With
  `ν(p) ≤ 9^r·5·3^{j+2r−2}·(j+1)⋯(j+2r−2)`, the term is at most
  `5·3^m·4^{r−1}·3^{c+1−2r}`. Summed over `r ≥ 1`, this is at most `3^{m+1}·3^c`.

So the order-`m` terms together are at most `(5/4 + 5/6 + 3)·3^m·3^c`. Since
`3^c ≤ 3^{⌈m/2⌉} ≤ (3/2)·2^m`, this is at most `(61/8)·6^m`. The step closes when

    Σ_{m≥1} (61/8)·(6/C)^m = (61/8)·6/(C − 6) ≤ 1,

that is, when `C ≥ 51.75`. Take `C = 52`.

## 3. The Gaussian sum

`Z_k = Σ_d e_{2k,d}·⟨y^d⟩`, with `ν(⟨y^d⟩) = (d−1)!!/3^{d/2} ≤ 2^{d/2}(d/2)!/3^{d/2}` for
even `d`, because `ν(1/(2√3)) = ν(√3/6) = 1/3`. With the invariant at `n = 2k`
(`h(2k) = k!`):

    ν(Z_k) ≤ C^{2k}·k!·Σ_{d even} (2/3)^{d/2} ≤ 3·k!·C^{2k}.

Since `ν(√3/2) = 1`, `ν(D_k) ≤ ν(Z_k)`.

## 4. The theorem

**Theorem (Gevrey-1, explicit).** For every `k ≥ 1`, `|D_k| ≤ 3·k!·2704^k`
(`2704 = 52²`). So `r₀ = 1/2704` in `x = 2π/(√3N)`. The true radius is
`2Vol/√3 ≈ 2.344`. The bound is crude, and any explicit `r₀` is a Gevrey-1 bound.

**Exact check** (`computations/probes/formal_41_series/check_exp_invariant.py`, exact
fractions, mirroring the Lean definitions). For `n ≤ 24`: the support holds, the invariant
holds with `C = 52`, `|D_k| ≤ 3·k!·2704^k` holds, and `D_1, …, D_6` equal the Lean kernel
values. `check_majorants.py` still checks the vertex bounds of §1.

## 5. Lean status

| Step | Lean |
|---|---|
| `|T_n| ≤ 1` | `FigureEightFormalSaddleChecks.tan_bound` |
| inverse series `ν ≤ 3^k` | `FigureEightGevreyMajorants.sinv_bound` |
| `ν(G′_k) ≤ 5·3^k` | `FigureEightGevreyMajorants.gPrime_bound` |
| Todd `|b_n| ≤ 3^n`, `ν(G_n) ≤ 5·3^{n−1}/n` | `todd_bound`, `g_bound` |
| derivatives `(f^{(s)})_j = (j+1)⋯(j+s)·f_{j+s}`; vertex bounds V1, V2, V3 for every coefficient of `p_m` | `FigureEightGevreyVertices.derivN_at`, `pTerm_bound` |
| recursion in coefficient form `e_{n+1,d} = Σ ((i+1)/(n+1)) Σ_t p_{i+1,t} e_{n−i,d−t}` | `FigureEightGevreyExponential.eAt_succ_at`, `nu_eAt_succ_le` |
| §2 pairing, the three factorial ratios, one order `≤ (61/8)(6/52)^m`, the invariant | `FigureEightGevreyInduction.asc_pair`, `fact_v1/v2/v3`, `term_v1/v2/v3`, `order_bound`, `eAt_bound` |
| §3–4 Gaussian sum, `ν(D_k) ≤ 6·k!·2704^k` for every `k` | `FigureEightGevreyBound.nu_zAt_le`, `gevrey_one`, `gevrey_one_rat` |

All steps are proved in Lean, sorry-free, with only the standard axioms (`propext`,
`Classical.choice`, `Quot.sound`). Lean proves the constant 6 in place of 3, because it bounds
the Gaussian sum by `Σ_d (5/6)^d ≤ 6` over all `d`, not only even `d`. The radius
`r₀ = 1/2704` is the same. `unloggedAt` is the Lean definition of `D_k`. It is checked by the
kernel against A301732/A301733 for `k ≤ 6` (`unloggedAt_one … unloggedAt_six`).

No measured value enters.
