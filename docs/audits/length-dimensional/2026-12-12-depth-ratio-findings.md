# Depth-ratio route: findings (2026-12-12)

Scope (a) negative. Preregistration committed first: `2026-12-12-depth-ratio-route-preregistration.md`. Probe `computations/probes/length_depth_ratio_probe.py`, output `2026-12-12-depth-ratio-output.json`. Nothing wired.

Mean absolute error (%) of r_e(member)/r_e(first) for 10 candidate shell-depth profiles (m = mean period, Z = mean electron count; q at the proton pin). Pass is under 10 %.

| profile | X2 (F2..I2) | M2 (Li2..Cs2, held out) | HX (HF..HI, held out) |
|---|---|---|---|
| m | 20.9 | 50.0 | 8.7 |
| m^1/2 | 13.9 | 2.8 | 17.5 |
| m^1/3 | 22.9 | 11.1 | 24.0 |
| [m]_q | 23.8 | 55.1 | 9.4 |
| [m]_q^1/3 | 22.4 | 10.2 | 23.9 |
| q^(m-1) | 24.2 | 11.1 | 28.5 |
| q^((m-1)/2) | 31.5 | 21.7 | 32.1 |
| Z^1/3 (gas law at fixed pressure) | **6.4** | 40.1 | **4.4** |
| Z^1/2 | 17.7 | 102.5 | 19.7 |
| Z^1/4 | 15.8 | 17.0 | 13.5 |

Chance pass rate for a random single power of m in [0.2, 1.5]: X2 22.6 %, M2 20.9 %, HX 29.9 %.

- P1 held: no profile passes all three series.
- P2 held: the only X2 pass, Z^1/3, fails the alkali dimers by 40 %. Its HX pass is not independent (the same halogen Z), so it is one data point counted twice.
- P3 held: the local exponent of a power law in m is 0.84, 0.69, 0.69 for X2, 0.35 to 0.55 for M2, 0.81 to 1.15 for HX. There is no single s(p).
- P4 held: 1 of 10 candidates passes X2 (chance 22.6 % per candidate), consistent with chance. The q-based profiles ([m]_q, q^(m-1), q^((m-1)/2)) are the worst or near-worst everywhere: the q-spiral growth of PR 13854 is not seen in measured ratios.
- Reading. Z^1/3 is the gas-law reading (volume proportional to the electron count at fixed pressure) and it is the only candidate carrying a unit-free derivation hook. It works for halogens and fails for alkali dimers, where the bond is a single valence electron on a closed core, so N is not the electron count. A selection hazard (10 candidates, one pass); report as a Conditional reading only, not a result.
- The W(V) Gibbs factor remains unconstructed, so the equilibrium V W' = -N W cannot yet say what N is. That, not a missing unit, is the open piece.

Options: (1) leave `QSpiralLengthRule` open and record this as a negative on q^(m-1) growth (recommended, no cost); (2) test Z^1/3 with N = valence count on a preregistered held-out set (cost: one probe; risk: a second selection step). Default: nothing changes.
