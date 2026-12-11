# Preregistration (2026-12-05, written before running probe.py)
Bean qou-serz/qou-jbnv; Q_beta excess factor R = 0.8957 (order-zero E0 gives +11.6 %, scored +21.2 %).

## Part A: is Y = 1/3 forced?
Exact family from the Lean file: 2yV+3yW=0, T3=+-1/2, yV = t. Lepton doublet charges 1/2-t, -1/2-t; yQ = t/3; box invariant -6 Qbar Ql = 4t^2.
Trials: t in {k/2 : k odd, 1<=k<=11} = 6 values. Predictions: (P1) neutral lepton iff t=+-1/2; (P2) integer lepton charges for ALL 6 (so integrality does not force t=1/2); (P3) box coefficient 4t^2 = 1 only at t=1/2. Scope (a) if P2 holds: Y=1/3 is the minimal member, not forced. Delta_R^V comparison-side sum (sum at coefficient 1 = 0.0225064, d/dcoef = 0.0050296) reported as diagnostic only, nothing selected by it.
## Part B: does the Stokes per-shape walk (PR 12113) hold 0.8957?
Quantities: tr_M values W1..W4 (0.998562163837, 0.997126395046, 0.610927413768, 0.402467871682) and D3/N (0.16699,0.81663,0.62043,0.78932); candidates = all ordered pairwise ratios of tr_M (12), 1-D3/N (4), each tr_M itself (4): 20 trials. Match tolerance 1e-3 relative to 0.8957. Expected chance matches: 20 * (2e-3 * density ~ 1) ~ 0.04. Any match is a flag only (scope a), no mechanism claimed.
