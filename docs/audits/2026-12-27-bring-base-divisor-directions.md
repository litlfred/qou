# Bring's surface as base, fibre or divisor; the sphere of directions; two loose ends with G₂ (2026-12-27)

Items `qou-geol`, `qou-geok`, `qou-geop` and `qou-geor` of the epic `qou-geoc`.
Labels: **Lean** (`QOU.BringsSurface.DirectionSphere`, no `sorry`), **exact** (`computations/probes/bring_cover_sphere/divisor_checks.py`), **by hand**, **corpus**, **cited**. By-hand steps have had no second reader. No measured value is used, and nothing here is a new ruling.

## Answers

1. The pages mean three different things by "the exceptional divisor". They can all be true at once, because they blow up different spaces. One sentence, on two pages, is wrong as written.
2. At q = 1 the sphere S_p of the paper is the sphere of directions at p, and it is SU(2)/U(1). That Bring's degree-3 map lands on this same sphere is not derived. It needs the reading that Bring's four coordinates are space-time.
3. No complete seven-manifold with holonomy in G₂ has a fundamental group that maps onto Bring's. The question of which theta kernel carries 2 and which 2′ has no answer without a choice.

## 1. Base, fibre or divisor (`qou-geol`)

### What the pages say

| Page | What is called the exceptional divisor | Blown up |
|---|---|---|
| `exceptional-divisor`, `vertex-is-exceptional-divisor`, `virtual-particles-exceptional-divisor`, `exceptional-divisor-reeb-intro`, `knot-in-exceptional-divisor-figure` | a sphere S_p ≅ ℙ¹ over a brane point p of the base M | M at p |
| `approach-to-exceptional-divisor`, `meridian-exceptional-divisor-note`, `c-quantum-universe` | the same sphere, as the fibre of the state bundle | M at p |
| `mi-sw-abelianisation`, `mi-sw-abelianisation-cartan`, `sw-period-residue-sum`, `su2-bundle-sphere-trivial`, `reeb-exceptional-divisor` | a sphere S_c ≅ ℙ¹ at a branch point z_c of the colour cubic, so six of them | not said |
| `brings-smoothness`, `brings-intrinsic-resolution` | something "already embedded" in the colour coordinates of the curve | the curve at a branch point |
| `higgs-t28`, `knot-formula-table` | three divisors D_r, D_g, D_b, one for each colour | the brane tower; never constructed |
| `borromean-quark`, `quarks-borromean-picture`, `bundle-observation-intro` | the place where the three quark strands link | the brane tower |
| issue #11034, in litlfred's words | Bring's surface itself | not said |
| `2026-12-03-bring-gaps-status.md` | ℙ¹, "not Bring"; Bring is the base curve M₀ | M₀ at p |

### What is true

**A. Blowing up a point of a smooth curve changes nothing.** The exceptional divisor is then one point and not a sphere (classical). So the sentence that the divisor is "already embedded" in the colour coordinates is wrong. The conclusion drawn from it, that the curve needs no resolution, is right.

**B. The spheres S_c do exist, one step out.** The colour cubic is a curve in the plane with coordinates (X, z). Blow up that plane at a branch point. The new curve is a sphere S_c ≅ ℙ¹ of directions in the plane, and the colour cubic meets it in one point, the direction where z does not change (by hand; the blow-up in coordinates is exact). There are six, because the discriminant has degree 6 and no repeated root (exact).

**C. Bring's surface is an exceptional divisor, of its own cone.** The cone is the set of solutions in the four-dimensional space x₀ + … + x₄ = 0, and its only singular point is the vertex. Blowing up the vertex replaces it by the curve of its lines, which is Bring's surface, with self-intersection −6 (classical; 6 is the degree of the canonical curve). This is the reading of issue #11034.

**D. Both appear in one picture.** The quadric Σx² = 0 in the same space is the complex light cone, the 2 × 2 matrices of determinant 0. Blowing up its vertex gives ℙ¹ × ℙ¹.

- Bring's surface lies in this divisor as a curve of bidegree (3, 3) (exact).
- Each line of a ruling is a ℙ¹, and it meets Bring's surface in three points, counted with multiplicity.
- Sending a point of Bring's surface to the line through it is the degree-3 map. The three points come together in pairs at its 12 branch points.

So a sphere S ≅ ℙ¹ with three marked points on it, and Bring's surface traced by those points as the sphere moves, are parts of one divisor. In this picture neither is the base of the other. Pulled back to Bring's surface, the lines form the bundle Bring × ℙ¹, with Bring as the base and ℙ¹ as the fibre, as in the older pages.

**A caution on "three".** The three points of a ruling line are not the three colours over z = x₀/x₁. That projection has degree 6 on Bring's surface, since x₀ and x₁ have no common zero there (exact), and the colour cubic is a curve of genus 1.

### What is left

- D_r, D_g and D_b are used on `higgs-t28` and defined nowhere. Nothing above gives one sphere for each colour. The item `qou-y2ko` owns the construction.
- Whether S_p of the paper is a ruling line of D is the question of §2.

## 2. Is SU(2)/U(1) the sphere of directions in space? (`qou-geok`)

**Yes for S_p, at q = 1.**

1. The paper defines the points of S_p as p + R·N + R·u, where u = sin φ (cos ψ T₁ + sin ψ T₂) − cos φ N (corpus, `def:exceptional-divisor`). For an orthonormal frame, u runs once over the unit vectors of the tangent space. So S_p is the sphere of directions at p, by its definition.
2. When M is SU(2), the tangent space at the unit is the space of imaginary quaternions. The map g ↦ g·i·g* turns the Reeb axis i by g. It carries left multiplication to rotation (**Lean**, `moment_mul`), does not change along the circle s + t·i (**Lean**, `moment_circle`), and separates different cosets of that circle (**Lean**, `moment_eq_axis_iff`). That it reaches every direction is the paper's projector orbit theorem. So the sphere of directions is SU(2)/U(1), and the marked point is the Reeb axis.
3. The same map sends a spinor to a light ray: the norm of g and the vector g·i·g* form a null vector (**Lean**, `null_vector`). So the directions in space and the light rays through a point form one sphere.

**At q ≠ 1 only one direction is sharp.** The standard Podleś sphere has exactly one *-character for q² ≠ 1 (by hand: its relations force A = B = 0). It is the restriction of the counit, which is the Reeb axis. Every other direction is spread out. The equatorial sphere has a circle of *-characters (Podleś 1987, cited), so there a circle of directions stays sharp.

**Not derived for Bring's map.** The degree-3 map keeps a spinor up to scale. That spinor is a direction in space only if the four-dimensional space that holds Bring's cone is space-time. This is the reading in rows N34 and N64 of the register, and it stays a reading. Given it, the A₅ of Bring acts on directions as the rotations of an icosahedron, and the match of the two spheres is unique, up to exchanging the two rulings.

## 3. Bring and G₂ (`qou-geop`)

**A seven-manifold built over Bring: impossible.**

> Let X be a complete Riemannian seven-manifold with holonomy in G₂. Then π₁(X) has no homomorphism onto π₁ of Bring's surface.

Proof. Holonomy in G₂ makes X Ricci-flat (Bonan). By Milnor's theorem of 1968, every finitely generated subgroup of π₁(X) then has polynomial growth. If π₁(X) mapped onto Bring's surface group, lifts of eight generators would generate a subgroup that still maps onto it. The surface group has genus 4, so it has exponential growth, and a group has at least the growth of its quotients. Contradiction. ∎

This covers mapping tori and bundles over Bring with connected fibre, compact or not, and vector bundles over Bring, as long as the metric is complete. It does not cover incomplete metrics, G₂-structures with torsion, or a copy of Bring inside X whose loops shrink in X. The reading (M) of `2026-12-04-bring-g2-odd-twist.md` is a manifold built from Bring by a mapping torus or a twisted product, so it is closed as impossible with a complete metric.

**Which theta kernel carries 2 and which 2′: no answer without a choice.** The two kernels give the two rulings. An odd permutation exchanges the rulings, and it exchanges 2 and 2′ (corpus, `2026-12-05-bring-a5-kernel-action.md`). So no labelling is kept by the whole S₅. After a ruling and an orientation of the five-cycles are fixed, the label is a matter of naming. This is the first of the unstated choices in `qou-geon`.

**The classes over 𝔽₃:** already closed in the last section of the same note.

## 4. Pieces that were never merged (`qou-geor`)

| Piece | Verdict |
|---|---|
| PR 2490 and 2491, the Hopf map ℝ⁴ → ℝ³ | Salvaged over any commutative ring as `DirectionSphere`, with equivariance and the coset statement added. The table that matches three angular-momentum levels to three partitions is left out: the match is entered by hand and then checked. |
| PR 362, a view of the colour tubes | Closed. It places the branch points at z = 0 and z = ∞. The discriminant is −16 at z = 0 and has degree 6, so neither is a branch point (exact). `simulators/brings_surface.html` covers the surface. |
| Branch `claude/bridge-a-scope-note-2026-11-21` | Superseded. `BridgeADeligneTrivialCover.lean` on main says the same thing in its opening comment. |

The branches without a geometric title were not compared file by file.
