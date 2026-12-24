# Pre-registration: irreducible error floor of beta-minus Q (2026-12-06)

Written before `beta_error_floor_probe.py` ran. Measured values are scoring inputs only; no proof, Lean or model input changes.

Object: Q(A,Z) = Q_n - dB, dB = B(parent) - B(daughter) (atomic masses, exact frame of PR 10900).

Questions, fixed in advance:
1. Amplification factors per decay class: B/Q, dB/Q, Q_n/Q, by A band (exact Fractions from AME2020).
2. Floor F1 = AME experimental uncertainty of Q over Q (the best any comparison can resolve), per band: median, 16/84 percentile, fraction below 1 %, 0.1 %.
3. Floor F2 = calibration propagation: common-mode m_e scale (not amplified, Q is proportional to m_e) plus q0 sensitivity amplified by B/Q, with an assumed bound s on d ln B / d ln q0 stated openly.
4. Floor F3 = unmodelled electron binding difference (Thomas-Fermi 34.3 Z^1.39 eV), flagged as a modelling choice, not irreducible.
5. Required binding accuracy for a 1 % Q per band: 1 % * Q/B.
6. Compare with the model's actual composite error (production B_pred, AME Q_n so only binding enters): irreducible share = (floor/actual)^2.
Expectations: E1 F1 median < 1 % for A below 150 and worse for the far-from-stable heavy band; E2 F2 << F1 in every band; E3 required binding accuracy ~ 1/B/Q ~ 0.4 % or tighter; E4 irreducible share of current error < 1e-3 everywhere.
