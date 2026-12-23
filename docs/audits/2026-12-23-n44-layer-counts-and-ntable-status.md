# N44 layer counts for every layer, and where each named choice stands (2026-12-23)

## N44: the class counts are proved for every closed layer

The N44 row of [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) says that the class counts on the closed layers `L_n` were "checked by enumeration for `n ≤ 6`". They now hold for every `n ≥ 1`, by a Lean proof from the definition of the layer.

`L_n` is the set of points of `ℤ³` with `x + y + z` even and `|2x-1| + |2y-1| + |2z-1| ≤ 2n + 1`. Its tetrahedra are inscribed in unit cubes; its octahedra are centred at the points with odd coordinate sum. For an edge, `t` and `o` are the numbers of tetrahedra and octahedra of `L_n` that contain it.

| `(t, o)` | number of edges of `L_n` |
|---|---|
| `(1, 0)` | `6` |
| `(0, 1)` | `12 (n - 1)` |
| `(1, 1)` | `12 n (n - 1)` |
| `(2, 2)` | `2 (n - 1)(2n - 3)(n + 1)` |
| any other | `0` |

Lean, in [`QOU/Nuclear/ClosedLayer/`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ClosedLayer/): `edge_sum` (values in any commutative monoid) and `edge_sum_eq_layerEdgeEnergy` (the sum of a share over the edges is the existing polynomial `layerEdgeEnergy`, over any commutative ring). No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`.

**Idea of the proof.** Put `x = m₁ + m₂ + 1`, `y = m₁ + m₃ + 1`, `z = m₁ + m₄ + 1` with `m₁ + m₂ + m₃ + m₄ = -1`. The layer becomes `-(n + 1) ≤ 2 mᵢ ≤ n`, and an edge raises one coordinate and lowers another. The cells at an edge depend only on whether the other two coordinates are at the lower end, in the interior or at the upper end of that range. Counting the solutions gives the table.

**Still chosen in N44:** the split between the tetrahedral and the octahedral factor. The existing theorems show that it is free.

New wording (owner card 2026-12-23): replace "(class counts matching the corpus layer formulas, checked by enumeration for `n ≤ 6`)" by "(class counts proved for every `n`)".

## Every active row on 2026-12-23

The missing statement is what would have to be proved to remove the choice. Open PRs are named where they bear on the row. Rows without a note were read, not worked on.

| Row | Status today | Missing statement |
|---|---|---|
| N28 | narrowed ([audit](2026-12-23-n28-levi-civita-formalised.md)) | The curvature in `R_∫` is that of the Levi-Civita connection; a reason for Heckenberger–Schmüdgen's condition over Bhowmick–Mukhopadhyay's |
| N44 | narrowed (above) | The tetrahedral and octahedral factors are equal |
| N26 | open; PRs #16421 and #16023 narrow it | Purity for words on one repeated object, and the electron exception |
| N18 | open; PR #16421 narrows it | Independence of the slots, that is, additivity of the cost |
| N5 | open | The neutrino is a two-strand closure with one component |
| N34 | open; PR #16619 gives a model, not a derivation | The three-row vanishing together with the two-row trace; the colour volume form |
| N12 | open; PR #14762 records two negative results | The premise `6 m_H = [3]_q v`, and the `T(3,5)` reading |
| N32 | open; the antipode route is negative on main | The antiparticle is read at `q⁻¹` |
| N20 | open; PR #14876 shows that a Hecke self-braiding does not suffice on three levels | The exterior relations on the levels of a slot |
| N70 | open | A construction of the integral on Bring's surface and of its pole |
| N47 | open | A condition that selects `d = 3a`; the density does not |
| N63 | open | Only finitely many term dimensions carry a coupling |
| N69 | narrowed ([audit](2026-12-23-n69-charge-part-forced.md)) | A reason why the charge part commutes with `H_3` and keeps the trace against its shapes `(3)` and `(1,1,1)` |
| N43 | open | A carrier for the vector channel of the well |
| N64 | open | The long-wavelength effective action itself; its unit weight is derived |
| N66 | open; the thermal circle is excluded on main | The hopping has an extra direction with a boundary |

The count of active choices stays 16.

## Literature

The coordinates `mᵢ` are the standard description of the face-centred cubic lattice as the root lattice `A₃` (Conway and Sloane, *Sphere Packings, Lattices and Groups*, chapter 4; cited from memory, not opened for this note). No literature search was made for the class counts.
