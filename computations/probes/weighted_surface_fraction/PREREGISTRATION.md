# Preregistration: can a q-dimension weighting of contact cells give the symmetry-energy A-shape?

Written 2026-12-19, before any number below is computed. Bean qou-8d6i, lead 2 ("q-tetrahedral surface fraction:
q-dimensions of tet/hinge/edge cells instead of counts"). Scope (a), diagnostic. Nothing wired, no Lean class for a
Reading, no measured value in any derived statement. AME enters only through the band target already in the bean.

## Literature first
Myers-Swiatecki 1966, Danielewicz-Lee 2009 (0807.3743, held): a_A(A) = a_V/(1 + k A^(-1/3)), a volume/surface split of
the symmetry coefficient. Weyl/Baltes-Hilf level law for the finite-size correction (tested in
`computations/probes/heavy_asymmetry_a_shape/`, D4). Corpus: bean qou-8d6i section 3 row "Lattice surface fraction on FCC
shell ordering" (float64 sanity probe `handoff/probes/surface_fraction_shape_test.py`: contact fraction shape distance
1.17, better than 76 % of decoys, not significant); `docs/audits/2026-12-06-mixed-cell-counting-heavy-asymmetry.md`
(no placement of mixed cells gives a volume term).

## Formalize-first prune (stated before any computation)
Let a cell type k (edge, triangle, tetrahedron) have P_k(A) present incidences out of T_k(A) possible ones, and give every
cell of type k the same weight w_k > 0 (for example a q-dimension [n_k]_q). The weighted surface fraction is
F_w = sum_k w_k P_k / sum_k w_k T_k.
* L1. With one cell type, F_w = P/T for every w: a uniform q-dimension weight cancels exactly. The q-version of the
  contact fraction is the counted one.
* L2. With several types, F_w is a weighted mediant of the per-type fractions P_k/T_k, so it lies between their minimum
  and maximum, whatever the weights.
Both go into Lean over a generic ordered field (no real-number construct needed).

So the q-dimension route can only move the band shape inside the hull of the three per-type shapes. The probe measures
that hull.

## Data and method
Production FCC radial shell ordering (`tetrahedral_3d_simplicial_binding.build_fcc_shell_ordering(430)`), the first A
sites, A in {28, 65, 120, 200} (the bean's bands). Incidence counts are integers; fractions are exact (`Fraction`);
distances and the decoy family use mpmath at 30 dps (`set_compute_dps(30)`), no float64 arithmetic.
Bulk FCC incidences per site: 12 contacts, 24 triangles, 8 tetrahedra; so F_edge = 2E/(12A), F_tri = 3T/(24A),
F_tet = 4Q/(8A). The bean's band target magnitudes (25.8, 56.2, 71.2, 69.6), normalised to the last band, and its
distance d(s) = sum |s - t|/t on shapes normalised to the last band.
Decoys: the literature family 1/(1 + k A^(-1/3)), k log-uniform on [0.1, 10], 2000 draws, seed 2.
Weights scanned: the whole simplex (w_e, w_t, w_q) on a grid of step 1/40, plus three named q-dimension points at the
corpus q0 (proton pin): ([2]_q, [3]_q, [4]_q), ([1]_q, [2]_q, [3]_q), and equal weights.

## Predictions (fixed now)
* W1. L1 and L2 compile in Lean, sorry-free, no measured value.
* W2. F_edge reproduces the bean's float64 value to 3 decimals in every band (validation).
* W3. No weighting on the whole simplex reaches significance: the minimum distance over the simplex is above the 5th
  percentile of the decoy family. (Pass for the route = some weighting below the 5th percentile.)
* W4. The three named q-dimension points differ from the equal-weight point by less than 0.05 in distance (q0 is near 1,
  so q-dimensions are near the integers).
* W5. Shape only. Even a passing shape leaves the size of the term and its scale underived; nothing is wired either way.

## Reporting
Failures first. The simplex minimum is a best case over all weightings, reported as a bound, not selected as a reading.
