# Preregistration: large-order (resurgence) relation for the exact 4₁ coefficients

Written 2026-12-07, before `probe.py` was run. Owner ask: "using our exact algebraic
vol(4_1) coefficients, can we be very explicit? maybe find a relation between coeffs
--> functional equation?" and "go".

## Input (exact, not refitted)

`D_1 … D_9 ∈ ℚ_{>0}` from
`docs/audits/2026-11-28-all-orders-kashaev-saddle-and-generic-knot-cuts.md` §2.2, the
coefficients of `Z(x) = 1 + Σ_k D_k x^k`, `x = 2π/(√3 N) = ħ/√3`.

## Hypothesis (literature first)

Garoufalidis–Zagier (Knots, perturbative series and quantum modularity) and
Garoufalidis–Gu–Mariño (resurgence of the 4₁ series, 2020–21) say:

- `Z` is the series at the geometric saddle. Its Borel transform has its nearest
  singularity at the action gap to the conjugate saddle, `A = 2·Vol(4₁)` in `ħ`. In `x`
  that is `A_x = 2·Vol(4₁)/√3`.
- At that singularity the series of the conjugate saddle appears. `4₁` is amphichiral,
  and that series is the Galois conjugate (`√−3 ↦ −√−3`), so its coefficients are
  `(−1)^m D_m`.
- Both saddles carry the same `N^{3/2}` prefactor, so the large-order exponent is `β = 0`.

This gives a relation among the coefficients themselves, a "functional equation" for the
large-order behaviour:

    D_k ≈ K · Σ_{m=0}^{k−1} (−1)^m D_m · Γ(k − m) · A_x^{−(k−m)},   D_0 = 1,

with one unknown constant `K` (Stokes constant over 2π, up to a normalisation).

## Tests and pass criteria (fixed now)

- **P1, the gap with no fit.** Fit `ρ_k = D_{k+1}/(k·D_k)` and extrapolate polynomially in
  it in `1/k`. Prediction: `ρ_∞ = 1/A_x = √3/(2 Vol(4₁)) = 0.42665…`. Pass if the
  extrapolated value agrees with it to 1e-2 relative.
- **P2, the conjugate series and β = 0.** Compute
  `K_k = D_k / Σ_{m<k} (−1)^m D_m Γ(k−m) A_x^{−(k−m)}` for `k = 1..9`. Pass if, over
  `k = 5..9`, `|K_k − K_9|/K_9` decreases strictly and `|K_8 − K_9|/K_9 < 1e-2`.
- **P2′, control.** Repeat P2 with the conjugate signs dropped, i.e. `+D_m` instead of
  `(−1)^m D_m`. P2 is informative only if the control converges worse (larger
  `|K_8 − K_9|/K_9`).
- **P3, observation only (no pass/fail).** Report `K_9` and `2π·K_9`, and compare them
  with the Stokes constant in the literature. Name the paper if a match is found;
  otherwise give no reading.

No measured value enters. `Vol(4₁) = 2·Im Li₂(e^{iπ/3})` is a mathematical constant.
