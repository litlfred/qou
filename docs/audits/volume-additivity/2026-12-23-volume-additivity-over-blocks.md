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

## What stays cited

* The upper bound `v₃ · linkVol ≤ Vol` for a block with cusps. The thread "Prove the smearing step for
  simplicial volume" has proved it for a cusped quotient of `ℍ³` in files that are not on this
  branch (`CuspSystem.isGLB_l1`). For the nucleon block two of its
  hypotheses are open here: the representation is injective, and the action on `ℍ³` is free. Both are
  proved on other branches (issue #18369 and pull request #18313), for the representation from the two
  ideal octahedra; `injective_of_holonomy` carries the first over to the representation used here.
  So the exact value `linkVol = 8 G / v₃` for the nucleon block is not proved on this branch; the bound
  `8 G ≤ v₃ · linkVol` is. The step from those theorems to the exact value is checked outside the
  repository, with the three theorems as hypotheses.
* That the signed ideal volume of the crossings is the hyperbolic volume of the complement (Inoue and
  Kabaya, arXiv:1012.2923, Theorem 7.5). For the nucleon block both numbers are `8 G`, the second one
  cited.
* That `⟨x | β(x_k) = x_k⟩` is the fundamental group of the complement (Artin; the topological half).
* The conjecture `conj:jsj-decomposition-linearity` also claims a JSJ decomposition into `Z` and `N`
  pieces. That claim is not proved here, and the volume law does not need it.

## Literature

Gromov, *Volume and bounded cohomology* (1982), and Soma, Invent. Math. 64 (1981), for additivity;
Bucher, Burger, Frigerio, Iozzi, Pagliantini and Pozzetti, arXiv:1305.2612, for the proof with
amenable boundary. These three are cited from their titles and abstracts and were not re-read. The
crossing chain is Inoue and Kabaya's. The projection argument was found for this note; I have not
checked whether it is in the literature.
