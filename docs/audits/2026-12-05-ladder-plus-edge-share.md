# Pauli ladder on top of the triangle-count edge share (scope a, nothing wired)

Preregistration (committed before any combined number): `computations/probes/ladder_plus_edge_share/PREREGISTRATION.md`.
Probe/witness: `computations/probes/ladder_plus_edge_share/`. mpmath, 30 dps. 2542 AME2020 nuclides (PR 12236 population), shell term as in PR 12236.
**Coulomb column: corpus `coulomb_energy_mev(Z, A)` at its default cell (q0^2).** Ladder: `pauli_ladder_conditional.ladder_shift` with the
production eps_F = 35.0196 MeV (a_kin = 11.673 MeV, FCC radius law, owner tap 2026-12-04), 0 parameters.

## Correction to PR 12273
That PR used a_kin = 8.025 MeV, the earlier lambda_pi radius law. The production ladder (and `binding_pauli_ladder`) uses **11.673 MeV**.
PR 12273's curvature fractions therefore understate the wired ladder (4 a_kin = 46.7 vs 32.1 in c2*A). Its qualitative findings (base shape wrong, cusp 5.5x) do not depend on it; its numbers should be re-read with the larger a_kin.

## Results (mean |error| % / binding-weighted |dB|/B %)
| arm | all | light A<=20 | medium | heavy A>=60 |
|---|---|---|---|---|
| P production s=1/2 | 6.11 / 4.55 | 15.79 / 13.72 | 11.36 / 11.48 | 4.87 / 4.23 |
| L ladder on P | 11.17 / 9.06 | 42.74 / 24.53 | 15.56 / 15.19 | 9.09 / 8.75 |
| E uncapped N3 edge share | 3.92 / 3.90 | 14.31 / 11.14 | 4.59 / 4.05 | 3.35 / 3.88 |
| **LE ladder on N3** | **3.43 / 1.98** | 27.32 / 11.18 | 5.95 / 5.85 | **1.98 / 1.78** |
| E1 capped N1 | 7.89 / 8.92 | | | 8.18 / 9.14 |
| LE1 ladder on N1 | 5.23 / 4.78 | | | 4.27 / 4.77 |

## Predictions
Held: Q1 (ladder alone worsens, 4.55 to 9.06 weighted); Q2 (LE below E on all 3.92 to 3.43 and heavy 3.35 to 1.98); Q3 (light and medium get worse under LE: 14.3 to 27.3, 4.6 to 5.9); Q4 (LE below both L and E on both metrics, 3.43/1.98).
No preregistered prediction failed. Not a uniform win: **light A<=20 doubles to 27.3 % and medium rises**; the gain is the heavy bulk (rms 57 to 25 MeV). Median signed error flips from +2.8 to -1.5 %.

## Wiring: not done
The compiled class `EdgeShareIsMarkovPowerOfCells` carries the **capped** exponent (N1). The winning arm needs the **uncapped** N3. With the capped class the combination is LE1 = 5.23 / 4.78: below L and E1, but worse than production weighted (4.55), so it is not an improvement to wire.
Missing class: `EdgeShareIsMarkovPowerOfCellsUncapped`, added in this PR (class only, no instance, no empirical input) but **not compiled** (no Lean toolchain in this container). After it passes `lean`-direct and `#print axioms`, wiring LE as a Conditional row `binding_pauli_ladder_edge_share` linked to `conj:pauli-ladder-fermi-spacing` and the edge-share conjecture is mechanical (scorecard entry + producer); it also inherits the exponent being underived (PR 12242: counts, not derived) and the shell term's float64 module.
