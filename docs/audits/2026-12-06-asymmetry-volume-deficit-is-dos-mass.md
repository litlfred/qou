# The volume deficit of the asymmetry coefficient is the lattice DOS mass (scope (a), probe only, nothing wired)

Follow-up of PR 12379 (surface size) on the coordinator's ask: the real gap is 4.79 vs 11.67 MeV.

## Literature section
Held library: grep of `library/INDEX.md` for symmetry energy / effective mass / Fermi gas returned no document. Standard facts (not held, comparison side): for a degenerate two-fluid gas the kinetic symmetry coefficient is a_kin = (1/2) d^2(E/A)/d delta^2 = hbar^2 k_F^2 / (6 m*), with m* the density-of-states effective mass (Bethe-Weizsaecker; Skyrme and Brueckner treatments add a potential part and give m*/m of order 0.7 to 1 in nuclei). So a periodic-lattice band differs from the continuum gas at equal density exactly by m*_DOS/m, at kinetic order.

## Result
1. Identity (algebra, no data): the shift of the ladder is a sum of second differences of the level sum, so a_band/a_cont = rho_cont/rho_lat = m_cont*/m*_DOS at the same density. Check with PR 12379 numbers: 11.67 / 2.4366 = 4.790, matching the measured band value 4.79 (volume-only arm B0, 4.78 to 4.80 across A bands). So the whole 0.41 deficit is the DOS mass; no residual.
2. The mass is not a free parameter of the complex: nearest-neighbour hopping at the filling 1/4 fixed by the ladder. Scan (mass_ratio_vs_filling_probe.py): f = 1/16, 1/8, 1/4, 3/8, 1/2 gives m*/m = 1.375, 1.683, 2.437, 3.881, 4.193, i.e. a_band/a_cont = 0.728, 0.594, 0.410, 0.258, 0.239. The ratio reaches 1 only as f goes to 0 (continuum limit). No filling at or above 1/16 closes the gap; the filling is set by the complex, not tunable.
3. Therefore the missing volume part has no source in the nearest-neighbour cochain Laplacian: the band is flatter than the continuum parabola by construction (bandwidth 24 b^-2 vs 2 b^2 k_F^2). Lowering m* needs a hopping or interaction term beyond the nearest-neighbour operator (next-neighbour hopping, or a potential part of the symmetry energy). Neither is derived here; choosing a second hopping to hit 11.67 would be a fit and is not done.

## Limits
Kinetic order only; no potential part of the symmetry energy; nuclear m*/m is not compared (the lattice mass is a property of the model). Scope (a).
