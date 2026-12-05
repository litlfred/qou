# The binding complex has empty octahedral cavities (bean qou-h1e0, 2026-12-05)

Diagnostic only. Nothing is wired; no reading is adopted. Probe
`computations/probes/strong_deficit_octahedral_cells/` (readings preregistered in
`PREREGISTRATION.md`, pushed in commit 972b9ecb5 before scoring), witness
`octahedral-cells.witness.json`. Lean: `QOU/Nuclear/FccOctahedralCavities.lean`.

## Literature

- The FCC lattice is tiled by regular tetrahedra and regular octahedra in the ratio 2 : 1 per
  site (the tetrahedral–octahedral honeycomb, Coxeter, *Regular Polytopes*, §4.6). A regular
  octahedron has 4× the volume of a regular tetrahedron with the same edge, so per site the
  tetrahedra fill one third of space and the octahedra two thirds.
- The FCC Delaunay complex therefore has octahedral 3-cells; the clique (flag) complex of the
  NN graph has the octahedra's 8 faces but not their interiors (opposite vertices are not NN).
- Turaev–Viro (1992) state sums are defined on a triangulation of the 3-manifold and are
  independent of it by Pachner moves. The binding proposition cites Turaev–Viro for its gluing.

## Derived (exact)

1. Lean (`FccOctahedralCavities`, Mathlib only, no `sorry`): the octahedron about an odd-sum
   centre has its six vertices in Λ_FCC; distinct vertices are NN or opposite (squared distance
   4); it is not a clique; each site lies in 6 octahedra; the star of a site has 12 edges, 24
   NN triangles and 8 NN tetrahedra. Per-site Euler density of the clique complex is
   1 − 12/2 + 24/3 − 8/4 = **1**, with octahedra 1 − 6 + 8 − 2 − 1 = **0**.
2. Exact integer counts (probe, asserted for every A ≤ 300 in the production shell order):
   **χ(K_A) = A − E + F − T = 1 + O_A**, where O_A counts octahedra in the cluster. ²⁰⁸Pb:
   E 980, F 1156, T 259, O 124, χ 125. Adding the octahedra gives χ = 1 for every A (a ball).

So the production strong sum runs over a complex with O_A empty cavities (b₂ = O_A), which is
not a triangulation of the cluster. That is a gap in the "cell terms", one of the three places
the 2026-12-04 anatomy audit left to derive. No octahedra exist for A ≤ 12 in the shell order
except 2 at A = 12, so the light band is almost untouched by any fix here.

## How much binding the cavities hold (labelled family, none adopted)

ΔS added to production B_pred; w₃ = b_pair ρ² (the production tetrahedron weight), c_o =
geometric mean of the six vertex caps. 2542 AME2020 nuclides, corpus Coulomb.

| reading | rule | all mean abs | median abs | A 2–16 | A 17–56 | A 57–150 | A > 150 |
|---|---|---:|---:|---:|---:|---:|---:|
| production | no octahedra | 30.37 % | 31.78 % | +1.0 % | −21.5 % | −29.6 % | −34.4 % |
| O-a | 1 cell, both species present | 24.18 % | 25.26 % | +6.1 % | −17.1 % | −23.5 % | −27.1 % |
| O-a′ | 1 cell, 3p3n only | 29.95 % | 31.38 % | +2.1 % | −21.0 % | −29.2 % | −34.0 % |
| O-b | 4 tetrahedra (TV completion), 2p2n rule on each, averaged over the 3 diagonals | 22.07 % | 22.93 % | +7.7 % | −15.5 % | −21.4 % | −24.7 % |
| O-c | 4 tetrahedra, no isospin rule (volume reading) | **6.06 %** | **5.34 %** | +21.4 % | −3.8 % | −5.5 % | −5.0 % |

(band columns are mean signed error). Landmarks under O-c: ¹⁶O 127.0 (AME 127.6), ⁴⁰Ca 336.5
(342.1), ⁵⁶Fe 453.7 (492.3), ²⁰⁸Pb 1595.2 (1636.4), ²³⁸U 1770.3 (1801.7) MeV.

Preregistered predictions: O-c closest above A = 16 but undershooting (held: ²⁰⁸Pb closes
92 % of its deficit, predicted ≈ 80 %); O-a′ adds almost nothing (held: production puts protons
on two of the four FCC sublattices, so bulk octahedra are 4p2n or 2p4n, never 3p3n); light
nuclei unchanged (held for A ≤ 11; A 12–16 gain the few octahedra they have and the already
overbound light band gets worse under every reading).

## Reading the family honestly

- The cavity is derived; its weight is not. Each row is a different rule for an object the
  corpus has never weighed.
- O-c is the only reading that treats an octahedron as the 4 tetrahedra of volume it is, and it
  lands near the bulk need (the 1.25–1.31 factor of the tabulation). But production applies a
  2p2n rule to every tetrahedron; O-c drops that rule on the new ones, and O-b, which keeps it,
  recovers only about a quarter of the deficit. In the bulk every regular tetrahedron is 2p2n
  (one vertex on each of the four sublattices), so the rule never bites there; on the
  octahedron's virtual tetrahedra it does. Whether the 2p2n rule is a property of a 3-cell's
  volume or of four mutually touching nucleons is exactly what would decide between O-b and O-c.
- Choosing a row because of its error would be selection against the target. The owner chooses;
  until then all rows are diagnostics.
- Not addressed: hinges between tetrahedra and octahedra (production hinges are pairs of
  tetrahedra on an edge), the A 12–16 overbinding, and the asymmetry term (qou-o16c), which O-c
  leaves visible (neutron-rich nuclei).

## The other two places (status unchanged)

- Bond weight `b_pair`: still deuteron-selected between `M₁(q⁻¹)` and `q·M₁(q⁻¹)`
  (2026-12-04 Target 1, negative); octahedra do not touch it.
- One strand pair per bond: unchanged (P = 3). Under O-c the cap stays at 3 and the bulk need
  is met by cells, not by more bonds, which is consistent with the corpus web reading that
  excludes P = 4.
