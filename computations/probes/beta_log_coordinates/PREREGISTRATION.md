# Pre-registration: beta-decay Q as a group-law quotient in log coordinates (2026-12-06)

Written before `beta_log_coordinates_probe.py` ran. Measured values (AME2020, CODATA 2022) are scoring inputs only; no proof, Lean or model input changes. Exact Fractions / mpmath, no float64.

Owner idea: Q is a difference of binding traces, subtraction amplifies error; do the difference in the algebra as a quotient in the log (G_m) coordinates, take the trace once at the end.

Exact frame: Q = Q_n - dB, dB = B_p - B_d, rho = B_d/B_p, dB = B_p (1 - rho).

Questions fixed in advance:
T1 Coordinate invariance. First-order propagated error of Q from a perturbation of the binding ratio is the same in coordinates rho, ln rho, and the hyperbolic coordinate o = tanh(-ln(rho)/2) (condition number d ln Q / d ln x, x any smooth coordinate). Expectation: equal to 40 digits, so the coordinate choice alone cannot change a propagated error.
T2 Where error can cancel. Exact decomposition of the model error, with e_p, e_d the relative binding errors of parent and daughter:
   d(dB) = dB * e_p  +  B_d * (e_p - e_d)
   (common-mode part, amplification dB/Q; differential part, amplification B_d/Q).
   Report medians of |e_p|, |e_d|, |e_p - e_d|, the correlation of e_p and e_d, and the share of squared Q error carried by each part. Expectation: e_p, e_d strongly correlated (the uniform deficit), differential part dominates the squared error (isospin slope survives), so a quotient form cannot remove it.
T3 Input errors (calibration). Floor F2 from q0 with assumed sensitivity s. Quotient-aware amplification is s (B_p - B_d)/Q = s dB/Q if parent and daughter share s (best case), versus s B/Q in PR 12489. Report the best-case reduction factor B/dB and whether F2 then matters against F1 (AME resolution of Q). Expectation: reduction by a large factor, but F2 was already below F1 by 1e5 to 1e7, so the total floor does not move.
Stop rule: a pass of T1..T3 as stated is reported as a scope-(a) negative for "reduces the error floor"; if T2 shows the common-mode part dominates, that is reported as a positive lead for a model that computes rho directly, not as a result of the coordinate change.
