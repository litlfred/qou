# Preregistration: does the braid tower supply three- and four-nucleon cell terms?

Written 2026-12-24, before the probe first runs. Exploration only: nothing is wired and no predicted value changes.

## Why

Production binding counts cell terms on triangles (bρ), tetrahedra (bρ²) and octahedra (bρ⁴). None of these weights
is derived (`docs/audits/2026-12-24-missing-volume-cell.md`). Two routes in the corpus give no cell energy beyond the
bonds: the Turaev–Viro sum with the ruled bond label j = 0 (`computations/probes/octahedral_edge_label/`), and the
exact cup–cap trace, whose triangle and tetrahedron cells are under 0.5 MeV against 3 to 5 MeV in the data
(`computations/cell_expansion/literal_cells_a4.out.md`). The braid tower of the interleaved atom word
(`binding_block_multiplicative.py`, production pair term V0) has not been tested this way.

## Method

For each nucleus up to A = 4, take the Möbius cell expansion over nucleon subsets
(`computations/cell_expansion/mobius_cells.py`): the cell term of S is Σ_{T ⊆ S} (−1)^{|S∖T|} B(T), with B(T) the
tower binding of the word [p..p n..n] made of the nucleons in T (B = 0 for a single nucleon). Both signs of the
dilogarithm are reported (script sign, paper sign). Compare with the same expansion of AME2020 bindings
(B(pp) = B(nn) = 0), which `literal_cells_a4` already lists: pnn 4.03, ppn 3.27, ppnn 4.79 MeV.

## Predictions, written before running

1. The expansion is exact: the cell terms of every subset add back to B for each nucleus, with a residual below
   1e-40.
2. The tower's three-nucleon cell terms (ppn, pnn) and its four-nucleon cell term (ppnn) are not zero: each one is
   larger than 0.1 MeV in absolute value, in both signs.
3. With the paper sign, the tower's ppnn cell term has the same sign as the data's (positive).

## What counts as a result

Only the numbers. A match would not derive any production weight, because the tower is a chain word and not a
geometric cell complex. A mismatch says the tower does not supply the cell terms either. No weight is fitted.
