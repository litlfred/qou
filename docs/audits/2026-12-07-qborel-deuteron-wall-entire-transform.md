# The q-Borel transform of the deuteron-wall series is entire, and its q-Laplace sum diverges

Issue #12704. Beans `qou-hok7`, `qou-ix0x`. Preregistration:
[`computations/probes/qborel_deuteron_wall_entire/PREREGISTRATION.md`](../../computations/probes/qborel_deuteron_wall_entire/PREREGISTRATION.md).
Probe: [`probe.py`](../../computations/probes/qborel_deuteron_wall_entire/probe.py), witness
`qborel-deuteron-wall-entire.witness.json` (integers, `fmpz_poly`, Arb balls; q₀ from
`qou_substrate.exact.q0_ball`). Diagnostic only; nothing is wired and no content block changes.

## Summary

The deuteron-wall series is `f(x) = Σ_n a_n x^n` with `a_n = Z_n(q₀)/n`, where
`Z_n(q) = Σ_{λ⊢n} q^{n(λ')−n(λ)} Σ_{T∈SYT(λ)} q^{2 maj T}` and `Z_n(1) = I(n)`. Its q-Borel
transform with divisor `q₀^{n²}` (bean `qou-hok7`, correction of 2026-09-06) is
`φ(ξ) = Σ_n b_n ξ^n`, `b_n = a_n/q₀^{n²}`.

1. `φ` is **entire** for every real q > 1, and of **infinite q-exponential order**.
2. Hence `f` satisfies **no** linear q₀-difference equation with polynomial coefficients, so the
   Ramis–Zhang–Sauloy–Di Vizio q-summation theory, which is a theory of such solutions, does not
   apply to `f` at this level.
3. The theta q-Laplace sum `S(x) = Σ_k p_k φ(x q₀^{2k})` is **+∞ for every x > 0**.

The 2026-08-21 resummation (`deuteron_wall_qborel_resummation_probe.py`, "best 2.745 % of B_D,
undershoots ~36×, reaches B_D only beyond the Borel radius 0.955") is therefore an artefact of
its Padé continuation and its theta cutoff. The radius 0.955 is the root test at the truncation
n = 30: the exact root test gives `b_30^{1/30} = 1.0466 = 1/0.9555` and keeps falling
(`b_40^{1/40} = 0.9490`). The verdict that this resummation does not close the deuteron wall
stands, in a stronger form: it gives no finite number at all.

## Literature

- J.-P. Ramis, *About the growth of entire functions solutions of linear algebraic q-difference
  equations*, Ann. Fac. Sci. Toulouse Math. (6) 1 (1992) 53–94. Prop. 2.1: a series is q-Gevrey
  of order k iff it expands an entire function of q-exponential growth of order k. **Thm 4.8**: an
  entire solution of a linear analytic q-difference equation (|q| > 1) is a polynomial or has
  q-exponential growth of some finite order k, k the absolute value of a slope of the Newton
  polygon.
- C. Zhang, *Développements asymptotiques q-Gevrey et séries Gq-sommables*, Ann. Inst. Fourier 49
  (1999); J.-P. Ramis, C. Zhang, *Développement asymptotique q-Gevrey et fonction thêta de
  Jacobi*, C. R. Math. 335 (2002) 899–902: the theta-kernel q-Laplace transform.
- L. Di Vizio, C. Zhang, *On q-summation and confluence*, Ann. Inst. Fourier 59 (2009) 347–392,
  arXiv:0709.1610: q-Borel `B_q` with divisor `q^{n(n−1)/2}` (§4.1), discrete theta q-Laplace
  `L_q^{[λ]}` (Def. 4.12), summability along `[λ;q]` and the singular set (Def. 4.6), Thm 4.7
  ("every generic q-Gevrey series is q-Borel summable"), q-exponential growth (Def. 4.2).
- J.-P. Ramis, J. Sauloy, C. Zhang, *Local analytic classification of q-difference equations*,
  Astérisque 355 (2013): the setting for the pure-module statement used in `qou-ix0x`.

What none of these covers: a series whose coefficients grow like `q^{n² − c n^{3/2}}`. That
sub-leading `n^{3/2}` is exactly what puts `f` outside the theory.

## Proofs

Throughout q > 1 is real; no measured value enters.

**P1. `H_min(n) := min_{λ⊢n} Σ_c h(c) = n + (m−1)m(m+1)/3 + m(n − T_m)`**, `T_m = m(m+1)/2`, m
maximal with `T_m ≤ n`. Since `Σ_c h(c) = n + n(λ) + n(λ') = n + Σ_{(i,j)∈λ} (i + j − 2)` and the
antidiagonal `i + j − 2 = d` holds at most d + 1 cells, the sum is at least the value of filling
the antidiagonals greedily: the staircase of size m plus `n − T_m` cells on antidiagonal m. That
set is a partition, so the bound is attained. Checked exactly against brute force (n ≤ 30) and
against the bean's formula `2n − 1 + Σ_{k≥2, T_k≤n−1}(n − T_k)` (n ≤ 2000). From the formula,
`(√(2n) − 3)³/3 ≤ H_min(n) ≤ (2√2/3) n^{3/2} + 3n` for n ≥ 5.

**P2. `deg Z_n = n² − H_min(n)`, with non-negative integer coefficients and top coefficient ≥ 1.**
Stanley's q-hook-length formula (EC2, Cor. 7.21.5) with `Q = q²` gives
`Z_n(q) = Σ_λ q^{n(λ)+n(λ')} Π_{i≤n}(1−Q^i)/Π_c(1−Q^{h(c)})`; the λ-summand is a polynomial with
non-negative coefficients of degree `n(λ) + n(λ') + n(n+1) − 2Σh = n² − Σ_c h(c)`. Checked as
exact integer polynomials against the transfer operator for n ≤ 14.

**P3. φ is entire.** Non-negative coefficients give `Z_n(q) ≤ Z_n(1) q^{deg Z_n} = I(n) q^{n² − H_min(n)}`,
so `b_n ≤ I(n) q^{−H_min(n)} ≤ n^n q^{−H_min(n)}` and
`(1/n) log b_n ≤ log n − (√(2n) − 3)³ log q /(3n) → −∞`.

**P4. φ has infinite q-exponential order.** `b_n ≥ q^{−H_min(n)}/n`, so
`log M_φ(r) ≥ n log r − ((2√2/3) n^{3/2} + 3n) log q − log n` for every n. Taking
`n ≍ (log r / log q)²` gives `log M_φ(r) ≥ c (log r)³ /(log q)²` for large r, c > 0, while
finite q-exponential order means `log M(r) = O((log r)²)`.

**P5. No q-difference equation.** Let `B` send `Σ g_n x^n` to `Σ g_n q^{−n²} ξ^n`. Then
`B(σ^i g) = σ^i B(g)` and `B(x^j g)(ξ) = q^{−j²} ξ^j B(g)(q^{−2j} ξ)`, so a nonzero operator
`L = Σ c_{ij} x^j σ^i` is carried to the nonzero operator `Σ c_{ij} q^{−j²} ξ^j σ^{i−2j}`
(`(i, j) ↦ (j, i − 2j)` is injective). If `L f = 0`, then φ = `B f` is an entire (P3) solution of
a linear q-difference equation, hence by Ramis 1992 Thm 4.8 a polynomial or of finite
q-exponential order; it is neither (all `b_n > 0`; P4). An inhomogeneous equation with polynomial
right side reduces to this one by composing with `Π (σ − q^d)`. The same holds with `a_n = Z_n`.
Conditional only on the cited theorem; scope: base q₀ (and its integer powers).

**P6. `S(x) = +∞` for every x > 0.** All terms are positive and φ is entire, so by Tonelli and the
theta moment `Σ_k q^{−k²} q^{2kn} = q^{n²} Θ`,
`S(x) = Σ_n b_n x^n q^{n²} = Σ_n a_n x^n ≥ Σ_n q^{n² − H_min(n)} x^n / n = +∞`.

## Exact results (preregistered windows)

| claim | result | preregistered | outcome |
|---|---|---|---|
| P1 | closed form = brute force (n ≤ 30) = bean formula (n ≤ 2000) | all equal | **pass** |
| P2 | transfer operator = hook formula, deg = n² − H_min, top coeff ≥ 1 (n ≤ 14) | equal | **pass** |
| P6, x = ℏ_q² | first n with certified term `q₀^{n²−H_min} x^n/n ≥ 10⁶`: **55** | [50, 62] | **pass** |
| P6, x = ℏ_q | **33** | [28, 38] | **pass** |
| P6, x = ln q₀ | **33** | [28, 38] | **pass** |
| P7 | `b_n^{1/n}` decreasing on 20 ≤ n ≤ 40; below 1/0.955 from n = **30** | decreasing; below by 40 | **pass** |

Root test (exact `Z_n(q₀)` as Arb balls): n = 10: 1.1654, 15: 1.1785, 20: 1.1460, 25: 1.0981,
30: 1.0466, 35: 0.9963, 40: 0.9490.

So a single term of the series already exceeds 10⁶ at n = 33 (x = ℏ_q, ln q₀) and n = 55
(x = ℏ_q²), against the recorded resummed values 0.0051–0.061 MeV / m_e.

## What this does and does not settle

- **Settled (scope (b) for this transform):** with divisor q₀^{n²} the q-Borel–Laplace sum of the
  deuteron-wall series does not exist as a finite number, at any positive coupling; and no
  Ramis–Zhang summation at level q₀^{n²} applies, because `f` solves no q₀-difference equation.
- **The bean-scan plan** (build the q-Borel–Laplace step as a certified cut on top of the Euler
  q-exponential of PR #12683) has nothing to certify at this level: every ingredient is a
  certified cut (φ has the explicit tail bound of P3), but their sum is +∞.
- **Not settled.** (i) The kernel matched to the full growth, `t_n = q₀^{deg Z_n}`, gives
  `b_n = e^{REV_n}/n`; with `REV_n = o(n)` its radius is 1 and, by Pringsheim, ξ = 1 is singular,
  so the positive direction is singular. A Laplace transform for that kernel needs a Stieltjes
  moment measure for `q₀^{deg Z_n}`, which is not a q-Gevrey level and is outside the cited theory.
  (ii) The Habiro/cyclotomic summation of `qou-ix0x` is untouched. (iii) By contrast, the binding
  generating function `G` of `qou-ix0x` does carry a q-difference module (`L_K`, pure of slope 1/2),
  so the Ramis–Sauloy–Zhang theory does apply to `G`; P5 separates the two series.
