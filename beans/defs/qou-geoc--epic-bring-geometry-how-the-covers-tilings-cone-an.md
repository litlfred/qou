---
# qou-geoc
$schema: bean/1.0.0
title: 'EPIC: Bring geometry, how the covers, tilings, cone and quantum spheres connect'
status: in-progress
type: epic
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2027-01-01T05:18:00Z
parent: b9cj
targets:
    - 'conj:klein-bring-icosahedral-bridge'
---

litlfred, 2026-12-27: *"Okay, make an epic to nail down all of these geometric connections and coverings and such that we've been discussing. And put it under an appropriate milestone because I think there are a lot of loose threads and we keep losing bits of it. So we also need to do an audit of existing corpus for other bits"*, and later: *"Pursue all options on the geometric"*.

This epic is the one place that lists every connection, its status, the routes that failed and the work that is left. Work already tracked elsewhere is linked, not moved.

**Milestone.** `b9cj`, Open conjectures (formal mathematics). It already holds the other Bring epics (`qou-tpzf`, `qou-vo9t`, `qou-gwte`, `qou-spz0`, `qou-cv7z`), and none of them covers how the spaces connect.

## Connections and their status

| Connection | Status | Only at q = 1? | Work left |
|---|---|---|---|
| Cover: H² and the unit tangent bundle UT(Σ₄) = PSL₂(ℝ)/Γ, Euler number −6 | Remark in the paper; the free S₅ action and the lift with h of infinite order are in Lean (`BringCoverSide`) | yes | qou-eutb, qou-79yj |
| Degree-3 map Bring → ℙ¹ as one ruling of the quadric, branched over 12 icosahedron vertices | Lean (`DegreeThreeFromQuadric`, `IcosahedralBranchedCoversG2`, `BringQuadric`); that the 12 are the icosahedron vertices of the curve was checked numerically | yes | qou-geo2, qou-khmu |
| Tiling on the sphere: 24 pentagon centres split 12 + 12 | Lean (`BringPentagonsFiveCycles`): the pentagons are the 24 five-cycles of S₅, the map is x ↦ x on one half and x ↦ x² on the other, and this matches `BringLiftedTriangulation` | yes | none (qou-geo2) |
| Genus-5 resolvent and genus-13 Galois closure | Lean for the group theory (`BringResolventWeyl`); Riemann existence not formalised | yes | qou-geo4, qou-mdod |
| Cone Σxᵢ² = ε, from Bring at ε = 0 to SL(2,ℂ) ⊃ SU(2) | Lean and by hand (audit 2026-12-04-bring-su2-weyl-deformation-duality; `BringConeTwoIAction`, `BringA4ChevalleySlice`) | yes | qou-geo1, qou-geoo |
| One quaternion algebra over ℚ(√5) behind both sides | By hand; traces in Lean (`BringLengthSpectrum`); Takeuchi cited; icosian Hecke operators at 8 primes match Jac(Bring) ~ E⁴, E = 50.a (computed) | yes | qou-geo1, qou-geo7 |
| Bring at the prime 2: the graph of Frobenius and its transpose, meeting in five points | Explicit equations in Lean, not on main yet; uniformised by the level-√5 icosian group (Boutot–Zink 2022, Thm 1.1, hypotheses checked) | yes | qou-geo5; library intake, qou-geo6 |
| Bring quantized with ħ, keeping all of S₅ | Constructed from cited theorems; no relation between ħ and q | no q in it | qou-geob |
| Podleś sphere as quotient of SU_q(2) | Lean for every unit q (`PodlesStrongGrading`), standard sphere | no | none |
| Square joining Bring's map to the Podleś sphere | Commutes at q = 1. For q ≠ 1 the degree-3 map is not the limit of a flat map onto any Podleś sphere (algebra in Lean, not on main yet; that the limit is Poisson is by hand) | yes | none (qou-geoe) |
| Bring's systole torus and the equatorial Podleś sphere | They share an algebra but not a central value: M + M⁻¹ is 648 + 1050φ for Bring and −2 for the sphere (exact) | no | qou-geoe, for the sentence in `bring-systole-torus-skein.md` |
| Arctan (Cayley) chart | Lean on the U(1) fibre; on Bring it sees the 12 + 12 split as √5 ↦ −√5 (Lean and exact computation, not on main yet) | at q ≠ 1 only on the equator | none (qou-geog) |
| **Smoothing X = {Σxᵢ² = 1, Σxᵢ³ = 0} of Bring's cone: its boundary is UT(Σ₄), it lies in SL(2,ℂ), and X/± is the Clebsch cubic surface without Bring's curve** | By hand, with exact checks. It gives an S₅-map UT(Σ₄) → SU(2), of degree 0. `docs/audits/2026-12-27-bring-cover-meets-sphere.md` | yes | none (qou-geo1) |
| Loop (skein) algebra of Bring's surface, with S₅ acting for every q | Lean for the action, not on main yet; it is not a quantum version of Bring itself. Its level's ħ is tied to q by construction, Bring's own ħ = 1/N is not | no | qou-geot. litlfred ruled that q acts on Bring only in the time step (draft PR 20474) |
| Closed surface with vertices at the 24 pentagon centres | Exact: every side has shear ζ₅ and every diagonal has shear 1; no Laurent-polynomial trace formula at generic q by this route | the values are classical | none (qou-geoh) |
| ε = 5 twist: arctan, tanh and Bring's rulings as one family | impossible for an indeterminate q (Lean); a real q gives √5 only if it is chosen (q = φ), which is excluded; 5 is a square over ℝ; ε = 5 comes from the A₄ discriminant | mixed | none (qou-geoi) |
| Figure-eight knot and Bring's unit tangent bundle: UT(Bring) minus 20 closed geodesics is the S₅-cover of the figure-eight complement | Dehornoy 2024 cited; representation in (−1, φ) in Lean; homology checked exactly; image Δ(2,4,5) by Poincaré's theorem (cited), angles computed | yes | Lean for the image (`/mnt/project-files/bring-primes-2026-12-27/results.md`) |
| Proton's 12 tetrahedra under Bring's 24 pentagons | Computed and by hand; one unexplained choice | yes | qou-geoj |
| ℙ¹ or the Podleś sphere as directions in space | At q = 1, S_p is the sphere of directions and equals SU(2)/U(1) (Lean, on a branch). That Bring's degree-3 map lands on it is a reading | one sharp direction, the Reeb axis | qou-geok |
| Figure-eight braid as a return of the geodesic flow on Bring's unit tangent bundle | the first return of a piece of the section to itself; only even powers return (Lean and by hand) | no | qou-geot |
| Exceptional divisor and Bring | Bring is the divisor of its own cone, and a (3, 3) curve in the divisor ℙ¹ × ℙ¹ of the light cone, whose lines are spheres (classical, checked exactly) | open | qou-geol, qou-y2ko |

## Routes that failed, kept so they are not tried again

| Route | Why it fails | Source |
|---|---|---|
| A₅ or 2I as a quantum subgroup of SU_q(2) at q ≠ ±1 | only U(1) and cyclic groups survive | Podleś 1995, Thm 2.1 |
| A₅ by quantum isometries of the Podleś sphere | the isometry group is SO_μ(3) | Bhowmick–Goswami, arXiv:0810.0658 |
| A module category with the 2I graph at q not a root of unity | the graph's eigenvalues have modulus at most 2 | Etingof–Ostrik, math/0302130, Prop. 3.10 (read) |
| Off-axis rotations as linear maps from q to 1/q | they force q² = 1 | `QuantumPlaneFrobenius.subst_forces` |
| Deforming the (2,4,5) tiles themselves | triangle groups are rigid | `computations/probes/bring_q_geodesics/RESULTS.md` |
| A continuous symmetry of Bring from the Hopf circle | Aut(Bring) = S₅ is finite | audit 2026-12-06-bring-su2-hidden-u1-search |
| A₅ acting on the cone through one-sided unit quaternions | no nontrivial homomorphism exists | `BringConeA5Obstruction` |
| A hyperbolic volume from Bring's own field | ℚ(√5) has no complex place | `pre-archimedean.md` |
| Bring's group commensurable with the figure-eight | different trace fields; the bridge that works is Dehn filling (table above). The CRS character curve has conductor 40, not isogenous to 50.a | `pre-archimedean.md`; `/mnt/project-files/bring-primes-2026-12-27/results.md` |
| z ↦ 1/z on ℙ¹ as an odd element of S₅ | odd elements swap the rulings | already corrected in conj:klein-bring-icosahedral-bridge |
| Braid mirror as Bring's reflection | fails for the walk construction tested, and is vacuous on the Hurwitz cover | audit 2026-12-13-braid-mirror-vs-bring-reflection |
| A₅ by algebra automorphisms of any Podleś sphere | the automorphism group is abelian (q² ≠ ±1, characteristic 0) | arXiv:1206.4417, Theorem B; qou-geo9 |
| A flat graded q-deformation of Bring's canonical ring, or a normal q-cubic in the quantum cone | every such deformation is commutative, because Bring has no vector fields | qou-geod |
| The page's ring O_q(B) as a quantum surface | it is finite-dimensional when 1 − q is a unit | qou-geod |
| A q-dependent quantum sphere other than Podleś's that carries A₅ | the only common bracket is the round one | qou-geoa |
| The pentagon tiling at q ≠ 1 | at most 20 of the 120 symmetries survive | qou-geof |
| Bring's degree-3 map as the limit of a flat map onto a Podleś sphere at q ≠ 1 | the sphere's bracket would have to vanish at the 12 branch points, which lie in no plane | qou-geoe |
| ħ tied to q by the Reeb fibre of SU_q(2) or by the quantum cone | every charge N occurs with every unit q, so nothing is forced; an object with more structure is not ruled out | `oqSU2_strongly_graded`; `/mnt/project-files/quantum-bring-2026-12-27/results.md` §7 |
| An S₅-equivariant map UT(Σ₄) → SU(2) of non-zero degree | odd permutations keep one orientation and reverse the other, so the degree is 0 | qou-geo1 |
| ħ tied to q by the shared circle or five-fold axis | every number of states n occurs with every q; matching both poles gives ħ = 0 | qou-geou |
| q as a step joining symmetric points of Bring's tiling | every whole weight N ≥ 1 needs q + 1/q ≥ √2·φ ≈ 2.288, and the paper has 2.011 | qou-geot; `/mnt/project-files/hbar-q-loops-2026-12-27/pressure-network.md` |
| A fall of 1/q per edge on the {5,4} tiling | with the forced shunt it holds at a vertex only if the side neighbours average the vertex value; on the lift the field falls faster | qou-geot, same source |
| Bring's loop group as classical points of the quantum SL₂ at q ≠ 1 | in a commutative domain with q ≠ 1 and q² ≠ 1 every such point is diagonal, and the loop group is not commutative | qou-geot; `/mnt/project-files/hbar-q-loops-2026-12-27/circle-match.md` |
| Bring's cubic in the quantum quadric with the two doublets V, V′ as strands, real q ≠ 1 | the ring is the quantum 2×2 matrices of determinant zero; the cubic's two-sided ideal leaves constant dimension 8 from degree 6 on (computed at four q), so points and not a curve | qou-geot; `/mnt/project-files/hbar-q-loops-2026-12-27/quantum-quadric.md` |
| ħ tied to q by letting q act only as the time step on the classical cone | consistent, and Bring need not be deformed, but the argument works for any two graded algebras, so it singles out nothing | qou-geot; `/mnt/project-files/hbar-q-loops-2026-12-27/time-step.md` |
| An S₅-map from the 240 ideal tetrahedra of the figure-eight cover to Bring's 240 flag triangles that keeps neighbours together | none exists, over all 240 surjections of the figure-eight group to S₅ (computed) | qou-geot; `/mnt/project-files/hbar-q-loops-2026-12-27/stokes-traces.md` |
| Schur–Weyl functors from 5-strand A₅ to the 3-strand coefficient | five candidates refuted | probes `gap_a4_T4` to `gap_a4_T12` |
| The Borromean braid as a return on Bring | only even powers of the crossing tile return | qou-geot; `/mnt/project-files/hbar-q-loops-2026-12-27/return-maps.md` |
| A mass-law braid round each pentagon, keeping all 120 rotations | the power must be a multiple of 5 | qou-geot; `/mnt/project-files/hbar-q-loops-2026-12-27/pentagon-tiles.md` |
| A complete seven-manifold with holonomy in G₂ built over Bring | Ricci-flat forces polynomial growth of π₁; Bring's grows exponentially | qou-geop |

## Conflicts between pages

1. Settled: the Joukowski remark's branch points were wrong, corrected on main (qou-geoq).
2. Standard against equatorial Podleś sphere: qou-geoe.
3. Base or divisor: no conflict, since the pages blow up different spaces (qou-geol). No new ruling; the older pages stand.

## Work items

- `qou-geo1` (high, completed) Bring geometry: one page joining the cover, the cone, the sphere and the Podleś sphere, square by square
- `qou-geo2` (high, completed) Bring tiling down to the sphere: ramified and unramified halves of the 24 pentagon centres (Lean and paper)
- `qou-geo3` (normal, completed) Bring tiling up to the cover: free S₅ action on the unit tangent bundle and the central extension of Δ(2,4,5)
- `qou-geo4` (normal, completed) Bring geometry: the S₃ monodromy of the degree-3 map against the S₃ inside A₅ and the three braid strands
- `qou-geo5` (high, in progress) Bring at the prime 2: prove the two-curve reduction and its dual graph from the explicit equations
- `qou-geo6` (normal, in progress) Bring at the prime 2: the Čerednik–Drinfeld swap from the triangle group to the icosians, with literature intake
- `qou-geo7` (normal, completed) Places besides SL₂(ℝ): Bring over the adeles of ℚ(√5), and whether the Bloch group sees it
- `qou-geo8` (high, completed) Podleś sphere: write up which icosahedral symmetries are proved impossible at q ≠ 1, with sources read in full
- `qou-geo9` (high, completed) Podleś sphere: find or refute an A₅ action by algebra automorphisms that are not isometries
- `qou-geoa` (normal, completed) Another quantum sphere at generic q that carries A₅, and its relation to the Podleś sphere
- `qou-geob` (high, in progress) Quantize Bring surface itself, keeping S₅ (Berezin–Toeplitz or Klimek–Lesniewski)
- `qou-geod` (high, in progress) A q-deformed cubic on the quantum cone as Bring quantum coordinate ring, and what O_q of Bring becomes at q ≠ 1
- `qou-geoe` (high, in progress) Which Podleś sphere is Bring attached to: the standard one or the equatorial one?
- `qou-geof` (normal, completed) What the pair of Podleś spheres at q and 1/q carries of S₅, and whether the pentagon tiling survives
- `qou-geog` (normal, completed) Arctan (Cayley) chart: the Bring side, never done
- `qou-geoh` (normal, completed) Quantum traces for closed curves on the whole Bring surface, compatible with the pentagon tiling
- `qou-geoi` (normal, completed) Derive ε = 5 (Bring √5) from a real q₀, and record what joins δ = 1 to δ = φ
- `qou-geoj` (high, completed) Proton tetrahedra and Bring pentagons: derive which of the five coordinates is singled out
- `qou-geok` (high, in progress) Is SU(2)/U(1) the sphere of directions in space? Derive or name the reading
- `qou-geol` (normal, in progress) Exceptional divisor against Bring surface: list the pages that disagree on which is the base and which the divisor
- `qou-geom` (normal, completed) Does the Reeb Laplacian commute with S₅, and is the full twist the Reeb holonomy?
- `qou-geon` (high) Bring geometry: derive the unstated choices (ruling, icosahedral axis, chirality unit, basepoint, least genus)
- `qou-geoo` (normal, in progress) Dirac operator through the deformation from Bring cone to SU_q(2)
- `qou-geop` (low, completed) Bring and G₂: loose ends of the odd twist (7-manifold reading) and of the 2 and 2′ on the theta kernels
- `qou-geoq` (high, completed) Correct the Joukowski remark: the six branch points form three reciprocal pairs, and z = 1, −1 are not among them
- `qou-geor` (low, in progress) Bring geometry: unmerged pieces found by the audit, to salvage or close
- `qou-geot` (high, in progress) Tie ħ to q through the loops on Bring's surface
- `qou-geou` (high, completed) Match ħ and q on the circle that Bring and the Podleś sphere share
- `qou-geos` (normal, in progress) Pictures of the covers, their tilings and how they connect
- `qou-geov` (normal, completed) A varying q is seen only through its average
- `qou-geow` (normal, completed) Where a closed braid sits on Bring's surface

## Tracked elsewhere

- χ = −6 chain: `qou-khmu`, `qou-w8es`, `qou-gu23`, `qou-p49y`, `qou-qhcr`, `qou-8w53`.
- Braids on Bring: `qou-60sp`, `qou-pzsi`, `qou-uai6`, `qou-zcjg`, `qou-mdod`.
- Lifting obstruction: `qou-n2aa`, `qou-lx8f`, `qou-mlo7` (epic `qou-vo9t`).
- Chart coordinate w against η: `qou-kle6`. Quantum character variety: `k8dj`.
- Unit tangent bundle and divisor: `qou-eutb`, `qou-t3of`, `qou-y2ko`, `qou-r1bn`, `qou-mgbh`, `qou-fu3g`.
- Volumes and honeycombs: `qou-s3d5`, `qou-hy54`, `qou-o7hz`, `qou-4f77`, `qou-r4js`, `qou-vhxm`, `qou-n2cl`.
- Adeles and Bloch group: `qou-sz2a`, `qou-spz0`, `qou-c6tz`, `qou-eao2`.
- Bring's curve in Lean: `qou-brw5`, `qou-fbrh`, `qou-cnse`, `qou-hdif`, `qou-79yj`, `qou-brpt`.
- Open issues: #10917, #11034, #11048, #14036, #15934, #19892, #20328, #20415.

## Audit scope

2026-12-27, on main of 2026-12-26: paper pages, Lean, probes, `docs/audits`, `docs/coordination` and beans by geometry terms (463 bean titles); 489 issue and PR titles; 467 branches, of which 37 without a merged PR. Selection was by words, so a piece written without any of these words can be missing. Long audits were read for results and open items, not line by line.

## Done when

Every row of the first table is proved, cited with its source read, or recorded as a named choice; every conflict is settled; and the pictures (qou-geos) are placed.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Merged Bring-surface/cochain/homological-code/q-6j slice of completed session `qou-qrrb` (PR #9428 ported in #9513): `qou-0lqx`, `qou-b7fc`, `qou-mqfl`, `qou-r43g`, `qou-sscx` (intact), `qou-xg15`.
- Re-homed Bring/Lorenz hyperbolic volume gaps `qou-lz7k` and `qou-lz9c` from retired handover `qou-s028`.
