# The binding complex has empty octahedral cavities (bean qou-h1e0, 2026-12-05)

Diagnostic only. Nothing is wired; no reading is adopted. The derived isospin rule (section below) gives the octahedra zero quartet weight. Probe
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

## The isospin rule, derived from the corpus (decides the family without the scores)

The 2p2n rule is not an isospin count. `prop:tetrahedral-simplicial-network-saturation` item 2
maps the four even-sum vertices of a unit cube, one per FCC sublattice, bijectively onto the four
spin–isospin cosets of (ℤ/2)² (Wigner SU(4)). Production follows this: protons sit on sublattices
(0,0,0), (1,1,0), neutrons on the other two. So a quartet tetrahedron is one with **four distinct
spin–isospin cosets**, and every regular tetrahedron of the lattice is one.

An octahedron has vertices on three sublattices, two each, with the two vertices of one
sublattice at opposite corners (squared distance 4, `octVerts_adj_or_opp`). Every tetrahedron of
any triangulation of the octahedron contains one diagonal, so it holds two nucleons of the **same**
spin–isospin coset and is never a Wigner quartet. Checked by the probe on every virtual
tetrahedron: 0 of 48 (A = 16), 0 of 264 (56), 0 of 1488 (208), 0 of 1740 (238) have four distinct
cosets.

Second constraint: item 3 of the same proposition bounds the effective tetrahedron count by
T_eff ≤ A under 3-strand port sharing. Production has T_eff/A = 0.37 at ²⁰⁸Pb; O-c adds 4·Σc_o
and gives 1.06 (238U 1.07), over the bound.

**Result.** Under the corpus's own Wigner colouring the octahedra carry no quartet-tetrahedron
weight: O-b and O-c both reduce to zero, and O-c also breaks T_eff ≤ A. O-b's 2p2n count used
isospin only and over-counts. So the cavities are real, but the corpus rules fill them with
nothing. Closing the deficit through them would need a weight for a 6-nucleon octahedral cell
(three same-coset diagonal pairs), which the corpus does not have. O-c's 6 % is a measurement of
what such a cell would need to carry (about 4 tetrahedron weights per octahedron), not evidence
for it, in the same way as P = 4 in the 2026-12-04 audit. Nothing is wired.

Next derivable question: what the q-6j / Turaev–Viro state sum assigns to an octahedron whose
opposite corners carry the same label (the 4-term 6j-product of a triangulated octahedron with a
repeated colour). That is a definite algebraic object and does not use the error.

## The other two places (status unchanged)

- Bond weight `b_pair`: still deuteron-selected between `M₁(q⁻¹)` and `q·M₁(q⁻¹)`
  (2026-12-04 Target 1, negative); octahedra do not touch it.
- One strand pair per bond: unchanged (P = 3). Under O-c the cap stays at 3 and the bulk need
  is met by cells, not by more bonds, which is consistent with the corpus web reading that
  excludes P = 4.

## Correction 2026-12-18 (supersedes the 2026-12-11 addendum's verdict)

The 2026-12-11 addendum called a Turaev–Viro octahedron weight "ill-posed". That overstated it,
and it was written without finding work already on main:

- `2026-12-05-octahedral-turaev-viro-weight.md` (PR #11853) computes the SU_q(2) TV amplitude of an
  octahedron split about a diagonal at q₀ and reads it in energy as n_eff = ln Z_oct / ln |W_tet|:
  1.7–3.0 tetrahedron weights (same-colour diagonal 1.9–3.0), not 4. Taking the logarithm of the
  multiplicative amplitude is the standard way to get an additive energy, so the addendum's point 1
  ("TV assigns the octahedron no additive weight") is wrong as stated. What stands is narrower: TV
  alone does not fix a tetrahedron count independent of the labels, and its labels are on edges.
- `2026-12-07-octahedral-cells-extensive-term.md` adds the class `OctahedralCellTerm` (no instance)
  and Conditional rows with an isospin-blind octahedral term (`binding_one_density_octahedral`,
  `…_tf`); `2026-12-07-tf-arc-factor.md` shows TV does not give the per-cell edge factor
  (link-locality stays Conditional).

So the octahedra are no longer "zero" in the Conditional rows. Production carries no octahedral
term, and no instance of `OctahedralCellTerm` is derived. The M1 note below still holds: the
closing-cell factor (z_D for a crossing, 1/[2] for a cap) does not settle which letter each
octahedral cycle carries.

<details><summary>Superseded addendum (2026-12-11)</summary>

## Addendum 2026-12-11: Turaev–Viro cannot supply an additive octahedron weight

The next step named above was the Turaev–Viro (TV) weight of an octahedron whose opposite corners
share a label. Working it through gives a structural negative, and it needs no number.

1. **TV is multiplicative and triangulation-invariant.** A TV state sum (Turaev–Viro 1992) of a
   compact 3-manifold with boundary sums over admissible edge colourings of a *product* of
   normalised 6j symbols (one per tetrahedron), edge dimensions and vertex factors. A Pachner
   2–3 or 1–4 move leaves the value unchanged. An octahedron is triangulated by 4 tetrahedra
   around any of its 3 diagonals, or by 8 around an interior vertex. All of these give the same
   TV value, so TV assigns the octahedron no "number of tetrahedra" and no additive weight.
2. **Labels live on edges, not vertices.** TV colours edges with spins. The Wigner SU(4) labels
   that make the octahedron's virtual tetrahedra non-quartets live on vertices (nucleons). TV has
   no slot for "opposite corners share a label", so that question cannot be posed inside TV
   without adding a vertex-coloured state sum the corpus does not define.
3. **Production is not a TV state sum.** B_strong = Σ c_e b_e + b_pair ρ Σ c_f + … is a sum of
   cell weights, while TV is a product over cells. The proposition cites TV only for the hinge
   factor η_TV; the additive cell grammar has no TV origin. So neither the octahedron weight nor
   the 2p2n rule can be "read off" TV.

**Status.** The TV route to an octahedron weight is closed: it is ill-posed for an additive cell
term. The octahedral cavities stay at the corpus weight zero, and the bulk shortfall of
×1.25–1.31 stays open. The remaining live lead on cycle-closing cells is M1's "cycle-closing
cell factor" (owner tap 2026-12-11 14:47Z in the M1 thread), which covers triangles and
tetrahedra that close a cycle of existing strands. If that factor comes out as a per-cycle
multiplicative weight, the octahedron (three diagonal cycles) is the natural next test; that
would be an evaluation of M1's object, not a new choice.

**Update (same day, M1 result).** M1's `QOU/MassTheory/ClosingCellCrossingSkein.lean` (branch
`claude/m1-closing-cell-crossing-1797000572`) shows the cycle-closing factor is not a new number:
σ = q·1 − e gives τ(σ) = q²τ(e) = z_D. A closing cell weighs z_D if it carries a crossing and
τ(e) = 1/[2] if it carries a cap; under the deuteron connected-channel rule, the cap's connected
part is −z_D. Applied to the octahedron, the test reduces to the same open premise: which letter
(crossing or cap) each of its three diagonal cycles carries. No new octahedron weight follows
until that premise is derived, so the cavities stay at zero.

</details>
