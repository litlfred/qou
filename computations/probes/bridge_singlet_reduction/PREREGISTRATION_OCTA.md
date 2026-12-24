# Preregistration 5: octahedral and tetrahedral cell membership (written before any run)

Issue 12300. Scope (a), mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, proton pin, base share 1/2. Nothing wired.

Geometry: a bulk FCC nearest-neighbour edge lies in 2 complete tetrahedra and 2 complete octahedra (octahedron = 6 sites c +- e_i about an octahedral hole c, x+y+z odd). n_t = complete tetrahedra containing the edge, n_o = complete octahedra containing it (non-antipodal vertex pairs of a complete octahedron).

## Bar
B1 derived from a corpus statement, not tuned to counts; B2 equals 1/2 in the bulk; B3 falls below 1/2 only for few-cluster complexes; B4 scored: 8Be within 1.5 MeV of AME, 12C/16O/20Ne within max(3 MeV, 25 %), 2548-nucleus weighted error <= 4.56 %. Supported only if B1 to B4 hold. Also the coordinator's separation test: a rule must lower the alpha-multiple bridges without worsening the table surface edges (compare against the lone-edge result 4.56 -> 4.08 %).

## Candidates (one trial each)
- T: share = n_t/4. O: share = n_o/4. TO: share = (n_t+n_o)/8. All equal 1/2 in the bulk (cell-completeness fraction of the four cells an edge has in the bulk). Reading: the edge's contact is shared among the complete cells that carry it (the facet-capacitor/Markov-per-cell reading of PR 12242); corpus status "reading", so B1 holds only that far. No factor is fitted.

## Predictions
Edges in no complete cell get share 0, edges in one tetrahedron get 1/8-3/8. Bridges drop sharply, so 8Be D falls, probably below AME (overshoot, since 7 of 18 edges are in no tetrahedron). Surface edges of table nuclei also drop, so the table error is predicted to rise above 4.56 % for all three, and 4He (every edge in 3 tets? K4 edge is in 1 tet, no octahedron) to be underbound strongly: T gives 4He share 1/4 on 6 edges. Expected verdict: negative on B4 because the table and 4He break; O alone is predicted to be the worst for 4He (share 0).
