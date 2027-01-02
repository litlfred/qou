# Does the model's own energy prefer packing quartets? (PREREGISTRATION)

Date 2027-01-02. Written and committed before any number below was computed. Thread "Derive the missing strong binding", bean qou-h1e0. Probe only: nothing is wired, no page changes, and AME2020 is not read at all.

## Question

`def:quartet-cell-term` credits n_q = min(⌊Z/2⌋, ⌊N/2⌋) complete quartet cells. Lean `FccQuartetCells` proves that n_q is the maximum number of disjoint complete cells, and that it can be reached. On production's placement the exact count n_cl reaches n_q for only 94 of 2542 nuclides (`quartet_count_shape/RESULTS-closable-cells.md`). A tetrahedron-packing placement reaches it but has fewer contacts (`alpha_placement_disjoint_tets`). Question: once the cell term is on, does the model's own strong energy prefer the packing placement? If the energy-preferred placement has n_q cells at every A tested, the premise "a nucleus packs n_q quartets" follows from the model's energy, at least against this alternative. If not, it fails there.

## Literature first

Alpha-cluster models: Wefelmeier 1937, Wheeler 1937, Hafstad–Teller 1938, with energy per alpha–alpha contact. FCC: Cook and Dallacasa. These are held in the corpus audits listed in `alpha_placement_disjoint_tets/PREREGISTRATION.md`. No paper was re-read here.

## Setup (fixed now)

- Nuclei: N = Z, A = 4k, k = 1, …, 10 (A = 4 to 40).
- Placements, from `alpha_placement_disjoint_tets/placement_rules.py` unchanged: P0, production radial; G2, tetrahedron-packing greedy.
- Labels: production's own rule. Protons go on the p_pref sites (sublattices (0,0,0), (1,1,0)) in order, with min(Z, N) protons, and spin is x mod 2. This is the same rule as `closable_cells.py`.
- Energy compared, for each placement:
  M = e·u_b + F + T + H + n_cl·w₄.
  Here e, F, T and H are the uncapped edge sum and the capped face, tetrahedron and hinge cells of `precompute_complex_for_a` and `strong_contact_budget_pieces`, built on that placement's sites. u_b = 2/[2]² at q₀ is the bulk share the QL rows use. n_cl is the exact maximum number of disjoint tetrahedra with four distinct labels (`closable_cells._exact_max_pack`). w₄ = ½(4 + 2w)b, with b and w as in `loop_half_rows.py`.
- Coulomb and the shell term are **excluded**; only the strong part plus cells is compared. This is a limit of the test, reported as such.
- Precision: mpmath 50 digits. Counts are exact integers.

## Predictions

- P1. n_cl(G2) = k = n_q for every A, and n_cl(P0) ≤ n_q, with equality at A = 4 and A = 40 only.
- P2. M(G2) > M(P0) at A = 8, 12, 16, 20, 24 and 28.
- P3. M(P0) > M(G2) at A = 36 and A = 40. A = 32: I expect G2, with low confidence.
- P4. So the energy-preferred placement of the two has n_q cells at A = 8 to 28 and at A = 40, but not at A = 36.

## Verdict bars

- **Premise derived against G2**: the preferred placement has n_cl = n_q at every A = 4 to 40.
- **Premise fails**: at some A the preferred placement has n_cl < n_q. Then "a nucleus packs n_q quartets" is not a consequence of the model's strong energy, even against this one alternative.
- In every case, comparing two rules is not a maximisation over all placements. A true maximiser is out of scope.
- Nothing is wired. Any change to the count, the placement rule or the pages goes to Carl with the result.
