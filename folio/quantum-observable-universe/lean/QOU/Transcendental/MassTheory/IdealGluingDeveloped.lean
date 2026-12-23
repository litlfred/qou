import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ConditionsIff
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevAtlasIsHyperbolic
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevAtlasTet

set_option autoImplicit false

/-!
# The hyperbolic structure of an ideal gluing, complete or not

Let `D` be a finite family of ideal tetrahedra in `ℍ³` with face pairings that satisfy the hypotheses
of Poincaré's polyhedron theorem except the one at the cusps (`PlacedIdealGluing.EdgeConditions`): the
holonomy round each edge is `1` and the angles round it add up to `2π`.

Develop the tetrahedra along all walks across faces, and glue the copies along the faces that are
crossed. This gives the developed space `DevSpace D`, with two maps:

* the developing map `dev` to `ℍ³`, a local homeomorphism (`dev_isLocalHomeomorph`);
* the projection `devProj` to the glued space `GluedTets D`, a local homeomorphism
  (`devProj_isLocalHomeomorph`) whose fibres are the orbits of the closed walks (`devProj_eq_iff`).

Local inverses of `devProj`, followed by `dev`, are the charts of a hyperbolic structure
(`isHyperbolicAtlas_devAtlas`), in which each tetrahedron is its ideal tetrahedron
(`devAtlas_isometry`).

**When it is complete.** `dev` is a bijection to `ℍ³` exactly when the condition at the cusps holds as
well (`conditions_iff_bijective_dev`). One direction is the tiling theorem (`placed_tet_tiling`). For
the other, let a closed walk round a cusp have holonomy `γ`, and let `γ` multiply the vertex vector
by `κ`. If `κ² ≠ 1`, then `γ` moves points along an axis that ends at the cusp, or turns about it.

* If `|κ| = 1`, then `γ` fixes a point of the axis. If `dev` is a bijection, `γ` then fixes a point of
  the developed space, and closed walks act freely there, so `γ = 1` (`sq_eq_one_of_norm_eq_one`).
* If `|κ| < 1`, take an edge of a tetrahedron that ends at the cusp. Its copies under the powers of `γ`
  come near one point of the axis. The developed space is locally finite, so this cannot happen when
  `dev` is a bijection (`not_norm_lt_one`).

So `κ² = 1` for every closed walk round a cusp, and then the cusps have horospheres that the pairings
preserve (`QOU.Core.CuspScaling.exists_cuspWeights`).

**What is not proved here**: that `GluedTets D` is homeomorphic to the glued simplices without their
vertices when the condition at the cusps fails. When it holds, this is `gluedTets_homeomorph`.

The statements are split one per module, in this order:

* `mem_devTile_iff` (MemDevTile)
* `devTile_devRel_smul` (DevSmul)
* `glued_of_devRel` (GluedOfDevRel)
* `mem_devTile_of_closedTet` (MemDevTileMul)
* definitions (Defs)
* `devPt_eq_iff` (DevPtEqIff)
* `dev_isLocalHomeomorph` (DevIsLocalHomeomorph)
* `continuous_devAct` (ContinuousDevAct)
* `devProj_eq_iff` (DevProjEqIff)
* `exists_sheet` (ExistsSheet)
* `eq_one_of_devAct_eq` (DevActFree)
* `exists_injOn_devProj` (ExistsInjOn)
* `continuous_devSec` (ContinuousDevSec)
* `devProj_devSec` (DevProjDevSec)
* `continuous_devProj` (ContinuousDevProj)
* `devProj_isLocalHomeomorph` (DevProjIsLocalHomeomorph)
* `exists_devSec_eq` (ExistsDevSecEq)
* definitions (Atlas)
* `isHyperbolicAtlas_devAtlas` (DevAtlasIsHyperbolic)
* `devAtlas_isometry` (DevAtlasTet)
* `slAct_mul` (SlActMul)
* `vtx_ne_zero` (VtxNeZero)
* `dev_devAct` (DevDevAct)
* `edge_mem_closedTet` (EdgeMem)
* `sq_eq_one_of_norm_eq_one` (CuspNormOne)
* `not_norm_lt_one` (CuspNotContracting)
* `sq_eq_one_of_bijective` (CuspSqEqOne)
* `conditions_iff_bijective_dev` (ConditionsIff)

-- Ref: [thurston1978] Ch. 3 (developing map), Ch. 4 (completeness at a cusp); [ratcliffe] §8.4, §10.2
-/
