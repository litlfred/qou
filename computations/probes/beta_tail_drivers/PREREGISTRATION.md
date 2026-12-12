# Beta mean-error tail drivers (preregistered 2026-12-12)

Question: which transitions drive the gap between mean (381.5 %) and median (122.1 %) of |dQ|/Q_exp over the 1009 transitions on the B_pred_MeV column (current main).
Diagnostic only. Nothing fitted, nothing removed from any score, nothing wired. Cuts use only the measured Q_exp (a denominator), fixed before running.

Predictions (before running):
- P1: the top 5 % of transitions by relative error carry over 40 % of the sum of relative errors.
- P2: those transitions are dominated by small Q_exp (below 0.5 MeV), i.e. the tail is a denominator effect, not a larger binding-difference error: rms dDB in the tail is within 30 % of the rest.
- P3: the mean over the A 20-149 bands is lifted by the same small-Q transitions.
Reported: tail share, tail Q_exp distribution, rms dDB tail vs rest, the 15 worst transitions, mean/median by Q_exp bin (<0.1, 0.1-0.5, 0.5-2, 2-5, >5 MeV), mean with the Q_exp<0.5 bin excluded as a reported sensitivity, never a score.

## Result (run 2026-12-12)
P1 confirmed: top 50 (5 %) carry 54.7 % of the sum. P2 confirmed: 41 of 50 have Q_exp below 0.5 MeV (median 0.265 vs 4.55 MeV for the rest); rms dDB tail 5.49 vs 7.34 MeV rest, so the tail is a small-denominator effect, not larger binding error. P3 partly: mean A 20-59 1.20 -> 0.87, A 60-149 2.17 -> 1.38 with Q_exp<0.5 MeV excluded; the 15 transitions with Q_exp<0.1 MeV have mean 101. Heavy emitters (A 184-250) and ~100 Pd/Ru/Ag lead the worst-15. Sensitivity mean over Q_exp>=0.5 MeV (934 transitions): 177.7 %. Not a score, nothing removed or wired.
