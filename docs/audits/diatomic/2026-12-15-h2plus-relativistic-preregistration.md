# H₂⁺ beyond Born–Oppenheimer, step 3: the α² (Breit–Pauli) terms (preregistration, 2026-12-15, issue 14736)

Owner, 2026-12-15 14:18Z: "and relaticits". Written and committed **before** the code that computes it exists. Scope (a), nothing wired, exploratory.

## Method (fixed now)
One electron, two protons (Z = 1). The order-1/c² Hamiltonian is the one reduced from Dirac–Coulomb in the Bohr/Zeeman thread (`QOU/Observations/DiracCoulombReduction.lean`, branch `claude/dirac-coulomb-fine-structure-2026-12-15`, stated for any potential, so for the two-centre V). For the 1sσ_g state spin–orbit vanishes at first order (Σ state, ⟨L_z⟩ = 0), leaving, in E_h,
E_rel(R) = α² [ −⟨p⁴⟩/8 + (π/2)(⟨δ(r₁)⟩ + ⟨δ(r₂)⟩) ],
with ⟨p⁴⟩ = 4⟨(E_el − V)²⟩, V = −1/r₁ − 1/r₂, and ⟨δ(r_i)⟩ = ψ(nucleus i)². ψ is the Rayleigh–Ritz state of the previous steps; ⟨V²⟩ by the same product Gauss–Legendre quadrature as the adiabatic step; ⟨V⟩ and E_el from the exact matrices. Level shifts to first order, ⟨χ|E_rel|χ⟩, with the χ of the adiabatic step. Nuclear-recoil relativistic terms (order α² m_e/M) are neglected, stated now.
- α: the corpus value is Conditional (canonical form open, bean qou-aemx); at the precision used here (α² multiplies a 10⁻⁵ correction) any α within 10⁻⁶ of CODATA 2022 gives the same digits, so the CODATA value is used and labelled.
- Dissociation limit: E_rel(∞) = −α²/8 (hydrogen 1s: −5α²/8 + α²/2), check fixed in advance.

## Targets
Measured fundamental ΔG_{1/2} = 2191.126 614(17) cm⁻¹ (Doran et al. 2024). After this step the model still lacks QED (order α³), so the residual against the measurement is the QED part plus the neglected δ𝓔_na.

## Contamination
I know the measured value and the nonrelativistic three-body value (difference +0.0271 cm⁻¹, which is relativistic plus QED together). I do not know how it splits.

## Predictions
- **R0 (check).** E_rel(10 a₀) within 5 % of −α²/8.
- **R1.** E_rel(R) < 0 for every R in [1, 5] a₀.
- **R2.** |relativistic change in ΔG_{1/2}| < 0.1 cm⁻¹.
- **R3.** After this step, |ΔG_{1/2} − 2191.126614| < 0.02 cm⁻¹.
