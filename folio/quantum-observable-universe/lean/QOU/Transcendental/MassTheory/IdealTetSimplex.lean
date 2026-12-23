import QOU.Transcendental.MassTheory.IdealTetSimplex.FigureEightDiagramIsHyperbolic

set_option autoImplicit false

/-!
# Glued ideal tetrahedra are glued simplices without their vertices

A finite family `D` of ideal tetrahedra in `ℍ³` with face pairings that satisfy the hypotheses of Poincaré's polyhedron
theorem gives two spaces: `GluedTets D`, glued from the closed ideal tetrahedra by isometries, and
`Glue.Space (Glue.ofGluing D.toGluing) ℝ 2`, glued from standard simplices without their vertices by affine maps, which
depends only on the combinatorics of the gluing. The two are homeomorphic, tetrahedron by tetrahedron and face by face
(`gluedTets_homeomorph`). So the combinatorial space has a complete hyperbolic structure of finite volume
(`gluedSimplices_isHyperbolic`), and so has the space that the diagram of the figure-eight knot collapses to
(`figureEightDiagram_isHyperbolic`).

**The map.** Points of `ℍ³` are positive definite Hermitian `2 × 2` matrices up to scale, and an ideal point is a matrix
`v v*`. The point with barycentric coordinates `t` goes to the ray of `∑ t m • w m • v m (v m)*`, where the `v m` are the ideal
vertices. The weights `w m = |ψ m|⁻¹` come from the potential `ψ` of the vertex vectors, which exists because the gluing is
complete at the cusps: with them a face pairing carries the matrices `w m • v m (v m)*` of a face exactly to those of its partner,
so the maps of neighbouring tetrahedra agree on the common face. Without completeness no such weights exist in general.

**What is not proved here**: that these spaces are homeomorphic to the complements of the knots and of the link.

The algebra is in `QOU.Core.HermitianCone`, `QOU.Core.HermitianFrame` and `MathlibExt.DualFamily`. The analytic statements are
split one per module, in this order:

* `toPt` (`ToPt`), `lift_toPt` (`LiftToPt`), `toPt_smul_lift` (`ToPtSmulLift`), `toPt_mem` (`ToPtMem`),
  `toPt_hermAct` (`ToPtHermAct`)
* `continuous_lift` (`ContinuousLift`), `continuousOn_toPt` (`ContinuousOnToPt`)
* `Frame.homeo` (`FrameHomeo`): one closed ideal tetrahedron is a simplex without its vertices
* `face_forms_dual` (`FaceFormsDual`), `exists_frames` (`ExistsFrames`), `gluedTets_homeomorph` (`GluedTetsHomeomorph`)
* `IsHyperbolicOfFiniteVolume.of_homeomorph` (`IsHyperbolicOfHomeomorph`)
* `gluedSimplices_isHyperbolic` (`GluedSimplicesIsHyperbolic`)
* `figureEightDiagram_isHyperbolic` (`FigureEightDiagramIsHyperbolic`)

-- Ref: [thurston1978] Ch. 4; [ratcliffe] §3.2, §10.1
-/
