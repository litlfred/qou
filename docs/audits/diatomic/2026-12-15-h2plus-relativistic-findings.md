# H₂⁺ beyond Born–Oppenheimer, step 3: the α² (Breit–Pauli) terms (findings, 2026-12-15, issue 14736)

Preregistration: [`2026-12-15-h2plus-relativistic-preregistration.md`](2026-12-15-h2plus-relativistic-preregistration.md), committed before the code existed. Probe: [`computations/probes/h2plus/h2plus_relativistic_probe.py`](../../../computations/probes/h2plus/h2plus_relativistic_probe.py); witness `h2plus-relativistic.witness.json`; node cache `h2plus-relativistic-nodes.json`. Scope (a), exploratory, nothing wired.

## What was computed
E_rel(R) = α²[−⟨p⁴⟩/8 + (π/2)(⟨δ(r₁)⟩ + ⟨δ(r₂)⟩)], ⟨p⁴⟩ = 4⟨(E_el − V)²⟩, at the same 32 Chebyshev nodes on [0.7, 6.5] a₀ as the adiabatic and nonadiabatic steps, with the Rayleigh–Ritz state (basis ξ^i η^{2j} e^{−aξ}, i ≤ 9, j ≤ 4).
- Norm and ⟨V⟩ are exact polynomial-exponential moments.
- ⟨V²⟩ carries 1/(ξ² − η²). The η integral is done in closed form, ∫ η^{2k}/(ξ² − η²) dη = ξ^{2k}·(1/ξ)ln((ξ+1)/(ξ−1)) − Σ_{m<k} ξ^{2(k−1−m)}·2/(2m+1), leaving one ξ integral with an integrable log singularity at ξ = 1 (tanh–sinh quadrature, 40 digits).
- ⟨δ(r_i)⟩ = ψ(nucleus)², read off the coefficients (ψ(ξ=1, η=±1) = e^{−a}Σc).
- Level shifts to first order, ⟨χ|E_rel|χ⟩, with the χ of the adiabatic step, added to the nonadiabatic levels.
- α is the CODATA 2022 value, labelled as a measured input (the corpus α is Conditional, bean qou-aemx); it enters only as the prefactor of a 10⁻⁵ correction.

| R (a₀) | E_el | ⟨V⟩ | ⟨V²⟩ | ⟨δ(r_i)⟩ each | E_rel/α² |
|---|---|---|---|---|---|
| 1 | −1.451786313 | −2.424534809 | 8.320512962 | 0.43353 | −0.332209 |
| 2 | −1.102634214 | −1.704692472 | 4.137559555 | 0.20967 | −0.138332 |
| 10 | −0.600578376 | −1.097122047 | 2.199755929 | 0.15815 | −0.124470 |

The nuclear density is the least accurate number here: a polynomial times e^{−aξ} has no exact cusp, so ⟨δ⟩ is good to about 1 %, not to the 10⁻¹⁰ of E_el. At R = 10 the basis is also poor (as the adiabatic step found), which shows as ⟨δ⟩ = 0.158 against the separated-atom 1/(2π) = 0.159.

## Scores

| | Prediction | Result | |
|---|---|---|---|
| R0 | E_rel(10) within 5 % of −α²/8 | −0.12447 α² (−0.42 %) | pass |
| R1 | E_rel < 0 on [1, 5] | negative at every node | pass |
| R2 | \|relativistic change in ΔG\| < 0.1 cm⁻¹ | +0.03631 cm⁻¹ | pass |
| R3 | \|ΔG − 2191.126614\| < 0.02 cm⁻¹ | 2191.13622, residual +0.00961 cm⁻¹ | pass |

Relativistic shifts (cm⁻¹): D₀ +0.1379, ΔG₁/₂ +0.03631, G₂ − G₀ +0.06888, N = 1 +0.002139, N = 2 +0.006380.

## Reading
- The model chain is now Coulomb → Born–Oppenheimer → adiabatic → nonadiabatic → α². Against the measured fundamental 2191.126614(17) cm⁻¹ the residual is +0.0096 cm⁻¹ (4.4 ppm), where Born–Oppenheimer alone was off by about 0.9 cm⁻¹.
- The preregistration noted that relativity plus QED together move ΔG by +0.0271 cm⁻¹ from the nonrelativistic value. This step gives +0.0363 for relativity, so the remaining −0.0096 is the QED (α³) part plus the neglected second-order nonadiabatic potential. That split was not known in advance; it is a consequence, not an input.
- The α² term has the opposite sign to what one might guess from the atom: E_rel is more negative at small R (−0.33 α² at R = 1) than at large R (−0.125 α²), so it deepens the well, which raises the vibrational spacing.

## Limits and next steps
- Exploratory, not certified: mpmath eigenvectors, 1D quadrature, sinc DVR. Under the nonexact-compute ratchet this probe crosses, like the adiabatic and nonadiabatic ones; the PR stays draft until the certified chain (C2–C4) replaces them or they are retired to fsh-guts.
- The cusp error in ⟨δ⟩ (about 1 %) moves ΔG by roughly 10⁻⁴ cm⁻¹, below the residual.
- Next physics step would be the α³ QED terms (Bethe logarithm), shared with the Lamb/helium thread.
