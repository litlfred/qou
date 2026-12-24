# Alpha-cluster overbinding vs the share rule: results (scope a)

D(n alpha) = B(n alpha) - n B(4He), corpus coulomb_energy_mev, shell as in production. Witness: alpha-cluster-share.witness.json.
Validation: S0 (share 1/2, production) reproduces the relayed numbers: D = +4.39 / +12.88 / +37.03 / +40.72 MeV for 8Be / 12C / 16O / 20Ne. AME: -0.09 / +7.27 / +14.44 / +19.17.

| D (MeV) | AME | S0 | S4 (z_D) | S6 | S8 |
|---|---|---|---|---|---|
| 8Be | -0.09 | 4.39 | 5.82 | 5.74 | 5.74 |
| 12C | 7.27 | 12.88 | 16.26 | 15.43 | 15.43 |
| 16O | 14.44 | 37.03 | 43.84 | 41.14 | 41.14 |
| 20Ne | 19.17 | 40.72 | 49.09 | 44.18 | 40.31 |

8Be split (S0): D_strong +6.27, D_coulomb -1.88 (right direction), D_cells -0.09 (face/tet/hinge terms, share-independent, equal to AME by coincidence). So the +4.39 is the inter-alpha EDGE term, 6.35 MeV at share 1/2.

Preregistered checks. P1 (no share rule changes the sign of D(8Be)): holds, D>0 for all four. P2 first clause (D is carried mostly by cell terms): WRONG for 8Be, where cells give -0.09 and edges give everything; cells carry 2.9 / 9.7 / 18.9 MeV of D at 12C / 16O / 20Ne, i.e. 23% / 26% / 46% of D, so cells matter increasingly. P2 second clause (variants move D(8Be) <2 MeV): holds (max shift 1.43 MeV, S0 to S4); at 12C-20Ne the variants move D by 3 to 8 MeV, always in the wrong direction (more overbound), because each raises 4He more than the inter-alpha edges.
Conclusion: the sign error is in the inter-alpha edge count at the share used, not in the choice among these share rules; every rule that fixes the light nuclei worsens D. Pointing to: a missing inter-quartet saturation (the inter-alpha edges should contribute ~0 net in 8Be, AME -0.09) rather than the cell terms. NOT tested here: a degree cap with the production budget 3 (min(1,3/d)) on the inter-alpha edges, and the cell weights. Scope (a): four share rules, corpus Coulomb only; no new fit parameter.
