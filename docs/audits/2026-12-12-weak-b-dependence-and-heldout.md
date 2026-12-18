# Which held inputs depend on b, and a held-out check at b_V = 1.1246386 (scope a)

Refs #13756. Probe `computations/probes/weak_one_b_heldout/` (PREREGISTRATION.md committed first, b425e4f98d3), exact mpmath. Follows PR 13760. Nothing wired, no Lean class; the weak-parameter choice stays the owner's.

## Part 1: dependence of the held inputs (read from `inner_gamma_w_radiative_box_beta_probe.py`)
| Input | Depends on the weak b? |
|---|---|
| delta_out, f_C, alpha_em, alpha_v, G_F (so K_beta), M_Z/m_p and the mixing angle | No. They use the substrate q0 directly; none is a function of g_A or V_ud. Whether they should follow a weak b is a modelling question the code does not answer. |
| Delta_R^V = (alpha/2pi)[3 ln(M_Z/m_p) + ln(M_Z/m_A) + 2 c_V], c_V = (3/4) g_A | Yes, through g_A only. |
| delta_RC^lambda = (alpha/2pi)(3/4)(6/g_A - g_A) | Yes, through g_A only. |

P1 (recompute tau(b_V) with Delta_R^V(b) and delta_RC^lambda(b)): the shift against the fixed-input value of PR 13760 is 6.2e-6 (5/3 arm, tau 899.169 to 899.174 s) and 2.6e-5 (shared-G, 878.039 to 878.061 s). So the b-dependent radiative pieces do not move anything. The 5/3 arm's 2.4 to 2.9 % gap at b_V is therefore real under the stated assumption that the other inputs stay at q0. If it were to be closed through G_F instead (tau goes as G_F^-2), G_F would have to rise by 1.18 %, i.e. v_weak fall by about 0.59 %, against the recorded match of -29.37 ppb. That would give up the electroweak row to save one arm, so I do not read it as a closure route.

## Part 2: held-out observables (A0, Ft, V_us)
| Observable | 5/3 arm, q0 | 5/3 arm, b_V | shared-G, q0 | shared-G, b_V |
|---|---|---|---|---|
| lambda (undressed / Born) | 1.2545 / 1.2584 | 1.2557 / 1.2596 | 1.26891 / 1.27274 | 1.27392 / 1.27774 |
| A0 vs PDG -0.11958 (undressed / Born) | 6.7 % / 5.4 % low | 6.3 % / 5.1 % low | 2.1 % low / 0.9 % low | 0.55 % low / 0.64 % high |
| Ft vs 3072.27 s | -0.95 % | +0.136 % | -0.95 % | +0.135 % |
| V_us (unitarity) vs 0.2243 | -9.2 % | +1.5 % | -9.2 % | +1.5 % |

Reading: A0 (a second measurement of lambda) fails by 5 to 7 % for the 5/3 arm at any b, which is stronger evidence against that arm than the tau_n gap. For shared-G, A0 passes the 1 % window at b_V undressed and at both b with the Born dressing, and fails only the undressed value at q0 (2.1 %). Ft at b_V is within 0.14 % because V_ud is set from PDG, which is extracted from the same Ft with a different Delta_R^V; that is not independent. V_us by unitarity is the known first-row deficit and says nothing about b.

## Predictions scored
P1 under 1e-4: held (6e-6, 3e-5). H1: shared-G at b_V about -0.6 % pass: held (0.55 %); shared-G at q0 about -2 % fail: held for undressed (2.1 %), but the Born-dressed value passes (0.9 %), which I did not state; 5/3 at b_V about -6 %: held (6.3 %); 5/3 at q0 "-4 to -5 %": **wrong magnitude**, it is 6.7 %, still a fail. H2: -0.95 % at q0 and +0.13 % at b_V: held. H3 +1.5 %: held.

## Standing
Scope (a). The shared-G arm and b_V were both selected by matches (tau_n, then V_ud), so A0 is a test of the corpus lambda against a second lambda measurement, partly the same lambda tau_n saw. No evidence here distinguishes b_V from q0 for shared-G once the Born dressing is on (A0 passes at both). Open: whether G_F, alpha and the mixing angle should follow b (not tested); the 1 % and 0.3 % windows are mine.
