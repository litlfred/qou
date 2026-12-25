# Pairing force including the surrounding nucleons: preregistration (2026-12-24)

Follows `PREREGISTRATION.md`. Diagnostic only, nothing wired, no parameter chosen, no measured energy used.

## Idea

The model also rewards triangles, tetrahedra and octahedra. Two like nucleons on neighbouring sites complete such cells with the
nucleons around them. Averaging the other sites of a cell over the surroundings turns each cell into an extra attraction between
the two. No new constant enters.

For a pair with isospin 1 and the other sites filled, protons and neutrons equally likely and uncorrelated (the bulk value; the
valence orbits sit near the surface, where it is smaller):

- neighbours (distance `d`): `b_like/[2]` + 4 triangles × `(w_face/4) · 1/2` + 2 tetrahedra × `(w_tet/4) · 1/4` + 2 octahedra × `w_oct/4`;
- second neighbours (distance `√2 d`, 6 of them): 1 octahedron × `w_oct/4`.

`1/2` and `1/4` are the values of the isospin-symmetric triangle and tetrahedron operators, `(3/2)(1 − Π_sym)` and `3Π₀`, for a pair of isospin 1 with
the rest random. Hinges are left out.

## Calculation

The pair matrix of `PREREGISTRATION.md` at `A = 208`, for (a) the bond, (b) bond, triangles and tetrahedra, (c) all of the above. Also
(d), the first-order value of the cost of sharing a site, `U = 410 MeV`, on the same orbits.

## Predictions

- **P3** In (c), `λ/2` is above a quarter of production's `3 w_tet/√A` in both shells.
- **P4** In (c), `λ/2` is below production's value in both shells.
- **P5** (d) is larger than the attraction (c), so the sum is repulsive in first order.

Hand estimate made before this was written: neighbours 2.7 MeV in (b) and 5.2 MeV in (c), against 0.89 in (a). So P3 and P4 are not blind.
