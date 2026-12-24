# Preregistration: inter-quartet saturation term for alpha multiples (written before any run)

Coordinator ask 23:15Z (user's three parallel attacks). Scope (a). mpf only. Coulomb column: corpus coulomb_energy_mev throughout. Shell as production.

Facts established before this registration (no energies): evaluator edge caps c_e (comp["edge_caps"][i][2]) equal sqrt(min(1,3/d_u) min(1,3/d_v)) on the 8Be complex (checked on edges (0,1) = 0.5 and (0,2) = 0.5477 by hand); node weight sum_e c_e is exactly 3.0 for 4He and 3.62-3.68 for 8Be/16O (PR 12232 T4). The merged production share is 1/2 (S0), not c_e.
Variants (no fitted parameter, budget 3 = the three-strand budget already in production):
 V_C: share_e = c_e (the old production edge cap, comparison).
 V_Sat: share_e = c_e * min(g_u, g_v), g_u = min(1, 3 / sum_{e at u} c_e) (a node weight budget applied on top of c_e; one pass, no iteration).
 V_HS: share_e = (1/2) * min(g_u, g_v) with g_u = min(1, 1.5 / sum_{e at u} c_e / 2 * 2)... precisely g_u = min(1, 3 / sum_{e at u} c_e), i.e. the same g as V_Sat but on the merged share 1/2.
Criteria, set now. Primary (alpha multiples, D(n alpha)=B(n alpha)-n B(4He)): PASS iff |D(8Be) - AME(-0.09)| <= 1.5 MeV AND |D - AME| <= max(3 MeV, 25% of AME) for 12C, 16O, 20Ne. Secondary (all 2548 AME nuclei, same population and error definition as PR 12159): PASS iff weighted error <= S0's 4.56% and the 4He error is not worse than S0's -28.7% by more than 2 points. A variant is "supported" only if both pass; passing only the primary = "repairs alpha multiples at a cost".
Predictions: V_C overshoots like T1b (D(8Be) < -3). V_Sat is close to V_C (c_e already near-saturating), g only bites in 8Be/16O/20Ne: D(8Be) <= V_C value. V_HS: D(8Be) between S0 (+4.39) and 0, and does not reach AME at 8Be because g_u>=0.83 there.
Caveat attached to any outcome: the budget 3 is the production strand budget but its application on top of c_e is a design choice made before looking at these variants' energies only in the sense that no energy has been computed for them; V_Sat and V_HS are labelled comparisons, not derived. No Conditional row is proposed whatever the result.
