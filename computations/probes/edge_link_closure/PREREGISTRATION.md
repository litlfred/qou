# Preregistration: edge share keyed to the closure of the edge link (written before any run of edge_link_closure_probe.py)

Issue qou#12610. Thread "Find the strong-volume binding terms". Scope (a), probe only, nothing wired, nothing Derived. mpmath at `set_compute_dps`, proton pin `q_at(30)`, corpus `coulomb_energy_mev`, production shell term, production cells. Same evaluator and table as PR 12412 (`bridge_cell_property`).

## Literature first
- Turaev, Viro, *State sum invariants of 3-manifolds and quantum 6j-symbols*, Topology 31 (1992): on a triangulated manifold with boundary, an interior edge coloured j carries w_j² = dim_q(j) and a boundary edge carries w_j (the square root), so that gluing two boundary pieces along a face restores the interior weight. This is the source of the class used here: whether an edge's link closes.
- Turaev, *Quantum invariants of knots and 3-manifolds* (de Gruyter 1994), ch. VII; Kirillov, Balsam, *Turaev–Viro invariants as an extended TQFT* (arXiv:1004.1533): same boundary convention, stated for polyhedral (not only simplicial) cells, so octahedral cells are allowed.
- Coxeter, *Regular Polytopes* §4.7 / Conway et al. tet-oct honeycomb: every edge of the FCC nearest-neighbour honeycomb is surrounded by tetrahedron, octahedron, tetrahedron, octahedron; θ_tet + θ_oct = π with θ_tet = arccos(1/3).
- Corpus: PR 12412 (L1: t_e ≤ 1 → z_D, 2.14 % weighted, no source), PR 12151 (triangle-count rules), PR 12242 (Markov step per cell), PR 12185 (z_D is the lone-edge share of the tetra Stokes walk), PR 12335 (4He), PR 12347 (alpha multiples), PR 12417 (z_D = q²/[2]_q; the jump over 1/2 is the framing q², not the quantum dimension).
None of the held sources gives the share value per class; only the class.

## Classes (per edge e = (u, v), from the evaluator complex; no AME input)
t_e = tetrahedra (4-cliques) containing e, 0..2. o_e = complete octahedra containing e: octahedra are the 6-site sets c ± e_i around the two odd-parity centres c adjacent to e (all six sites present), 0..2. The link of e is **closed** iff t_e = 2 and o_e = 2 (dihedral sum 2π); otherwise **open** (a boundary edge). φ_e = (t_e·θ_tet + o_e·θ_oct)/(2π) ∈ [0, 1], the closed fraction of the link.

## Candidates (each one trial; z_D = q³/(q²+1) = 0.6127 at the pin; 1/2 = z_D(q = 1))
- S0 production 1/2 (reference).  - L1 reference (t_e ≤ 1 → z_D, else 1/2).
- **TB** (Turaev–Viro boundary class): open link → z_D, closed link → 1/2.
- **TF** (fractional closure, geometric interpolation): s_e = z_D^(1−φ_e) · (1/2)^(φ_e).
- **TQ** (q-deformation on the open part of the link only): s_e = q^(2(1−φ_e))·(1/[2]_q)^(1−φ_e)·(1/2)^(φ_e) — identical to TF since z_D = q²/[2]_q; listed only to record that TF and the PR 12417 framing reading coincide. Not scored separately.
Not tuned: both rules are fixed by the class and by the two corpus endpoints 1/2 and z_D.

## Scores (all reported for every candidate)
2542-nuclide mean and weighted |ΔB|/B (same nuclide filter as PR 12412); split A ≤ 20, 21..59, ≥ 60; 4He error; D = B(nα) − n·B(4He) vs AME for 8Be, 12C, 16O, 20Ne; mean signed error; residual projection ΔB = B_AME − B_pred onto (A, A^(2/3), (N−Z)²/A, Z(Z−1)/A^(1/3)) by exact least squares (diagnostic of which liquid-drop shape is left, never wired). Class counts per A at 4, 8, 16, 40, 56, 208.

## Bar
TB is **supported as a sourced replacement for L1** if: (B1) weighted error ≤ 2.14 % (L1) + 0.10 %; (B2) light band A ≤ 20 mean not worse than L1 by more than 1 %; (B3) |err(4He)| ≤ 28.7 % (production). TF is reported against the same bar. Anything else is a scope-(a) negative for that rule. Matching AME does not derive the share values; even a pass leaves the value map 1/2 vs z_D a Reading.

## Predictions (written now)
(i) In bulk FCC all edges are closed (t = o = 2), so TB = L1 = S0 in the bulk; they differ only at the surface. (ii) Surface edges of (100) facets have t_e = 2 but an open octahedron, so TB marks more edges open than L1 and adds binding relative to L1: TB over-binds heavy nuclei relative to L1 by a surface-sized amount; I expect TB weighted error between 2.0 and 3.5 %. (iii) 4He: K4 has t_e = 1, o_e = 0, so TB = L1 at A = 4 (−23.7 %). (iv) TF lies between S0 and TB. (v) The residual projection keeps a positive volume coefficient for every rule (under-binding is extensive), so the extensive term is not closed by any edge-class rule.
