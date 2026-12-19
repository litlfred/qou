# Br2 and I2 held-out test: findings (issue #13793, PR #13794)

Scope (a) negative. Nothing wired, no ACCURACY row, no Lean class. Preregistration (committed first, 1f7fc7fa5): 2026-12-12-br2-i2-heldout-preregistration.md. Probe: computations/probes/diatomic_br2_i2_heldout_probe.py; output: 2026-12-12-halogen-split-br2-i2-output.json. Constants hand-transcribed from the owner's NIST PDFs (79Br2: omega_e 325.321, r_e 2.28105 A; 127I2: omega_e 214.502, r_e 2.6663 A; values sit on split lines in the pdftotext layout, recheck against the PDF). Pass threshold 15% (the "n/8" in the probe's last column counts only the first eight molecules).

Percent error of predicted kappa (kappa = mu omega_e^2 measured):

| rule | Cl2 | Br2 | I2 |
|---|---|---|---|
| S0 n kappa(H2) | +78.2 | +133.7 | +234.3 |
| S1 anchor F2, 1/rho | +3.5 | +18.3 | +44.8 |
| S1 anchor Cl2, 1/rho | 0 | +14.3 | +39.9 |
| S3 anchor F2, 1/rho^2 | -26.5 | -26.8 | -23.3 |
| S4 anchor F2, 1/rho^3 | -47.8 | -54.7 | -59.4 |

Preregistered predictions: Q1 (S1 within 15% for both) FAILED: Br2 +18.3%, I2 +44.8% (the Cl2-anchored version passes Br2 at +14.3%, fails I2). The prior had I2 as the likely fail; the miss is larger than Br2's hint. Q2 (overprediction, growing with rho) held. Q3 (S3 underpredicts both by more than 25%) half held: Br2 -26.8%, I2 -23.3%.

Reading: the effective exponent in kappa proportional to rho^-p, measured against the F2 anchor, drifts down the group: Cl2 1.10, Br2 1.35, I2 1.58. No single power covers the halogens; the halogen rule S1 was a fit on seen data and does not survive the first out-of-sample molecules. The F2-to-I2 stiffness is not a function of r_e alone. Unit kappa_ref stays underived. Honest negative on the halogen-split rule; S1 is retired from consideration as a predictive rule (kept as a two-parameter description: anchor and exponent).
