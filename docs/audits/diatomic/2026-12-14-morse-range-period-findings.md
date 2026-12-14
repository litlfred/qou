# Morse range on the Bohr scale, by mean period: findings (scope a, mostly negative)

Prereg 908cb29d0 (pushed before scoring). Probe computations/probes/diatomic_morse_range_period_probe.py; output 2026-12-14-morse-range-period-output.json. Bean qou-zf3f. Nothing wired; no ACCURACY row.

Rule: a = g(pbar)/a0 with a0 = lambda_C/alpha, the one atomic-scale length the three CAL lengths give. r_e is not an input; only the reduced mass and the mean period. w_e x_e = hbar^2 a^2/(2 mu h c), 12 NIST molecules.

| rule | g(pbar) | pass 15% | pass 30% | worst |
|---|---|---|---|---|
| M0 | 1 | 3 | 5 | +54% (I2) |
| M1 | 1/(1+(pbar-1)/r) | 3 | 3 | -86% (I2) |
| M2 | 1+(pbar-1)/r | 3 | 3 | +1586% (I2) |
| M3 | 1/pbar | 3 | 3 | -94% (I2) |

The 3 passes are the same in every rule: H2 -1.5%, HD -2.2%, D2 -3.3% (pbar = 1, where all four rules give a = 1/a0).

## What the data asks for
g_obs = a_obs a0, read from the measured w_e x_e:

| pbar | molecules | g_obs |
|---|---|---|
| 1 | H2, HD, D2 | 1.008, 1.011, 1.017 |
| 2 | N2, O2, F2, CO, NO | 1.291, 1.262, 1.332, 1.230, 1.321 |
| 2 (H + Cl) | HCl | 0.927 |
| 3 | Cl2 | 0.881 |
| 4 | Br2 | 0.840 |
| 5 | I2 | 0.805 |

## Predictions
- P1 (M0 passes 6 to 8) FAILED: M0 passes 3. My recall of the heavy-halogen widths was wrong: a a0 is 0.80 to 0.88 there, not about 1, so M0 is 29 to 54% too high on Cl2, Br2, I2. The period-2 failures were as predicted (-34 to -44%).
- P2 (M1 fails pbar >= 3 by more than 60%, too low) held: -72, -81, -86%.
- P3 (M2 fails pbar >= 3 by more than 100%, too high) held: +496, +955, +1586%.
- P4 (M3 passes only pbar = 1) held.
- P5 (g_obs not monotone in pbar) held: period 2 sits at 1.23 to 1.33, above both period 1 (1.01) and periods 3 to 5 (0.80 to 0.88). No rule in pbar alone can pass all 12.

## Reading
- Prior use: a = 1/a0 is already the range of the R22 ladder (the Herring-Flicker exchange exponent, an unadopted candidate; bean qou-zf3f). M0 is that rule; this test measures how far it reaches.
- The one clean result: for the hydrogen family the Morse range is the Bohr radius, a a0 = 1.008 (H2), 1.011 (HD), 1.017 (D2), with no input but the reduced mass. The spread across isotopes is 0.9%, so the mass scaling hbar^2 a^2/(2 mu) carries the isotope shift, as it should. This is in-sample and the value was recalled beforehand, so it is a reading, not evidence. It agrees with the Conditional H2 ladder R28 (w_e x_e -0.73%), which already covers H2/D2 by another route.
- The shell step of the length rule does not carry over to the width: M1 (range grows by the same step as r_e) is far too narrow for heavy atoms. Since M1 is the same as a = |Q|/(alpha r_e^pred), this repeats, with predicted r_e, the earlier finding that a r_e is not constant.
- Period 2 is the outlier, as the morse-period test found: the multiply bonded N2, CO, NO and also F2 are 23 to 33% wider than a0. So the second variable is not bond order alone (F2 is single-bonded); it is something of the first p-shell itself.
- Lead, not tested (seen after scoring, so any rule built on it must be preregistered fresh and tested on new molecules): the halogens Cl2, Br2, I2 fall by a near-constant ratio per period (0.954, 0.958), and HCl (0.927) is close to the geometric mean of H and Cl (0.942). A per-atom width with a per-period factor, combined geometrically, is the next reading. Held-out targets need w_e x_e, which the committed HBr, HI, ICl, Li2, Na2 sheets lack.
- Measured values enter only as scored targets; nothing here enters a proof.
