# Preregistration: surface bond deficit s(A) on the production FCC placement (issue #12639)

Committed before `surface_bonds.py` is run. Scope (a): diagnostic, nothing is wired, and no measured value is
used.

## Object

Take the first `A` sites of the production placement `build_fcc_shell_ordering(A)` (radial, in
`computations/tetrahedral_3d_simplicial_binding.py`). A bond is a nearest-neighbour pair, at squared distance 2.
`|E(A)|` is the number of bonds. With `z = 12`, the surface deficit is `s(A) = 6A − |E(A)|`, and the bond fraction is

    g_bond(A) = 2|E(A)| / (12 A) = 1 − 2 s(A) / (12 A).

By `bounded_of_coordination`, `A · α(A) = 2|E|/(A − 1) = 12 · g_bond(A) · A/(A − 1)`. So `g_bond` is the surface
factor on the bond-sum isospin coefficient. It is pure counting, with no parameter.

## Predictions (fixed before the run)

- S1: `0 < g_bond(A) < 1` for `2 ≤ A ≤ 300`, and `g_bond` is nondecreasing on the shell closures (4, 16, 28, 44,
  68, 80, …) up to 300.
- S2: `1 − g_bond(A)` falls like `A^(−1/3)`. Over `20 ≤ A ≤ 300`, the least-squares slope of `ln(1 − g_bond)` against
  `ln A` lies in `[−0.45, −0.25]`.
- S3: comparison with the continuum Law H factor `g_H` of the sector-share thread (`g_H(28) ≈ 0.70`,
  `g_H(200) ≈ 0.84`, quoted from that thread, not yet on main). The prediction is that `g_bond` is below `g_H` at
  both points, because a bond at the surface is lost entirely while the density factor only thins. This is reported
  either way. It is a comparison of two derived numbers, not a fit.

## Falsifiers

Each failure is reported. A failure of S2 means that the bond deficit is not a surface term for this placement.
