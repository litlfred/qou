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

**The Hopf map and a degree-3 fibre cover.** Yes. Z3 ⊂ U(1) acts freely on S³; S³ → S³/Z3 = L(3,1) is a degree-3 covering that wraps each Hopf fibre 3:1 and is the identity on the base S². L(3,1) → S² is a circle bundle of Euler number 3; Z2 gives SO(3) = L(2,1) and Z6 gives L(6,1). **This is a 3 in the fibre direction.** The Bring trigonal map is a 3 in the base direction (three sheets over S²). They are different covers, and the relation (if any) goes through Z3 ⊂ A5 acting on both (R5), not through the Hopf cover. Note also that the Seifert picture is the same family: the link of x²+y³+z⁵ is S³/2I, a circle bundle over S²(2,3,5), and the link of x²+y⁴+z⁵ is a circle bundle over the hyperbolic orbifold (2,4,5), which Bring covers 120:1 (check: 2g−2 = 120·(−2 + ½ + ¾ + ⅘) = 6). Bring/A5 is the sphere with signature (2,5,5), a genuine two-fold branched cover of P¹(2,4,5).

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

## 6. Follow-ups (not started)

1. Check whether monodromy S3 equals the A5-normaliser S3 (R8).
2. Ingest Klein, Brieskorn, Dolgachev into `library/`.
3. Test the E8 exceptional divisor deformation (Arnold adjacency W12 to E8, Brieskorn–Slodowy simultaneous resolution; the Weyl group of A4 is S5).
4. Machine-check the invariant-form uniqueness (R5 caveat).
5. Tie the Z3 sheet-cycling to the three-colour/three-generation structure only if an owner-approved Lean conjecture class exists first (none wired here).
