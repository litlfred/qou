# Alpha-cluster follow-up (amendment 1): results (scope a)

Witness alpha-followup.witness.json. D(n alpha) = B - n B(4He), MeV, corpus Coulomb, shell as production.

| D | 8Be | 12C | 16O | 20Ne |
|---|---|---|---|---|
| AME | -0.09 | 7.27 | 14.44 | 19.17 |
| S0 share 1/2 | 4.39 | 12.88 | 37.03 | 40.72 |
| T1a min(1/2, 3/maxdeg) | 4.39 | 8.80 | 25.37 | 24.60 |
| T1b min(1, 3/maxdeg) (old production share) | -6.48 | -7.78 | +4.17 | -5.37 |
| T2 S0, cells off | 4.47 | 9.95 | 19.39 | 19.03 |
| T3 flat share s* making D = AME | 0.147 | 0.313 | 0.135 | 0.212 |

Preregistered predictions, honestly scored. T1a, 8Be unchanged: right (4.39), but I also said it "barely binds"; it binds on every complex with degree > 6 (12C, 16O, 20Ne: 4 to 15 MeV). T1b "larger than S0": WRONG, it undershoots to -6.5 for 8Be, overcorrecting; it fixes sign at 8Be at the price of 12C, 20Ne going negative. T2: 8Be unchanged right; 12C stays above AME right; 16O lands at 19.4 (my 27.3 pre-estimate ignored the nonlinear shell), still above 14.4; 20Ne 19.03 is within 0.15 of AME. Cell terms are therefore not the cure for 8Be/12C, and they are about the whole 20Ne excess. T3: s* ranges 0.135 to 0.313 (a factor 2.3), so no single flat edge share repairs the alpha multiples; the needed share is also 3 to 4 times below the 1/2 used for light nuclei, consistent with saturation on inter-cluster edges. T4: node share weight sum_e s c_e at share 1/2 is 1.5 for 4He (at share 1 this is exactly 3, the strand budget, exactly full) and max 1.81 for 8Be, 1.84 for 16O (3.62 and 3.68 at share 1: 21-23 % over 3). So the three-strand budget is exactly full in 4He and exceeded where alphas touch; the edge cap acts there. The contact-budget thread's 98 % figure is not reproduced or contradicted: its definition was not obtained.
Conclusion: the saturation candidate is the degree/budget cap on edges, not the share rule and not the cell weights. The sign at 8Be is repaired only by the old production cap min(1, 3/d) (which overshoots to -6.5), and by no flat share or share rule tried. Descriptive only; no derivation of the cap, no row proposed. The Lean class EdgeShareCappedByDegree (merged, no instance) covers a cap of the form c/d.
