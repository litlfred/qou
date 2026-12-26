# Preregistration: the exact bulk volume term of the production simplicial energy

**Date:** 2026-12-24. **Written before any code of this probe ran.** Scope (a). Nothing is wired.

## Why
The production arm (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`) takes its volume
and surface coefficients from a two-parameter least-squares line in `A^(-1/3)` through the model's own values
at eight hand-listed cluster sizes (`HEAVY_FCC_SHELLS`; item SH11 of
`docs/audits/2026-12-17-stage-t2-fit-audit.md`). The volume coefficient of a local lattice energy is a limit
and can be computed exactly, so the list and the line are not needed for it.

## Derivation, fixed in advance
The energy is a sum over the edges, triangles, tetrahedra, hinges and octahedra of the face-centred cubic
lattice. In the bulk every site has 12 neighbours. With 3 ports a cap is `(3/12)` for a cell of any arity. An edge lies in 2
tetrahedra and 2 octahedra, so its share is `z q^(-2) = 1/[2]`, with `z = q^3/(q^2+1)`. The proton sites are
the planes with even third coordinate, so per site there are 2 like and 4 unlike edges, 8 triangles, all
mixed, 2 tetrahedra, all with two protons, 6 hinges, all allowed, and 1 octahedron. Hence

    a_vol = (2 b_like + 4 b_pair)/[2] + (8 w_face + 2 w_tet + 6 w_hinge + w_oct)/4.

## What is computed
1. `a_vol` from the formula, and the same per-site counts from the production complex, on interior sites of
   the largest cluster in the production list.
2. The difference from the least-squares value of the production arm.
3. The surface coefficient, as the limit of `(a_vol A - B(A)) / A^(2/3)` over ball clusters, by averaging
   over the radius, with sizes up to at least `A = 2000`.
4. As a report only: the errors of the arm when these two coefficients replace the fitted ones and nothing
   else changes.

## Predictions and rule
- P1: the counts in the derivation are the counts in the code. If not, the derivation is wrong and is fixed.
- P2: the exact and the least-squares volume coefficient differ by more than 1 %, because the line omits the
  `A^(1/3)` term.
- The result of step 4 does not decide anything. A limit is used because it is the limit, whatever the error
  does. Adoption in production is the owner's decision.
