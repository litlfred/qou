# Preregistration, round 2: the closest derivable route to a BAO length

- Date: 2026-12-15, written before `bao_round2_probe.py` first runs. Owner: "keep pushing on BAO"; "qIDP ---> q-ILP".
- Same rules: no fitting; no measured value in a statement; observations only in the comparison section.

## q-ILP reading

"q-ILP" is the Frobenius positivity ILP of `def:stable-atom` (G(q)x ≥ 0, x integral), whose LP-boundary vanishing is called a categorical phase transition in `confinement-level-properties`. The proved baryon threshold q_N used in round 1 is `FrobeniusFeasible` for the single word V³ (positivity of every weighted block trace), i.e. the one-word case of that positivity cone. Round 1's thresholds are therefore q-ILP feasibility edges. Caveat to report: the full stable-atom ILP with the Gram matrix over all primitives is not what the Lean proves.

## Planned steps

S1. Epoch placement (comparison only). Using the corpus elasticity κ_α(q₀) ≈ −6.8334 (`gabriels-horn-differential-redshift-comparison`), a bound |Δα/α| at recombination translates into |u| = |Δα/α|/|κ_α|. Compare with the nearest q-ILP threshold from round 1 (u = 1.525e-3). Prediction: no q-ILP transition can occur between recombination and today; the baryon edges (u ≈ 0.35) lie before recombination.
S2. Reduction (standard physics, QOU microphysics). Hydrogen-only Saha recombination at x_e = 1/2 gives y = B/T_rec as a function of η and α alone (B = α²m_e/2). Then the baryon loading R_rec = (45ζ(3)/(2π⁴))·η·(m_p/m_e)·(2y/α²), the sound speed c_s/c = 1/√(3(1+R)), and, in a radiation + matter Friedmann background (Λ ignored; neutrinos N_eff = 3.044, standard, not QOU), the two dimensionless BAO ratios
   - ρ₁ = r_s / τ_rec (sound horizon over particle horizon),
   - ρ₂ = r_s · (aH)_rec / c,
   are functions of η and f_c = ω_c/ω_b only, with α from QOU (Form C, conditional: 1/α = 137.035999174) and m_p/m_e the calibration input. No G, no H₀, no T_CMB enter.
S3. Tabulate ρ₁, ρ₂, R_rec, c_s, T_rec/B over η ∈ {1e-11 … 1e-8} and f_c ∈ {0, 5}. f_c = 0 is the "no dark matter derived" case.
S4. Sensitivity of ρ₁ to α: ∂ln ρ₁/∂ln α, so it is clear how much QOU's α precision matters (expect negligible).

## Predictions / criteria

- No length in Mpc will be produced (needs T_CMB and H₀, or G).
- The open inputs that block a QOU BAO prediction are exactly η and f_c (plus N_eff from standard physics). No attempt is made here to produce η; any value of η is a scan point, never a fit.
- Comparison (after the table is fixed): Planck 2018 r_* ≈ 144.4 Mpc and conformal time at recombination ≈ 280 Mpc give r_*/τ_* ≈ 0.51. Saha recombination is earlier than the real (Peebles) one, so ρ₁ from S2 at the observed η, f_c is expected within ~10 % of that, not better.
