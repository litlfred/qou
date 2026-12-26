# Helium: finite nuclear mass and order-α² terms in the Hylleraas basis — preregistration

2026-12-15, written before the probe first runs. Thread "Derive the Lamb 11/24 and helium".
Owner card 2026-12-15, option *"Finite mass + alpha^2 terms"*. Stacked on PR #14785
(`computations/probes/helium_hylleraas/`).

## Question

How much of the gap between the nonrelativistic helium ground state and the measured
ionisation energy is closed by (i) finite nuclear mass and (ii) the order-α² Breit–Pauli
terms, all evaluated as expectation values in the Hylleraas ground states of PR #14785?

## Inputs (named)

- The ground states c_ω (ω = 4, 6, 8) and ζ_ω of `helium-hylleraas.witness.json`.
- One-body α² operators (mass-velocity −P⁴/8, Darwin (1/8)∇²V) from the Dirac–Coulomb
  reduction of the thread "Derive Bohr hydrogen and Zeeman" (`QOU/Observations/
  DiracCoulombReduction.lean`, `first_order_hamiltonian`, j = 1/2, k = α²/8 in Hartree units),
  applied with V the full Coulomb potential (nucleus + electron–electron), which gives the
  one-body Darwin (πZ/2)α²Σδ(rᵢ) and the two-body Darwin −πα²δ(r₁₂).
- Electron spin g = 2 (PR #14740, twisted Dirac square).
- Magnetic electron–electron (Breit) terms: spin–spin contact −(8π/3)α² s₁·s₂ δ(r₁₂)
  (= +2πα²δ(r₁₂) in the singlet) and orbit–orbit
  −(α²/2) p₁·[(1 + r̂₁₂r̂₁₂)/r₁₂]·p₂. These come from transverse photon exchange and touch the
  owner ruling of 2026-11-16 (no virtual photons); they are computed and **reported apart**,
  never folded silently into the headline.
- Finite mass: ε = m_e/M_nucleus kept as a symbol. To first order in ε,
  E = E_∞(1 − ε) + ε⟨p₁·p₂⟩. ε enters only the comparison.
- α: kept as a symbol in all formulas; a numerical α appears only in the comparison.

## Method (fixed in advance)

- Basis functions rewritten in (r₁, r₂, r₁₂) as (r₁+r₂)^a (r₁−r₂)^{2b} r₁₂^c e^{−ζ(r₁+r₂)}.
- Matrix elements of S, P₁⁴ (as ∫(∇₁²φ)(∇₁²φ′)), p₁·p₂, δ(r₁), δ(r₁₂) and orbit–orbit are
  computed in exact arithmetic over ℚ ⊕ ℚ·ln 2 ⊕ ℚ·π² (the integrals over r₁₂ and then
  x = |r₁ − r₂|/(r₁ + r₂) reduce to ∫xⁿ, ∫xⁿ ln x, ∫xⁿ/(1 ± x), ∫xⁿ ln x/(1 ± x) on [0, 1]).
- Expectation values cᵀOc / cᵀSc with c the 50-digit eigenvector (mpmath) at the recorded ζ.

## Consistency checks (must pass, else stop)

1. One-function state e^{−ζ(r₁+r₂)}: ⟨P₁⁴⟩ = 5ζ⁴, ⟨δ(r₁)⟩ = ζ³/π, ⟨δ(r₁₂)⟩ = ζ³/(8π),
   ⟨p₁·p₂⟩ = 0 exactly.
2. Virial: ⟨T⟩ = −E_ω to the accuracy of the variational state (|⟨T⟩ + E_ω| < 10⁻⁴ at ω = 8).

## Predictions

3. ⟨δ(r₁)⟩, ⟨δ(r₁₂)⟩, ⟨P₁⁴⟩ and ⟨p₁·p₂⟩ change by less than 1 % between ω = 6 and ω = 8.
4. With E_α²(Coulomb part) + E_Breit + finite mass, the predicted ionisation energy differs
   from the measured one (NIST, comparison only) by less than 5 cm⁻¹, the size expected of the
   omitted order-α³ QED terms (Lamb shift of the helium ground state, about 1.4 cm⁻¹ in the
   literature). Without the Breit terms the gap is larger than with them.

## Not in scope

QED (order α³ ln α and beyond), nuclear size, and the full no-pair Dirac–Coulomb model.
