# Preregistration: the second-order n–p remainder (2026-12-08)

Issue #13022. Follows `docs/audits/2026-12-07-np-count-four.md` (K2 wired in #13117 merge, owner card 21:02Z "Wire K2, quantum [2]2").
Scored now: `m_n − m_p = 1.276089 MeV`, −1.333 %. Needed factor `F_need = 1.013512`. Scope (a): nothing wired, no scored row moves. CODATA values are comparison targets only and enter no proof.

## The cell and its second-order pieces

`(m_n − m_p)/m_e = [2]² · (t/3) · q²/[2] · T`, `T = 1/(1 − ħ_q²) = q²/(2q − 1)`, `ħ_q = 1 − q⁻¹`.
First order (handedness `+2`) already matches the data. What is left is second order in `q − 1`. The pieces of the cell that are second order are `t/3` (−0.19 %), `[2]/2` (+0.54 %) and the tower `T` (+0.99 %).
Of these, only the tower is "derived given a reading" (bean `qou-y3bm`): its ratio `λ₁ = 1` rests on the placement premise (P), and its amplitude on the full-tower reading. So the tower is where a second-order structural choice is still open. The nucleon count `3` is the other classical quantity left in the cell.

## Candidates (all already recorded in the corpus before this file; none is new)

| id | change | source in the corpus |
|---|---|---|
| L1 | tower with `L_q = 1` (Kelvin, `L_q = L`) | `qou-y3bm`, 2026-09-12 table |
| L2 | tower with `L_q = h = q − q⁻¹` | same table |
| L3 | tower with `L_q = ħ_q` | same table |
| D1 | dissipative reading A, `(1 + 2x)/(1 + x)`, `x = ħ_q²` | `QOU.Nuclear.TowerDissipativeReadings`, owner backup 2026-12-03 |
| D2 | dissipative reading B, `1/(1 + x)` | same |
| H0 | no tower: under premise H a mass ratio is a ratio of class masses, and a universal tower factor (`qou-y3bm`: "belongs to the aether parameter") on every class mass cancels | premise H (owner 20:15Z), `TowerGeneratorUniqueness` |
| N3 | nucleon count `3 → [3]` (quantum-dimension ruling) in the denominator only | `2026-12-07-np-splitting-r2-structure.md` T4/L11 |

## Predictions (from the recorded tower factors, before the probe)

| id | predicted `m_n − m_p` vs target |
|---|---|
| L1 | −2.21 % |
| L2 | −0.08 % |
| L3 | +8.4 % |
| D1 | −1.35 % |
| D2 | −3.3 % |
| H0 | −2.30 % |
| N3 | −2.75 % |

Pass: within `σ_exp/100` (≈ 4·10⁻⁷ relative). A lead: within 0.1 %. Predicted: no pass; L2 is the only lead.

## Disclosure

`F_need` was known. The L2 value was computed from the recorded tower factor before this file was written. The `y3bm` bean already warns that adopting an `L_q` because it reproduces a target is selection against the target; L2 is therefore scored as a diagnostic only, and no candidate here is wired whatever it scores.
