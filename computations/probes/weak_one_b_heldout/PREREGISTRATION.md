# Preregistration 4 — which held inputs depend on b, and a held-out check of the shared-G b near 1.1246

Refs #13756. Scope (a), nothing wired. Committed before the probe runs. Follows PR 13760.

## Part 1: dependence of the held inputs on b (read from inner_gamma_w_radiative_box_beta_probe.py)
- delta_out (Sirlin outer, from W0, m_e, model alpha), f_C (endpoint), alpha_em, alpha_v, G_F (hence K_beta), M_Z/m_p and the mixing angle (Plancherel at h0 of the substrate q0): none is a function of g_A or V_ud; they use q0 directly. Whether they should follow a weak b is a modelling question not answered by the code.
- Delta_R^V = (alpha/2pi)[3 ln(M_Z/m_p) + ln(M_Z/m_A) + 2 c_V] with c_V = (3/4) g_A: depends on b through g_A only. delta_RC^lambda = (alpha/2pi)(3/4)(6/g_A - g_A): same.
Test P1: recompute tau(b) with Delta_R^V(b) and delta_RC^lambda(b) (g_A at b) in place of fixed values, alpha from the witness (1/alpha = 137.03599927). Prediction: the shift relative to the fixed-input tau of PR 13760 is below 1e-4 relative at b_V = 1.1246386, so the 5/3 arm's 2.4 to 2.9 % gap does not change. Also report the fractional change in G_F needed to close the 5/3 gap at b_V (tau ~ G_F^-2) and compare with the recorded v_weak match (-29.37 ppb).

## Part 2: held-out observables at b_V (set by V_ud alone), both arms, b = q0 and b = b_V
Constants (not fitted, taken from the corpus comparison boundary): PDG neutron beta asymmetry A0 = -0.11958 +- 0.00018 (PDG 2024), Hardy-Towner Ft = 3072.27 +- 0.72 s, PDG |V_us| = 0.2243 +- 0.0008.
- H1: A0 = -2 lambda (lambda - 1)/(1 + 3 lambda^2) with lambda = g_A(b) (undressed) and with the Born dressing. Pass: within 1 % of -0.11958. Not independent of tau_n (same lambda); it is a second measurement of lambda.
- H2: Ft(b) = Ft_corpus(q0) V^2(q0)(1+Delta_R(q0)) / (V^2(b)(1+Delta_R(b))) with Ft_corpus(q0) = 3043.0505 s (witness). Pass: within 0.3 % of 3072.27. Not independent: PDG V_ud is extracted from this Ft with a different Delta_R.
- H3: |V_us| = sqrt(1 - V_ud^2) (unitarity is exact in the corpus). Reported only; the known first-row deficit makes this a statement about CKM unitarity, not about b.
Trials: H1 2 arms x 2 b x 2 dressings = 8, H2 2 b = 2 (arm-independent), H3 2 b = 2; P1 2 arms x 2 readings = 4. Total 16.

## Predictions (before running)
P1 below 1e-4 relative. H1: shared-G at b_V about -0.6 % (pass), at q0 about -2 % (fail); 5/3 arm at b_V about -6 %, at q0 about -4 % to -5 % (fail). H2: at q0 -0.95 % (fail), at b_V about +0.13 % (pass). H3: 0.2277 at b_V, +1.5 % off.
Selection risk: shared-G was chosen because it matched tau_n at q0; b_V was chosen from V_ud. So H1 is a test of the corpus lambda against a second lambda measurement; a pass is partly the same lambda that tau_n already saw. H2 is not independent of V_ud. The pass windows are mine.
