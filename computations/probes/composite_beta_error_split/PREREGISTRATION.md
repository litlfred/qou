# P1 preregistration: where the composite beta-decay error comes from (2026-12-04)

Fixed before any number is computed.

Object. All beta-minus transitions (A,Z) -> (A,Z+1) where both nuclides have a measured AME2020
binding and a production B_pred in computations/mass-table-comprehensive.witness.json, and the
measured Q is positive.

Exact frame (atomic masses, electron binding neglected on both sides):
  Q_exp   = Qn_exp   + B_AME(A,Z+1) - B_AME(A,Z),  Qn_exp = 0.78233 MeV (CODATA m_n - m_H, comparison only)
  Q_model = Qn_model + B_pred(A,Z+1) - B_pred(A,Z), Qn_model = 0.3254339 MeV (ruled cell, scorecard)
  error   = Q_model - Q_exp = dQn + dDB,  dQn = Qn_model - Qn_exp (same for every transition),
                                           dDB = (B_pred - B_AME)(Z+1) - (B_pred - B_AME)(Z)

Quantities reported (no others):
  M1 median |Q_model - Q_exp| / Q_exp over the set (should reproduce the scorecard ~60 % if the set matches);
  M2 the same with Qn_model replaced by Qn_exp (pure binding-difference error);
  M3 the same with dDB set to 0 (pure free-neutron error);
  M4 share of total squared error carried by dQn, by dDB, and by the cross term;
  M5 dDB split into its Coulomb part (difference of E_C_corpus) and strong part (the rest), as RMS in MeV
     (measured Coulomb is not separable, so this reports the model's own two pieces against the total dDB residual);
  M6 dDB residual regressed on four diagnostic shapes, Delta of (N-Z)^2/A, pairing delta/sqrt(A), Z(Z-1)/A^(1/3)
     and a constant; coefficients are comparison only and are never wired.

Prediction written now: dDB dominates M4 for A >= 20 (amplification by the binding residual), dQn
dominates for light transitions. Whatever comes out is reported.
Arithmetic: mpmath at 50 dps from the witness decimal strings; no float arithmetic.
