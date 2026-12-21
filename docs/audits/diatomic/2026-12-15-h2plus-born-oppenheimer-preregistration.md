# H₂⁺ rovibrational levels from the two-centre Coulomb problem and Born–Oppenheimer: preregistration (2026-12-15, issue 14736)

Owner card 2026-12-15 13:27Z, option chosen verbatim: "H2+ via Coulomb + Born-Oppenheimer". Scope (a). Written and committed **before** the probe `computations/probes/h2plus/h2plus_bo_probe.py` exists or runs. Nothing is wired, no ACCURACY row, no content block.

## Why this route
Every diatomic ladder tried so far (q-rotor, q-number vibrational ladder, issue 13793) read the levels from braid objects directly and missed (rotor +4.5 % at E₃/E₁, vibrational ladder of the wrong sign). A molecular spectrum is two steps: the electronic energy U(R) at fixed nuclei, then nuclear motion in U(R). This probe supplies step one from the Coulomb input the Bohr work already proves conditionally, and makes step two pure mathematics.

## Inputs and conditionality
- **Conditional on** the Coulomb input of the hydrogen ladder: `PressureGreenCoulomb` (`QOU/Observations/RydbergPressureGreen.lean`) and the scale reading κ = αħc, τ = ħ²/(2m_e) (Bohr survey, 2026-12-15). Under it the nonrelativistic H₂⁺ Hamiltonian in Hartree units is H = −∇²_e/2 − ∇²_R/(2μ) − 1/r₁ − 1/r₂ + 1/R.
- In Hartree units the **only** number is the mass ratio m_p/m_e, the CAL-2 calibration (proton pin), μ = m_p/2. No other input. α and m_e (CAL-1) enter only the unit E_h = α²m_e c², which cancels in every ratio below.
- Unit conversion E_h → cm⁻¹ by 2R∞ (CODATA 2022) at the comparison boundary only. The unit-free ratios (P5) need no conversion.

## Method (fixed now)
1. **Step 1, electronic.** Prolate spheroidal coordinates ξ = (r₁+r₂)/R, η = (r₁−r₂)/R, p² = −E_el R²/2. Separation gives
   ((ξ²−1)X′)′ + (−A + 2Rξ − p²ξ²)X = 0 and ((1−η²)Y′)′ + (A + p²η²)Y = 0.
   1sσ_g, m = 0: Jaffé expansion X = (ξ+1)^σ e^{−pξ} Σ gₙ((ξ−1)/(ξ+1))ⁿ, σ = R/p − 1; even Legendre expansion Y = Σ f_l P_l(η). Both give three-term recurrences; (A, p) are the common zero of the two continued fractions (Bates, Ledsham and Stewart 1953; Leaver 1986). U(R) = E_el(R) + 1/R. mpmath, ≥ 40 digits; continued fractions deepened until the result is stable to 25 digits.
2. **Step 2, nuclear.** Radial equation −χ″/(2μ) + [U(R) + N(N+1)/(2μR²)]χ = Eχ, solved by a sinc discrete-variable representation on R ∈ [0.6, 7.0] a₀, grid refined until the levels below are stable to 10⁻⁴ cm⁻¹. Pure Born–Oppenheimer: no adiabatic (diagonal) correction, no nonadiabatic, relativistic or QED terms.
3. Also reported: Dunham-type constants R_e, ω_e, B_e from derivatives of U at R_e, for the record.

## Non-exactness disclosure
Steps 1 and 2 find roots and eigenvalues by iteration. This is a new non-exact compute file under the `nonexact-compute` strangler ratchet. It will not be put on a merge path without the owner's decision (admit as a material-side probe, keep the findings only, or build a certified-interval version).

## Literature (first, per the corpus-grep checklist)
- Exact separation and continued fractions: Jaffé (1934), Z. Phys. 87, 535; Bates, Ledsham and Stewart (1953), Phil. Trans. R. Soc. A 246, 215; Leaver (1986), J. Math. Phys. 27, 1238. High-precision curves: Fernández and Garcia, arXiv:2107.01228 (Riccati–Padé).
- Three-body nonrelativistic levels (fully nonadiabatic): Korobov, arXiv:1706.10077, Table II.
- Measured fundamental: Doran, Hölsch, Beyer and Merkt, arXiv:2401.09194: ΔG_{1/2} = 2191.126 614(17) cm⁻¹; theory with QED 2191.126 626 cm⁻¹ (Korobov, Hilico, Karr, PRL 118, 233001, 2017).

## Targets (comparison columns only; nonrelativistic three-body values, Korobov Table II, cm⁻¹)
| Quantity | Target |
|---|---|
| D₀ = dissociation energy of (v=0, N=0) | 21379.2923 |
| ΔG_{1/2} = E(1,0) − E(0,0) | 2191.0995 |
| G(2) − G(0) | 4254.9895 |
| E(0,1) − E(0,0) | 58.2320 |
| E(0,2) − E(0,0) | 174.2316 |

The nonrelativistic targets are used because the model has no relativistic or QED terms; the measured fundamental (2191.1266) is reported beside them. The two differ by 0.027 cm⁻¹ (1.2 × 10⁻⁵).

## Contamination
I know the textbook Born–Oppenheimer values R_e ≈ 2.00 a₀ and U(R_e) ≈ −0.6026 E_h, and the targets above were read in the literature step. Nothing is chosen from them: the method has no free choice once the Hamiltonian is fixed.

## Predictions
- **P1 (mathematics check, not a test).** R_e = 1.99719 a₀ and U(R_e) = −0.602634 E_h to the digits shown.
- **P2.** ΔG_{1/2} within 0.1 % of 2191.0995; the error is larger than 0.001 % (the missing adiabatic correction is of order m_e/μ times a vibrational energy).
- **P3.** E(0,1) − E(0,0) and E(0,2) − E(0,0) within 0.1 %.
- **P4.** D₀ within 0.1 %. The finite-mass dissociation limit (the H atom with reduced mass) is **not** used; the Born–Oppenheimer limit −1/2 E_h is, as the method states.
- **P5 (unit-free).** ΔG_{1/2} / [E(0,1) − E(0,0)] within 0.1 % of the target ratio 37.627.
- **P6.** G(2) − G(0) within 0.1 %.

## Decision rule
All of P2 to P6 holding means: the Coulomb input plus Born–Oppenheimer gives the H₂⁺ rovibrational ladder to better than 0.1 % with no fitted parameter, Conditional on `PressureGreenCoulomb`. Any miss is recorded as it is. Either way no ACCURACY row is added without an owner card.
