# Preregistration: proton charge radius from the quantum pressure (scope a)

Written before the probe ran. Comparison target only: r_p = 0.8409 fm (CODATA 2018 muonic; not used in any formula). Nothing wired.

Reconciliation with main: the Dec 14 classification (`2026-12-14-cal-lengths-findings.md`) fixes three lengths as lambda_C (CAL-1),
lambda-bar_pi (CAL-3) and lambda_C f(q0) (CAL-2), with L-eps = hbar c/E0 = lambda_C q(q-1) the same object as the Q_beta length. It agrees with the
dimensional result here (a length is a unit times a pure number) and with PR 15713 (no derived repulsive scale). So lengths are resolved up to the
pure number, which is what a radius needs: r_p = unit x pure number.

Pressure: P = q + 1/q - 2 = q hbar_q^2 (dimensionless, = |Q|), q at the proton pin.
Family (fixed now): r = u * c * P^a with
 u in {hbar c/(M c^2) with M = model m_p (0.2103 fm), lambda-bar_pi, lambda_C, lambda_C q(q-1)};
 a in {-1/4, -1/3, -1/2, -1, 1/4, 1/3, 1/2, 1};
 c in {1/2, 1/sqrt2, 1, sqrt2, 2}.   160 formulas.
Hit: |r/0.8409 - 1| < 1%. Null: same family against 2000 log-uniform targets in [0.05, 50] fm; report mean hits per target.
A hit is evidence only if the null mean per target is well below 1 and the formula has a stated pressure mechanism; otherwise selection hazard.
Prediction before running: the family's hits, if any, are not mechanism-backed (c is free). Existing probes (isospin gap 4.83 fm, Casimir gap 2.34 to 2.77 fm) are cited as the current derived values, not re-run here.
