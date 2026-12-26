# Closed plaquette surfaces in ℤ^d have at least six faces (S6, epic qou-f2xg, 2026-12-25)

**Result.** A finite nonempty set S of unit squares in ℤ^d, in which every edge of a face lies in at least one other face of S, has |S| ≥ 6. This holds in every dimension d. Lean: `QOU.StandardModel.CubicalClosedSurfaceAnyDim.six_le_card` in `folio/quantum-observable-universe/lean/QOU/StandardModel/CubicalClosedSurfaceAnyDim.lean`, with no `sorry` and no new axiom. The unit cube shows the bound is sharp.

**Why it matters.** In the strong-coupling expansion of ⟨W⟩ = Z_W / Z, a vacuum bubble made of m plaquettes first shows up at order u^m (`ColourVacuumBubbleOrder`). The ℤ³ bound in `CubicalClosedSurfaceSix` (PR #19453) gives m ≥ 6 for the three-dimensional lattice. This file removes the restriction to d = 3, so the "no bubble correction at leading order" statement holds on the four-dimensional lattice too.

**Hypothesis.** "Closed" is only the edge condition. No orientation and no coefficients are used, so the bound also covers ℤ/3 junctions, where three faces share an edge.

## Proof

1. **Three faces at every vertex** (`three_le_faces_at`). Take a face F₀ at a vertex u. Its two edges at u each lie in another face, F₁ and F₂. If F₁ = F₂, that face would contain both edges at u, and two edges at a corner fix the square (`face_of_two_edges`), so it would be F₀. Hence F₀, F₁, F₂ are three different faces at u.
2. **Least and greatest level** (`six_le_card`). Give each point x the level x₁ + … + x_d. A face spans three consecutive levels, from its base corner to its far corner. Let v be a vertex of least level and w one of greatest level. Every face at v has v as its base corner (`base_of_min`), and every face at w has w as its far corner (`top_of_max`).
   * If no face has both, the three or more faces at v and the three or more faces at w are six different faces.
   * If some face runs from v to w, the whole surface lies in three levels, so every face's far corner has the greatest level. Two different faces at v have different far corners, because a face is fixed by its base and far corner (`face_eq_of_base_top`). The faces at those two far corners form two disjoint sets of at least three faces, which again gives six.

This route is simpler than the eight-vertex double count in the paper sketch (`/mnt/project-files/confinement-s6-2026-12-25/closed-surface-six-any-d-proof.md`): it needs no lexicographic order and no vertex count.

## Literature

The fact that a closed surface on a hypercubic lattice has at least six plaquettes is standard in lattice gauge theory strong-coupling expansions: the smallest vacuum polymer is the boundary of an elementary cube (Drouffe and Zuber, *Strong coupling and mean field methods in lattice gauge theories*, Phys. Rep. 102 (1983) 1–119; Münster, *High-temperature expansions for the free energy of vortices and the string tension in lattice gauge theories*, Nucl. Phys. B180 (1981) 23–60). We found no formal proof in the literature. The statement here is the combinatorial core, with no gauge group input.

## Status

Proved. No conjecture or bean is opened by this file.
