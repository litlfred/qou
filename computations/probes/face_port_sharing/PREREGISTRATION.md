# Preregistration: do production's faces fit in the six ports of a nucleon?

Written 2026-12-27 before any code for this probe exists. Bean qou-6ldx. Owner card
2026-12-27 12:05Z, option "Cite it and test face port sharing".

## Setting

A nucleon has six ports, three out and three in. `NeutralBondBudget.lean` (PR 20629)
shows that bonds which are colour-neutral on their own use two ports at each end, so a
nucleon has at most three occupied bonds, one strand pair each. An oriented triangle
(a face) is neutral as a cycle: at each of its three corners it uses one outgoing and
one incoming strand.

Production (`computations/binding_block_multiplicative.py`, `fcc_simplicial_complex`
and the `T_cell` sum) adds a term for every mixed triangle of the FCC cluster, weighted
by the face weight times `cap_root(3, den) = 3 / (eff_u eff_v eff_w)^(1/3)`,
`eff = max(3, degree)`. Call the sum of those cap factors over the triangles the
*face mass*. Its per-corner factor `3 / eff` is a port share, so the face mass is
production's count of faces in port units.

## Two readings

- **R1, separate ports.** A face needs its own two ports at each corner, on top of the
  bond pairs. Then a nucleon with three occupied bonds has no port left for a face.
- **R2, shared ports.** A face reuses the strands of its three bonds: it is carried
  exactly when all three of its edges are occupied. The occupied bonds form a graph of
  maximum degree three, and the carried faces are its triangles.

## What is computed (exact integers, plus the face mass)

For ²H, ⁴He, ⁸Be, ¹²C, ¹⁶O, ²⁰Ne, ⁴⁰Ca on production's cluster:

1. the number of triangles, all and mixed, and the face mass (all and mixed);
2. under R2, `T_max`: the largest number of triangles in a subgraph of the cluster with
   maximum degree three (exact search where feasible, otherwise exact lower and upper
   bounds, labelled as such);
3. under R1, the number of faces allowed when every nucleon of degree at least three
   has its three bonds occupied (expected 0 by the port count).

## Claim to prove in Lean before trusting the count

In any graph of maximum degree three, a vertex lies in at most three triangles, and in
three exactly when its neighbours are mutually adjacent. So the number of triangles is at
most the number of vertices, with equality only for a disjoint union of `K₄`.

## Predictions

- **P1.** ²H: no triangles, face mass 0, `T_max = 0`.
- **P2.** ⁴He: four mixed triangles, face mass exactly 4, `T_max = 4 = A`. R2 matches
  production; R1 allows no face, so R1 contradicts production's ⁴He face term.
- **P3.** For A ≥ 12 production's all-face mass exceeds `T_max`, and the ratio grows
  toward the bulk value 2 (a bulk FCC site has 8 triangles per site and corner share
  3/12, so face mass 2 per nucleon against at most 1 under R2).
- No prediction is made for the mixed-face mass at A ≥ 8.

## What would count against

P2 failing (production's ⁴He face mass not 4) or P3 failing (face mass at or below
`T_max`). A pass of P3 is scope (a): production counts more faces than the shared-port
reading allows; it does not say which of the two is right.
