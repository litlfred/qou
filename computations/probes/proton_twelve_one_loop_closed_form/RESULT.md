# Result: the held-out n = 8 prediction holds

The run follows PREREGISTRATION.md (commit 5f843c602). Script `probe.py`, data `result.json`.

On the regular triangulation of M_{V⁸} (32 tetrahedra, 2 cusps), |τ|² = 1645465080000. That is exactly the predicted value n²(T_n − 2)²/3 with T_8 = 277727. The values for n = 1..7 also match again.

**Status: conjecture with a held-out check.** For n ≥ 1, with T_n = tr Bⁿ and tr B = 5,

    |τ_DG(M_{Vⁿ})| = n·|T_n − 2| / √3 = n·|det(Bⁿ − 1)| / √3.

This is the shape of the torsion of a mapping torus: a global determinant of the monodromy, times the degree n. It is not a product of per-tetrahedron factors, which is consistent with the negative result of `proton_twelve_stokes_corner`. Still open: identify B, which is presumably the monodromy V acting on a twisted homology of the fibre with the holonomy coefficients, and prove the formula. Nothing here reads the 12.
