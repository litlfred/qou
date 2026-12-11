# Can c = 3 (K6, k'=3) be derived from the two-nucleon braid network? Negative (bean qou-mbfv)

Scope (a): the corpus Tait-network family W(k0,k1;m), alone, does not supply c = 3. Nothing wired. Preregistration: computations/probes/k6_network_derivation/PREREGISTRATION.md (committed before code). Probe: k6_network_probe.py, witness k6-network.witness.json (mpmath, 80 dps, proton pin).

## Literature
Tait graphs of braid closures (Tait, Kauffman); effective resistance and Kirchhoff index (Klein-Randic). The nucleon thread's PR 12097 supplies the comparison scale (zero-range r_np 3.05 fm vs d 2.12 fm).

## Result
- Corpus word W(3,3;1), q0-chiral weights: C_eff = 0.89942, total conductance 15.878. Neither is near 2.99. Prediction K1 holds.
- Family: 27 words x 2 weights = 54 networks; the 18 with m = 0 have no bridge pocket, so the corpus builder's contact-pair assertion fails (deviation from the preregistered 432 comparisons). 36 networks, 144 values, 288 comparisons against c = 2.988 and 2.913 (+-3 %).
- Hits: 0. Chance expectation 2.47. Prediction K2 holds in the stronger form (below chance, not merely within 3x).
- Ranges: C_eff 0.78 to 1.47; total conductance 7.83 to 20.0. Neither range reaches 3 except the reciprocal of total conductance, which tops out near 0.13.

## Answers to the coordinator's questions
- Why K6? The 6-strand count is real (two 3-strand nucleons), but the corpus Tait network on those 6 strands is not K6 and its pair conductance is 0.9, not 3. K6 (all 15 pairs, unit conductance) is not any W(k0,k1;m) network. The c = 3 lead remains a post hoc coincidence.
- Repulsion range and strength: not fixed by this network. The bridge letters V2V1 touch strands 2, 3, 4 (a 3-strand pocket), a structural remark only.
- d = (3/2) lambda: K4 holds by construction. The networks are dimensionless graphs, so no length arises; d cannot come from them.

## Status
Bean qou-mbfv stays open. Missing: c and k', the unit eps (U-1), m_p/m_e. The offset K ~1.7 MeV question is passed to the nucleon thread.
