# Result: an algebraic all-k construction of the 4₁ series, and the large-order law to k = 24

## The construction (`blueprint.py`)

The only inputs are rational data:

- the tan series, from `T′ = 1 + T²`;
- arithmetic in `ℚ(√3)`;
- Bernoulli numbers;
- Gaussian moments `(2m−1)!!/(2√3λ)^m`.

With `v = π(x − 5/6)` and `λ = N/π`, the exponent is `λP(v) + ½G(v) + Σ_r B_{2r}/(2r)!·λ^{1−2r}·G^{(2r−1)}(v)`.
Here `G′ = −2(√3 + T)/(1 − √3T)` and `P = Σ_{j≥2} G_{j−1}v^j/j`. Then `D_k = Z_k (√3/2)^k`.
π appears only as the change of variable. Every coefficient is computed in `ℚ(√3)`, and the
`√3` part of each `D_k` comes out exactly zero.

- **It reproduces the repo's `D_1…D_9` exactly**, including the OEIS A301732/A301733 values
  that are proved in Lean.
- **It gives `D_10…D_24`.** They are new and not checked against an external source, because
  OEIS was unreachable from this session. Q1 and Q2 below are strong internal evidence that
  they are right.
- Runtime is about 1 minute for k = 24.

## Preregistered tests (`PREREGISTRATION.md`, `large_order.py`, output in `large_order.out.txt`)

| Test | Outcome |
|---|---|
| Q1: gap `1/A_x = √3/(2Vol)`, to 1e-9 | **Fails the threshold narrowly.** The best order gives `2.3e-9`, and the error falls monotonically with the order: `1.7e-5, 2.6e-6, 3.2e-8, 4.7e-9, 2.3e-9`. With k ≤ 9 it was `1.5e-6`. |
| Q2: Stokes constant 3, one sign only | **Pass.** With conjugate coefficients `+D_m`, `2π K_∞ = 2.9983, 3.0010, 2.9997, 2.9992, 3.0008` over orders 2–6. With `(−1)^m D_m` the fit diverges (69 up to 5·10⁵). |

**Reading.**

1. The nearest Borel singularity is at `A_x = 2Vol/√3`, now confirmed to 2·10⁻⁹.
2. Its Stokes constant is the integer **3**, which matches Garoufalidis–Gu–Mariño and the
   corpus `qbeta_g3_ggm_stokes_41.py`.
3. The series at the singularity has coefficients `+D_m` in the real variable `x`, not
   `(−1)^m D_m`. This corrects the sign assumed in the earlier P2 (`resurgence_41_large_order`).
   In `x = ħ/√3` the Galois conjugation acts trivially on the `D_m`, since they are rational.
   The amphichiral sign lives in `√−3`, which `x` has already absorbed.

So the large-order law, written with no free parameter, is

    D_k  ≈  (3/2π) · Σ_{m≥0} D_m · Γ(k − m) · (√3 / (2 Vol(4₁)))^{k−m}.

This is a self-similarity: the series determines its own large-order tail, with one integer
(3) and one period (Vol). It is checked numerically to k = 24 and not proved.

**Next for Lean.** `blueprint.py` is the specification. Each step (tan series, `ℚ(√3)`
inverse, Bernoulli, Gaussian functional, exponential) is a finite recursion over a
commutative ring with `√3` adjoined. That gives an all-k definition with no table.
