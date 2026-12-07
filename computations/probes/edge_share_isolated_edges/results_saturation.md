# Inter-quartet saturation: results (scope a, mpf, corpus coulomb_energy_mev, shell as production)

Witness alpha-saturation.witness.json; preregistration PREREG_SATURATION.md (committed before the run). D(n alpha) = B - n B(4He), MeV.

| D | 8Be | 12C | 16O | 20Ne | 4He err | weighted err, 2548 nuclei |
|---|---|---|---|---|---|---|
| AME | -0.09 | 7.27 | 14.44 | 19.17 | 0 | |
| S0 (share 1/2, merged production) | 4.39 | 12.88 | 37.03 | 40.72 | -28.7% | 4.56% |
| V_C (share = evaluator edge cap c_e) | -2.52 | -2.56 | 10.54 | 3.95 | -6.3% | 24.78% |
| V_Sat (c_e times node weight budget 3) | -5.54 | -5.89 | 5.03 | -2.49 | -6.3% | 27.17% |
| V_HS (1/2 times node weight budget 3) | 1.98 | 9.36 | 30.55 | 32.41 | -28.7% | 8.47% |

Preregistered criteria: no variant passes the primary (8Be within 1.5 MeV of AME and 12C/16O/20Ne within max(3 MeV, 25%)): V_C misses 8Be (-2.4 off) and 20Ne (-15.2 off); V_Sat overshoots at all four; V_HS stays overbound (16O +16, 20Ne +13). No variant passes the secondary (weighted error <= 4.56%): V_C and V_Sat get 4He right but lose the bulk (24.8%, 27.2%), V_HS costs 3.9 points. Verdict: negative for all three (scope a: these node-weight budget forms only).
Predictions scored: V_C "overshoots, D(8Be) < -3": WRONG (-2.52, overshoots by 2.4 but not past -3). V_Sat "<= V_C at 8Be": right (-5.54 vs -2.52), and it is worse everywhere in D except 16O. V_HS "between S0 and 0, not reaching AME": right (1.98).
Reading: a node-weight saturation applied through the production edge cap c_e overcorrects (c_e already contains the 3/d normalisation, so a further budget double counts: V_Sat < V_C at every nucleus but 16O); applied to the share 1/2 it undercorrects, because g_u >= 0.83 in these complexes. The sign at 8Be is fixed by V_C and V_Sat only by cutting the bulk edges too (24-27% weighted error). Nothing here derives an inter-quartet term; the alpha multiples remain overbound by 6.4 to 22 MeV under the merged production share and no parameter-free node budget tried here separates the alpha structure from the bulk.
No Conditional row proposed. A candidate not run: a term depending on the number of alpha-cluster (tetrahedron) contacts rather than on edge weights; it needs a definition of cluster membership on the 8Be complex (two tetrahedra sharing an edge plus two extra nodes), which is not available in the evaluator.
