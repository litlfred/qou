# Electron anomalous moment from real-photon Compton scattering (preregistration)

2026-12-15. Written before any code for this probe exists. Thread "Derive the anomalous
moment α/2π". Goal: a route to a_e = α/(2π) that uses only real (on-shell) photons, as the
owner ruling "virtual photons do not exist in QOU" (2026-11-16, re-confirmed 2026-11-21)
requires. The Schwinger one-loop vertex is a virtual-photon loop and is not used.

## Literature (read first)

- Pascalutsa, Holstein, Vanderhaeghen, "A derivative of the Gerasimov-Drell-Hearn sum rule",
  arXiv:hep-ph/0407313 (2004). Differentiating the GDH sum rule with respect to a bare Pauli
  coupling κ₀ at κ₀ = 0 gives a sum rule *linear* in κ (their Eq. 10):
      (4πα/M²) κ = (1/π) ∫₀^∞ (dω/ω) Δσ₁(ω),
  Δσ₁ = ∂_{κ₀}(σ_{3/2} − σ_{1/2}) at κ₀ = 0, computed from the *tree* Compton graphs
  (real photon in, real photon out). Their Eq. 12, with x = ω/M:
      Δσ₁ = (2πα²/(M² x)) [6 − 2x/(1+2x)² − (2 + 3/x) ln(1+2x)],
  and their Eq. 13 states (1/π)∫ dω/ω Δσ₁ = 2α²/M², hence κ = α/(2π).
- Gerasimov (1966), Drell and Hearn (1966): the GDH sum rule (low-energy theorem + unsubtracted
  dispersion relation). Cited, not proved here.
- Drell and Pagels, Phys. Rev. 140, B397 (1965): dispersive a_e from on-shell intermediate
  states. Background only.
- Barut and Kraus / Barut and Dowling (self-field QED, 1983-1989): α/(2π) without field
  quantisation. Background only (alternative route, not used here).

## What the probe checks (no measured value anywhere)

Stage 1 (integral). Let g(x) = 6 − 2x/(1+2x)² − (2 + 3/x) ln(1+2x) and
I = ∫₀^∞ g(x)/x² dx. Eq. 10 + Eq. 12 give κ = (1/(4π²α))·(2πα²)·I·... ; precisely
(4πα/M²)κ = (1/π)(2πα²/M²) I, so κ = α I/(2π). Schwinger's value is I = 1.

- P1. I = 1 exactly: sympy finds an elementary antiderivative F with F' = g/x² (checked
  symbolically) and lim_{x→∞} F − lim_{x→0⁺} F = 1 exactly. Cross-check by mpmath quadrature
  at 50 digits, |I − 1| < 1e-40.
- P2. g(x)/x² → 4 as x → 0⁺ (integrable at 0) and g(x) ~ −2 ln x as x → ∞ (integrable at ∞).
- P3 (Lamb bridge, ring identity). With the Pauli contact shift of an S level,
  ΔE = a (Zα)⁴ m / n³, the Bethe-form constant gains C_a = 3π a/(4α); at a = α/(2π) this is
  3/8 exactly (the piece the corpus now imports).

Stage 2 (cross section; separate run, same preregistration). Re-derive Δσ₁ of Eq. 12 from the
tree Compton amplitudes with a Pauli term κ₀ σ^{μν}F_{μν}, using Cl(1,3) trace algebra
(sympy), helicity difference, and the angular integral.

- P4. The re-derived Δσ₁ equals Eq. 12 identically in x. If it differs, the paper's Eq. 12 is
  reported as the discrepancy and Stage 1 is rerun on the re-derived form; no constant is
  introduced to restore I = 1.

## Rules

Exact sympy where possible; mpmath 50 dps for the quadrature cross-check. A failure of P1 or
P4 is reported as a negative; nothing is wired into ACCURACY.md without the owner's consent.
