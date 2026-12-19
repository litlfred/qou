# Preregistration 2 — the two Conditional tau_n arms under the weak-parameter question

Refs #13756. Scope (a), nothing wired. Committed before the probe runs.

## Literature / corpus (comparison only)
Free-neutron lifetime from the Fermi golden rule: tau_n^-1 proportional to G_F^2 |V_ud|^2 (1 + 3 lambda^2) f (1 + Delta_R) (Wilkinson; Cirigliano et al. 2022 for the radiative corrections). Corpus rows on PR 13714: with the inner box, 5/3 arm 895.33 s (+1.93 %), shared-G arm 878.58 s (+0.02 %) against the bottle 878.4 +- 0.5 s (beam 887.7 +- 2.2 s). Corpus g_A: 5/3 arm g_A = (5/3)[3]/[2]^2 = 1.2545; shared-G arm g_A = G [3]/[2]^2, G = 3 - 4/[3] = 1.26891. V_ud^2 = [2]^2/([2]^2 + 4h^2).

## Scaling used (no refit)
The two corpus lifetimes tau_arm(b = q0) are taken as given; for another weak parameter b only the factors that depend on b are rescaled: tau(b) = tau_arm(q0) * [V_ud(q0)^2 (1 + 3 g_A(q0)^2)] / [V_ud(b)^2 (1 + 3 g_A(b)^2)]. G_F, phase space, radiative corrections are held at their corpus values (stated assumption: b enters only g_A and V_ud). The shared-G arm uses G = 3 - 4/[3]_b at the same b.

## Trials (2 arms x 3 weak parameters b = q0, t, t^2; t = q0^(1/3))
- Pass: |tau - 878.4| <= 1 % of 878.4 s (bottle).
- A1 sensitivity: dln(tau)/dln(b) reported for each arm at q0 (finite difference).
Prediction: only (shared-G, q0) passes (0.02 %, given); the 5/3 arm at q0 sits at +1.93 % (fail); b = t and t^2 shorten tau by 3-4 % through V_ud and fail for both arms. Selection risk disclosed: the shared-G arm was presented because it matches; this test does not add independent evidence for it, only the sensitivity to the weak parameter.
