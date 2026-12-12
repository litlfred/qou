# Weak-vertex strand weighting of the mean period: findings (scope a, no gain)

Prereg c471999ff (before scoring). Probe computations/probes/diatomic_strand_weight_probe.py; output 2026-12-12-strand-weight-output.json. Nothing wired.

Percent error of r_e (HCl, HBr, HI, ICl); pass line 15%:
| arm | HCl | HBr | HI | ICl | pass |
|---|---|---|---|---|---|
| control (unweighted mean) | -2.3 | +4.2 | +5.7 | -7.1 | 4 |
| heavier atom carries 1/(1+o)^k, k=1 | -4.0 | +1.8 | +2.9 | -8.1 | 4 |
| k=2 | -5.8 | -0.6 | +0.1 | -9.0 | 4 |
| lighter atom carries it, k=1 | -0.5 | +6.5 | +8.5 | -6.1 | 4 |
| k=2 | +1.3 | +8.9 | +11.3 | -5.2 | 4 |

Prediction held: no arm changes a pass count (4 of 4 everywhere). Weighting the heavier atom with k=2 moves HBr and HI to under 1% but worsens HCl and ICl: it trades errors, it does not reduce the worst one (max 9.0 vs 7.1). Which atom is "handed" is not derived, so the near-zero HI/HBr is a choice-dependent coincidence, not evidence. Option 2 (unfolding as geometric partial sum) was already the negative geometric arm of the q-spiral step test. Option 4 (GS absorption count) needs a word per molecule; none exists in the corpus; not run.
