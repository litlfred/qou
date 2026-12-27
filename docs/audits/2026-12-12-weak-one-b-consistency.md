# One weak parameter b against V_ud, tau_n, the held radiative inputs and the one-sided vertex factor (scope a)

Refs #13756. Probe `computations/probes/weak_one_b/` (PREREGISTRATION.md committed first, af7d4fba595), exact mpmath. Nothing wired, no Lean class, N30 choice stays the owner's.

## Literature
Same as the earlier two audits (Wilkinson; Cirigliano et al. 2022 for the radiative corrections; Marciano-Sirlin 2006). The tau_n kernel is read from `inner_gamma_w_radiative_box_beta_probe.py::_tau_n_eval`: tau = (K/ln2)/(f_C V^2 (1+delta_out)(1+Delta_R^V)(1+3 lambda^2)). In that code delta_out, Delta_R^V, delta_RC^lambda and f_C take no b; they are held, which is an assumption about the corpus, not a derived b-independence.

## Results (T1 to T3)
| Test | Result |
|---|---|
| T1 overlap of V_ud within 0.25 % of 0.97373 and tau within 1 % of 878.4 s | 5/3 arm: empty in R0 and R1. Shared-G arm: b in [1.1181, 1.1309] (129 grid points of 1e-4) in both R0 (outer+inner) and R1 (+Born delta_RC^lambda). |
| b that gives V_ud = 0.97373 exactly | 1.1246386 (q0 = 1.1099786) |
| T2 tau at that b | 5/3: 903.74 s (+2.89 %) in R0, 899.17 s (+2.36 %) in R1. Shared-G: 882.44 s (+0.46 %) in R0, 878.04 s (-0.04 %) in R1. |
| g_A at that b | 5/3 1.2557 (-0.58 % vs lattice 1.2630); shared-G 1.27392 (+0.87 % vs lattice, but -0.12 % vs PDG lambda 1.2754). |
| T3 phase space | f0 at endpoints 1.293332 / 1.289137 / 1.459343 MeV: 1.636095 / 1.601684 / 3.523274; with the point-nucleus Fermi function 1.692337 / 1.656845 / 3.637041. tau scale from the one-sided cell 1.021484 (f0) and 1.021422 (Fermi); from the scored cell 0.4644 and 0.4653. Sanity: f_F/f0 = 1.0344 against 1.6887/f0 = 1.0322 (0.2 % apart). |
| T3 rerun of T1 with the one-sided endpoint | empty for both arms and both readings. |

Reading of T1/T2: the tension seen earlier is between the 5/3 arm and V_ud. For the 5/3 arm, tau needs b below q0 and V_ud needs b above it, and the extra factor the held radiative/phase-space inputs would have to supply (about 2.4 to 2.9 %) is 8 to 9 times the Born term and larger than delta_out (1.50 %). For the shared-G arm one b (about 1.1246, 1.3 % above q0) satisfies V_ud exactly and tau to within 0.5 % (R0) or 0.04 % (R1). That is a coincidence of one scalar at the level of the windows I chose, and the shared-G arm was already known to match at q0, so it is not independent evidence for it or for that b (selection risk disclosed in preregistration 2 and 3). It also moves g_A away from the lattice value (+0.87 %), though toward the PDG lambda that includes the radiative correction.

One-sided factor (PR 12419): it enters tau_n only through the endpoint. Taking Delta from that cell lengthens tau by 2.15 % (both integrals agree to 6e-5), which moves the shared-G arm from +0.02 % to about +2.2 % and the 5/3 arm from +1.9 % to about +4.1 %, and removes every T1 overlap. Taking Delta from the scored cell would shorten tau by 54 %, so that cell cannot feed tau_n at all. The one-sided cell also leaves Delta 0.32 % under experiment, and tau is sensitive to that at the 2 % level through f ~ Delta^5. The corpus tau_n rows use the experimental endpoint, so they do not currently see this; the tension would only appear if the neutron thread's Delta is promoted into the tau_n phase space.

## Predictions scored
1. 5/3 arm empty in both readings: held. Shared-G non-empty in R0: held. Shared-G empty in R1: **wrong**, it is non-empty (Born term shortens tau by 0.5 %, which helps rather than hurts at b above q0).
2. 5/3 required factor above the 0.31 % Born term and shared-G under 1.5 %: held (2.4 to 2.9 % and 0.46 % or less).
3. One-sided cell lengthens tau by 2.0 to 2.2 %, Coulomb within 0.3 points of the no-Coulomb figure, no overlap left: held (2.15 %, 6e-5, empty).

## Open
The held inputs are not shown b-independent; Delta_R^V depends on m_A/m_p, which the corpus gives as q3/q2 in one sensitivity variant (Delta_R^V 0.022959 against 0.023138, tau +0.02 % at q0), not recomputed at other b here. The T1 windows are mine. Whether the neutron thread's Delta should enter tau_n, and which of b = q0 or b near 1.1246 the weak sector uses, are owner calls. Not wired.
