# Edge term of the lowest-energy lattice shape: preregistration

**Date:** 2026-12-24, written before the first run. Follows `bulk_coefficients_derived` (volume limit and Wulff surface) and
`bulk_volume_term` (ball surface and curvature). No measured value enters.

**Question.** For the production cell energy at N = Z, the largest binding over lattice clusters of A sites is
B(A) = a_vol A − a_surf A^(2/3) − a_edge A^(1/3) + O(1). The first two coefficients are known (15.3788 and 18.3601 MeV).
Compute a_edge.

**Method.**
1. Clusters |x|+|y|+|z| ≤ n, |x|,|y| ≤ a, |z| ≤ b in the face-centred cubic lattice. For large edges the deficit
   a_vol A − B and the count A are polynomials in (n, a, b) for each parity class. Interpolate them and check them on
   clusters that were not used.
2. The proton planes single out z, so (001) and (100) facets may have different energies. `wulff.py` used the (001)
   value for both. Keep them apart and correct a_surf if they differ.
3. At the optimal shape v0, a_edge A^(1/3) = L(v0) − (2/3) a_surf A^(−1/3) A₂(v0), with L the linear part of the deficit
   and A₂ the quadratic part of A.
4. Rows of sites along an edge can be removed. If that lowers the deficit per unit length at an edge, use the lowest value found
   for each kind of edge; every row pattern tried is reported.
5. Check against the direct energy of large clusters.

**Predictions.** (P1) σ(100) < σ(001), because pair contacts bind more than like contacts and the (001) facet cuts four pair
contacts per site. (P2) a_edge < 0, that is, the edge term adds binding, and |a_edge| < 4.34 MeV, the ball's curvature term.
(P3) The direct energies differ from the expansion by a bounded amount.

**Use.** The value is used as it comes out. It is scored afterwards as one arm, with every printed row reported, including the rows that
get worse. Nothing is wired.
