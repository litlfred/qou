# Hidden U(1) between the Bring surface and SU(2): what is preserved, and the Z3, Z2, S3 structure

**Date:** 2026-12-06. **Scope:** (a), a structural check. No empirical input, nothing wired to production.
**Probe:** [`computations/probes/bring_su2_hopf_u1_probe.py`](../../computations/probes/bring_su2_hopf_u1_probe.py) (mpmath, 60 dps; output in §4).
**Questions (owner, 2026-12-06):** is there a missing U(1) action tying the Bring surface to SU(2)? Do quaternions act on the Bring surface? Is the Bring surface three stacked spheres covering a sphere? Is there a Z2 × Z3 or a semidirect product Z3 ⋊ Z2? Does the Hopf map have a degree-3 cover of the fibre?

## 1. Literature and corpus first

Corpus (read, not re-derived): [`2026-06-01-s5-so3-su2-u1-fiber-action`](2026-06-01-s5-so3-su2-u1-fiber-action.md), [`2026-06-13-bring-fiber-action-falsification`](2026-06-13-bring-fiber-action-falsification.md), [`2026-06-18-bring-fiber-action-devacuify`](2026-06-18-bring-fiber-action-devacuify.md), [`2026-06-16-s5so3-hopf-coupling-and-reeb-obstruction`](2026-06-16-s5so3-hopf-coupling-and-reeb-obstruction.md), [`2026-12-05-s5-five-fold-action-braids-suq2`](2026-12-05-s5-five-fold-action-braids-suq2.md), [`2026-12-05-non-hyperbolic-knots-su2-bring`](2026-12-05-non-hyperbolic-knots-su2-bring.md), [`2026-07-12-keystone-wlambda-derivation-mckay-e8-route`](2026-07-12-keystone-wlambda-derivation-mckay-e8-route.md). The corpus already has the Hopf moment map (the spin Reeb U(1) is the Hopf fibre) and the verdict that the colour Reeb is transverse to it.

Classical sources (cited from memory; **not in `library/`**, so not checked against text here, and the library grep for Dolgachev, Brieskorn, Slodowy, McKay returned nothing): Klein, *Vorlesungen über das Ikosaeder* (1884); Brieskorn 1966 (the link of x²+y³+z⁵ is the Poincaré sphere S³/2I); Dolgachev 1975 (the link of a triangle singularity x^p+y^q+z^r is a circle bundle over the orbifold sphere P¹(p,q,r)). Ingesting these is a follow-up.

## 2. Predictions (stated in the project thread before the probe ran)

P1. The commutant of the binary icosahedral group 2I on C² is the scalars, so the only continuous symmetry commuting with SU(2) and 2I is the Hopf phase.
P2. Bring's curve, in the canonical model Σx=Σx²=Σx³=0 ⊂ P⁴, lies on the quadric Σx²=0 of the S5 standard representation. That quadric is P¹×P¹, and A5 ⊂ SO(4) = (SU(2)×SU(2))/Z2 (quaternion left and right multiplication) preserves both rulings. Odd permutations have determinant −1 and swap the rulings.
P3. Each ruling projects the curve to a sphere with degree 3 (genus 4 gives 12 simple branch points). A5 acts on that sphere by icosahedral rotations, and an A5-invariant 12-point set is forced to be the 12 icosahedron vertices.
P4. A5 acts on the two spheres through Galois-conjugate icosahedral lifts: a 5-cycle has rotation angle 2π/5 on one sphere and 4π/5 on the other.
P5. A Z3 ⊂ A5 fixes two points of the base sphere and permutes the three sheets over each cyclically.

## 3. Results (probe output is §4; nothing below was tuned)

**R1 (P1 holds).** |2I| = 120 and the commutant on C² is 1-dimensional, so scalars only. The unique U(1) commuting with SU(2)_L is the Hopf fibre, which is right multiplication by e^{iθ}. So "the" candidate hidden U(1) is the Hopf circle, with generator the fibre charge K_z.

**R2 (P2 holds).** The Bring curve is a (3,3) curve on P¹×P¹ (arithmetic genus (3−1)(3−1) = 4, matching). A5 preserves the rulings and S5 \ A5 swaps them. The two spheres are the left and right quaternion spheres. So yes, quaternions act: SO(4) acts on the quadric, and A5 sits in it. The quaternionic structure is the 2I (icosians) on the left and a Galois-conjugate copy on the right.

**R3 (P3 holds).** Discriminant of degree 12 with 12 simple roots (minimum separation 0.586). Pairwise dot products on S² are exactly {−1, −1/√5, +1/√5, +1}, the icosahedron pattern. So the Bring surface is a 3-sheeted cover of S² (three stacked spheres, joined crosswise at the 12 vertices of an icosahedron, 2 sheets per vertex), and this is the cover the owner described. Riemann–Hurwitz: 2·4−2 = 3·(−2) + 12.

**R4 (P4 holds).** The 5-cycle has rotation angle 2/5 of a turn on one sphere and 1/5 on the other. The Z3 and Z2 classes have the same angle (1/3, 1/2) on both. So A5 acts through (ρ, ρ∘Galois), where Galois is √5 → −√5.

**R5 (P5 holds).** For the 3-cycle, over both fixed points of the base sphere, the three sheets are permuted cyclically. So Z3 ⊂ A5 rotates the base by 2π/3 and cycles the three stacked sheets at its poles: a Z3 that acts on the three-fold structure and the base at once.

**Consequences for the Z2, Z3 and S3 question** (R6 to R8 are deduced from R1 to R5 and standard group theory, not separately machine-checked):

- R6. There are two different Z2s. (i) The centre {±1} of SU(2). It equals SU(2) ∩ (Hopf U(1)), it is the SU(2) → SO(3) double cover, and it acts trivially on P¹, so it is invisible on the Bring surface. (ii) S5/A5, which swaps the two spheres and is a Galois action. S5 contains no copy of either: S5 is not a subgroup of SO(3), SU(2) or O(3) (its centre is trivial while the only order-120 finite subgroup of O(3) is A5×Z2).
- R7. Z3 and the central Z2 commute: in SU(2), an element of order 6 generates Z6 = Z2 × Z3 inside a maximal torus. The involutions in N_{A5}(Z3) invert the Z3, so the group generated is S3 = Z3 ⋊ Z2 ⊂ A5 (binary dihedral Dic3 of order 12 in 2I). That S3 sits in O(2) = U(1) ⋊ Z2, the normaliser of the maximal torus about the Z3 axis. So the semidirect product the owner suspected is a torus normaliser: the U(1) is the axis rotation, the Z2 flips the axis.
- R8. Separately, the monodromy group of the degree-3 map is S3: the 12 simple branch points give transpositions, and a transitive group of S3 generated by transpositions is S3. Whether this monodromy S3 coincides with the A5-normaliser S3 is **not** tested here.

**The Hopf map and a degree-3 fibre cover.** Yes. Z3 ⊂ U(1) acts freely on S³; S³ → S³/Z3 = L(3,1) is a degree-3 covering that wraps each Hopf fibre 3:1 and is the identity on the base S². L(3,1) → S² is a circle bundle of Euler number 3; Z2 gives SO(3) = L(2,1) and Z6 gives L(6,1). **This is a 3 in the fibre direction.** The Bring trigonal map is a 3 in the base direction (three sheets over S²). They are different covers, and the relation (if any) goes through Z3 ⊂ A5 acting on both (R5), not through the Hopf cover. Note also that the Seifert picture is the same family: the link of x²+y³+z⁵ is S³/2I, a circle bundle over S²(2,3,5), and the link of x²+y⁴+z⁵ (Arnold's W12) is a circle bundle over the orbifold P¹(2,5,5). **Correction (2026-12-06, same day):** an earlier version of this paragraph, and my first chat message, said the base is (2,4,5). That is wrong. From the stabilisers of the weight-(10,5,4) C*-action: the two lines x=±iy², z=0 give two orbits with stabiliser order 5, the curve y=0 gives one orbit with stabiliser 2, so the base is (2,5,5) (derived by hand, not machine-checked). This is the signature of Bring/A5. Bring itself is a 120:1 cover of P¹(2,4,5) (check: 2g−2 = 120·(−2 + ½ + ¾ + ⅘) = 6) and a 60:1 cover of P¹(2,5,5) (60·(−2 + ½ + ⅘ + ⅘) = 6); Bring/A5 → Bring/S5 is a two-fold branched cover of spheres, (2,5,5) over (2,4,5). The pair (2,4,5), (2,5,5) is, as I recall, the Dolgachev/Gabrielov pair of Arnold's strange duality between E13 and W12 (not verified which is which).

## 4. Probe output (verbatim, `python3 computations/probes/bring_su2_hopf_u1_probe.py`)

```
A. |2I| = 120 ; commutant dimension on C^2 = 1 (1 = scalars only); sing vals ['2.0933', '2.0', '0.61803', '1.3945e-61']
B. quadric sum x^2 on the Segre parametrisation (should be 0): (-4.2783e-61 - 7.7788e-62j)
   discriminant degree <= 12? coefficients above 12: ['1.31e-53', '1.14e-54', '5.93e-56', '1.41e-57']
   number of branch points: 12
   min separation (simple branching if > 0): 0.585886
   pairwise dot products of the 12 branch points on S^2: ['-0.4472136', '-1.0', '0.4472136', '1.0']
   icosahedron predicts: -1, -1/sqrt5= -0.4472136 , +1/sqrt5= 0.4472136 , 1
C. 5-cycle (12345) det sign 1 | rotation angle/2pi on s-sphere: 0.4 | on t-sphere: 0.2
C. 3-cycle (123) det sign 1 | rotation angle/2pi on s-sphere: 0.3333333333 | on t-sphere: 0.3333333333
C. (12)(34) det sign 1 | rotation angle/2pi on s-sphere: 0.5 | on t-sphere: 0.5
   (1/5 = 0.2, 2/5 = 0.4; 5-cycle should show 1/5 on one sphere and 2/5 on the other if Galois-twisted)
   transposition (12): det sign -1 => swaps the two rulings (the two g^1_3)
D. fixed point 0 of the 3-cycle on the s-sphere: fibre has 3 points; Z3 permutes them as [2, 0, 1] (identity=[0,1,2])
   distance to nearest branch point: 0.41428
D. fixed point 1 of the 3-cycle on the s-sphere: fibre has 3 points; Z3 permutes them as [1, 2, 0] (identity=[0,1,2])
   distance to nearest branch point: 0.72023
E. s-sphere: dot products of the 3 involution axes of V4: ['1.9446923e-62', '7.7787691e-62', '-1.1668154e-61'] (0 = mutually orthogonal)
   the 3-cycle (123) sends axis 0,1,2 to axes [2, 0, 1] (a cyclic shift = Z3 permuting the three axes)
E. t-sphere: dot products of the 3 involution axes of V4: ['3.7479828e-62', '4.3496727e-62', '7.7787691e-62'] (0 = mutually orthogonal)
   the 3-cycle (123) sends axis 0,1,2 to axes [2, 0, 1] (a cyclic shift = Z3 permuting the three axes)
```

## 5. What this does and does not establish

- **Established (scope a, computed):** R1 to R5.
- **Answer to "what is preserved through the rotation":** the finite group A5 (and S5 including the Galois swap), together with the icosahedral 12-point branch locus and the cyclic action of Z3 on the three sheets. No continuous symmetry is preserved: Aut(Bring) is the finite S5, so the Hopf U(1) is **not** a symmetry of the Bring surface. By representation theory (S³(ρ)⊗S³(ρ′) = 4′⊗4′ contains the trivial representation once, **not machine-checked here**) the A5-invariant (3,3) curve is unique, so Bring is rigid and the Hopf U(1) moves it to a non-invariant curve instead of fixing it.
- **Not established:** a physical role for any of these; that the Hopf K_z of the Dirac thread is the colour or generation charge; any link to the colour Reeb flow (the earlier transversality result stands). The picture of an exceptional divisor with three holes collapsing to three stacked spheres is **my reading** as the trigonal cover plus its stable degeneration (three P¹ meeting pairwise in 2 points each has 6 nodes and arithmetic genus 6−3+1 = 4); the deformation from the E8 resolution (8 spheres) was not tested.
- **Honest negative:** nothing here derives a U(1). The U(1) candidates are the Hopf circle (commutes with 2I, not a Bring symmetry) and the torus U(1) about a Z3 axis (contains Z3, normalised by the S3, not commuting with A5).

## 5a. Pinching the genus-4 surface, and the functional equation (owner follow-up, same day)

**Reading adopted.** Pinch disjoint curves on the genus-4 Bring surface until three spheres remain, and let those collapse onto one sphere as the three sheets of the degree-3 cover.

- **Topology (derived, not machine-checked).** Three spheres cannot come from pinching three curves. A genus-4 surface with three spheres as components needs 6 nodes (arithmetic genus 6 − 3 + 1 = 4), for example each pair of spheres meeting twice. Each sphere then carries 4 marked points, and 3 × χ(sphere minus 4 points) = 3 × (−2) = −6 = χ(genus 4). So each sphere has four holes, not three.
- **Branch-point picture.** In the degree-3 map the 12 simple branch points collide in pairs. A colliding pair with the same transposition pinches one node. Six nodes means two nodes per transposition type (12), (13), (23). The three sheets then become three separate spheres over S², joined at the six nodes. The monodromy group is still S3.
- **Not tested:** whether the A5-symmetric Bring curve lies on a family reaching this limit. The 6 antipodal pairs of icosahedron vertices are permuted by A5, but a collision breaks the rotation symmetry, so any such path leaves the A5-invariant locus.
- **The analytic function and its functional equation (derived from R3, not machine-checked).** The three sheets are the roots t₁(s), t₂(s), t₃(s) of the cubic Σ cⱼ(s) tʲ = 0 whose discriminant D(s) has degree 12 with 12 simple roots (R3). The functional equation is the cubic itself, ∏(T − tᵢ(s)) = 0, with coefficients rational in s. Its Galois group over C(s) is S3 because D is not a square (simple roots) and the curve is irreducible. The resolvent gives the semidirect structure:
  - Z2 acts as w ↦ −w on the hyperelliptic curve w² = D(s), of genus 5, and the closure over it is an unramified Z3 cover.
  - Genus check: the Galois closure has 2g−2 = 6(−2) + 36 = 24, so g = 13, and 24 = 3 × 8 with 8 = 2·5 − 2 (unramified).
  - The involution inverts the Z3 (a transposition conjugates a 3-cycle to its inverse), so the group is Z3 ⋊ Z2 = S3 and not Z6.
  - Since the 12 branch points are the icosahedron vertices, D(s) is, up to rotation, Klein's degree-12 vertex form, so w² = D(s) carries an A5 action.
- **What this does not show:** that the monodromy S3 is the S3 inside A5 (R8), or that any physical function obeys this equation.

## 5b. Four spheres (spacetime plus three colour tubes), the exceptional divisor, and what the corpus already has

**Corpus first (found after the first push; my R2 and R3 overlap with it).** `BringsSurface/BringConeTwoIAction.lean` (sorry-free) builds the A5 action on the quaternion cone as g·p = g p σ(g)⁻¹ with σ the √5 Galois twist, and checks the character 4, 0, 1, −1, −1; odd elements of S5 have determinant −1. `BringsSurface/DegreeThreeFromQuadric.lean` (sorry-free) gives the quadric argument: bidegree (3,3) on P¹×P¹, genus 4, minimal 12-point A5-orbit. `BringsSurface/IcosahedralBranchedCoversG2.lean` (sorry-free) already has the degree-2 genus-5 cover y² = f₁₂, so **the genus-5 hyperelliptic curve in §5a is that object**, and the Galois closure of the trigonal map is an unramified Z3 cover of it (my derivation). `BringsSurface/BringCone.lean` models the cone on `Quaternion R`. What the corpus does not have, and the probe adds, is the numerical check that the branch set is the icosahedron, the 2/5 vs 1/5 angles, the Z3 sheet cycling, and (E) the V4 axes.

**Node count.** A genus-4 curve whose normalisation is four spheres needs 7 nodes (7 − 4 + 1 = 4). A Z3-symmetric configuration with one distinguished sphere S and three permuted spheres Tᵢ has Z3-orbits of nodes of size 3, except nodes fixed by the Z3, which can only lie on S. Since 7 ≡ 1 (mod 3), such a degeneration needs a self-node on S. Example: S meets each Tᵢ once, the Tᵢ meet pairwise once, and S has a self-node. Without the self-node (the complete graph K4, 6 nodes) the genus is 3. (Derived by counting.)

**D4 reading (star graph, Z3 or S3 permuting the three arms).** The resolution of C²/Q8, the D4 singularity, has exceptional divisor one central sphere and three leaf spheres, a tree with arithmetic genus 0, and S3 = Out(Q8) permutes the leaves (triality). So this exceptional divisor is four spheres, but it is a tree and not the genus-4 curve: it cannot be the degeneration of Bring. Compatibility with Bring: probe E shows the three involutions of the Klein four-group V4 ⊂ A5 (image of Q8 ⊂ 2I) have **mutually orthogonal axes on both spheres, and the 3-cycle (123) permutes them cyclically**. So Z3 ⊂ A5 permutes three orthogonal two-fold axes. The transposition Z2 of S3 is not in A5 (it would need the octahedral S4, and A5 ∩ S4 = A4); it is realised only by the odd elements of S5, which swap the two spheres. (The last point is group theory, not probed.)

**W12 reading (star graph with arms of unequal order).** The cone over Bring modulo A5 is a W12-type singularity whose link is a circle bundle over P¹(2,5,5). A resolution of it has a central sphere (Bring/A5) and three arms attached at the three cone points of orders 2, 5, 5. This also gives four-or-more spheres with one central sphere and three arms, but the arms are not permuted by a Z3: only the two order-5 arms are swapped, by S5/A5 = Z2. Arm chain shapes (Seifert invariants) are **not computed**. Whether the three arms are the colour tubes is the owner's reading and is not tested here.

**What this does not establish.** That any four-sphere configuration is the exceptional divisor of an E8 → (2,4,5) deformation, or that the arms correspond to colour. In the corpus, N30 (the weak braid parameter) is open (docs/audits/2026-12-05, "colour q = t³"); nothing here fixes it.

## 5c. The semidirect product and the non-abelian Stokes calculation

`BringsSurface/NonabelianStokesTrace.lean` (sorry-free) already contains the relevant fact: `gaugeHol_eq` (holonomy transforms by conjugation under a vertex gauge), `classFun_gaugeHol_closed` (class functions of closed holonomy are gauge-invariant), and `perm3_fixCount_product_not_determined`: for S3 acting on three points, the character fixCount of a product of holonomies is **not** a function of the characters of the factors. The three-sheeted cover supplies the S3 case concretely: the monodromy around each of the 12 branch points is a transposition (fixCount 1), and the product of two such is the identity (fixCount 3) or a 3-cycle (fixCount 0), so traces do not determine traces of products. The non-abelian Stokes statement, face holonomies multiply to the boundary holonomy, holds with the product of all 12 transpositions equal to the identity (12 is even, matching the degree-12 discriminant). The abelianisation of S3 is the sign Z2, and that Z2 is what the trace-level (abelian) Stokes shadow retains. (Derived from the existing Lean lemma plus the probe's branch count; not a new Lean statement.)

## 6. Follow-ups (not started)

1. Check whether monodromy S3 equals the A5-normaliser S3 (R8).
2. Ingest Klein, Brieskorn, Dolgachev into `library/`.
3. Test the E8 exceptional divisor deformation (Arnold adjacency W12 to E8, Brieskorn–Slodowy simultaneous resolution; the Weyl group of A4 is S5).
4. Machine-check the invariant-form uniqueness (R5 caveat).
5. Tie the Z3 sheet-cycling to the three-colour/three-generation structure only if an owner-approved Lean conjecture class exists first (none wired here).


## 7. Corrected claim table (status of every assertion)

Statuses: **L** = Lean-checked (core-only, `lean -DautoImplicit=false`, `#print axioms` clean, file
`QOU/BringsSurface/BringSU2HiddenU1Counts.lean`); **P** = exact-arithmetic probe (70 dps, residuals ~1e-61, not a proof);
**C** = counting/derivation argument; **R** = reading (not established); **U** = recalled, unverified.

| # | Assertion | Status | Correction / note |
|---|---|---|---|
| 1 | 2I has 120 elements; commutant of 2I on C^2 is the scalars | P | Closure to 120 asserted numerically |
| 2 | Hopf U(1) commutes with SU(2) | C | Only with the ONE-SIDED left 2I. On the 4-dim Bring cone with the twisted A5 action the commutant is 1-dim (P): no continuous U(1) commutes with A5 |
| 3 | Bring is a (3,3) curve on P1xP1; A5 in SO(4) | P | The Bring curve is the unique A5-invariant (3,3) form (P, probe section F), upgraded from "not machine-checked" |
| 4 | 12 simple branch points = icosahedron vertices (both rulings) | P | Per-point icosahedron counts (1,5,5,1) at all 12; **not** Lean-proved: named conjecture class `BringBranchIcosahedron` |
| 5 | RH: 2*4-2 = 3(-2)+12; genus 13 closure; genus-5 hyperelliptic; unramified Z3 | **L** | `bring_riemann_hurwitz`, `galois_closure_genus`, `hyperelliptic_genus5`, `closure_unramified_z3` |
| 6 | Z3 cycles the three sheets over its fixed points | P | Observed permutation [2,0,1] / [1,2,0]; not Lean |
| 7 | Z3 cycles the three V4 axes (A4 in SO(3)) | **L** | `cyc_cycles_axes_*` (concrete integer matrices). That V4 inside A5 is this V4 is a reading of the embedding (P: axes orthogonal, 1e-62) |
| 8 | Monodromy is S3 = Z3 x| Z2, transposition inverts the 3-cycle | **L** (the group fact) | `transposition_inverts_c3`, `s3_nonabelian`. That the Bring monodromy IS this S3: C (12 transpositions, transitive). Identification with the braid-block S3 or the A5-normaliser S3 is only a **reading** (gap G1 of the semidirect thread, PR 12408) |
| 9 | Node counting: 4 spheres genus 4 needs 7 nodes; K4 gives genus 3; 3 spheres, 6 nodes, genus 4 | **L** | `nodes_forced`, `k4_has_genus3`, `three_spheres_six_nodes_genus4`. Z3-fixed node: 7 mod 3 = 1 (L), assuming Z3 acts by automorphisms of the stable curve (assumption) |
| 10 | Orbifold chi: (2,3,5)=1/30, (2,4,5)=-1/20, (2,5,5)=-1/10; Bring chi -6 from 120x and 60x | **L** (arithmetic) | `chi_235`, `chi_245`, `chi_255` and `_value` |
| 11 | Link of x^2+y^4+z^5 is over (2,5,5), not (2,4,5) | U | Corrected in thread. Strange-duality assignment E13/W12 recalled, unverified; Seifert beta invariants not checked |
| 12 | Hopf generator "is" K_z = J_z + sigma_z/2 of the Dirac thread | **R, downgraded** | Not verified; do not cite |
| 13 | S5 is the only order-120 subgroup of O(3) | **wrong, withdrawn** | Correct: S5 is non-solvable with trivial centre, embeds in none of SO(3), SU(2), O(3); the non-solvable finite subgroups of O(3) are A5 and A5 x Z2. In SU(2) there is a unique involution while S5 has many (C, not Lean) |
| 14 | Transposition of S3 needs the octahedral S4; A5 meets S4 in A4 | C (recalled group theory) | Hence the transposition is realised only by odd S5 elements; not Lean here |
| 15 | Colour q = t^3 / N30 identification with the three tubes | **R** | No test run |
| 16 | E8 -> W12 deformation resolution picture, arm shapes | **R** | Untested |

Lean file compiled core-only; Mathlib import was not needed, so the strangler-ratchet and KG checks were not run in this container.

## 8. D4 / Klein leaf test (owner chose the D4 reading, 2026-12-06)

Probe `computations/probes/bring_d4_klein_leaf_probe.py` (exact permutations, no floats; scope (a), a finite-group check):

- A5 has 5 Klein four-groups (15 involutions). Each has normaliser A4 (order 12), which induces exactly the 3 cyclic permutations of its three axes, and **no** transposition of axes.
- S5 has normaliser S4 (order 24) inducing all of S3 on the axes; the 12 elements inducing a transposition are all odd.
- Centraliser of an involution: order 4 in A5, 8 in S5.

So for the D4 star (central sphere plus three leaves, leaves = the three axes of V4 = image of Q8), A5 supplies the Z3 on the leaves and only the odd S5 elements supply the Z2: the Z3 x| Z2 = S3 sits in S5, not A5. This is exact; "the leaves are the colour tubes" and "q = t^3, N30" remain readings, untested. Per owner (2026-12-06), `BringBranchIcosahedron` stays a linked conjecture class with no dashboard row.

## 9. Option B: corpus colour test and Seifert/arm geometry (owner tapped B, 2026-12-06)

**Literature (checked first).** arxiv.org is blocked by the proxy (403). `library/INDEX.md` holds only one Brieskorn-related source (`arxiv-math-ph-0405028v2`, WRT invariants of Brieskorn homology spheres); no Brieskorn singularity classification, Dolgachev or Gabrielov source is held. Sources needed: Brieskorn 1966 (Beispiele zur Differentialtopologie von Singularitaeten), Orlik-Wagreich 1971 (Seifert n-manifolds), Dolgachev 1974 / Gabrielov 1974 (strange duality), Neumann-Raymond. The numbers below use only the standard C*-orbit counting and the formula e = -d/(w1 w2 w3), so they do not depend on ingestion; the **names** (E13/W12, strange duality) remain unverified.

**A. Corpus colour test: not run, and why.** The N30 factor in the corpus (`docs/audits/2026-12-04-flavour-c1-labelled-trace.md`, braided-literature-gaps) is a trace weighting `(-q^-1)^{n+}` on the labelled mass trace, not a statement about three tubes permuted by S3. The premise "if weak also uses t^3 the two mixed pair channels coincide" is a parameter-coincidence remark (PR 11956, closed) with no symmetry content to test against. There is no corpus object on which "S3 permutes three colour tubes" is defined, so no exact test exists yet. Status: **reading, untestable as stated**; a test needs a definition of the tube permutation action on the labelled trace first.

**B. Exact orbit data** (`computations/probes/brieskorn_seifert_orbit_probe.py`, Fractions, no floats; scope (a)):

| link | weights | exceptional orbit orders | e = -d/(w1w2w3) | chi_orb (g=0) |
|---|---|---|---|---|
| x^2+y^3+z^5 | (15,10,6) | (2,3,5) | -1/30 | 1/30 |
| x^2+y^4+z^5 | (10,5,4) | **(2,5,5)** | -1/10 | -1/10 |

Confirms the (2,5,5) correction by an independent count. Admissible Seifert data for W12 consistent with e (orbit orders (2,5,5); b + sum beta/alpha = 1/10): (b;beta) in {(-1;1,1,2), (-1;1,2,1), (-2;1,4,4)}, so the beta invariants are **not pinned** by e alone (sign convention also unchecked). The genus-0 base is forced by chi_orb = -1/10 matching the 60:1 Bring cover (chi = -6).

**Consequence for D4 vs W12 (counting, exact):** the minimal good resolution of the A5-quotient cone is a star with a central sphere and three arms of orders 2, 5, 5. These are not isomorphic, so **no Z3 permutes the three arms**; only the two order-5 arms can be swapped, by odd S5 elements. The D4 star (arms 2,2,2, S3 symmetric) is the link base S^2(2,2,2) of C^2/Q8, i.e. the quotient by V4 only (degree 15 over S^2(2,3,5)). So the D4 picture with the Z3 on three leaves lives on the **V4-quotient**, and the W12 picture is the **A5-quotient**; they are different quotients, not the same star. Arm shapes (continued fractions alpha/beta) are not computed since beta is undetermined. No claim here that either is the Bring degeneration. Nothing wired.

## 10. Colour as an invariant of the three leaves (owner, 2026-12-06: "color tubes have an action, or at least an invariant; think of RGB adding together")

Taken as: the three leaves carry R, G, B, the invariant is that they add to neutral (white), and S3 permutes them.

**Exact, Lean-checked (`BringSU2HiddenU1Counts.lean`, core-only, axioms clean):** project the three Klein axes e_x, e_y, e_z to the plane orthogonal to (1,1,1); times 3 they are (2,-1,-1), (-1,2,-1), (-1,-1,2). Then (a) they sum to 0 (`rgb_sum_zero`), (b) all have equal length with pairwise dot product -1/2 of it, i.e. 120 degrees (`rgb_gram`), (c) the A4 three-cycle rotates R to G to B (`rot_cycles_rgb`), (d) the sum is S3-symmetric and a coordinate transposition is the reflection in this plane (`rgb_sum_symmetric`, `swap_is_reflection`). This is the weight triangle of the fundamental of SU(3) with its Weyl group S3 = Z3 x| Z2: the Z3 is the A5 (A4) action, the Z2 needs odd S5, as in section 8. The invariant "R+G+B = 0" is the Z3 triality neutrality (centre of SU(3) acting by omega on each).

**Status:** the *structure* is exact and gives the owner's action and invariant a precise form. That the leaves ARE the corpus colour tubes, and that the corpus colour q = t^3 is this Z3 grading, remain **readings** (no derivation). Caution: the tetra Stokes pairing probe (PR 12113) found the Ocneanu weight of the colour-singlet rectangle exactly 0 at z_D; the neutrality here is a statement about leaf vectors, not about that trace weight, and the two must not be conflated.

## 11. Are the two order-5 arms dual? And does RGB explain the 12?

**Arms (exact, `brieskorn_seifert_orbit_probe.py`).** The convention in section 9 was unchecked; it is now fixed on E8 (e = -b + sum beta/alpha, central curve self-intersection -b, arms alpha/beta as Hirzebruch-Jung continued fractions: E8 gives b=2, arms [2],[2,2],[2,2,2,2], e=-1/30, correct). For W12 the two order-5 orbits are exchanged by x -> -x, a holomorphic, orientation-preserving automorphism commuting with the C* action, so their beta are **equal**, not dual. That leaves a unique solution: central -1, arms [2], [5], [5] (e = -1/10). **Correction:** this replaces the three "admissible sets" of section 9, which used the wrong sign convention. The assumption is that x -> -x exchanges the two orbits (true by the orbit construction x = +/- i y^2). The two 5-arms are therefore isomorphic, not dual to each other. But each is Hirzebruch-Jung **dual** (beta <-> alpha - beta) to E8's 5-arm: [2,2,2,2] = 5/4 in E8 against [5] = 5/1 in W12. Not checked against the literature (sources still needed).

**RGB and the 12 (preregistered; `bring_rgb_twelve_probe.py`, exact permutations).** Prediction stated before the run: P1, a Z3 acts freely on the 12 icosahedron vertices; P2, N_A5(Z3) = S3 acts freely too. Result: Z3 orbits [3,3,3,3]; N_A5(Z3) has order 6, is non-abelian, orbits [6,6], all stabilisers trivial. So 12 = 4 x 3 = 2 x 6, with S3 acting freely on the vertices. **Honest reading: this does not explain the 12.** 3 | 12 is forced by any free Z3, and 12 is already forced by Riemann-Hurwitz (genus 4, degree 3: 2*4-2 = 3(-2)+12, Lean-proved) and by the minimal A5-orbit of size 12 (`min_orbit_twelve` in the corpus). RGB gives the 12 vertices the structure of 4 colour triples, and note this S3 (inside A5, acting on vertices) is a different S3 from the Klein-axis S3 of section 10 (which needs odd S5). "Missing 12" interpreted as the 12 branch points; if the owner meant another twelve (e.g. gauge bosons, 12 fermions), that is untested and untouched. Nothing wired.

## 12. The 12 in m_p = 2(m_mu F_Bor - 6 m_e), and the other colour sectors

Coordinator context: the "missing 12" is the -12 m_e term, which the corpus lists as 2|S3|, 4 F_e(1), or the Borromean crossing count, with fitted value 11.99955.

**What is exact (section 11 probe).** The 12 icosahedron vertices carry a free action of S3 = N_A5(Z3) with 2 regular orbits (12 = 2 x |S3| = 2 x 6) and of Z3 with 4 orbits (12 = 4 x 3). Taking F_e(1) = 3 (as the corpus reading 4 F_e(1) = 12 implies; not re-derived here), two of the three corpus readings, 2|S3| and 4 F_e(1), are **orbit decompositions of the same free action**. So they are not independent coincidences of 12 with different groups; they are two ways of cutting one set.

**What it does not do.** (i) It does not **select** between the readings: both are orbit counts of one action. (ii) It cannot explain the fit value 11.99955 (relative offset 3.75e-5 from the integer 12): an integer vertex count has no such correction. (iii) It gives no mechanism taking the vertices of the Bring branch locus to units of m_e: that identification is a reading. (iv) 12 is already forced on the geometric side by Riemann-Hurwitz (Lean-proved) and the minimal A5-orbit.

**Z3 grading and q = t^3 (exact, trivial).** Under q = t^3, every power q^k has t-degree 0 mod 3, so Z3 triality charge is invisible to the q-integers and Hecke eigenvalues: the q-dependent sector lies in the neutral (R+G+B = 0) grade. That is consistent with the owner's picture and also means the grading cannot by itself produce a q-dependent splitting.

**Other sectors (mixed pair channels, weak parameter N30): not tested.** The corpus has no explicit definition of the S3 action on those channels, so there is no object to test. Needed: a definition of how a channel label transforms under (R,G,B) permutations. Nothing wired. Mass thread (cmsg_011bkBLBMGfXd4kzKFRJBWKu1Eb7vM4Mda8r1eUSMnHCxQ) informed.

## 13. Defining the S3 action on the colour sector and testing it (preregistered)

**Definition.** Colour space C^3 with basis R, G, B; braid generators = Jimbo R-matrix of U_t(sl3) on the fundamental (3 strands, 27-dim); S3 = the permutation matrices P_pi applied to every strand (relabelling R,G,B, the Weyl group of A2); neutral sector = weight (1,1,1), the 6 orderings of R,G,B. Predictions P1-P3 are in the probe docstring `rgb_colour_rmatrix_s3_probe.py`, written before the run. Exact Fractions, t = 1, 3/2, 2. Scope (a): colour sector only; the weak sector and the N30 pair channels are **not** included.

**Results (all three predictions confirmed).**
- P1: weight (triality, R+G+B neutrality) is conserved by every braid generator at every t; the braid relation holds. So the neutral grading is **exact**.
- P2: relabelling by S3 commutes with the braid generators on the neutral sector at t = 1 (0 of 12 commutators nonzero) and **fails** for t != 1 (10 of 12 nonzero; the other 2 are the identity permutation). So the S3 is a symmetry of the colour braiding only at t = 1; its breaking is proportional to t - 1/t (Hirzebruch-style: the term (t - t^-1) in the R-matrix).
- P3: the t-singlet in the neutral sector is unique (dimension 1). At t = 1 it is (-1,1,1,-1,-1,1), the sign representation: all 6 relabellings map it to +/- itself. At t = 3/2 and t = 2 only the identity does: the t-singlet is not an S3-eigenvector, e.g. (-27/8, 9/4, 9/4, -3/2, -3/2, 1) at t = 3/2.

**Reading.** The RGB picture survives as an invariant (neutral weight, exact) and as a symmetry only classically (t = 1). With the corpus colour parameter t = q^(1/3) (so q = t^3), t is near 1 but not 1 (numerical illustration only, not used in any proof: t - 1/t is about 0.07 at q = 1.10998), so the S3 breaking is small but nonzero. This answers the extension question for the **colour** sector only: it reaches it as a grading, not as a symmetry. The "N30 coincidence of the two mixed pair channels" needs the weak R-matrix and the corpus pair-channel definition, which this probe does not contain, so it remains untested. Nothing wired.

## 14. Weak sector, combined (triality, T3) grading and the mixed pair channels (preregistered)

Probe `computations/probes/rgb_weak_pair_channels_probe.py`; predictions P1-P3 in its docstring, written before the run. Construction (mine, not the corpus definition of "pair channel"): quark strand = C^3 (colour, U_t(sl3)) x C^2 (weak, U_s(sl2)); two-strand generator on the 36-dim space = R_colour (x) R_weak. Exact Fractions.

- **P1 confirmed:** the combined generator conserves (colour weight, T3) exactly, at t = s = 3/2 and at t = 3/2, s = 2. So the combined RGB (triality) x T3 grading is exact in the weak sector as well.
- **P2 confirmed (s != t):** eigenvalues ts, -t/s, -s/t, 1/(ts) with multiplicities 18, 6, 9, 3 (colour sym 6 / anti 3 times weak sym 3 / anti 1); total 36.
- **P3 confirmed:** the two *mixed* channels (colour sym x weak anti: -t/s; colour anti x weak sym: -s/t) have equal eigenvalue iff s = t. That is the N30 coincidence, and it is an exact identity of this construction. But their multiplicities are **6 and 9**, never equal, so no symmetry exchanges them. At s = t they merge into a single 15-dimensional eigenspace (observed nullity 15 = 6 + 9), i.e. the coincidence is a **degeneracy of eigenvalues**, not a symmetry between the channels.

**Reading.** If "weak also uses t^3" means s = t, the mixed channels become eigenvalue-degenerate, which is the corpus remark; the RGB picture does not turn that degeneracy into an S3 (or colour-weak) symmetry, since the channel dimensions 6 and 9 differ. The grading extends to the weak sector; the symmetry does not. The match of this construction to the corpus N30 definition is not verified. Nothing wired.

## 15. Literature check against the ingested sources (2026-12-06)

Source-verified (Orlik–Wagreich 1971 Thm 2.5.1, §3.4, Thm 3.6.1; Milnor 1975; Ueda Table; Ebeling 2016 Table 1; Saito 1998 table):

- E8 (x²+y³+z⁵): central −2, arms [2],[2,2],[2,2,2,2], e = −1/30 (calibration of the convention).
- W12 (x²+y⁴+z⁵, weights (10,5,4;20)): orbit orders (2,5,5), β = (1,1,1), b = 1, e = −1/10, central curve −1, arms [2],[5],[5]. The two 5-arms are exchanged by x → −x and are isomorphic. They are not dual to each other. Each is HJ-dual to the 5-arm of E8. |H1| = 5.
- Strange duality (Ueda, Ebeling Table 1): W12 has Dolgachev (2,5,5) and Gabrielov (2,5,5) and is self-dual. E13 has Dolgachev (2,4,5), Gabrielov (2,3,8), and its dual is Z11. Saito's table gives W12 255/255 and Z11 238/245.

Scope: these are classification facts about singularities. Nothing here supplies a U(1), identifies colour tubes with arms, or explains the 12. Bibliographic entries for the 11 uploaded works were added as light ingest (several journal details marked UNVERIFIED); no PDFs enter public qou.

## 16. Projective tanh / arctan chart (owner direction 2026-12-06 21:46Z)

Literature/corpus first: the corpus already records the hyperbolic law `(o+o')/(1+oo')` and `(1+o)/(1-o) = q²` ([`2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md`](2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md) P1, P2). The circular law `(t+t')/(1-tt')` is the arctan analogue by tan(iu) = i tanh u; I did not look for a source for a "quantum arctan".

Result (Lean, core-only, `QOU/BringsSurface/TanhChartGroupLaw.lean`, standard axioms): on the projective chart (a,b) the two laws are one formula `(ab'+a'b, bb'+ε·aa')`, i.e. multiplication in Z[x]/(x²−ε).
- Commutative, associative, identity o = 0, norm b²−εa² multiplicative, for ε = ±1.
- Hyperbolic (tanh, ε = +1): the boundary points o = ±1 have norm 0. The law is absorbing there, (1,1)·(a,b) = (a+b)(1,1), and (o=+1)·(o=−1) = 0/0. So at "infinity" (q → 0 or ∞) the group law degenerates.
- Circular (arctan, ε = −1): the norm vanishes only at (0,0). The point at infinity (1,0), θ = π/2, is an invertible group element. No degeneration.

Reading (not proved): the passage SU(2) → Bring by e^{iθ} → real hyperbolic chart is the change Z[x]/(x²+1) → Z[x]/(x²−1). The first is a division-type algebra on the real chart, the second has zero divisors at the boundary. That matches the owner's "group law vanishes at the infinities" as an algebra change, not a lost law. Whether the Bring surface sits at the boundary is NOT shown; no Conditional class stated, because any such class would restate the reading. Nothing wired.

## 17. Spectral neutrality in the tanh/arctan chart; literature on split-complex and q-tangent

Literature (search only, pages NOT read): split-complex (hyperbolic) numbers and rapidity addition, standard references (Wikipedia "Split-complex number", "Rapidity"; Oregon State GELG notes); q-tangent: Gessel-type continued fraction for a q-tangent (arXiv math/0008180, 0805.1549), q-trigonometric functions (arXiv 1006.5652). None checked for a q-deformed addition law with a group structure; the q-tangent papers concern continued fractions/generating functions. So "quantum arctan with a group law" is unsourced here.

Result (Lean, core-only, `SpectralNeutralityTanhChart.lean`): three spectral coordinates with additive sum zero (RGB neutrality) are, in the chart, the single cubic `E = a1b2b3 + a2b1b3 + a3b1b2 + ε a1a2a3 = 0`; in o-terms (tanh) `o_R+o_G+o_B+o_Ro_Go_B = 0`. E is the first component of the iterated chart product, and is S3-symmetric under permuting colours.
- Hyperbolic chart: if one colour is at the boundary o = +1 then (1+o_G)(1+o_B) = 0, so another is at o = −1, and then the third is free: the neutral surface contains lines (1,−1,t). The group law degenerating at infinity is exactly the neutral surface acquiring boundary lines.
- Circular chart: with one colour at infinity (θ = π/2) neutrality is t_q t_r = 1, a real relation between the other two; no forced boundary.

Not shown: that the colour tubes or the Bring surface carry these spectral coordinates; the cubic surface is not identified with the corpus colour cubic. No derivation gap is closed; no number moves.

## 18. Corpus colour cubic against the RGB-neutral cubic; sources actually read

Sources read this time (fetched text; the Wikipedia fetch had its formulas stripped, so only prose is relied on): split-complex numbers (Wikipedia): j² = +1, norm x² − y² multiplicative, invertible iff norm ≠ 0, null elements x ± jx are zero divisors, exp(jθ) boosts add rapidities, and multiplication by a versor preserves the null cone. The tanh velocity-addition formula is NOT stated in the fetched text. q-tangent (arXiv math/0008180, Prodinger conjecture): tan_q = sin_q/cos_q with q-factorial series; no addition formula or group law is stated. So a q-deformed tanh with a group law remains unsourced.

Test (probe `computations/probes/colour_cubic_neutrality_probe.py`, exact sympy): the corpus colour cubic X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1) (its roots as three colour coordinates).
- It is irreducible over Q[z,X]; its discriminant −16z⁶−24z⁵−35z⁴−50z³−35z²−24z−16 is not a square, so the z-monodromy of the three roots contains transpositions, consistent with S3 on three colours (a Galois-group claim only partly checked here: I did not compute the full group).
- Prediction stated before running: neutrality holds only at isolated z. Result: tanh-chart neutrality `sum + product = −(z+1)(z²+2)`, zero only at z = −1, ±i√2. Product of roots = −1 only at z = 0, ω, ω² (ω a primitive cube root of unity); sign convention matters (product +1 is a different, uglier cubic in z).
- So the colour cubic's roots are NOT RGB-neutral spectral coordinates generically. The coincidence at z ∈ {0, ω, ω²} is isolated and unexplained.

Conclusion (scope (a)): no match between the corpus colour cubic and the neutral cubic; the colour tubes/Bring surface carrying these coordinates stays an untested reading and is stated as no Conditional class.

## 19. Other representations and channels (`ChartNeutralityOtherReps.lean`, core-only)

Proved for both charts (ε = ±1): the SU(2) doublet pair (weights ±u) and the adjoint triplet {+u, 0, −u} are neutral; the SU(4) fundamental (n = 4) has first component E4 = e1+e3 (odd elementary part, cleared) and the neutrality is S4-symmetric (adjacent transpositions); in the hyperbolic chart a boundary pair (o = +1, o = −1) sends any further product to (0,0), so for every n ≥ 2 the neutral locus contains the boundary strata, while the circular pair has norm b²+a² and never collapses.

Reading, with its honest limits:
- The corpus mixed pair channels, eigenvalues −t/s and −s/t, have product 1, so they form a neutral doublet pair. This is expected for any 2-dim block of determinant 1 and carries no information about the S3 or 6/9 multiplicity finding of section 14.
- For a self-conjugate set of weights (SU(2) adjoint, V ⊕ V* of the SU(5) candidate) neutrality of the total is automatic because the set is closed under negation. It then selects nothing; only a chosen subset (a triple, or SU(n) fundamental with det = 1) gives a non-trivial cubic/quartic constraint.
- Flavour/isospin and "characters" are not tested: no corpus map from flavour labels to spectral coordinates was found, so any such test would be a definition I make, not a corpus match.
No Conditional class stated; nothing wired.

## 20. One-sided ideals, Cartan subalgebras of M_2 and the shadow on the chart (`ChartCartanOneSidedIdeals.lean`)

Sources read: Wikipedia "Ideal (ring theory)" (left/right/two-sided ideals; matrix rings over a skew field are simple; the example that matrices with a zero column form a left ideal that is not a right ideal) and "Artin–Wedderburn theorem" (semisimple ring = product of matrix rings over division rings, factors unique). The fetched pages did not state the minimal-left-ideal classification of M_n(D) or any Spec of a non-commutative ring, so those are used below only as standard linear algebra, not as quoted results.

Proved in Lean (core-only, standard axioms): (i) the split chart algebra Z[x]/(x²−1) embeds multiplicatively as the diagonal matrices diag(b+a, b−a) in M_2, its two characters b+a and b−a are multiplicative, and the circular chart algebra embeds as the rotation matrices; (ii) the second-column-zero matrices form a left ideal of M_2 that is not a right ideal, inside a ring (M_2) with no nontrivial two-sided ideals.

Reading (not proved here): a left ideal {A : Av = 0} is determined by the line spanned by v, so one-sided ideals of M_2 are indexed by points of P¹ (left) and the dual P¹ (right); a Cartan subalgebra is an unordered pair of points. Split chart = a real pair of points (the boundary o = ±1), circular chart = a conjugate pair. In the 2-dim block of H_3(q) ≅ C ⊕ C ⊕ M_2(C) the same picture applies. This matches the owner's earlier "projective / dual space" remark and the six antipodal axes of the icosahedron (six Cartan subalgebras) but I did not test the A5 side.

The commutative chart algebra has left = right ideals; the asymmetry lives only in the M_2 that contains it. No Conditional class stated; nothing wired.

## 21. The 2-dimensional block of H_3(q) and the six icosahedral axes (scope (a), exact)

Probe: `computations/probes/hecke2_a5_cartan_axes_probe.py` (exact sympy, run this session, all lines printed True or exact values).

**Literature first.** The 2-dim block of H_3(q) is the partition (2,1) representation; its two Hecke generators have rank-1 sigma-plus projectors, and the braid relation fixes the angle between them (Hoefsmit/Wenzl form; the corpus already uses cos^2 = 1/[2]^2, cf. section 8 of this audit and the Jones-Wenzl material). I did not find a source relating the eigenlines of this block to the icosahedral axes, so the comparison below is new bookkeeping, not a citation.

**Result 1 (exact).** In the 2-dim block, sigma_i = q P_i^+ - q^-1 P_i^-, with P_1^+ = diag(1,0) and P_2^+ the projector on (c,s), c = 1/[2]_q. The Hecke relation holds identically, and the braid relation checks exactly. The four eigenlines (two per generator) are four points of P^1, and their cross-ratio is -tan^2(phi) = -([2]_q^2 - 1) = -[3]_q. So the only invariant of the picture is [3]_q.

**Result 2 (exact).** The 12 icosahedron vertices give 6 antipodal axes. Every pair of axes has cos(theta) = +-1/sqrt5. An antipodal pair of points of the sphere is the Cartan subalgebra of SU(2) about that axis; the cross-ratio of two such pairs is -tan^2(theta/2), which takes exactly two values: -phi^-2 = -(3-sqrt5)/2 and -phi^2 = -(3+sqrt5)/2.

**Result 3 (matching condition, exact).** The two pictures agree iff [3]_q = phi^2 or phi^-2, i.e. [2]_q^2 = (5+-sqrt5)/2, i.e. q^2 is a primitive 10th root of unity (q = e^{i pi/10} gives [3] = phi^2, q = e^{3 i pi/10} gives [3] = phi^-2).

**Negatives and scope.**
- At the real physical q0 about 1.11 the block has [3] about 3.04, which equals neither value. The match holds only at a root of unity, so it does not connect the real-q Hecke block to A5 at the pin.
- The matching is a coincidence-of-invariant statement. I chose q to make the cross-ratios agree; that is selection, not derivation, and it is not evidence for anything. No class is stated and nothing is wired.
- Both pictures are the same kind of object (a pair of points of P^1 per Cartan), but they sit on different real forms: for real q the sigma eigenvalues q, -q^-1 are real (boost, split chart); the SU(2) axis Cartan is a rotation (circular chart). Same axis, different real form is the tanh versus arctan statement of section 16, restated here; it is not a new theorem.

**Where the one-sided binding and weak-vertex factors sit (exact identities, all checked).** With o = tanh(ln q):
- (1+o)/(1-o) = q^2, and the two characters of the chart element (o,1) are 1+o and 1-o (section 20).
- (1+o)^-2 = (1-o^2)^-1 q^-2 and (1-o)^-2 = (1-o^2)^-1 q^2. So the one-sided weak-vertex factor (1+o)^-2 is the symmetric norm factor (1-o^2)^-1 times q^-2, and the other one-sided choice is the same with q^+2.
- The bar involution q -> 1/q sends o -> -o and swaps the two characters.

Reading (not proved): a one-sided factor is a power of one character, that is a projection onto one of the two points (one one-sided ideal), whereas the norm is the two-sided object. This restates, in chart language, that the one-sided factor is bar-odd times a bar-even norm; it does not explain why the exponent is 2, and it selects neither choice. The exponent and the side remain the open items of the weak-vertex thread.

**Not tested.** The A5 element action on the six Cartans (A5 permutes the 6 axes as PSL2(F5) acts on P^1(F5)); the 3-dim and 4-dim blocks; whether any natural map sends the six axes to the six one-sided ideals of H_3(q). No source found for such a map.

## 22. Trying to prove the section 20 reading (core-only Lean, Int, sorry-free)

File: `folio/quantum-observable-universe/lean/QOU/BringsSurface/IdealsPointsCartan.lean` (lean-direct exit 0; `#print axioms` shows only propext, Classical.choice, Quot.sound). Matrices and vectors are over Int, because core Lean has no field; that is a real limit, stated below.

**Proved.**
1. For every v, L_v = {A : A v = 0} is a left ideal (`Lv_left_ideal`), and for v nonzero it is not a right ideal (`Lv_not_right_ideal`, witness depends on v).
2. L_v and L_w contain each other iff cross(v,w) = 0 (`Lv_eq_of_cross`, `cross_of_Lv_imp`). So these ideals are indexed by points of the projective line, not by vectors.
3. Duality: transposition swaps column annihilators (left ideals) and row annihilators (right ideals) (`tr_swaps`, `tr_mm`).
4. Two matrices sharing the same two independent eigenvectors commute (`commute_of_common_eigs`). So the set of matrices with eigenlines v, w is a commutative algebra fixed by the pair {v,w}.
5. Spectral shadow of a one-sided ideal: if A v = l v then A is in L_v iff the eigenvalue l (the character at v) is zero (`Lv_iff_char_zero`). On the Cartan of the pair {v,w}, L_v cuts out exactly the kernel of the character at v. In the split chart of section 16 that kernel is the line (a,-a) of boundary zero divisors, which absorbs the product with anything (section 16, `boundary_absorbs`).
6. Real pair (1,0),(0,1) forces the diagonal algebra (`real_pair_diagonal`, split chart, eps = +1). A conjugate eigenvector (1,i) with eigenvalue lr + i li forces A = [[lr, li],[-li, lr]] (`conj_pair_rotation`; honest note: this is the componentwise unpacking of the eigen equation, short but it is the whole content; eps = -1, circular chart).

**Stays a reading, and what blocks it.**
- "Every left ideal of M_2 is some L_v": needs a field and the structure of left ideals as subspaces of the column space. Not available in core over Int; with Mathlib it is the standard statement, but I did not run it here. Also fails over Int itself (ideals of M_2(Z) are more varied).
- "Every Cartan subalgebra is a pair of points": same blocker, plus the diagonalisability hypothesis; over a non-closed field a Cartan can be a field extension (the circular case), which is exactly the conjugate pair that has no eigenvectors over the base field. Item 6 treats this only by working with the eigenvector over the extension explicitly.
- "Real versus conjugate pair is the tanh versus arctan chart" as a theorem about a Galois action on the pair: not proved. Only the two model cases in item 6 are.
- Nothing here says the Bring surface, colour tubes or the weak vertex sit in this algebra. That is the next test.

**Where left and right differ, bigger algebras (the owner's "look in the bigger matrix algebra").**
- M_2: a point of P^1 gives a left ideal L_v; a point of the dual P^1 gives a right ideal. They are different objects exchanged by transpose (item 3). A Cartan D_{v,w} meets L_v in the kernel of one character, so the shadow of a one-sided ideal on the spectral side is one boundary point, not the symmetric norm.
- H_3(q) block: the algebra is M_2 over Q(q), generated by sigma_1 (eigenpoints v1,w1) and sigma_2 (v2,w2). Four points, cross-ratio -[3]_q (section 21). Each sigma_i lies in its Cartan, so left ideals L_{v1}, L_{w1}, L_{v2}, L_{w2} are four one-sided shadows, and the algebra generated by the two Cartans is the whole of M_2 (irreducible block), so no two-sided ideal survives. The asymmetry lives in which of the four points a vertex projects onto.
- A5 side: the six axes are six Cartans of the compact form; each axis is an antipodal pair, so a conjugate pair (circular) and the real-pair version needs the analytic continuation of section 16. The full algebra on the A5 side is the group algebra of the binary icosahedral group acting on C^2; I did not decompose it here, so I make no statement about its one-sided ideals beyond the 2-dim block.
- Bring-side algebra: not tested. I have no algebra on the Bring side to put in the ring, only the curve and its 12 branch points, so there is nothing to compute left versus right in. This is a stated gap, not a negative.

## 23. Generic commutative ring R (the owner's request: missing infrastructure, divided powers, generic R)

I read "Odd missing infrastructure to mathlib" as "add missing infrastructure to mathlib" (a speech-to-text slip). If that is wrong, the Lean below is still what I did.

File: `folio/quantum-observable-universe/lean/QOU/BringsSurface/IdealsPointsCommRing.lean`. lean-direct exit 0, axioms propext/Classical.choice/Quot.sound only. It uses core's `Lean.Grind.CommRing`, because Mathlib is not available in this container; it is therefore a statement over a generic commutative ring, not yet a Mathlib `CommRing` file.

**Generalized and proved over any commutative ring R (no field, no domain, no division):**
- Left ideal L_v = {A : A v = 0}.
- Not a right ideal, for v unimodular (a v1 + b v2 = 1) and R nontrivial (1 ≠ 0). The nontriviality hypothesis is needed: in the zero ring every statement is vacuous. The witness uses the unimodularity data a, b.
- Unimodular v, w with cross(v,w) = 0 give L_v ⊆ L_w, via w = λ v with λ = a w1 + b w2. No cancellation is needed, which is why this survives over rings with zero divisors. The converse (L_v ⊆ L_w implies cross = 0) holds over any R.
- One-sided shadow: for unimodular v with A v = l v, A is in L_v iff l = 0. No domain needed.
- Matrices sharing eigenvectors v, w commute when cross(v,w) is a unit (needs a unit, not just nonzero).

**What changes versus the integer file.** Over Z I used "nonzero" for v and "cross ≠ 0" for independence; over a general R the right notions are unimodular and cross a unit. Those are stronger hypotheses, and with them the statements are cleaner, not weaker. What is lost: with cross a non-unit zero divisor, the commutation claim is not proved and I did not look for a counterexample.

**Divided powers: where they would enter, and the honest negative.** None of the statements above has a factorial or a division, so divided powers are not needed for them. They would enter for the one-parameter groups exp(t x) with x² = ε in the chart algebra (cosh, sinh or cos, sin), whose coefficients t^n/n! are not defined over Z or in positive characteristic. A divided-power form would use γ_n(t) in a divided-power ideal. I did not write that, and I did not check that Mathlib's divided-power files cover it.

**Literature.** Projective line over a commutative ring as unimodular vectors up to units: standard (Lam, Serre's problem; Knus), cited from memory, not re-read. Divided powers: Roby, Berthelot-Ogus; I believe Mathlib has `DividedPowers` and `DividedPowerAlgebra`, but I did not open the current Mathlib source, so treat that as unverified.

**Mathlib fork or corpus.** Keep it in the corpus for now. The file cannot be compiled against Mathlib here, so a fork PR would be unchecked. Porting it takes two steps: swap `Lean.Grind.CommRing` for Mathlib `CommRing` and replace the tuple matrices by `Matrix (Fin 2) (Fin 2) R`; I did not try it. A fork PR is an owner call.

**Still not proved:** every left ideal of M_2(R) is some L_v (false over general R); every Cartan is a pair of points; the real versus conjugate dichotomy as a Galois statement.

## 24. Bar-swap table for the handed vertices (probe `vertex_bar_swap_table_probe.py`, exact, scope (a))

Literature first: the corpus already holds the weak-vertex and vertex-average work (`2026-11-15-one-sided-weak-vertex.md`, `2026-11-15-weak-vertex-left-projector.md`, `2026-12-06-vertex-average-strong-em-and-consumers.md`, Lean `OneHandedVertexRate`, `OneSidedVertexNormalisation`). I add only the bar-swap bookkeeping; I did not re-derive any vertex.

Exact identities (all True in the probe), with o = tanh ln q, W = (1+o)^-1 per doublet line:
- bar(1+o) = 1-o; W · bar(W) = (1-o^2)^-1; W / bar(W) = q^-2.
- Gibbs weights p+ = q/[2] = (1+o)/2 and p- = q^-1/[2] are swapped by bar, p+ + p- = 1, p+/p- = q^2.

| vertex (corpus source) | one-sided factor? | bar partner | symmetry can fix | cannot fix |
|---|---|---|---|---|
| weak charged current (PR 12419, factor (1+o)^-k, k = 2 as doublet-line count) | yes | (1-o)^-k, ratio q^-2k | the product W·bar(W) = norm^-k and the ratio q^-2k | which side, and k |
| EM tree prefactor q (Form B/C; audit E2, B2) | yes, already carries p+ once | q^-1 (weight p-) | the pair {p+, p-} | why the tree takes p+; the audit already flags that the weak cell must add the factor where the EM tree already has it |
| strong vertex V = σ0σ1⁻¹, Borromean V^3 | no, writhe 0, factor exactly 1 (corpus S1) | itself | — | — (this is the pure bar-fixed vertex in the corpus) |
| electron word (writhe 3), Hopf (writhe 2) | yes, factor 1/(1+tanh(w ln q)) (corpus S2) | the mirror word | the pair only | side |
| Coulomb edge, mixed pair channels (N30), n-p strong unit | not tested | — | — | I did not read their definitions; term-origin thread has not replied with the table row |

Direction test (exact, symbolic): the norm 1-o^2 = 4q²/(q²+1)² is below 1 for every q ≠ 1, since 1 - norm = o². So the bar-even content of a handed factor, norm^-k, is above 1 and cannot lower a quantity. The weak cell needs a factor below 1 (corpus: (1+o)^-2 about 0.8205 at the proton pin). At q0 the even candidates are 1.0109 (norm^-1) and 1.0054 (norm^-1/2), wrong direction. So the needed correction lives in the bar-odd part q^-2k, which no symmetry fixes: a symmetry that swaps the two sides can only constrain the sum of the two sides. This is a scope-(a) negative for the idea that the swap symmetry itself supplies the factor.

## 25. Chiral operators: projectors, one-sided ideals, and the two involutions (Lean, generic commutative ring)

File `ChiralProjectorsMirror.lean` (core Lean, `Lean.Grind.CommRing`, lean-direct exit 0, standard axioms only). Corpus read first: `weak-vertex-left-projector.md` (the weak insertion W - σ equals -(q - q⁻¹)·P_L exactly; left line = eigenline with |eigenvalue| > 1, owner ruling 2026-11-15), the chirality-markers findings (mirror = antiparticle) and the chiral-holonomy findings (handed holonomy odd under σ ↦ σ⁻¹, block scalars q ↦ q⁻¹).

Proved, with e = diag(1,0), f = 1 - e, σ(q,qi) = q e - qi f, q·qi = 1:
1. e, f are orthogonal idempotents with e + f = 1. Every A splits as A e + A f (columns) and e A + f A (rows).
2. M e (second column zero) is a left ideal; e M (second row zero) is a right ideal; they are different sets. So the left and right chiral ideals of the two projectors are the one-sided ideals of section 22 with v = a basis line.
3. Hecke relation σ² = (q - qi)σ + 1.
4. σ(q,qi)·σ(qi,q) = 1: the bar involution q ↔ 1/q is the mirror σ ↦ σ⁻¹. It leaves e and f fixed; it does not exchange the projectors.
5. The involution q ↦ -qi (with qi ↦ -q) is what exchanges the roles of e and f: σ(-qi,-q) = q f - qi e.

**Answers to the owner's questions.**
- Are the one-sided ideals the chiral projectors? The ideals M e and e M are generated by the projectors, yes (items 1, 2). Which projector is physically left needs the order rule |eigenvalue| > 1 from the corpus ruling; I did not prove that, since core Lean has no ordered field here.
- Does the weak vertex act through a chiral operator? The corpus Lean already shows W - σ = -(q - q⁻¹)P_L at one crossing; I did not redo it. The same file reports an exact negative at the knot level (T(3,5) has a nonzero right-line part, -9.33 % at q0), so "weak vertex is the left projector" holds for one crossing, not for the weak knot.
- Does q → 1/q swap chirality? Not the projectors (item 4). It is the mirror, which moves the left line from e to f only through the modulus rule (|q| > 1 versus < 1). The pure projector swap is q → -1/q (item 5). This is a sharper statement than "bar swaps chirality", and the two should not be conflated.

Conditional, nothing wired. Not tested: higher blocks, the 3-dim and 4-dim irreps, chirality-odd versus even vertex operators beyond the single crossing.

## 26. Corpus check on "1 ≠ 0" and the missing infrastructure (owner prompt 22:19Z)

The corpus already has `folio/quantum-observable-universe/lean/MathlibExt/MatrixSemisimple.lean` (Mathlib-based, bean `qou-5mrn`): over a division ring K, `exists_smul_eq` (any nonzero vector reaches any vector under the matrix action), `instIsSimpleModule_vec` (the column module n → K is a simple Matrix n n K-module), `columnsEquiv` (the regular module is the sum of its columns) and `IsSemisimpleRing (Matrix n n K)`. The simplicity proof's `exists_pair_ne` step is exactly `one_ne_zero`, which holds because a division ring is nontrivial. So the `1 ≠ 0` hypothesis in my `IdealsPointsCommRing.lean` (`Lv_not_right_ideal`) is discharged for any field or division ring by the existing corpus; it remains a real hypothesis only for general commutative R.

What this does and does not close of the section 22 list: it supplies the Mathlib-level simplicity and semisimplicity of M_n(K), which is the infrastructure I said was missing for "M_2 is simple" and for decomposing by columns (the chiral e, f split of section 25 is the n = 2 case). It does not state that every left ideal of M_n(K) is a column-annihilator L_v indexed by a point of P^{n-1}; that classification is not in that file. I read the file's header and the proof of `exists_pair_ne`; I did not compile it here (no Mathlib in this container). If the owner meant a different "one not equal to zero" (for example a different lemma in the chart, such as the norm or 1 + o not vanishing), please say which.

## 27. Chart algebra over a generic ring; the other vertices (Coulomb cell, one-cell edge share, n-p unit)

**Chart algebra, generic commutative ring** (`ChartAlgebraCommRing.lean`, core Lean, lean-direct exit 0, standard axioms): R[x]/(x² − ε) with ε any element of R. Proved: commutative, associative, unit, distributive; the norm b² − εa² is multiplicative; conjugation is an automorphism with x·x̄ = N; the unit group contains every element with unit norm; the companion embedding (a,b) ↦ [[b, εa],[a, b]] is a ring homomorphism with determinant N; and when ε = s², the characters b ± sa are ring homomorphisms whose product is N, each kernel is an ideal, and ker(b+sa)·ker(b−sa) = 0 (absorbing boundary). So the section 16 and 20 facts hold over any commutative ring, with no division and no order. Not done: exp(t·x) (needs divided powers of t); the converse "unit implies unit norm" (needs more than the generic-ring hypotheses I used).

**Other vertices, exact bar-swap (probe `vertex_bar_swap_table_probe.py`, scope (a)).**
- **Coulomb cell (V = σᵢσᵢ₊₁⁻¹):** the Gram trace s² + s⁻² = q⁴ + q⁻⁴ − h² is bar-even, so the composite norm ‖V‖ is mirror-invariant: no handed factor. The path length q² is not bar-even as a formula; the corpus rule per letter (‖σ‖ = ‖σ⁻¹‖ = q) uses the modulus, i.e. it picks the larger side, the same side choice as the left-line ruling. So the Coulomb cell is a bar-even quantity expressed through a one-sided choice, and the extra choice flagged in that audit (path length versus norm of the composite) is exactly the choice between a bar-even-by-modulus object and a bar-even-by-Gram object. No symmetry decides it.
- **One-cell edge share:** z_D = q·p+ exactly, bar(z_D) = q⁻¹ p−, ratio q⁴, and z_D(q = 1) = 1/2. The rule "z_D at one cell, 1/2 at two or more cells" is therefore a handed value at the lone edge and the bar-fixed (uniform) value in the bulk. A symmetry can say which is which; it cannot say where the switch sits (the audit already shows it is not derivable).
- **n-p strong unit (flavour C1 reading, `2026-12-04-flavour-c1-labelled-trace.md`):** the proton sector carries pivot weight q⁺¹ and the neutron q⁻¹; the Weyl reflection u ↔ d sends weight m to −m, which on the Cartan acts as q ↔ 1/q. If the two sector traces were equal, ε_n − ε_p = −(q − q⁻¹)·t exactly, bar-odd and proportional to h. Conditional: the equality of the two sector traces is not proved here (the corpus keeps tr_{W_p} and tr_{W_n} separate). It is the only place where a symmetry gives a definite form (odd, ∝ h) rather than just a pair; it fixes the shape, not the coefficient t.
- **N30 mixed pair channels:** I found only the flavour-blindness note (same word V³ for p and n; N30 as written cannot see weight vectors). I did not find the pair-channel definitions the owner's memory refers to, so not tested.

Verdict for the owner's question "does the symmetry constrain the asymmetric terms": **open, with one lead**. The p ↔ n asymmetry is the bar-odd sector difference, which forces the form −h·t if the sector traces agree. Everything else (weak side and exponent, share switch point, Coulomb path-length choice) is not fixed by the swap. Nothing is wired; all Conditional.

## 28. "Try": the n-p unit lead, checked against the corpus (it is already there)

Literature first, and it changed the answer: the corpus already holds the lead I called Conditional in section 27. `FlavourWeightSplitPivotalSkewHowe.lean` proves the pivotal weights (q on the three uud states, q⁻¹ on the three udd states), `pivotal_proton_minus_neutron_eq_neg_epsFlavourV3`, and the bar-oddness `fV3_bar_odd`; `2026-12-04-flavour-c1-labelled-trace.md` states `tr_{W_p}(V³) = tr_{W_n}(V³) = −P(q)/q⁶` and `ε_n − ε_p = fV3`.

1. **Sector traces agree: yes, already proved in the corpus.** Reason (Schur-Weyl, my reading of why): V^⊗3 = V_{3/2}⊗(3) ⊕ V_{1/2}⊗(2,1), so the weight +1/2 and −1/2 spaces are both (3) ⊕ (2,1) as H_3-modules, hence every word in H_3 has the same trace on both. I did not re-prove this in Lean; the corpus lemma is the proof of record.
2. **Coefficient: fixed, no free parameter.** Independent exact check (sympy): with V = σ0σ1⁻¹ having trivial character (1) and the (2,1) block having det 1 and trace T = −(1+h²), tr_W(V³) = 1 + T³ − 3T = −(q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1)/q⁶, which is exactly −polyP/q⁶ of the corpus. So ε_n − ε_p = −h · tr_W(V³)/[2]³ = fV3 with no further coefficient.
3. **Data.** At the proton pin |fV3| = 0.0769805346. The needed |ε| (corpus, 0.78233343/4.54503176) is 0.1721293648. Ratio 2.23601155, which is the already-flagged multiplier M = 2.2360116 of `2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md` (5.6e-5 below √5, flagged there as no hit). So nothing new: the same flag, now seen to be the ratio of the needed value to the symmetric-trace value fV3. I did not run a decoy null on it; I did not find the decoy-null definition. Scope (a), nothing wired.

Negative: the symmetry does not produce the factor 2.236; it only forces the form (bar-odd, proportional to h). The sign convention (u carries q) is the corpus's section 5 sign bit.
