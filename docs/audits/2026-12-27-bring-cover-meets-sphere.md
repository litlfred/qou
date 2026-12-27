# How the cover side and the sphere side of Bring's surface meet, and which symmetries do not survive

Beans `qou-geo1`, `qou-geo2`, `qou-geo3`, `qou-geo8`, `qou-geom`, `qou-geoo` (epic `qou-geoc`).
litlfred, 2026-12-27: *"make an epic to nail down all of these geometric connections and coverings"* and
*"Pursue all options on the geometric"*.

**Lean** (no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`):
`QOU/BringsSurface/BringPentagonsFiveCycles.lean`, `QOU/BringsSurface/BringCoverSide.lean`,
`QOU/Transcendental/BringsSurface/BringCoverSideReal.lean`. **Exact computations:**
`computations/probes/bring_cover_sphere/`. No measured value enters.

## Literature

Read in the source, for the statements used:
- Podleś, [hep-th/9402069](https://arxiv.org/abs/hep-th/9402069), Theorems 2.1 and 3.5: subgroups of SU_q(2) and SO_q(3).
- Bhowmick–Goswami, [arXiv:0810.0658](https://arxiv.org/abs/0810.0658), Theorem 3.33 and Remark 3.34: quantum isometries.
- Etingof–Ostrik, [math/0302130](https://arxiv.org/abs/math/0302130), Theorem 2.5, Lemma 3.7, Proposition 3.10.
- Suárez-Alvarez–Vivas, [arXiv:1206.4417](https://arxiv.org/abs/1206.4417), Theorem B.

Named from general knowledge, not read: Hamm (Milnor fibres of complete intersections are bouquets
of spheres), Klein and Hirzebruch (Clebsch's cubic surface and ℚ(√5)), Milnor 1975 (Brieskorn
manifolds). The corpus was searched for "Clebsch": it did not use the surface before.

## 1. The space that joins the two sides (`qou-geo1`)

Let Q = Σxᵢ² and C = Σxᵢ³ on the four-dimensional space Σxᵢ = 0 in ℂ⁵. Bring's cone is Q = C = 0.
The sphere side is the quadric Q = 1, which is SL(2,ℂ), with real points S³ = SU(2). Put

  **X = {Q = 1, C = 0}.**

1. **X is a smooth complex surface** inside SL(2,ℂ). A singular point would have at most two different
   coordinates a (k times) and b (5 − k times) with ka + (5−k)b = 0 and ka³ + (5−k)b³ = 0. Then
   a² = b² or ab = 0, and since 5 is odd both give x = 0, which has Q = 0.
2. **At infinity X is Bring's cone**, so its boundary is the unit tangent bundle UT(Σ₄). So X is the
   smoothing of the cone: the cover side is its boundary, and it lies in the sphere side.
3. **X/± is the Clebsch cubic surface with Bring's curve removed**, by x ↦ [x]. The Clebsch surface is C = 0 in ℙ³,
   and Q = 0 cuts it in Bring's curve. The Euler number of X is 2(9 + 6) = 30.
4. **The real points X ∩ SU(2) form a closed surface of genus 6**, the double cover of the real Clebsch
   surface, whose Euler number is −5. A triangulated count gave −10, as it should.
5. S₅ acts on all of this by permuting coordinates.

So the map of spaces that was missing exists: UT(Σ₄) → SU(2), x = u + iv ↦ u/|u|. A null vector has
u ⊥ v and |u| = |v|, so each fibre circle goes once round an oriented great circle of S³. The two
rulings of the quadric are the left and right directions of that great circle.

**What this map cannot do.**
- It forgets the triangle group. X is simply connected (a bouquet of 29 two-spheres, cited), and so
  is SU(2), so the infinite group of the cover maps to 1.
- It has degree 0, because it extends over X (where |u| ≥ 1).
- **Every S₅-equivariant continuous map UT(Σ₄) → SU(2) has degree 0.** An odd permutation keeps the
  orientation of UT(Σ₄), since it is holomorphic on Bring, and reverses that of S³, since it has
  determinant −1 on ℝ⁴. So deg f = −deg f.

**At q ≠ 1** the group side deforms to SL_q(2), but Bring's cubic does not deform with it
(`qou-geod`). So this bridge is at q = 1 only.

| Square | Status |
|---|---|
| UT(Σ₄) = PSL₂(ℝ)/Γ with free S₅ | Lean for the action; Γ itself is by hand |
| UT(Σ₄) as boundary of X | by hand |
| X inside SL(2,ℂ), real points in SU(2) | by hand; smoothness and Euler numbers computed |
| X/± = Clebsch surface minus Bring | by hand |
| Bring → ℙ¹ of degree 3, one ruling | Lean (`DegreeThreeFromQuadric`) |
| Bring → Podleś sphere at q ≠ 1 | does not commute (`qou-geoe`) |
| X at q ≠ 1 | no candidate (`qou-geod`) |

## 2. The tiling on the sphere (`qou-geo2`)

**The 24 pentagons of Bring's {5,4} tiling are the 24 five-cycles of S₅.** Rotation about pentagon g is
g R g⁻¹, and this names the pentagon (`face_eq_iff`, `face_surjective`, `card_five`). The 30 vertices
are the 30 four-cycles in the same way.

- The five-cycles form two classes under A₅, of 12 each. Odd permutations swap them (`ram_conj_odd`).
- The map to the 12 icosahedron vertices is x ↦ x on the ramified class and x ↦ x² on the other
  (`proj`). Each vertex has one ramified and one unramified pentagon above it (`proj_fibre`).
- The half-turn at a tiling vertex swaps opposite pentagons there (`halfTurn_swaps`).
- `BringLiftedTriangulation` is the dual square tiling, each square cut along the diagonal that joins its two
  ramified corners. The explicit labelling is `label`, and `label_proj` turns the triangulation's
  v ↦ v mod 12 into the map above.

## 3. The cover (`qou-geo3`, `qou-geom`)

- For Γ normal in Δ, the group Δ/Γ acts on G/Γ on the right with no fixed points
  (`quotient_action_free`). With G = PSL₂(ℝ) this is S₅ on UT(Σ₄).
- That action commutes with the left action of G (`rightMul_smul`). So S₅ commutes with the fibre
  rotation (the Reeb flow), with the geodesic flow and with both horocycle flows, hence with the Laplacians built
  from them.
- In ⟨x, y, w | x² = y⁴ = w⁵ = xyw⟩ the element h = xyw is central (`h_central`) and has infinite order
  (`h_infinite_order`). The proof counts how often a rotated ray crosses the axis, and does not use
  Milnor's paper.
- By hand: h covers one full turn of the fibre. The full twist Δ² of B₃ goes to −1 in SL(2,ℤ), which is the same
  generator of the centre of the universal cover of SL₂(ℝ). So "full twist = one turn of the Reeb fibre" holds inside that group.

## 4. Spinors on S³ (`qou-geoo`)

As a representation of 2I, ℝ⁴ ⊗ ℂ is ρ ⊗ ρ′, where ρ and ρ′ are the two 2-dimensional representations, exchanged by
√5 ↦ −√5. The Dirac eigenspaces of the round S³ are V_{k+2}(ρ) ⊗ V_{k+1}(ρ′) for +(3/2 + k), and
the same with ρ and ρ′ exchanged for −(3/2 + k), where V_n is the n-dimensional representation.

- **No eigenspace contains an A₅-invariant spinor.** The element −1 of 2I acts as −1 on every one.
- The lowest eigenvalue +3/2 carries ρ and −3/2 carries ρ′. Odd permutations exchange them.

On Bring the same happens: a rotation of order 2 with a fixed point lifts to order 4 on spinors, so
A₅ again acts through 2I. For q ≠ 1 the paper's operator now has a spinor module (`PodlesSpinorModule`,
`PodlesSpinorDirac`). That it equals the operator of Dąbrowski and Sitarz up to a factor is still not proved.

## 5. Icosahedral symmetries at q ≠ 1 (`qou-geo8`)

| What is ruled out | Range of q | Which sphere | Source |
|---|---|---|---|
| 2I inside SU_q(2), or A₅ inside SO_q(3), as a quantum subgroup | real, 0 < abs(q) < 1 | none: it is about the group | Podleś, Theorems 2.1 and 3.5: only the whole group, the circle and cyclic groups |
| A₅ by quantum isometries | 0 < q < 1 | every finite c ≥ 0, standard one included; not the equatorial one | Bhowmick–Goswami, Theorem 3.33: the isometry group is SO_q(3) for every such c. Then the row above |
| A₅ by algebra automorphisms | q² ≠ ±1, characteristic 0 | all, equatorial included | Suárez-Alvarez–Vivas, Theorem B: the automorphism group is abelian |
| A module category with the graph of 2I | complex, not a root of unity | none: it is about SL_q(2) | Etingof–Ostrik: this graph is a tree, so −q − 1/q must be one of its eigenvalues; those are 2cos of rational multiples of π |
| Linear maps of the quantum plane mixing the axes | q² ≠ 1 | standard, as linear maps of the plane | `QuantumPlaneFrobenius.subst_forces` |

**Not ruled out:** other quantum actions on the equatorial sphere; other values of q than those listed; and A₅ acting on the
C*-completion, which forgets q.
