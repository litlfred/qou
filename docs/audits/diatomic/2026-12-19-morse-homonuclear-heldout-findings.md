# Findings: frozen Morse-width rule on homonuclear p-block dimers (scope a, mostly negative)

Preregistration `2026-12-19-morse-homonuclear-heldout-preregistration.md` (committed before scoring). Probe `computations/probes/diatomic_morse_homonuclear_heldout_score.py`.
Targets: NIST Huber-Herzberg X-state rows. Four of five targets were seen before scoring (disclosed); S2 is the one clean point.

| molecule | predicted omega_e x_e | NIST | error | result |
|---|---|---|---|---|
| Si2 | 3.493 | 2.02 | +72.9 % | fail |
| P2 | 3.155 | 2.83 | +11.5 % | pass |
| S2 | 3.057 | 2.844 | +7.5 % | pass (clean) |
| Se2 | 1.102 | 0.9636 | +14.3 % | pass |
| Te2 | 0.6106 | 0.5148 | +18.6 % | fail |

**3 of 5 pass; P1 (at least 4 of 5) fails.** P2 holds: Si2, the open-shell triplet with the near-degenerate orbital order (see PR 15807),
is the large miss (+73 %). Every error is positive: the measured width is narrower than q^{-(p-1)/2} predicts, and by more at
the heaviest dimers (Se2 +14, Te2 +19) than for the in-sample halogens Cl2, Br2, I2 (+1.7 to +4.5 %), so the per-period step is
not the same for the chalcogens as for the halogens.

Reading: the rule is usable at about 10 % for P2 and S2, but it does not carry across a group, and Si2 shows again that the
second variable is the open-shell electronic state, not the period. No new rule is proposed from this; a rule fitted to these five
would be selection. The Kratzer shape (omega_e x_e/B_e = 3) already failed; this closes the period-only route for the p-block
dimers at roughly 3 of 5. Bean qou-zf3c stays open (needs a derived bond-dependent range).
