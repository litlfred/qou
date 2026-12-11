# Beta-decay accuracy table and structural map (2026-12-05)

Scope (a): diagnostic, nothing wired. Fixed before the numbers are read.

Object: the 1009 beta-minus transitions of composite_beta_error_split (measured Q > 10 keV,
both nuclides have AME binding and a production B_pred). Exact frame
Q = Qn + B(A,Z+1) - B(A,Z); error = dQn + dDB with dDB = (B_pred - B_AME)(Z+1) - (B_pred - B_AME)(Z).

Three binding columns, same transitions:
  OLD  = committed witness on main before PR 12115 (compact fill F1, stale Coulomb cell c=1)
  CAP  = B_pred_cap_rule_MeV in the 12115 witness (old cap rule, current corpus Coulomb)
  NEW  = B_pred_MeV in the 12115 witness (contact budget, s=1/2 at every contact, current Coulomb)

Reported: mean/median |error|/Q_exp; squared-error shares (dQn, dDB, cross); rms dDB; A bands;
parent-parity classes (pairing signature); model pieces of dDB (strong budget, -E_C, shell) against AME dB;
diagnostic regression of dDB on four shapes (asym, pairing, Coulomb, const) with the rms removed by each
shape added alone and cumulatively. Shape coefficients are comparison only and are never wired.
Prediction written now: dDB carries over 95 % of the squared error in all three columns; NEW lowers
mean error by more than half against CAP; the remaining NEW error is dominated by asymmetry shape.
Arithmetic: mpmath, 50 dps, from witness decimal strings. Measured values are comparison boundaries only.
