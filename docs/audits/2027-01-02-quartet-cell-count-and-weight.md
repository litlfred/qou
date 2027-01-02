# Quartet cell term: the count n_q and the cell weight (2027-01-02)

Lean only, with no page, row or number changes. Opened on the owner's card tap 09:06:12Z 2027-01-02 ("Open the Lean PR"). No measured value is used, and nothing is fitted.

Lean `QOU/Nuclear/FccQuartetCells.lean` (Mathlib only, no sorry, standard axioms):
- The FCC lattice (doubled coordinates, even sum) is the disjoint union of the nearest-neighbour tetrahedra `c + offset i` over the even cubes `c`: `tet_isFcc`, `cubeOf_tet`, `cosetOf_tet`, `tet_cubeOf_cosetOf`. Nearest neighbours lie in different sublattice classes (`coset_ne_of_nn`), so every nearest-neighbour cell has one site of each class.
- With the four classes read as p↑, p↓, n↑, n↓, a placement has at most min(⌊Z/2⌋, ⌊N/2⌋) disjoint complete cells (`complete_le_nq`), and some placement reaches that number (`exists_placement_complete_eq_nq`). So n_q is the maximum number of disjoint complete cells. It is not yet shown that a nucleus reaches the maximum.
- Readouts of the form "per-cell part + c per complete cell" are additive (`readout_add`). For every c they agree on every placement without a complete cell (`readout_eq_of_no_complete`). So no quartet-free data fixes c. A lone quartet reads f(univ) + c (`readout_quartet`), so data without a complete quartet leaves c free. Two other branches, not on main yet, fix c once a quartet is read closed: QuartetClosedReadout and QuartetCellTwoEnded. The only braid-invariant readout of the four-strand vacuum module that reads 1 on the identity gives each bond share 1. What stays open is only whether a complete quartet is read closed.

Verdict. The cell term is not derived and stays a definition, with two named premises:
(a) The closed-cell readout. *Necessity is proved*: a closed evaluation of a cell needs an invariant state, and only the empty cell and the full cell have one (QuartetFromRankTwo). *Sufficiency is the premise*: that every complete quartet in the bulk is read closed, the way a lone ⁴He is. Nothing on main derives it, and the new Lean shows that data without quartets cannot.
(b) Maximal packing: that the nucleus has the maximum number of complete cells, n_q. This also uses the reading that the four sublattices carry the four spin–isospin labels.
