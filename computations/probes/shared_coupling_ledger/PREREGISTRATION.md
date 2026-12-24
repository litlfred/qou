# Pre-registration: shared coupling ledger for g_A, V_ud, tau_n, mu_p/mu_n

Written 2026-12-05 before `ledger_probe.py` was run. Beans `qou-serz`, `qou-jbnv`; epic `qou-2tzh`.

## Questions (no new model input, no fitting)
1. Do the corpus rows use ONE G? The g_A row uses the q-independent 5/3; the mu row and the
   `SharedSpinIsospinElement` conjecture use G(q) = 3 - 4/[3]_q. Prediction: g_A(G(q)) = -0.51 %
   against PDG lambda, +0.47 % against FLAG lattice, and the two forms differ by about 1.1 %.
2. Exact log-attribution of the tau_n(f_C) error to g_A, V_ud and the remainder, using
   tau ~ 1/(|V_ud|^2 (1+3 g_A^2) f (1+RC)). Prediction: g_A contributes about +2.7 %, V_ud about
   -1.1 %, remainder about +4 %, which is the size of the omitted inner+outer RC (theory side).
3. Large-N_c band: Dashen-Jenkins-Manohar (hep-ph/9405431) say ratios of isovector magnetic
   moments to axial couplings are N_c-exact up to O(1/N_c^2). Prediction: the 5.2 % G gap lies
   inside the 1/N_c^2 = 11 % band, so "one G cannot close both" is expected, not a defect.

## Rules
Measured values enter only at the comparison. Remainder is reported as a remainder, not
attributed to RC by fitting. Nothing is wired into scorecards.
