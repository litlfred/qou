# Preregistration: the exact-growth divisor for the deuteron-wall series, and the Habiro and q-Borel–Laplace routes for the involution series G

Issue (this PR). Beans `qou-hok7`, `qou-ix0x`. Follows PR #12706. Written 2026-12-07 before any
number below was computed. Exact only: integers, Fraction, `fmpz_poly`, Arb balls with proved
radii (q₀ from `qou_substrate.exact.q0_ball`). No float64, no Padé, no fit, nothing wired.

## Item A — the divisor q₀^{deg Z_n} (bean `qou-hok7`)

`t_n = q₀^{deg Z_n} = q₀^{n² − H_min(n)}`, `b_n = Z_n(q₀)/(n t_n) = e^{REV_n}/n`,
`φ_t(ξ) = Σ b_n ξ^n`.

- **A1 (proof).** `b_n ≥ 1/n`, so the radius of `φ_t` is at most 1, and since every `b_n > 0`,
  ξ = radius is a singular point (Pringsheim). The positive real direction is singular for any
  Laplace transform built on `t_n`. **Expected: proved.**
- **A2 (exact, n ≤ 45).** `REV_n / n` is **decreasing on 20 ≤ n ≤ 45**.
- **A3 (exact).** Is `t_n` a Stieltjes moment sequence? Hankel determinants
  `det(t_{i+j})_{0≤i,j<k}` and `det(t_{i+j+1})` for k = 1..10, as Arb balls.
  **Expected: all positive** (a miss is recorded as a miss).

## Item B — the involution series G (bean `qou-ix0x`)

`f_m(q)`: `f_0 = f_1 = 1`, `f_{m+2} = f_{m+1} + [m+1]_q f_m` (the q-lift of
`QCalculus.QDifferenceConfluentObstruction.qlift_normalized_kernel_exists`; `f_m(1) = I(m)`).
`G(X) = Σ f_m X^m`. Because `f` is q-holonomic, G solves a linear q-difference equation in X.

- **B1 (proof + exact check).** `f_m(−1) = 2^{⌊m/2⌋}`. Hence for every `x ∈ ℤ[q^{±1}]` with
  `x(−1) ≠ 0` (this includes `ℏ_q = 1 − q^{−1}` and `ℏ_q²`), `Σ f_m x^m` does **not** converge in
  the Habiro ring `lim ℤ[q]/((q;q)_n)`. **Expected: proved; exact check m ≤ 400.**
- **B2 (exact).** For N = 3..12, `f_m(ζ_N) ≠ 0` for every m ≤ 400 (computed in
  `ℤ[q]/Φ_N`). **Expected: true** (no zero).
- **B3 (proof + exact).** With `Q = q^{1/2}` and kernel `Q^{m(m−1)/2}`, the q-Borel transform
  `φ_G(ξ) = Σ f_m Q^{−m(m−1)/2} ξ^m` has radius `R = ((Q² − 1)/Q)^{1/2}` and satisfies
  `(Q − Q²ξ²/(Q² − 1)) φ_G(ξ) = Q + Qξ φ_G(ξ/Q) − ξ² φ_G(ξ/Q²)/(Q² − 1)`, so it is meromorphic
  on ℂ with poles only on `±R Q^k`, k ≥ 0. **Expected: the identity holds coefficient-wise
  (exact, m ≤ 200) and the residue at ξ = R is nonzero.**
- **B4 (exact).** The theta q-Laplace `S^{[λ]}(X) = Σ_k w_k φ_G(λ X Q^k)`,
  `w_k = Q^{−k(k−1)/2} (λQ)^{−k} / θ(1/(λQ))`, `θ(z) = Σ_k Q^{−k(k−1)/2} z^k`, with φ_G continued
  by the B3 equation (Taylor with a certified tail inside |ξ| ≤ R/2). At `X = ℏ_q` and λ > 0 off
  the singular spiral: **finite and real; it satisfies the q-difference equation of G at two test
  points; and it depends on λ** (relative spread over one period of λ above 10⁻⁶: the q-Stokes
  phenomenon).

## What would change the plan

If B3's identity fails, stop: the recurrence or the kernel is mis-stated. Nothing here is compared
with a measured binding energy: G carries no energy scale and no 1/n, and adding either is a named
choice for the owner.
