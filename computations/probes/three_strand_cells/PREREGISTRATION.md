# Preregistration: cell factors of the Markov trace on three strands per nucleon

Written 2026-12-24, before the probe first runs. Owner card tap 07:27:27Z ("Try the 3-strand trace", on "Which way
should the cell-energy work go next?") and owner message 07:28:06Z ("Derive cell weight"). Exploration only: nothing
is wired and no predicted value changes.

## Literature and corpus first

- Proved (`QOU/Nuclear/BondShareTreeVsCycle.lean`, `BondShareCycleLength.lean`; probe
  `computations/probes/bond_share_tree_vs_cycle/`): on any Markov trace, a bond letter that joins a fresh strand
  multiplies the trace by z, whatever it lands on; a letter that closes a cycle of length t + 2 differs from z by
  z̄^t (1 + hz − z²). That probe used one strand per nucleon.
- The atom word (`mass_at_3A_proper.atom_braid_word_3A`) is a chain, so its log ratio is a product over bonds and has
  no cell terms by construction.
- Turaev–Viro with the ruled bond label gives no cell energy (`probes/octahedral_edge_label/`); the exact cup–cap
  trace gives under 0.5 MeV (`cell_expansion/literal_cells_a4.out.md`); the braid tower gives the wrong sign
  (`probes/tower_cell_cumulants/`, PR 18669).
- Production weights: face bρ, tetrahedron bρ², with ρ = √([2][3]/[4]) = 1.2204 at q₀.

## Object

Each nucleon is three strands carrying the ruled Borromean word β = (σ₁σ₂⁻¹)³ (owner ruling 2026-12-22: proton and
neutron Borromean). A cell of k nucleons lives in H_{3k}(q₀) with the Jones–Ocneanu trace, convention D
(z = q³/(q² + 1), g² = h g + 1, h = q − q⁻¹). A bond between nucleons i < j is one crossing between a strand of i
and a strand of j. Each nucleon has three ports, one per strand, and a bond uses one port at each end; no port is used
twice. When the two strands are not adjacent, the crossing is conjugated across the strands between them, c g c⁻¹,
with c passing over them (and, as a second arm, under them). Word order: the nucleon blocks, then the bonds in
lexicographic order of their edges. Three bond letters are reported: σ, σ⁻¹ and the average (σ + σ⁻¹)/2. Every port
assignment (up to the symmetry that permutes a nucleon's strands) is run, and the spread is reported.

**Cell factor.** For a cell with edge set E, ψ(E) = Π_{T ⊆ E} tr(W_T)^((−1)^{|E∖T|}), where W_T has the nucleon
blocks and the bonds in T. A cell contributes energy only through ψ ≠ 1. The ratio of a cell's energy to a bond's is
read as r = ln ψ(cell) / ln ψ(edge). This energy reading, ln of a trace factor, is the one the tower and the bond
constants already use. It is an assumption, stated here.

## Predictions, written before running

1. Trees carry no cell term: ψ = 1 for a path of two bonds (residual below 1e-40), for every arm.
2. The triangle and the tetrahedron have ψ ≠ 1 (|ln ψ| above 1e-6) for every arm.
3. No arm and no port assignment gives r within 5 % of the production ratios for both the face (ρ = 1.2204) and the
   tetrahedron (ρ² = 1.4893).

## What counts as a result

The factors and their spread over the choices named above. A match would make the trace a candidate derivation, to be
checked on the octahedron next. A mismatch is the fourth route to fail. No weight is fitted or selected.

## Amendment 1 (2026-12-24, after the path and triangle runs started and before the tetrahedron runs)

Running every port assignment of the tetrahedron (6⁴ = 1296, each with 64 subsets on 12 strands) does not fit the
session. For the tetrahedron only, the run uses the six assignments in which every nucleon uses the same order of its
ports, plus 18 assignments drawn at random with the fixed seed 20261224. Everything else is unchanged, including the
three predictions. The path and the triangle still run every assignment.
