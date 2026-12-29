# Preregistration: is the 12 in the proton identity a q-analogue?

Gap 13 (docs/audits/proton-identity-integer-12.md). Written 2026-12-24 **before** the probe has run.

## Question

The proton identity m_p/m_e = 2 Vol(4_1) F_Bor(q)/ħ_q² − c fixes q₀ with c = 12. The lepton relation m_μ/m_e = Vol(4_1)/ħ_q² then misses CODATA 2022 by about 211 ppb.

Turn the comparison around:
1. Solve the lepton relation exactly for q_μ, using the CODATA 2022 m_μ/m_e.
2. Compute c* = 2 Vol(4_1) F_Bor(q_μ)/ħ_{q_μ}² − m_p/m_e, using the CODATA 2022 m_p/m_e.
3. Propagate the CODATA uncertainties of both ratios to get σ(c*).

c* is the constant that would make both relations hold at once. This is a comparison with measured values. It is never an input to a proof, and nothing is fitted: the candidate list below is fixed now.

Conventions are those of q_pinning_50_digit.py: ħ_q = 1 − 1/q; [n]_q symmetric; F_Bor = |tr_M(β_Bor)| [3]_q!/q³, with the same closed form for tr_M.

## Candidates (closed forms in q, evaluated at q_μ; fixed before the run)

| | c(q) | Reading |
|---|---|---|
| A | 12 | the integer (status quo) |
| B | 2 [3]_q! | dim V_(2,1) · q-deformed \|S₃\| |
| C | 2 [3]_q!/q³ | the same, with F_Bor's normalisation |
| D | 2 F_Bor(q) | twice the Borromean observable (= 12 at q = 1) |
| E | 4 [3]_q | 12 = 4 · 3 as 4 [3]_q |

## Test

A candidate passes when |c(q_μ) − c*| ≤ 3 σ(c*). For each candidate we report (c(q_μ) − c*)/σ(c*).

## Expected outcome (stated before the run)

The existing 211 ppb muon miss means c* differs from 12 by an amount of order 10⁻³ to 10⁻², not zero. The candidates other than A differ from 12 by O(ħ²) ≈ 10⁻², so they may straddle c*.

- If **exactly one** of B–E passes and A fails, that candidate becomes a hypothesis to derive. It is still not a derivation: one number cannot single out a closed form.
- If **none** passes, the q-analogue route is ruled out at this precision.
- If **several** pass, the test cannot discriminate, and that is the result.

No paper text, Lean file or q₀ anchor changes on any outcome without an owner card.
