# Preregistration: orbit term from the degree-zero part of the q-Dirac square (bean qou-nk50)

Written 2026-12-11 before any run. Owner card tap 15:16Z 2026-12-11, verbatim "Label it fitted + research
Dirac route". Nothing is wired; no number changes. Builds on `prop:q-dirac-weitzenbock` and
`prop:dq-square-varying-parameter` (PR #13449): (𝒟^q)² = Δ^q + F^q, with Δ^q = d_q δ + δ d_q of degree 0,
F^q = d_q² of degree +2, and d_q = T_q ∘ d, T_q = q̂⁻¹ π_H + π_V.

## Question

Does the degree-zero part Δ^q of the q-Dirac square give the Nilsson orbit-orbit term, and with what
strength, so that D_N = 11/500 (N50, a literature fit) could be replaced by a derived value?

## Model (fixed before the run)

- Space ℝ³ \ {0}, fibred by r over ℝ₊. Scalar (0-form) sector. Constant q̂ = q₀ (proton pin), so
  ℓ = 0; F^q raises degree by two and does not act on the 0-form spectrum, so only Δ^q enters.
- δ is the flat codifferential. The confinement is the standard isotropic oscillator ½r² (units ħω,
  as in every earlier spin-orbit probe), added outside the Dirac square; it is not derived here.
- The l·s term is not produced by the scalar sector. It is held at the production value
  C = C_K(q₀) = ρ_{q₁}(q₀)(q₀ − 1)/2 in the producer convention e ⊃ −2C (l·s).
- Two readings of the vertical splitting π_V, both reported, neither chosen by result:
  - **R-fib** (primary): vertical = the fibres of r, i.e. the sphere (angular) directions. Then T_q scales
    the radial derivative by q₀⁻¹, and with ½r² the exact spectrum is
    e = q₀^(−1/2) (2n_r + λ' + 3/2) − 2C (l·s), λ'(λ'+1) = q₀ l(l+1).
  - **R-rad**: vertical = the radial direction. Then T_q scales the angular derivative by q₀⁻¹, and
    e = 2n_r + λ + 3/2 − 2C (l·s), λ(λ+1) = q₀⁻¹ l(l+1).
- Score: `gap_score` of `spin_orbit_from_twist_probe.py` (7 largest gaps for cumulative filling ≤ 184; hits
  against 2, 8, 20, 28, 50, 82, 126; false positives = 7 − hits). Scope (a): crude gap criterion.
- Machinery check: the production point (C_K, D = 11/500) in the Nilsson form must give 7/7.

## Predictions (written before the run)

- **P-W1 (R-fib):** the orbit term raises high-l levels within a shell (λ' > l), the opposite sign to
  Nilsson's D. Prediction: ≤ 3/7.
- **P-W2 (R-rad):** the orbit term lowers high l, but its shell shape is λ − l ≈ (q₀⁻¹ − 1) l(l+1)/(2l+1),
  roughly linear in l, not the Nilsson l(l+1). Prediction: ≤ 5/7.
- **P-W3:** neither reading yields a pure l(l+1) coefficient; the effective first-order shape coefficient
  (λ − l) · (2l+1)/(l(l+1)) is the constant q₀⁻¹ − 1 = −0.0991 (R-rad), reported as a number, not
  converted into a D by any fit.

## Decision rule

Whatever the scores, no D is adopted. A reading that reaches 7/7 with 0 false positives is reported as a
candidate for a Lean statement and an owner card; anything less is a recorded negative. No parameter is
scanned and no alternative reading is added after the run.
