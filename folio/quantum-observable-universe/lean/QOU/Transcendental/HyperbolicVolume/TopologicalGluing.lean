import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.FlatGluingNotHyperbolic
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsIdealVertices
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.SumBlochD
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HomologousHyperbolic
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.VolumeHyperbolic
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.VolumeWithoutCusps

set_option autoImplicit false

/-!
# A glued space with flat shapes that is not hyperbolic

An ideal tetrahedron is a simplex without its vertices, and `GluedSimplices G` is the space glued from `n` of them along
the face pairings of a combinatorial gluing `G`. No shapes and no metric enter.

Suppose that `H³` covers the glued space by isometries. The tetrahedra lift to `H³`, each face pairing becomes an isometry
over the glued space, and these isometries generate the deck group. For the gluing `flatGluing` of two tetrahedra, whose
edge equations have the real solution `-1, 2`, two generators `a`, `b` with `a b a = b a b` are left. Then `(a b a)²` is
central. Either it is not `1`, and the volume is infinite, or the deck group is trivial, and the volume is that of `H³`.

The statements are split one per module, in this order:

* `GluedSimplices` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Defs)
* `exists_pairing` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsPairing)
* `exists_simplex_lift` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsLift)
* `IsHyperbolicCover.deck_mem_of_lift` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.DeckMemOfLift)
* `flatGluing_not_hyperbolic` (QOU.Transcendental.HyperbolicVolume.TopologicalGluing.FlatGluingNotHyperbolic)

If the glued space is a hyperbolic 3-manifold with cusps, the ends of the lifted tetrahedra converge to cusps, and the signed
volumes of the ideal tetrahedra at these cusps add up to the volume. The tetrahedra are subdivided, the small simplices away
from the vertices form a cycle relative to the cusps, and this cycle is plus or minus the fundamental class.

* `exists_end`: an end of a tetrahedron lies in one cusp (`ExistsEnd`)
* `tileCycle`: the relative cycle (`TileCycle`)
* `exists_sign_halfTile`: it is plus or minus the fundamental class (`HalfTileSign`)
* `CuspSystem.sum_iVol_triangulation`: the signed volumes add up to the volume (`SignedVolume`)
* `CuspSystem.exists_idealVertices`: such cusps exist for every ideal triangulation (`ExistsIdealVertices`)
* `CuspSystem.sum_blochD_triangulation`: the same with the Bloch–Wigner function of the shapes (`SumBlochD`)

Two ideal triangulations of one 3-manifold compute the same volume for every representation of its group. Here the manifold need
not be hyperbolic.

* `exists_cuspNbhds`: a triangulation determines the cusps and neighbourhoods of them (`ExistsCuspNbhds`)
* `exists_lifts_cusps`: the ends of the tetrahedra lie at cusps (`ExistsCusps`)
* `exists_orientation_tileCycle`: an oriented gluing orients the manifold (`TileOrientation`)
* `exists_unit_homologous`: two ideal triangulations have homologous cycles, over any commutative ring
  (`HomologousTriangulations`); `CuspSystem.exists_unit_homologous` for hyperbolic manifolds (`HomologousHyperbolic`)
* `sum_iVol_eq_triangulations`: so both compute the volume of every representation (`VolumeOfRepresentation`);
  `CuspSystem.sum_iVol_eq_triangulations` for hyperbolic manifolds (`VolumeHyperbolic`)
* `exists_cusps_sum_iVol_eq`: the same with no hypothesis on the ends (`VolumeWithoutCusps`)
-/
