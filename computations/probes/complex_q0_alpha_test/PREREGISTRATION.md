# Preregistration: a complex q₀ fixed by the muon and proton laws, tested on α (2026-12-27)

Committed before any run. Owner choices: "Pursue the bloch class" (03:01 UTC); readout "The modulus" (card tap 03:08:55 UTC). This is an exploratory probe. Its measured inputs stay out of every formal proof.

## Model (unchanged from main except that q is complex)
- Muon law: m_μ/m_e = Vol(4₁)/ħ_q², ħ_q = 1 − 1/q.
- Proton law: m_p/m_e = 2·Vol(4₁)·F_Bor(q)/ħ_q² − 12, F_Bor(q) = s·tr_M(β_Bor)·[3]_q!/q³, with tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/[2]², h = q − 1/q, [2] = q + 1/q. The sign s is the one that makes F_Bor positive at the real proton pin; it is then kept fixed, so F_Bor is analytic in q (this replaces |·|, as in the proton-law plan, posit P2).
- Readout: every mass ratio is the modulus of its complex value.
- Test quantity: α = q⁻¹/([9]_q [10]_q) (ruling 2026-11-22), read out by its modulus.

## Inputs (CODATA 2022)
m_μ/m_e = 206.7682827, m_p/m_e = 1836.152673426, 1/α = 137.035999177.

## Procedure
1. Real proton pin q_p and real muon pin q_μ: each law alone, q real.
2. Complex pin q_c = x + iy, y > 0: solve both moduli equations together (Newton in mpmath at 50 digits, started from q_p). Report whether a solution exists near the real axis, and its y. Its conjugate is the same solution.
3. Report the relative miss of α at q_p, q_μ and q_c.

## Verdict rule (fixed now)
- **Supports** a complex q₀: the miss at q_c is at least 10 times smaller than the smaller of the two real-pin misses.
- **Against**: the miss at q_c is larger than both real-pin misses.
- **Undecided**: anything else, or no solution in step 2.

Fixing q_c from the two laws is a fit with two parameters, so only step 3 counts as a test.
