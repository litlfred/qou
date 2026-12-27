# Which Podleś sphere fits Bring, the Cayley chart on Bring, and quantum traces on the closed surface

Beans `qou-geoe`, `qou-geog`, `qou-geoh` (epic `qou-geoc`). Owner, 2026-12-27: *"We had some some
Arc tan coordinate changes from rings to suq2"* and *"Pursue all options on the geometric"*.

**Lean:** `QOU/QuantumGroup/PodlesFamilyBring.lean` (no `sorry`; axioms `propext`,
`Classical.choice`, `Quot.sound`). **Exact computations:** `computations/probes/bring_podles_family/`,
`computations/probes/bring_closed_surface_traces/` (exploratory, not preregistered). No measured
value enters, and no q here is identified with q₀.

## Literature

Read in the source for this note:
- Suárez-Alvarez–Vivas, [arXiv:1206.4417](https://arxiv.org/abs/1206.4417), Theorem B: automorphisms
  of quantum generalized Weyl algebras.
- Bonahon–Wong III, [arXiv:1505.01522](https://arxiv.org/abs/1505.01522), Theorems 2–5: representations
  of the skein algebra of a closed surface with a given classical shadow.
- *Azumaya loci of skein algebras*, [arXiv:2211.13700](https://arxiv.org/abs/2211.13700), Theorem 1.2.

Read in the abstract only: Bhowmick–Goswami, [arXiv:0810.0658](https://arxiv.org/abs/0810.0658).
Cited through the corpus, not read: Podleś 1987 and 1995, Etingof–Ostrik.

## 1. Which Podleś sphere? (`qou-geoe`)

**Answer.** For q ≠ 1 Bring's degree-3 map attaches to no Podleś sphere, standard or equatorial.
At q = 1 all of them are the same sphere and the map exists.

Treat the spheres as one family: `BA = q²AB`, `B'B = s + rA − A²`, `BB' = s + q²rA − q⁴A²`, with
(r, s) = (1, 0) standard, (1, c) general, (0, 1) equatorial.

1. Suppose a flat quantization of Bring receives the sphere's algebra, with classical limit the
   degree-3 map. The limit is a Poisson map. At a ramification point the differential of the map is
   zero, so the sphere's bracket vanishes at the image (`poisson_vanish_at_ramified`).
2. The bracket of every member of the family vanishes only on the plane section A = 0
   (`height_zero_of_bracket_zero`): one point for c = 0, the equator for c = ∞.
3. The branch points are the 12 icosahedron vertices, which lie in no plane
   (`icosahedron_not_coplanar`). Contradiction.

Lean proves the three steps. By hand: that the limit is Poisson, and that A is an affine function
on the round sphere. A Möbius identification sends circles to circles, so it doesn't help either.
Not covered: a map that is not flat in q, or whose limit is not the degree-3 map.

**Why the probe `bring_podles_parameter` saw the equatorial sphere.** It compared structure
constants, which are the same for every one-holed torus. They also hold for the whole family of
Askey–Wilson parameters (√t, −√t, √q, −√q), of which the sphere is t = q. The central element gives
M + M⁻¹ = −(t/q + q/t) (`central_value.py`): −2 for the sphere, 648 + 1050φ for Bring. So Bring's
torus and the equatorial sphere share an algebra but not a central character. The epic thread
found this independently. The sentence "Bring's surface does not change this sphere" in
`bring-systole-torus-skein.md` is therefore misleading, and so is that probe's title. Also, U′_q(so₃) is a
coideal in U_q(sl₃), not in U_q(sl₂) as `bring_q_geodesics/RESULTS.md` says (from general
knowledge, not checked against a source here).

**How the two spheres differ.**

| | Standard (c = 0) | Equatorial (c = ∞) |
|---|---|---|
| Quotient of SU_q(2) by a quantum subgroup | yes, U(1); `oqSU2_strongly_graded` | no (cited) |
| Classical points when q⁴ ≠ 1 | one (`char_standard`, for *-characters) | a circle (`char_equatorial`) |
| Algebra automorphisms, q² ≠ ±1 | kˣ | {±1} × kˣ, extra A ↦ −A |
| Antipodal map | lost | kept |

So they are not isomorphic when q⁴ ≠ 1. The antipode matters for Bring: in the coordinates of §2,
(w, y) ↦ (−1/w̄, −1/ȳ) is a fixed-point-free antiholomorphic involution of Bring covering it. The
equatorial sphere is the only one that keeps this real structure.

## 2. Which impossibility results cover which sphere?

These are the items of `joint-diagram.md` §12.

| Item | What it is about | Standard | Equatorial |
|---|---|---|---|
| 1. 2I as a quantum subgroup (Podleś 1995) | SU_q(2), not a sphere | holds | holds |
| 1. `subst_forces` | the quantum plane | holds for linear maps of the plane | says nothing directly |
| 2. Quantum isometries (Bhowmick–Goswami) | states c > 0 | not covered by the abstract | not covered by the abstract |
| 2, replaced: A₅ by algebra automorphisms (Theorem B) | every c, q² ≠ ±1 | impossible | impossible |
| 3. Module category with the 2I graph | Rep SL_q(2), not a sphere | holds | holds |
| 4. E₈ at a root of unity | Rep SL_q(2) | same | same |
| 5. Half-turn from q to 1/q | monomial maps | plane version in Lean | also exists: A ↦ −q²A, B ↔ B' |
| 6. "Non-isometric automorphisms: open" | | closed by Theorem B | closed by Theorem B |

## 3. The Cayley chart on Bring (`qou-geog`)

Bring is F = y − w² − wy³ − w³y² = 0, with w the degree-3 map and discriminant
−4w(w¹⁰ + 11w⁵ − 1) (`cayley_on_bring.py`). The torus element z = (1 + it)/(1 − it) turns w by z².

- **Unramified centre** (w = 0, y = 0): w is a local coordinate on Bring, so Bring's own angle turns by z².
- **Ramified centre** (w = 0, y = ∞): w = s² to leading order, so Bring's own angle turns by z itself,
  up to the sign of the square root. The branching of order 2 undoes the double cover SU(2) → SO(3).

In arctan coordinates the unramified angle is the ramified one added to itself, t ⊕ t. The order-5
rotation is tan²= 5 − 2√5 at one kind and 5 + 2√5 at the other. These are the two factors of
t⁴ − 10t² + 5 (`arctan_fifth`, `tan_sq_factor`), exchanged by √5 ↦ −√5, and doubling carries one to
the other (`tan_sq_double`). **So the chart does see the 12 + 12 split, as √5 ↦ −√5.** This corrects
the last line of `joint-diagram.md` §11.

**The equator.** Read as a point [u : v] of ℙ¹, the real chart is the circle |w| = 1. That is the
circle of classical points of the equatorial sphere, so the chart survives there at q ≠ 1. Over
it Bring has one closed curve, covering it three times: with y = w²Y the curve is
w⁵ = (Y − 1)/(Y²(Y + 1)), and |right side| < 1 is a single disc. The curve cuts Bring into two pieces
of genus 2, each with 6 ramified and 6 unramified centres.

What the chart still does not carry: S₅, or anything at q ≠ 1 beyond this circle (§1).

## 4. Quantum traces on the closed surface (`qou-geoh`)

**Definition, every A.** A closed curve γ has the trace [γ] in the Kauffman bracket skein algebra
S_A(Σ₄). S₅ acts by algebra automorphisms, because it acts on curves. At A = −1 this is
γ ↦ −tr. This needs no triangulation.

**The tiling.** Put vertices at the 24 pentagon centres. The dual {4,5} tiling has 60 sides and 30
quads, and every side joins a ramified centre to an unramified one. Choosing the diagonal that joins
the two ramified corners gives a triangulation (90 edges, 60 triangles) that A₅ preserves. Odd
permutations exchange it with the other choice, by 30 commuting flips. No triangulation on these
vertices keeps all of S₅, since the order-4 rotation of a quad moves its diagonal.

**Exact shears.** Frame each vertex by itself, as a point of H² ⊂ ℂℙ¹. The framing is
S₅-equivariant, and it is a Bonahon–Wong enhancement. The cross-ratios are then

  **side = ζ, a primitive fifth root of unity; diagonal = 1.**

By hand: moving a centre to ∞ turns its order-5 rotation into multiplication by ζ, and a regular quad
is harmonic. Checked in `closed_shears.py`:
- the holonomy at all 24 vertices is trivial (also `puncture_five`, `puncture_ten`), and fails at the control value 1;
- every closed word up to 15 steps has trace in ℤ[φ] congruent to ±2 mod √5, starting 2 + 5φ, the systole;
- flipping all 30 diagonals leaves the sides unchanged, so the data are S₅-invariant;
- the exchange matrix has rank 66 = 90 − 24.

ζ ↦ ζ² is √5 ↦ −√5: it gives the companion representation in SU(2).

**At a root of unity.** Let A be a primitive N-th root of −1, N odd. Bonahon–Wong III builds from these
shears a representation of S_A(Σ₄) with T_N(ρ(γ)) = −tr γ. Bring's character is not central, so by
Azumaya Theorem 1.2 the irreducible one is unique, of dimension N⁹. For S₅ to fix it, the lift of
Bring's group to SL₂ must be S₅-invariant; the lift with every element ≡ 1 mod √5 is. So S₅ acts on
End(V). It then acts linearly on V, since dim V is odd and H²(S₅, ℂˣ) = ℤ/2 (by hand).

**The obstruction at generic q.** Quantum traces embed the skein algebra of the surface with 24
punctures, not of the closed one. Filling the punctures works on a subspace of a representation
(Bonahon–Wong's off-diagonal kernel), not as an algebra map. So for generic q the closed surface has
the traces [γ] and their S₅ action, but no Laurent-polynomial formula from this route.

Not done: explicit N⁹-dimensional matrices, and any functional or *-structure.

## 5. Needs the owner

1. Whether to open a PR for the Lean file, the probes and this note.
2. Whether to correct the sentence about the equatorial sphere in `bring-systole-torus-skein.md`.
