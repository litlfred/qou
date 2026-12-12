# Pre-registration: the energy readout of the quantum volume (2026-12-07)

Follows `PREREGISTRATION.md` in this directory. Owner asked (19:08Z) how the quantum-volume
result can close gaps. Nothing is wired; no measured value enters a proof.

## Disclosure

A quick look at E(q₀) was run before this file (thread reply 19:1xZ: two-pin +0.0017 %). That
look is not a preregistered test. The predictions below are worked by hand from the series;
the confirmatory tests are the q → 1 scaling of the second-order coefficient and the 60-dps
values against the bar.

## Object

E(q) := −ħ_q² · ∂_{ħ_q}(Q_J/ħ_q) = Q_J − ħ_q·∂_{ħ_q}Q_J, with Q_J from `PREREGISTRATION.md`.
This is the energy (ħ-derivative) reading that the 2026-12-06 Kashaev audit (K3) found to be
the only reading of order Vol/ħ², now taken at real q, where the Kashaev family cannot be
evaluated (K4a). Relation: m_μ/m_e = E(q)/ħ_q².

## Predictions (by hand)

- **E1.** With p = 1 − ħ, 1/[n]_p = (1/n)·(1 + (n − 1)ħ/2 + (n² − 1)ħ²/12 + O(ħ³)), so
  Q_J = Vol + c₁ħ + c₂ħ² + O(ħ³), c₁ = π/3 − Cl₂(π/3), c₂ = (√3/2 − Cl₂(π/3))/6 ≈ −0.024820.
- **E2.** The energy readout cancels the linear term exactly (Lean target): E = Vol − c₂ħ² + O(ħ³)
  = Vol + 0.024820·ħ² + O(ħ³).
- **E3.** At q₀, E/Vol − 1 ≈ 0.02482·ħ_q²/Vol ≈ +1.2 × 10⁻⁴; muon-only ≈ +0.012 %; two-pin
  ≈ |D|·that ≈ +0.0016 %.

## Bar

- **B1:** (E − Vol)/ħ_q² → 0.024820 at q = 1 + 10⁻ᵏ, k = 2, 3.
- **B2:** |m_μ relative residual| ≤ 2.112 × 10⁻⁷. Predicted: fails by about 80× (two-pin)
  and 600× (muon-only). E would still be the closest quantum volume tested.
