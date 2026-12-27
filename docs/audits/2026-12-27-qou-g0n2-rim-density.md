# qou-g0n2: a local rim density for the √n term of E[ln H] (preregistration)

Bean qou-g0n2. Follows [the scale bookkeeping](2026-12-26-qou-g0n2-bessel-cauchy-a2-scale.md)
(PR 20036), which reduced the constant κ₃ ≈ 0.288 (r∞ ≈ 0.166) to the gradient,
along the third Kerov mode, of the order-√n term of ln f. The
categorical-action thread (PR 20388) reached the same reduction by a second
route and named the open step: the rim density b, if the √n term is a local
functional ∫ b. This note proposes a candidate b and preregisters two tests.
Status: diagnostic probe (non-exact Bessel kernel, the class the owner allowed
for this bean on 2026-12-26); no paper or Lean change.

## Literature

- Bufetov, *On the Vershik–Kerov conjecture concerning the Shannon–McMillan–Breiman
  theorem for the Plancherel family of measures*, [arXiv:1001.4275](https://arxiv.org/abs/1001.4275),
  eq. (15): the entropy H (−ln Pl ≈ H√n) is written as ∫_{−2}^{2} of a local
  expectation over the sine process at the local density, plus a pure-number
  double series. So H is a local rim integral, which supports the form tested
  here. Bufetov gives the value at the limit shape only, not a gradient, and his
  local integrand is written in counting-function form, not as below.
- Borodin–Okounkov–Olshanski, math/9905032 (held): discrete Bessel kernel,
  bulk limit = discrete sine kernel K(d) = sin(πρd)/(πd).
- Ivanov–Olshanski, math/0304010 (held): Kerov modes.

## Candidate

With particles X = {λ_i − i} and holes the complement, ln H = Σ_{a∈X, b∉X, a>b} ln(a−b),
so exactly E[ln H] = Σ_{a>b} ln(a−b)·[ρ_a(1−ρ_b) + K(a,b)²]. Locally the
process is the discrete sine process of density ρ. Two per-site corrections to
the continuum double integral are of order 1 per site, hence √n in total:

- Euler–Maclaurin at the logarithmic diagonal: Σ_{d≥1} ln d·g(d) − ∫_0^∞ ln t·g(t)dt
  = −ζ′(0)g(0) + O(g′) = ½ln(2π)·ρ(1−ρ).
- The correlation term: c(ρ) = Σ_{d≥1} ln d·sin²(πρd)/(πd)².

So b(ρ) = ½ln(2π)·ρ(1−ρ) + c(ρ) per lattice site, and the candidate is
E[ln H] = (continuum) + √n·∫_{−2}^{2} b(ρ(u))du + o(√n), with ρ(u) = arccos(u/2)/π.
Since −ln Pl = 2 ln H − ln n!, this predicts

**H_pred = 2∫_{−2}^{2} b(ρ(u))du = 1.87703** (mpmath, 20 digits:
1.8770283053; the Euler–Maclaurin part alone is 1.48973).

Assumptions that can fail: the √n term is only these two local pieces (no
edge contribution at order √n, no nonlocal term); local universality of the
correlations under a small tilt.

## Preregistered tests (committed before any run)

All at Poisson parameter θ ∈ {64, 128, 256, 512, 1024}, exact Bessel kernel in
python-flint arb at 320 bits, positions |x| ≤ ⌈e√θ⌉ + 60 as in PR 19994.

**T1 (value).** Q(θ) := 2E_θ[ln H] − E_θ[ln N!] (N ~ Poisson(θ)). Prediction:
|Q(θ)/√θ − 1.8770| is smaller at θ = 1024 than at θ = 256, and below 0.10 at
θ = 1024. FAIL if either fails.

**T2 (gradient, the quantity that matters).** Let δρ_a := Cov_θ(1_{a∈X}, ω₃),
computed exactly from the kernel as g(a)ρ_a − Σ_y g(y)K(a,y)² −
θ²(2∂_θρ_a + ∂²_θρ_a)/2 (the last term is Cov_θ(1_a, C(N,2)), from
E_θ[1_a N(N−1)] = θ²e^{−θ}∂²_θ(e^θρ_a); θ-derivatives by central differences
with step 10^{−25}). Prediction A_pred(θ) := Σ_a b′(ρ_a)·δρ_a, against the
exact poissonized A_θ := Cov_θ(ln H, ω₃) = Cov_θ(ln H, P) − θ²(2L′ + L″)/2,
L = E_θ[ln H]. Prediction: R(θ) = A_pred/A_θ has |R(1024) − 1| < 0.10 and
|R − 1| smaller at 1024 than at 256. FAIL if either fails.

Sanity H0: E_θ[P] = θ²/2 to 10^{−40}; and A_θ/θ^{3/2} at θ = 1024 within 0.01
of the fixed-n value 0.1602 (PR 20031; poissonization changes A by a lower
order), else the run is void.

A FAIL is reported as a scope-(a) negative: this b alone does not give the
gradient.
