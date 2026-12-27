# Scoring the touching-nucleons term: preregistration 6 (2026-12-24)

Bean `qou-o16c`; issue #18350. Diagnostic only. The coefficients of `contact.py` (committed) are frozen. The term is `−C(A) D²/A`, `D = |N − Z|`: filled levels
give no part linear in `D`. `a_kin` and the motion held in the pairs have no surface factor, because motion is counted per nucleon. The parts from pairs,
triangles and tetrahedra are multiplied by the number of these cells per nucleon over its bulk value (`shares` of the first probe). The rest of the
binding energy is production's, so this is a test of one term and not of a consistent model.

Rows: production, 16.9 without spin, touching with pairs only, touching with all cells, and the last one without a surface factor.

- **S1** Touching with pairs only: beta below 30.4 % (the kinetic + averaged-bond row).
- **S2** Touching with all cells: the symmetry energy is too large at A ≥ 200, so the mean residual is positive.
- **S3** No row beats production's beta, 12.0 %.
