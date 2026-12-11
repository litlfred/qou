# N43 light-nucleus spin-orbit test (frozen before any run)

Question: does the model's own l.s strength, taken at A = 5, 6, 7, give the right single-particle p-shell splitting, and which of the two candidate strengths (N43: factor 1/2) does it favour?

Model side (all from the corpus; nothing fitted): hbar_omega(A) = (5/4)(3/2)^(1/3) * (hbar c)^2/(m_p) / lambda_pi^2 / A^(1/3) (computations/nuclear_shell_term.py, `hbar_omega`); lambda_pi = hbar c / m_pi (CAL-3), m_p = 938.272 MeV (stand-in for the predicted proton mass; difference below 1e-3 relative is irrelevant to the verdicts). p-shell l=1: splitting E(p1/2) - E(p3/2) = (3/2) * |C| * hbar_omega.
Candidates: C_prod = q0 - 1 (production, RadialSpinOrbitReductionHypothesis) and C_half = (q0 - 1)/2 (premise recorded in the shell-knot audit). q0 = 1.1099785827513808.

Comparison boundary (only here does a measured number enter): 5He 3/2- to 1/2- splitting 1.20 MeV, a single-particle-like state (4He core plus one neutron). 6Li 2+ - 3+ (2.12) and 7Li 5/2- - 7/2- (2.05), 1/2- - 3/2- (0.47) are many-body state splittings; a mean-field single-particle strength does not give them, so they are listed as NOT EVALUABLE and are not scored.

Decision rule, r = model / 1.20:
- A candidate is SUPPORTED if 0.75 <= r <= 1.25, REJECTED if r < 0.5 or r > 2, otherwise INCONCLUSIVE.
- The Coulomb column is not applicable to the splitting itself; it is reported as "n/a: splitting is an isoscalar single-particle quantity, no Coulomb term in the model's l.s".
Scope: a single data point (5He). A result is scope (a): it constrains the candidate strength at A = 5 only, not a universal factor.
No model number is changed by this probe.
