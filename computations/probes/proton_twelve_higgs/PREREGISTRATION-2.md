# Preregistration 2: the 12 as a Yukawa self-energy ratio (2026-12-13, before computing)

Owner asked "try" after PR #14139 named an electron Yukawa as the one thing that could change the
verdict. In this framework m_e is CAL-1, so an electron Yukawa only says how m_e is built; the only
test that does not need an underived normalisation is a **ratio** in which the m_e scale and the h²
cancel.

## Fixed definition (chosen now, not after looking)

For a braid word w ∈ H₃, the Yukawa self-energy is
E(w) = Σ_{i=0,1} F(w · Y_i · Ȳ_i), with Y_i = Π_L(σ_i)·σ_j⁸·Π_R(σ_i), Ȳ_i = Π_R(σ_i)·σ_j⁸·Π_L(σ_i),
j the other generator, Π_L(σ) = σ + q⁻¹, Π_R(σ) = σ − q, F(x) = tr_D(x)·[3]_q!/q³ (convention D).
Ratio R(q) = E(β_Bor)/E(e), β_Bor = (σ₀σ₁⁻¹)³ (ruled photon form), e = σ₀σ₁σ₀ (ruled electron).

## Pass rule (all three needed for a candidate reading; even then not a derivation without the owner)

1. R(1) ∈ {6, 12} (12 = 2·6: per nucleon half, or whole).
2. q-independence: the (q−1) and (q−1)² coefficients of R vanish, or are below 0.01·R(1)·... i.e.
   |a| ≲ 0.01 in R = R(1) + a·h² + …, the bound from the 2026-11-21 audit.
3. Selection guard: the decoy family (middle word σ_j⁴ (W), σ_j⁶ (Z), σ_j⁸; Ȳ with σ_j⁸ or σ_j⁻⁸)
   is computed too. If the hit is not specific to the Higgs word σ⁸ with Ȳ = σ⁸, it is generic, not
   a derivation.

Prediction: fails rule 2 (every trace of β_Bor moves at O(h²) with order-1 coefficients), so a
negative. If rule 1 holds by chance it is reported, flagged as one more reading among many.
No measured value enters. Exact sympy.
