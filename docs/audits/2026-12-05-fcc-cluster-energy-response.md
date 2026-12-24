# Exact FCC cluster energies as a lattice response (Option 1)

Issue #12015. Probe: `computations/probes/fcc_cluster_energy_exact_probe.py` (exact `Fraction`, mpmath only for display).

## Literature first
- Watson 1939, "The expansion of the lattice Green function for the cubic lattices": the FCC lattice Green function at the origin is a complete elliptic integral squared, G0 = (sqrt 3/pi^2) K(k)^2, k = (sqrt 3 - 1)/(2 sqrt 2).
- Joyce 1998 (J. Phys. A 31, 5105), Cserti 2000: every lattice value is a rational combination of G0, 1/(pi^2 G0) and 1. This is what `fcc_lattice_green_exact.py` already uses.
- Bordered (Schur-complement) inverse update is standard linear algebra; the block identity is the Schur-inverse formula.

## Assertions and results
- E1: the cluster energy is an exact rational linear form (e1,e2,e3) in (G0, 1/(pi^2 G0), 1); the form equals the evaluator sum.
- E2: exact ordering line < planar square < regular tetrahedron, margins 0.117 and 0.076, far above rounding.
  Forms: tetrahedron (6,0,-2) = 0.689322366; square (10/3,2,-4/3) = 0.612838947; line (166,198,-356/3) = 0.496244421.
- E3: adding a site is the bordered inverse update u = M^{-1}c, k = g - c^T u; verified at 90 dps.

## Negatives and scope
- The ordering is exact but does not derive the lattice scale d. d = (3/2) lambda_pi is still asserted (bean qou-mbfv). Nothing here fixes it.
- No empirical data enters any statement above; comparison with binding data belongs to the separate Coulomb site-sum audit.
- Lean: the Schur-inverse block identity is not yet in this PR; E3 is exact-arithmetic checked only.
