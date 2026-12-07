# Bridge share from tetrahedral and octahedral cell membership (negative on the preregistered bar)

Issue 12300, PR 12306 (stacked on the cell-level audit). Scope (a), nothing wired. Preregistration: `computations/probes/bridge_singlet_reduction/PREREGISTRATION_OCTA.md` (committed before the run). Probe `octa_probe.py`, witness `bridge-octa-share.witness.json`, output `octa_probe.out.txt`. mpmath at `set_compute_dps`, corpus `coulomb_energy_mev`, proton pin.

## Literature
No corpus or library statement fixes an edge share from the number of complete octahedra. The candidates are cell-completeness fractions, a *reading* of the per-cell Markov step (PR 12242) and the facet-capacitor model, not a theorem. B1 (derived from trace rules) therefore holds only as far as those readings do.

## Candidates
n_t, n_o = complete tetrahedra, complete octahedra containing an edge; a bulk FCC edge has 2 and 2. T: n_t/4. O: n_o/4. TO: (n_t+n_o)/8. All equal 1/2 in the bulk (B2).

## Result (D = B(n alpha) - n B(4He), MeV)
| | 8Be | 12C | 16O | 20Ne | weighted error | mean error | 4He |
|---|---|---|---|---|---|---|---|
| AME | -0.09 | 7.27 | 14.44 | 19.17 | | | |
| S0 (production) | 4.39 | 12.88 | 37.03 | 40.72 | 4.56 % | 6.41 % | -28.7 % |
| T | -1.97 | 1.08 | 18.10 | 26.95 | 16.93 % | 19.37 % | -40.0 % |
| O | 4.39 | 10.60 | 34.35 | 29.63 | 23.57 % | 26.01 % | -51.2 % |
| TO | 1.21 | 5.84 | 26.23 | 28.29 | 20.25 % | 22.68 % | -45.6 % |

## Verdict
B4 fails for all three. TO alone passes the 8Be (1.30 MeV off) and 12C (1.43 MeV off) legs, but 16O (+11.8 MeV) and 20Ne (+9.1 MeV) stay out and the table error rises from 4.56 % to 20.25 %. 4He itself is underbound by 40 to 51 %, because a K4 quartet has one tetrahedron and no octahedron, so its edges lose share. Scope (a): this construction alone does not reproduce the numbers.

## Lessons
- The prediction held in direction (bridges drop, table worsens, 4He underbound). I predicted O would be worst for 4He (share 0): true. I predicted T overshoots 8Be: true (-1.97 against -0.09). I did not predict that TO lands inside the 8Be and 12C windows.
- O leaves D(8Be) exactly equal to S0 (4.3866): 8Be contains one complete octahedron (12 of its 18 edges), and 12 edges at 1/4 give the same 3 edge-units as 18 at 1/2 minus two 4He's 6 edges at 1/2. An arithmetic coincidence of counts, not a symmetry.
- Separation test: any rule that lowers a share by cell completeness lowers surface edges of table nuclei too, so none reproduces the lone-edge improvement (4.56 to 4.08 %). Alpha-multiple bridges and surface edges are not distinguished by n_t, n_o or their sum. Together with the bridge-energy test (PR 12308: a flat bridge share fitting AME is 0.40, 0.53, -0.61, -1.48 of 1/2 at 8Be, 12C, 16O, 20Ne, i.e. negative for the larger two), bridge shares alone cannot close 16O and 20Ne.
