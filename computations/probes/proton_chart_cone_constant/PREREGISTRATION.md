# Preregistration: proton chart sensitivity (P3) and truncated-cone constant (A)

Committed before the first run (plan of attack, docs/audits/2026-12-15-proton-law-plan-of-attack.md, §3 item 4 and §4 P3).

## Question
Can the weight-0 constant −12 of m_p/m_e = 2·Vol(4₁)·F_Bor(q)/ħ_q² − 12 come from the first term,
either (P3) by re-expanding it at q = 1 in another chart, or (A) as a boundary term of the truncated cone
sum Σ_{a,b<N} (Δ_p²F)(p^{a+b}) = F(1) − 2F(pᴺ) + F(p²ᴺ)?

## Inputs (exact, no measured values)
F_Bor(p) = −(1+p²+p⁴)(p¹²−3p¹⁰+2p⁸−4p⁶+2p⁴−3p²+1)/(p⁴(1+p²)), p = q⁻¹ (F_Bor(1) = 6).
Charts, all vanishing to first order at q = 1, declared in advance (4 trials):
ħ = 1 − p; h = q − 1; X = log-free symmetric chart q^{1/2} − q^{−1/2} squared replaced by its square
X² := (q − 1)²/q (so X² = q + q⁻¹ − 2, ring-level); c = q·ħ² (as a squared chart).

## Measured quantity
For each chart χ, the Laurent coefficients c₀, c₁, c₂ of F_Bor/χ² at q = 1 (exact rationals).
The constant term of the first summand is 2·Vol·c₂.

## Pass criteria
P3 hit: some chart has a Vol-free (rational, Vol-independent) constant in the first summand.
A hit: the boundary terms F(1) − 2F(pᴺ) + F(p²ᴺ) contain a constant not of the form F(x) (i.e. not in the
image of the volume function), for F any function with values in the regulator line.

## Expected (prior)
Both negative by homogeneity: every term of the first summand is (rational in q)·Vol, and every
boundary term is a value of F. Recorded as a structural negative with the exact c₀..c₂ table.
Trial count: 4 charts + 1 cone identity = 5.
