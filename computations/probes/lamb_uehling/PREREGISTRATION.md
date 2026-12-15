# Lamb constant, vacuum-polarisation piece −1/5: preregistration

2026-12-15, before any probe code or Lean for this step. Thread "Derive the Uehling −1/5 Lamb
piece". Companion bookkeeping: `../lamb_two_vertex/RELATIVISTIC-CONSTANT.md` (the −1/5 row).

## Literature first

- E. A. Uehling, Phys. Rev. 48 (1935) 55: the one-loop pair correction to the Coulomb potential.
- G. Källén and A. Sabry, Kgl. Dan. Vid. Selsk. Mat.-Fys. Medd. 29 (1955) no. 17: the spectral
  (dispersive) form of the photon self-energy.
- V. B. Berestetskii, E. M. Lifshitz, L. P. Pitaevskii, *Quantum Electrodynamics*, §§ 113–114
  (spectral density of the pair, the Uehling potential) and § 123 (its share of the Lamb shift).
- M. I. Eides, H. Grotch, V. A. Shelyuto, Phys. Rep. 342 (2001) 63, Table 2: the −1/5.

Standard route. The renormalised photon self-energy at small momentum transfer is
Π(q²) = −(α/15π) q²/m² + O(q⁴). In position space this is a contact term
δV = −(4α(Zα)/15 m²) δ³(r); in an S state it shifts the level by −4α(Zα)⁴ m/(15 π n³), which is
−1/5 of the Bethe unit 4α(Zα)⁴ m/(3π n³).

## What this step does and does not claim

It does **not** derive the pair spectral weight from the corpus photon word
`1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`. The corpus has no relativistic electron propagator (see the 11/24
row), so the weight is a named premise. This step makes the −1/5 a **conditional** result: it
isolates exactly which premises carry it, proves every step between them ring-first, and
identifies which premise fixes the number (the spin of the pair).

Premises (each a named hypothesis in the Lean, none a measured value):
- U-a (spectral form). The q² slope of the subtracted self-energy is the second inverse moment
  of the pair spectral weight: Π'(0) = (α/3π) ∫_{4m²}^∞ ds ρ(s)/s².
- U-b (pair weight, spin ½). ρ(β) = β(3 − β²)/2 with β = √(1 − 4m²/s), the angle average of the
  pair current 1 + cos²θ + (1 − β²) sin²θ; the 2/3 angle average is the trace fact already in
  `PhotonModeLatticeTrace` (3⟨cos²θ⟩ = 1).
- U-c (S-state contact). ⟨δ³(r)⟩ = (Zαm)³/(π n³) for an S state.

## Statements to prove in Lean (ring-first, no division, no fractions)

S1 (β-moment). Under s = 4m²/(1 − β²) the moment ∫ ds ρ/s² equals (1/4m²) ∫₀¹ β²(3 − β²) dβ.
Certificate: F = 5β³ − β⁵ has F′ = 5·(3β² − β⁴), F(1) − F(0) = 4, so 5·∫₀¹ β²(3 − β²) dβ = 4.
S2 (Feynman-parameter cross-check). G = 6x⁵ − 15x⁴ + 10x³ has G′ = 30 x²(1 − x)², G(1) − G(0) = 1,
so 30 ∫₀¹ x²(1 − x)² dx = 1; the two routes agree, (1/3)(1/4)(4/5) = 2/30, i.e. 4 · 30 = 2 · (3 · 4 · 5)
(both give 1/15).
S3 (angle average). From 3a = 1 (a = ⟨cos²θ⟩): 3(1 + a + (1 − β²)(1 − a)) = 2(3 − β²), and for a
scalar pair 3 · (1 − a) β² = 2 β².
S4 (Lamb normalisation). If 15 ΔE = −4K and 3 E₀ = 4K, and 3 is not a zero divisor, then
5 ΔE + E₀ = 0: the piece is −1/5 of the Bethe unit.

## Predictions

P1. S1–S4 compile with axioms at most propext, Classical.choice, Quot.sound; no sorry.
P2 (exact probe, sympy rationals). The dispersive moment, the Feynman-parameter slope and the
polynomial certificates all give Π'(0) m² = α/(15π) and a Lamb bracket of exactly −1/5.
P3 (spin discriminates; the falsifier of U-b). With a scalar pair, ρ_s = β³/4, the same chain
gives 1/8 of the spinor moment, a bracket of −1/40. So −1/5 is the spin-½ value, and a corpus
pair weight other than β(3 − β²)/2 would give a different number.
P4 (what stays open). U-a, U-b, U-c are not derived here. U-c is the Bohr S-state density
(sibling thread "Derive Bohr hydrogen and Zeeman from QOU"); U-a and U-b need a relativistic
pair loop on the photon line, the same missing object as the 11/24 row.
