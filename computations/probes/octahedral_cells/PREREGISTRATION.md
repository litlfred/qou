# Preregistration: octahedral cells as the extensive strong term (written before any run)

Thread "Find the strong-volume binding terms", owner card pending (recommended option "Do all three", item "extensive term from octahedra"). Scope (a), nothing wired. Evaluator, table and scores as `computations/probes/edge_link_closure/` (PR 12667); edges on rule TF; production Coulomb base (the one-density base is reported too, as a diagnostic).

## Literature first
- Tet-oct honeycomb (Coxeter, *Regular Polytopes* §4.7): FCC space is tiled by regular tetrahedra and octahedra, 2 tetrahedra and 1 octahedron per site. The production complex (`precompute_complex_for_a`) keeps edges, triangles, tetrahedra and hinges; **octahedra are absent**.
- Turaev–Viro on polyhedral decompositions (Kirillov–Balsam, arXiv:1004.1533): every 3-cell carries a weight; a cell left out of the state sum is a missing extensive factor (linked-cluster theorem, Goldstone 1957: extensive energy is a sum over connected cells).
- Corpus: audit 2026-12-04 extensive term (missing binding ≈ constant per raw contact above A = 40); PR 12667 residual volume coefficient +1.71 MeV per nucleon under TF.

## Weight rule (blind; fixed now from the corpus cell pattern, not from AME)
Production cell weights grow by one factor ρ_q1 per extra vertex: face (3 vertices) b·ρ, tetrahedron (4) b·ρ². Continuing the pattern, an octahedron (6 vertices) gets **w_oct = b·ρ⁴**. Cap: sixth root of the product of the six vertex caps (production form, 3 ports). Isospin selection as for tetrahedra (balanced cell: 3 protons of 6).
Trials:
- **OV**: w_oct = b·ρ⁴, balanced octahedra only.
- **OV-any**: w_oct = b·ρ⁴, every complete octahedron.
- **O4**: w_oct = 4·b·ρ² (octahedron = 4 tetrahedra of volume), balanced only.
Octahedron = six sites c ± e_i all present (c the odd-parity centre), as in PR 12667.

## Bar
Supported as the extensive term if, on the production base, the residual volume coefficient falls from +1.71 to |vol| ≤ 0.5 MeV AND weighted error ≤ 2.12 % (TF). Else scope-(a) negative. A pass is a Reading: the ρ⁴ step is a pattern, not derived.

## Predictions (written now)
Bulk: about one octahedron per nucleon with cap ≈ 1/4, so OV-any adds ≈ b·ρ⁴/4 ≈ 1.3 MeV per nucleon and OV (balanced, roughly a third of octahedra) ≈ 0.4. I expect OV-any closest to the bar, with the volume coefficient near +0.4, and the surface coefficient getting more negative; OV too small; O4 between them. At A ≤ 5 there are no complete octahedra, so light nuclei are unchanged.
