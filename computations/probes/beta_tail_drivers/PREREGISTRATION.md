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

# Part 2 (preregistered 2026-12-12, before running): does the isospin slope alone explain the Q<0.1 MeV heavy emitters?
Tail set T = transitions with Q_exp < 0.1 MeV (15) plus A 100-107 with Q_exp < 0.5 MeV. Diagnostic regression only (comparison, never wired): dDB = c * d[(N-Z)^2/A] on the complement of T (leave-tail-out), then predict T.
- P4: the leave-tail-out asymmetry slope explains more than 50 % of the variance of dDB on T (R^2_out > 0.5).
- P5: the residual of T is not larger than the residual of the complement (rms ratio < 1.3), i.e. T are not special beyond the slope.
Falsified if R^2_out <= 0.5 or rms ratio >= 1.3. No coefficient is used in any prediction.

## Part 2 result (run 2026-12-12)
P4 FALSIFIED (scope a): leave-tail-out slope c = 7.71 MeV gives R^2_out = -0.47 on the 16 tail transitions; it over-predicts the mean dDB (-5.54 vs actual -3.25 MeV). P5 confirmed: residual rms 4.05 (tail) vs 3.60 (rest), ratio 1.13, so the tail is not special beyond the slope; the slope as a single linear term simply does not carry these nuclei (they sit at the heavy/near-closure ends where the cusp is weakest). Diagnostic only; the coefficient is not used anywhere.

## Part 3 (run 2026-12-12, after seeing parts 1-2; not preregistered as a prediction, reported as a read-through)
beta_tail_casimir_probe.py reads the per-transition dDB of PR 13722 (baseline and R3 Casimir) and reports the 16 tail rows: mean relative error 102.2 -> 99.9 (8 of 16 improve), Q<0.5 MeV subset 31.1 -> 30.1, all 1009 mean 4.05 -> 3.87 and median 1.29 -> 1.20 with the probe's own constant dQn = 0.349879 - 0.78233 (the 4.05 baseline mean differs from PR 13722's reported 3.81, so that dQn constant is not identical to theirs; treat the sizes as approximate). The Casimir term does not move the tail: the small-Q rows are limited by the denominator and by binding error that is not an isospin-slope effect.
