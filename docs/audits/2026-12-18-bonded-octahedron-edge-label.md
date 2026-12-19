# The bonded octahedron's edge label is j = 0, so Turaev–Viro gives it no cell energy (2026-12-18)

**Bean:** `qou-h1e0`. **Probe:** `computations/probes/octahedral_edge_label/` (preregistered in
commit f418fd2e19 before the run). **Scope (a).** Nothing is wired and no measured value is used.

## Literature first
- Turaev–Viro (1992) and Kirillov–Reshetikhin (1989) give the state sum and the q-6j symbol. A 6j
  symbol with all labels 0 is 1, and admissibility forces any edge meeting two 0-edges in a triangle to be 0.
- Corpus: `2026-12-05-octahedral-turaev-viro-weight.md` (#11853) found n_eff = 1.7–3.0 for edge labels
  j = 1, 2, 3, with no label derived. `2026-12-07-octahedral-cells-extensive-term.md` added the class
  `OctahedralCellTerm` (no instance). Owner rulings of 2026-12-07 fix the bond as cup–cap e = q − σ
  and, via `BondWordFermiChannel`, give e = [2]·P₀ (the q-antisymmetric channel).

## Result
A bond carries channel weights ([2], 0) on (j = 0, j = 1), so a bonded edge is labelled j = 0. With all
12 edges at 0, the octahedron's state sum is exactly [2]^12: its 12 bond amplitudes and **no cell
energy** (ln Z − 12 ln[2]_q = 0). The bonded tetrahedron behaves the same way. All five preregistered
checks held (table in the probe's RESULTS.md); the j = 1 value 2.26 of #11853 is reproduced, but j = 1
is the channel the bond projects out.

## What it means for qou-h1e0
- An instance of `OctahedralCellTerm` cannot come from a Turaev–Viro state sum whose edge labels come
  from the ruled bond. The same goes for the production face and tetrahedron weights b·ρ, b·ρ², so those
  are not Turaev–Viro cell amplitudes either. They remain the named cell grammar of
  `tetrahedral-simplicial-nuclear-binding` (Conditional).
- A nonzero TV cell energy needs non-bond (j ≥ 1) edges. That would be a cell whose edges are contacts
  *without* a bond, which is the kind of contact W6 and the contact budget count. So the open question
  for the remaining 2–9 % bulk gap is the weight of an unbonded contact, not the octahedral cell.
