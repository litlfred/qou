# Addendum 2026-12-05 (written before `isobar_slope_split_probe.py` ran): where the isobar (N-Z)^2/A curvature lives

Context (owner thread option 2). PR #11262 audit quotes model isobar curvature 10.96 MeV per (N-Z)^2/A
(pooled within-isobar least squares of B on (N-Z)^2/A, all |N-Z|, 254 isobars) against 19.26 needed.
D20 found the model's mean fixed-Z second difference far from N=Z is ~0. Hypothesis: the 10.96 is carried
by the N~Z points; with only |N-Z| >= 4 points the model slope collapses while AME's does not.

Arms (no fit, comparison boundary AME2020): A 17-56, B strong part (B_pred + E_C) and AME; pooled
within-isobar slope s = -sum(x-xbar)(B-Bbar)/sum(x-xbar)^2 with x=(N-Z)^2/A, over (a) all points, (b) points
with |N-Z| >= 4 (isobars with >= 3 such points), (c) |N-Z| <= 4.

Predictions.
- P39. Model slope (b) < 0.3 x model slope (a).
- P40. AME slope (b) >= 0.7 x AME slope (a).
- P41. Model slope (c) >= 0.8 x model slope (a) (the curvature is the near-N=Z part).
Scope-(a); nothing wired.
