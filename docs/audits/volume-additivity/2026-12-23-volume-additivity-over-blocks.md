# Volume additivity over the blocks of the atom word

Date: 2026-12-23. Bean qou-jsjv. Asked for by the owner ("Launch siblings", 2026-12-23) as one gap of
the mass and binding work: `BranchMeanAdditive.branch_mean_two_species` assumed that the volume of a
branch is the sum over its blocks, and cited Gromov and Soma for it.

## What the mass results need

Only additivity across one joining crossing, for two braid blocks on neighbouring strands, and the
value 0 on the closed strand. `BraidBlocks.chain_iff` proves that this is equivalent to additivity
over the blocks of every chain. No torus decomposition is needed.

## What is proved

For a braid word `w` on the strands `0, …, N`, the closed braid has the group `LinkGroup N w`
(generators: the strands; relations: colours after = colours before). A chain is a combination of
4-tuples of meridians, up to conjugation and up to sign under permutations. The volume chain has four
such tuples for each crossing. `linkVol` is the infimum of the ℓ¹ norm over the chains that differ
from the volume chain by relations and boundaries.

| Statement | Lean |
|---|---|
| The volume chain is a cycle, and its class does not depend on the two base points | `CrossingChains.Z_cycle`, `Z_base` |
| Joined by one crossing of either sign: representatives `a`, `b` give one of norm ≤ `l1 a + l1 b` | `LinkVolumeClass.exists_rep_join` |
| Each representative `c` for the joined word splits into `a`, `b` with `l1 a + l1 b ≤ l1 c` | `LinkVolumeClass.exists_rep_split` |
| `linkVol (B join B') = linkVol B + linkVol B'`, and `linkVol = 0` for the closed strand | `LinkVolume.linkVol_join` |
| Over the reals, `linkVol B` is the point of a located cut; the cut is defined over any ordered commutative ring by bounds on representatives | `LinkVolume.volCut_located_contains` |
| The branch mean is `Z v̄_p + N v̄_n`, with no additivity assumed | `BranchMeanVolume.branch_mean_linkVol` |

The two statements on representatives hold over every linearly ordered commutative ring. The real
numbers enter once, for the infimum. The signs of the joining crossings do not matter.

## Why the lower bound holds

The group of the joined word maps to the amalgamated product `Γ` of the two link groups over the
meridian of the strands that are joined. A meridian in `Γ` has a projection to each piece `γ G_i`:
itself if it lies in the piece, and otherwise the conjugate of the shared meridian through which the
piece sees it. For two different pieces, every point projects to the base point of one of them
(`AmalgamGates.IsGate.separate`). So three points with distinct projections to both pieces cannot
exist, and a 4-tuple has distinct projections to at most one piece. Projecting it there commutes with
the boundary, does not increase the norm, and undoes the inclusion of the pieces.

This replaces bounded cohomology in the usual proofs. It uses that the pieces share one meridian,
which holds here because each joining strand carries one crossing.

## Volume and group (added the same day)

| Statement | Lean |
|---|---|
| `LinkGroup` of a closed word is `⟨x | β(x_k) = x_k⟩` for Artin's action, so it depends on the braid only | `LinkGroupArtin.exists_linkGroup_equiv` |
| The signed volume of ideal tetrahedra: the alternating sum over the faces of five ideal points is zero | `HyperbolicVolume.sum_iVol_faces` |
| It is invariant under `SL₂(ℂ)`, changes sign with the orientation, and is at most `v₃` | `HyperbolicVolume.iVol_symmetry` |
| If the meridians go to parabolic elements, the signed ideal volume of the crossings is at most `v₃ · linkVol` | `LinkVolume.repVol_le_linkVol` |
| For the nucleon block `(σ₀σ₁⁻¹)³` this ideal volume is `8 G`, `G` Catalan's constant, so `8 G ≤ v₃ · linkVol` | `LinkVolume.borromean_le_linkVol` |

For the nucleon block the colouring is by vectors over the Gaussian integers
(`ParabolicColours.borromean_closed`), and the 24 tetrahedra at the crossings are sorted by exact
arithmetic (`borromean_cells`).

Towards the upper bound for the nucleon block, also proved (`LinkVolume.borromean_cusp_system`): the
group of the block acts on `ℍ³` through `SL₂(ℤ[i])` with horoballs at the fixed points of its meridians,
and `ℍ³` is compact modulo the group outside them. If the representation is injective, the horoballs
are disjoint and the group is discrete. The ingredients are exact arithmetic over `ℤ[i]`: the group has
at most 24 cosets in `PSL₂(ℤ[i])` (`exists_borGroup_mul_rep`), its three cusps are distinct
(`borromean_cusps`), and each point can be reduced to a fixed box (`exists_reduced`).

## The exact value for the nucleon block

`LinkVolume.borromean_linkVol`: `linkVol = 8 G / v₃`, with `G` Catalan's constant and `v₃ = Cl₂(π/3)`.
The representation is injective and acts freely on `ℍ³`, because it is conjugate to the holonomy of the
two ideal octahedra (`rho_injective`, `borromean_free`), for which Poincaré's theorem gives both
(`borromeanHolonomyOver_injective_free`). So the horoballs above satisfy the hypotheses of the theorem
of Gromov and Thurston for a quotient with cusps (`CuspSystem.isGLB_l1`), which gives the upper bound.
No measured number and no predicted value enters.

## The volume and the complement (2026-12-27)

| Statement | Lean |
|---|---|
| For every closed braid word, `LinkGroup` is the fundamental group of the complement in space of the polygonal closure (Artin's theorem, with its topological half) | `ClosedBraidPlane.nonempty_fundamentalGroup_equiv_linkGroup` |
| For the nucleon block, the fundamental group of the complement has a faithful representation in `SL₂(ℂ)` that acts freely on `ℍ³`, and the volume of the quotient is `v₃ · linkVol = 8 G` | `LinkVolume.borromean_linkVol_eq_covolume` |
| A homeomorphism of space carries the closed braid `(σ₀σ₁⁻¹)³` onto three rhombi in the coordinate planes, and the complement in the 3-sphere is homeomorphic to the space glued from two ideal octahedra. This space has a complete hyperbolic structure of finite volume in which the eight ideal tetrahedra have the volume `8 G` together | `BorromeanComplement.closedBraid_hyperbolic` |

The last row has four parts. An octant of space is a cube with the rings on three edges, and the cube without
these edges is a bipyramid without three vertices (`exists_octahedra`). The gluing equations hold for the shape `i`
(`edgeProd_octGluing`, `curve_octGluing`). The closed braid is changed into the rhombi by 83 moves of polygons, which the
kernel checks with integers (`run_moves`). A checked list of moves gives a homeomorphism of space
(`exists_homeomorph_of_run`).

The conjecture `conj:jsj-decomposition-linearity` is now the proved proposition
`prop:branch-mean-volume-linearity`, stated for the simplicial volume. It makes no claim about a torus
decomposition.

## What stays cited

* For a hyperbolic link other than the nucleon block: that the signed ideal volume of the crossings is
  the volume of the complement (Inoue and Kabaya, arXiv:1012.2923, Theorem 7.5). The volume law does
  not use it.

## Literature

Gromov, *Volume and bounded cohomology* (1982), and Soma, Invent. Math. 64 (1981), for additivity;
Bucher, Burger, Frigerio, Iozzi, Pagliantini and Pozzetti, arXiv:1305.2612, for the proof with
amenable boundary. These three are cited from their titles and abstracts and were not re-read. The
crossing chain is Inoue and Kabaya's. The projection argument was found for this note; I have not
checked whether it is in the literature.
