# Pre-registration: the framing-anomaly (ħ/24) reading of the proton 12

**Date:** 2026-12-18, written and committed before the run. Owner card tap 16:37:18Z: *"Framing anomaly (c/24)"*. Thread "Derive the 12 in the proton mass formula". Bean qou-694w.

## Reading under test
The energy reading proved in `ProtonSecondFunctional.neg_deriv_expansion` says that if S(ħ) = a/ħ + δ log ħ + b + cħ, then −S′ = a/ħ² − δ/ħ − c. So the constant of a mass is the ħ¹ coefficient of S, which is the two-loop invariant S₂.

Dimofte–Garoufalidis (arXiv:1202.6268, §1.7) show that the state integral fixes S₂ only modulo (1/24)ℤ, because of a prefactor exp(ħc/24) with c ∈ ℤ. The reading: the 12 is such a free integer, a framing choice. Being free, it would be legitimately Selected.

## Conventions (fixed now)
- In DG, S₀ = i(Vol + i·CS) and the ambiguities are real (π²/6·ℤ in S₀, ℤ/24 in S₂). The real, well-defined direction of S₀ is i·Vol.
- The corpus uses a real parameter ħ, and its pole Vol/ħ² is real. This requires ħ_DG = ±i·ħ. Then −dS/dħ has pole ±Vol/ħ² and constant ∓i·S₂.
- The parameter difference between ħ_q = 1 − q⁻¹ and log q moves constants only by multiples of Vol. That is transcendental and is ignored here; the comparison is at ħ = log q.
- Pole matching: 2·Vol(4₁)·F_Bor(1) = 12·Vol(4₁) = 2·Vol(M_{V³}). So the proton law is κ = 2 times the energy of M_{V³}, and the muon law is κ = 1 times the energy of 4₁.

## Arms and pass rules (fixed now)
- **A1 (structural).** Under ħ_DG = ±iħ, does the real ambiguity ℤ/24 of S₂ land in the real part of the mass constant? Answered by the conventions above: the constant is ∓i·S₂, so a real shift of S₂ gives an imaginary shift of the mass. **Pass** only if that argument is wrong. It is checked numerically by perturbing the flattening, which moves Re S₂ only.
- **A2 (new computation).** For the proton law's constant −12 to come from S₂, it needs |Im S₂(M_{V³})| = 6. Compute Im S₂ on the regular 12-tetrahedron triangulation of M_{V³} (DG formula; Im S₂ does not depend on the flattening). **Pass:** |Im S₂| = 6 to 30 digits.
- **A3 (muon, already known).** The muon law has no constant, so it needs Im S₂(4₁) = 0. DG's value is 11/(72√3) ≠ 0, so A3 fails before the run. This is stated now so that the failure is not hidden.

A pass of A2 with A3 failed is a reading for an owner card, not a derivation. No measured value enters.
