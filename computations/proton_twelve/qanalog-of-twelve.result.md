# Result: the 12 is not a q-analogue

Preregistration: `qanalog-of-twelve.prereg.md`, committed before the run (4b6029f7972). Witness: `qanalog-of-twelve.witness.json`. Inputs are CODATA 2022 m_p/m_e and m_μ/m_e, at 60 digits.

The constant that would make the proton identity and the lepton relation hold together is

**c\* = 11.999552 ± 0.000047.**

| Candidate | c(q_μ) | (c − c\*)/σ | Verdict |
|---|---|---|---|
| A: 12 | 12 | +9.5 | fail |
| B: 2[3]_q! | 12.2412 | +5123 | fail |
| C: 2[3]_q!/q³ | 8.9511 | −64633 | fail |
| D: 2 F_Bor(q) | 8.9383 | −64906 | fail |
| E: 4[3]_q | 12.1748 | +3716 | fail |

The prereg expected c\* to differ from 12 by 10⁻³ to 10⁻²; it differs by 4.5 × 10⁻⁴, below that range. The prereg also allowed for the q-analogues straddling c\*; none comes close.

## What it means

1. **Every q-deformation of 12 at order ħ_q² is ruled out**, by between 3,700 and 65,000 σ. The constant equals an exact integer to 37 ppm. A derivation therefore has to produce a q-independent count, such as a group order, a number of crossings or a number of tetrahedra, and not a quantum dimension. This rules out the q-analogue route, and it favours the counting readings in `docs/audits/proton-identity-integer-12.md`.
2. **The integer 12 itself fails at 9.5 σ.** This is the known muon-side residual (the 211 ppb miss of the lepton relation), seen from the proton side: c\* − 12 = −0.000448. A counting derivation of 12 would leave that residual in place. It has to come from a correction to the pole term or to the lepton relation, not from the constant.

Nothing in the paper, the Lean or the q₀ anchor changes.
