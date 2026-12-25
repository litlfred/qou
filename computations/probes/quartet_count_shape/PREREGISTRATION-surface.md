# Surface-quartet count: does it carry the fall-off with A? (preregistration)

Date 2026-12-18. Carl tapped "Surface-quartet count" at 15:00Z. Follows `PREREGISTRATION.md` and `RESULTS.md` in this directory:
R/n_q falls by about 3.3× from A ≈ 40 to A ≈ 200. Committed before the statistic is computed. Shape test only: no
coefficient is fitted and nothing is wired.

## Geometry (production complexes, `TetrahedralSimplicialEvaluator.complex_for_a`)
- A site's degree is its number of edges in `edge_caps`. A bulk site has degree 12.
- Quartet cells are the 2p2n tetrahedra of `tet_caps` under production's placement (`p_pref`, `n_pref`), i.e. the
  cells production's tetrahedron term counts. Their number is n_T.
- **Surface quartet** (primary definition, fixed now): a quartet cell with at least one vertex of degree < 12. Their
  number is n_T^s. The surface fraction is f_s = n_T^s / n_T. Set f_s = 1 when n_T = 0.
- Secondary definition, reported only: all four vertices of degree < 12.
- The surface-quartet count is n_qs = n_q · f_s, with n_q = min(⌊Z/2⌋, ⌊N/2⌋) as before.

## Statistic
- R = B_AME − B_production, as before.
- Per A band (21–40, 41–60, 61–100, 101–150, 151–300), take the medians of R/n_q and of R/n_qs over all asymmetries.
- Compute the spread across bands, S = max/min − 1.

## Predictions (before the run)
1. S(R/n_qs) < S(R/n_q).
2. S(R/n_qs) ≤ 0.5. In words, the surface reading leaves at most a 1.5× variation across A.

## Interpretation
- If both hold, the fall-off follows the surface quartets, and the per-surface-quartet weight is the object to derive.
- If 1 holds and 2 fails, the surface carries part of the fall-off but not all of it.
- If 1 fails, the surface share does not carry it.
