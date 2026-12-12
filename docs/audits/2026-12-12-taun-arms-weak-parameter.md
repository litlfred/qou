# The two Conditional tau_n arms under the weak-parameter question (2026-12-12)

Scope (a), nothing wired, no Lean class. Prereg [PREREGISTRATION.md](../../computations/probes/weak_taun_arms/PREREGISTRATION.md) before [taun_arms_probe.py](../../computations/probes/weak_taun_arms/taun_arms_probe.py). Follows [2026-12-12-weak-parameter-ga-vud.md](2026-12-12-weak-parameter-ga-vud.md) (N30). Literature: Wilkinson; Cirigliano et al. 2022 (tau_n^-1 proportional to G_F^2 |V_ud|^2 (1+3 lambda^2) f (1+Delta_R)).

Method: the corpus lifetimes at b = q0 (5/3 arm 895.33 s, shared-G arm 878.58 s) are rescaled by the b-dependent factors |V_ud|^2 (1 + 3 g_A^2) only; G_F, phase space and radiative corrections held (stated assumption). Bottle value 878.4 s as comparison, pass within 1 %.

| arm | b = q0 | b = t | b = t^2 |
|---|---|---|---|
| 5/3 arm | 895.33 s (+1.93 %) no | 866.93 s (-1.31 %) no | **877.66 s (-0.08 %) yes** |
| shared-G arm | **878.58 s (+0.02 %) yes** | 865.09 s (-1.52 %) no | 870.27 s (-0.93 %) yes |

Sensitivity at q0: dln(tau)/dln(b) = 0.676 (5/3 arm), 0.319 (shared-G arm).

Result: the preregistered prediction was wrong. It said only (shared-G, q0) passes and that b = t^2 shortens tau by 3-4 % for both arms; the shortening is only 2-3 % and the 5/3 arm at b = t^2 lands 0.08 % from the bottle, as close as the shared-G arm at q0 (0.02 %). So tau_n cannot discriminate the weak parameter: each arm closes at some b inside [t, q0], where the lifetime moves by a few percent. Consequences, stated with their limits:
- the 0.02 % of the shared-G arm is not independent evidence for that arm: another arm lands as close with a different b; with two arms and three b there are six cells and two pass the 1 % test, three if the test is loosened to 1.1 %;
- tau_n and |V_ud| pull the weak parameter in opposite directions (|V_ud| prefers b = q0, +0.55 %; at b = t^2 it is off by 1.7 % while tau_n closes through compensation with g_A);
- so the joint (g_A, V_ud, tau_n) cannot fix b, and N30's weak parameter stays the owner's choice. Nothing wired.
