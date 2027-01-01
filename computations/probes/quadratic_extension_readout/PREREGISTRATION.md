# Preregistration: mass readouts in the quadratic extension of the vacuum ring (2026-12-27)

Committed before any run. Direction: litlfred, 03:29 UTC: "work on the quadratic extension of the vacuum ring for the muon. It's not a direct observable." Exploratory; the measured inputs stay out of every formal proof.

## Algebra (exact, checked by hand)
q is a root of x² − δx + 1 over the vacuum ring k = ℤ[δ]. Its conjugation is q ↔ 1/q. With ħ = 1 − 1/q: ħ·ħ̄ = 2 − δ, so ħ² = (δ − 2)/q.
- Muon law: m_μ/m_e = Vol/ħ² = q · Vol/(δ − 2) = q·a_μ, with a_μ = Vol/(δ − 2) in k[Vol].
- Proton law: tr_M(β_Bor) and [3]! are bar-even, so F_Bor = b·q⁻³ with b bar-even, and m_p/m_e = q⁻²·a_p − 12, with a_p = 2·Vol·b/(δ − 2).

## Three readouts, each stated once for every particle (a chiral element x of k(q)[Vol] gives a real mass)
- R0, as now: mass = x.
- R1, the norm: mass = √(x·x̄).
- R2, the trace: mass = (x + x̄)/2.
The electron is 1 under all three.

## Procedure
For each readout: solve the muon law alone for q > 1 (q_μ), then the proton law alone (q_p). Report the relative difference q_p/q_μ − 1, and the proton mass predicted at q_μ, as a relative miss in ppb.

## Inputs (CODATA 2022)
m_μ/m_e = 206.7682827 (relative σ 2.2 × 10⁻⁸), m_p/m_e = 1836.152673426.

## Verdict rule (fixed now)
Per readout: **removes** the tension if the proton miss at q_μ is within 3 × 22 ppb = 66 ppb; **worsens** it if it is larger in size than R0's; **reduces** otherwise. Three readouts are tried, so a single "removes" counts as one of three tries, not as evidence alone.
