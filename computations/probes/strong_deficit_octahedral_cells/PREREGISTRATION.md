# Preregistration: octahedral 3-cells in the FCC binding complex (bean qou-h1e0)

Written 2026-12-05 before any reading below was scored against AME2020.

## Derived fact (not a reading)

The production complex K_A of `tetrahedral_3d_simplicial_binding.precompute_complex_for_a`
keeps vertices, NN edges, all NN triangles and all NN tetrahedra. Its Euler characteristic is
χ = A − E + F − T. The FCC Delaunay tiling (tetrahedral–octahedral honeycomb) also has one
octahedron per site in the bulk. Claim to check (exact counts): χ(K_A) = 1 + O_A, where O_A is the
number of octahedra (an odd-sum centre c with all six c ± e_i in the cluster), so the complex has
exactly O_A unfilled octahedral cavities. The prop cites Turaev–Viro gluing, and a Turaev–Viro
state sum needs a triangulation of the 3-ball; K_A is not one when O_A > 0.

## Readings (none adopted; each scored once)

Production grammar: a 3-cell gets b_pair ρ² × geometric-mean vertex cap, 2p2n tets only.
c_o below = (Π_{6 vertices} cap_v)^{1/6}.

- **O-a** (octahedron as one 3-cell, tet grammar, "mixed" isospin like faces):
  ΔS = b_pair ρ² Σ_{oct with both species} c_o.
- **O-a′** (same, strict equal-isospin rule like tets, 3p3n only):
  ΔS = b_pair ρ² Σ_{oct with 3p3n} c_o.
- **O-b** (Turaev–Viro completion: triangulate each octahedron into 4 tetrahedra around one of
  its 3 diagonals; apply the production 2p2n rule to each new tetrahedron; average over the 3
  diagonals so no diagonal is chosen): ΔS = b_pair ρ² Σ_oct c_o · (1/3) Σ_diag #{2p2n tets}.
- **O-c** (same triangulation, no isospin rule on the new tetrahedra, the volume reading:
  V_oct = 4 V_tet): ΔS = 4 b_pair ρ² Σ_oct c_o.

Hinges are not changed in any reading (stated limitation).

## Not blind

Before writing this file I estimated, from bulk per-site counts only, that one octahedron per
site at cap 1/4 adds about 0.85 MeV per nucleon (O-a) and about 4× that under O-c, against a
bulk deficit of about 2.5 MeV per nucleon. So the ordering O-a < O-b < O-c and the rough sizes
are not predictions. Predicted: O-c gets closest above A = 16 but undershoots (≈ 80 % of the
Pb deficit); O-a′ adds almost nothing in the bulk (production places protons on two of the four
FCC sublattices, so bulk octahedra are 4p2n or 2p4n). Light nuclei (A ≤ 12) are unchanged in
every reading (no octahedra).

Choosing among these by the residual would be selection against the target; the owner chooses.
