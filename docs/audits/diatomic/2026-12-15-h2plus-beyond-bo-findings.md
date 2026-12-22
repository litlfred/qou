# H₂⁺ beyond Born–Oppenheimer: adiabatic and nonadiabatic findings (2026-12-15, issue 14736)

Scope (a). Conditional on `PressureGreenCoulomb` (as the Born–Oppenheimer step). Nothing wired. Exploratory (mpmath), to be carried into the certified chain. Preregistrations committed first: [adiabatic](2026-12-15-h2plus-adiabatic-preregistration.md) (`1207055b1`), [nonadiabatic](2026-12-15-h2plus-nonadiabatic-preregistration.md) (`0d0b043e0`). Probes: `computations/probes/h2plus/h2plus_adiabatic_probe.py`, `h2plus_adiabatic_levels.py`, `h2plus_nonadiabatic_probe.py`; witnesses beside them. The only model number is still M = m_p/m_e (CAL-2).

## Result

| Quantity (cm⁻¹) | Born–Oppenheimer | + adiabatic | + nonadiabatic | Target (three-body, nonrelativistic) |
|---|---|---|---|---|
| ΔG_{1/2} | 2192.0213 (+0.042 %) | 2191.3003 (+9.2 × 10⁻⁵) | **2191.09991 (+1.8 × 10⁻⁷)** | 2191.09952 |
| G(2) − G(0) | 4256.7099 | 4255.3733 | **4254.99035 (+2.0 × 10⁻⁷)** | 4254.98950 |
| E(0,1) − E(0,0) | 58.2652 | 58.23429 | **58.2319507 (−1.7 × 10⁻⁸)** | 58.2319517 |
| E(0,2) − E(0,0) | 174.3310 | 174.23860 | **174.231599 (−1.6 × 10⁻⁸)** | 174.231602 |
| D₀ | 21375.9304 | 21379.1924 | **21379.30114 (+4.1 × 10⁻⁷)** | 21379.29234 |

With the two corrections the H₂⁺ rovibrational ladder agrees with the full three-body nonrelativistic values to a few parts in 10⁷, still with no fitted parameter. The remaining 0.0004 cm⁻¹ in ΔG and 0.009 cm⁻¹ in D₀ are the size of the one term preregistered as neglected (the second-order nonadiabatic potential δ𝓔_na, order (m_e/M)² E_h) plus higher orders.

## Ingredients
- E_ad(2 a₀) = 2.5914 × 10⁻⁴ E_h (56.9 cm⁻¹); E_ad(10 a₀) · 2M = 0.9952.
- W_∥(2) = 0.08668, W_⊥(2)/R² = 0.01890; at R = 10: W_∥ = 0.1339, W_⊥/R² = 0.1216.

## Predictions, scored as written
- Adiabatic: A0a (E_ad(10) within 1 % of 1/(2M)) **held** (−0.48 %). A0b (E_ad(2) between 1/(2M) and 2/M) **failed**: E_ad(2) = 0.952/(2M); the correction is smaller near equilibrium than at dissociation, which is what makes D₀ grow. A1 to A4 **held**.
- Nonadiabatic: NA0 (W at R = 10 within 5 % of 1/8) **failed** for W_∥ (+7.1 %); W_⊥/R² is −2.7 %. The derived 1/8 is the R → ∞ limit; at R = 10 the polarisation of the atom by the proton is still visible. Basis-converged (unchanged from 66 to 117 functions). NA1 to NA4 **held**, each by a wide margin.
- One coding error was found and fixed before the scored run: the η-chain-rule term of ∂_Rψ was first written with the wrong monomials (W_∥(10) = 0.077); the corrected run is the one reported.

## What this says
- The whole gap of the Born–Oppenheimer step (0.04 to 0.06 %) was the clamped-nucleus approximation, as stated in the reply to the owner; basis error and relativity were not involved.
- Every correction is computed from the same two-centre wavefunction and the CAL-2 mass ratio. Nothing from the braid side enters beyond the Coulomb input, so the result tests that input (Conditional on `PressureGreenCoulomb`) at the 10⁻⁷ level for H₂⁺.
- Next: the α² terms (mass-velocity, Darwin; spin-orbit vanishes for this Σ state at first order), then comparison with the measured fundamental 2191.126614(17) cm⁻¹, where QED (order α³) is the last piece.
