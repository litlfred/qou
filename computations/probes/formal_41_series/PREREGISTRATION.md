# Preregistration: the all-k algebraic construction and the large-order law to k = 24

Written 2026-12-07, after `blueprint.py` reproduced `D_1…D_9` exactly and before any
large-order analysis was run on `D_10…D_24`.

`blueprint.py` builds the 4₁ series from rational data only: the tan series, arithmetic in
`ℚ(√3)`, Bernoulli numbers and Gaussian moments. It reproduces the repo table `D_1…D_9`
exactly. Its `D_10…D_24` are new, and nothing external checks them here (OEIS was
unreachable from this session).

- **Q1, the gap to 24 coefficients.** Extrapolate `ρ_k = D_{k+1}/(k D_k)` as a polynomial
  in `1/k`, solved exactly over `ℚ` on the last points, at orders 2 to 6. Pass if the best
  order agrees with `1/A_x = √3/(2 Vol(4₁))` to `1e-9` relative. At `k ≤ 9` it was `1.5e-6`.
- **Q2, the Stokes constant.** Fit `K_k = D_k / Σ_m s^m D_m Γ(k−m) A_x^{m−k}` for
  `s = +1` and `s = −1`, and extrapolate `K_k` polynomially in `1/k`. Report `2π K_∞` for
  each sign. Pass if one sign gives `2π K_∞ = 3` to `1e-3` and the other does not. 3 is the
  corpus Stokes integer (GGM; `qbeta_g3_ggm_stokes_41.py`).

No measured value enters. `Vol(4₁) = 2 Im Li₂(e^{iπ/3})` is a mathematical constant.
