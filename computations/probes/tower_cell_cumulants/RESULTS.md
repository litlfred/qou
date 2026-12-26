# Results (2026-12-24): run once, after PREREGISTRATION.md

Command (from `computations/`): `python3 probes/tower_cell_cumulants/tower_cell_cumulants_probe.py`. Witness
`tower-cell-cumulants-probe.witness.json`, q₀ proton pin, 85 dps. All three predictions held.

Möbius cell terms, MeV (tower = production pair term V0 of the interleaved atom word; data = AME2020 via
`computations/cell_expansion/literal_cells_a4.out.md`):

| Cell | Tower, script sign | Tower, paper sign | Data |
|---|---|---|---|
| pn | 1.093 | 0.536 | 2.225 |
| pp | 0.970 | 0.459 | 0 |
| nn | 1.187 | 0.604 | 0 |
| ppn | −0.672 | −0.393 | 3.269 |
| pnn | −0.594 | −0.334 | 4.033 |
| ppnn | 0.759 | 0.487 | 4.794 |
| B(⁴He) | 4.758 | 2.242 | 28.296 |

## Reading

The tower has nonzero three- and four-nucleon cell terms, but they do not do the job the production cells do. Its
three-nucleon cells have the wrong sign. Its four-nucleon cell is a tenth of the data's. Its alpha particle as a whole
is bound by 2 to 5 MeV, not 28. So the tower is the third route in the corpus that does not supply the face,
tetrahedron and octahedron energies. The other two are the Turaev–Viro sum with the ruled bond label
(`octahedral_edge_label`: zero cell energy) and the exact cup–cap trace (`literal_cells_a4`: under 0.5 MeV).

Every route the corpus has therefore leaves the cell terms underived. Closing them needs a premise the corpus does
not contain: an account of how three or four nucleons bound together contribute energy beyond their bonds. This
probe is not a derivation of any weight, and none is fitted.
