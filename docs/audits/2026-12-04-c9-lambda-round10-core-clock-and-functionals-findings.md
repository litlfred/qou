# C9-Λ round 10: a core clock for Λ and different release rules (findings)

Date 2026-12-04. Preregistration:
[`2026-12-04-c9-lambda-round10-core-clock-and-functionals-preregistration.md`](2026-12-04-c9-lambda-round10-core-clock-and-functionals-preregistration.md)
(commit `143438996`, pushed before computing). Probe block `round10` in
`computations/qbeta/qbeta_c9_lambda_release_rule_probe.py`; witness
`qbeta-c9-lambda-release-rule.witness.json`. Proton pin, 50 digits. Readings only.
Issue #10846.

## Result

P0 holds: **0 of 14 cells lie within 10 %**. The chance that at least one would land there
by luck is 46 %, computed with a log-uniform prior over the observed spread. So a hit
would not have meant much either.

### Route A: statistical-dimension clock, Λ = m_e/ln D

| cell | D | Λ/m_e | R1 | R2 |
|---|---|---|---|---|
| A1 `[2]` | 2.0109 | 1.4315 | −80.5 % | +47.3 % |
| A2 `[2]²` | 4.0437 | 0.7157 | −90.2 % | −26.4 % |
| A3 `[2]³` | 8.1315 | 0.4772 | −93.5 % | −50.9 % |
| A4 `[2]⁶` | 66.121 | 0.2386 | −96.7 % | −75.5 % |
| A5 `[4]` | 4.1097 | 0.7075 | −90.4 % | −27.2 % |
| A6 `[4]²` | 16.889 | 0.3538 | −95.2 % | −63.6 % |

Under R2 the target is Λ/m_e = 0.972, which needs D = 2.80. That lies between the
Kac–Wakimoto reading (D = d) and the index reading (D = d²) of the spin-½ sector. No
published rule gives an exponent between 1 and 2, so **no interpolation is proposed**.
Choosing one would be a fit. Under R1 every cell misses by more than 80 %, because R1's
release (2 ln q = 0.2087 Λ) needs Λ ≈ 7.34 m_e, that is D ≈ 1.146, below every quantum
dimension here.

### Route B: dimension-normalised release rules on the ruled unit

| cell | release/Λ | Q_β |
|---|---|---|
| B1, classical (÷15, ÷20) | 1.8628 | +229.4 % |
| B2, quantum (÷[6 choose 2]_q, ÷[6 choose 3]_q) | 1.8754 | +231.6 % |

Dividing by the sector dimension raises the release, as predicted, and moves Q_β further
from the target than raw R2 (+178.5 %). On the ruled unit the release needs to be 0.5655 Λ,
below even R2.

## What this settles

- **A core clock cannot supply an energy, only a dimensionless N with Λ = m_e·N.** This is
  the literature limit (thermal time). The one published rule that gives N without a new
  energy input, the Kac–Wakimoto / Longo statistical dimension, misses by 26 % or more in
  every reading.
- **Normalising sector traces by dimension makes the release rule worse.** Together with
  rounds 6 to 9, every derived release rule tried overshoots the release needed on the
  ruled unit. The only rule that undershoots, R1, needs Λ near 3.7 m_e.
- **The gap is now located but not closed.** On the R2 side it needs D ≈ 2.80 for the
  electron (between d and d²). On the R1 side it needs Λ ≈ 7.34 m_e (D ≈ 1.146). Neither number has a
  derivation. The 8G·m_e backup (R1, −0.12 %) stays a labelled backup.

No Lean this round. The rule Λ = m_e/ln D is the round-2 identity `anchor_release_ratio`
with Z = 1/D, which is already sorry-free.

## Correction (2026-12-04, round 11)

The first version of this doc said R1 needs Λ ≈ 3.75 m_e (D ≈ 1.31). That was an
arithmetic error. The correct value is **Λ = Q_β/(2 ln q) = 7.3365 m_e, D = 1.1460**,
the same figure as the original C9-Λ requirement (Λ/m_e = 7.3365, memory and issue
#10846). Nothing else in this doc depended on it. The wrong figure also appears in the
body of PR #11166 and in one thread message; both are superseded by this note.
