# Alpha-contact term: results (scope a, mpf, corpus coulomb_energy_mev, shell as production)

Witness alpha-contact.witness.json; preregistration PREREG_ALPHA_CONTACT.md (committed before the run). Cluster = tetrahedron of the evaluator complex; the term acts only in complexes with >= 2 tetrahedra (2H, 3H, 3He, 4He unchanged). D = B(n alpha) - n B(4He), MeV.

| | 8Be | 12C | 16O | 20Ne | weighted err, 2548 |
|---|---|---|---|---|---|
| AME | -0.09 | 7.27 | 14.44 | 19.17 | |
| S0 (1/2) | 4.39 | 12.88 | 37.03 | 40.72 | 4.56% |
| A0 bridge edges (in no tetrahedron) set to 0 | -3.10 | 1.08 | 23.03 | 32.03 | 7.01% |
| A1 shared edges at (1/2)/n_t | 3.82 | 11.29 | 33.54 | 31.44 | 22.73% |
| A01 both | -3.67 | -0.51 | 19.52 | 22.74 | 25.21% |

Predictions (stated before the run) scored: A0 D(8Be) ~ -3 (got -3.10, right); A1 ~ +3.9 (got +3.82, right); A01 ~ -3.5 (got -3.67, right). A0 and A01 overshoot at 8Be and 12C as predicted. Not predicted: A1 costs 22.7% over the table (the shared-edge rule fires on many edges in the bulk), and A0 costs only 2.4 points (7.01 vs 4.56) while moving 16O and 20Ne down by 14 and 9 MeV.
Verdict: no variant passes the primary (8Be within 1.5 MeV: A0 -3.0 off, A1 3.9 off; 12C, 16O, 20Ne within max(3 MeV, 25%): A0 12C is 6.2 below AME, 16O 8.6 above, 20Ne 12.9 above) or the secondary (weighted error <= 4.56%: A0 7.01, A1 22.73, A01 25.21). Negative for these definitions (scope a).
What it does show: the bridge edges, those joining nodes with no common tetrahedron, carry the sign: removing them takes D(8Be) from +4.39 to -3.10, a 7.5 MeV drop for 7 edges, while removing them costs the whole table only 2.4 points. So the inter-alpha excess lives in bridge edges, but zeroing them overshoots; a bridge share between 0 and 1/2 would sit on D(8Be)=AME near 0.2, and that is a fitted number, so not reported as a rule. 12C and 16O go the other way (12C -> 1.08, 16O -> 23.0), so one bridge share does not repair all four (the flat-share spread of PR 12232 returns inside the bridge class).
No Conditional row. 4He's own -28.7% (merged production share 1/2) is untouched by this term and is a separate deficit.
