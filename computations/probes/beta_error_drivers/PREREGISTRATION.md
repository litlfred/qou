# Next-largest beta-table driver by group concentration (preregistered 2026-12-12, before any run)

Context: the alpha-Q probe found no overlap test is possible against the DeltaN=2 thread (no per-nuclide data). The coordinator asked for the next-largest beta-table driver. Diagnostic only; the committed model and witnesses are untouched; nothing wired; zero fit.

Quantity: the 1009 composite beta-minus transitions of the committed table. Signed Q error e = Q_model - Q_AME = dqn + ddb (MeV), with dqn = Q_n(model) - Q_n(exp) and ddb = (B_pred - B_AME)(daughter) - (B_pred - B_AME)(parent), exactly as in the bond-class probes. Squared error share of a group = sum of e^2 over the group / sum over all. Enrichment = squared-error share / transition-count share.
Groups, fixed now (each transition falls in one group of each partition): (i) parent A band: <40, 40-99, 100-149, 150-199, >=200; (ii) parity class of the parent (Z,N): ee, oo, eo, oe; (iii) near magic (parent or daughter N or Z within 2 of 28, 50, 82, 126) yes/no; (iv) |N-Z|/A band of the parent: <0.1, 0.1-0.2, 0.2-0.3, >=0.3.
Predictions:
- B1 Concentration: the 25 % of transitions with the largest e^2 carry more than 70 % of the squared error.
- B2 Mass: the A >= 150 bands (two bands) have the largest enrichment of any group in partition (i), above 1.3.
- B3 Pairing: the oo and ee parent classes (odd-odd to even-even and the reverse, which cross the pairing gap) together have enrichment above 1.3.
- B4 Shell: near-magic transitions have enrichment above 1.3.
- B5 Asymmetry: the |N-Z|/A >= 0.2 groups together have enrichment above 1.3.
The "next-largest driver" is the single group, over all four partitions, with the largest squared-error share among groups with enrichment above 1.3 (ties by enrichment); if none exceeds 1.3 the error is diffuse and that is reported. Also reported: the signed median e per group (so the sign of each driver is visible). Falsified items are listed as falsified; no level constant is applied.

## Result (run 2026-12-12 after the preregistration commit 270573f; witness beta-error-drivers.witness.json)
1009 transitions, total squared Q error 53440 MeV^2. Signed median error is NEGATIVE in every group but one (the model Q is too low by about 6 MeV overall, the same size as the 6.07 MeV per-Z-step shortfall of the bond-class lever).
| Prediction | Measured | Verdict |
|---|---|---|
| B1 top 25 % of transitions carry more than 70 % of the squared error | 62.0 % | falsified (error is spread, not concentrated in a tail) |
| B2 A >= 150 enrichment above 1.3 | 0.86 | falsified |
| B3 ee + oo parent classes enrichment above 1.3 | 1.05 (oo alone 1.23, ee 0.75) | falsified |
| B4 near magic enrichment above 1.3 | 0.80 | falsified (depleted) |
| B5 |N-Z|/A >= 0.2 enrichment above 1.3 | 1.32 | confirmed (marginal) |
Groups over 1.3 enrichment: A < 40 (23.3 % of squared error from 12.6 % of transitions, enrichment 1.85, median signed error -8.50 MeV); |N-Z|/A >= 0.3 (15.9 % from 4.7 %, enrichment 3.42, median -13.34 MeV). By the preregistered rule the next-largest driver is the A < 40 band (largest share among groups above 1.3); the sharpest by enrichment is the extreme-asymmetry group |N-Z|/A >= 0.3 (47 transitions, median error -13.3 MeV, about twice the overall -6 MeV).
Reading (scope a, diagnostic): the beta error is a broad, nearly uniform underestimate of Q that grows with asymmetry (median -3.2, -7.2, -13.3 MeV for |N-Z|/A 0.1-0.2, 0.2-0.3, >= 0.3; +0.26 below 0.1), which is the isospin-slope shape the earlier structural map found (asymmetry shape explains 75 % of variance), not a shell, pairing or mass-band effect. The light band A < 40 carries an extra share on top of that. Shell and pairing groups are not enriched. Nothing wired.
