---
# qou-tnz6
$schema: bean/1.0.0
title: Hyperbolic volume / Bloch–Wigner family
status: in-progress
type: task
priority: high
tags:
    - transcendental
    - strangler
created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-24T06:31:43Z
parent: qou-tnz0
---

108 modules; shape field, gluing, Bloch group to Core; T3 volume = Σ D(z_i) cited, D via Li₂ bridge.

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.


## 2026-12-15 — library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
P5-family: Family bean for hyperbolic volume: the library (issue #14395) is the formal route to Vol(4_1), Vol(5_2). Stays open until P5.

## 2026-12-20 — triage (thread "Build a hyperbolic 3-space library in Lean", backlog drain)
Measured on main today with `scripts/transcendental-per-theorem-audit.py --json`. The "108 modules" in this bean is out of date. Matching the hyperbolic-volume family by path (Hyperbolic, IdealTet, IdealPoincare, BlochWigner, Placed, Chimney, Orthoscheme, KnotComplement, Milnor, Riley, Lobachevsky, …) gives 438 Transcendental modules. Their declarations: 560 archimedean, 40 algebraic, 156 analytic defs, 36 algebraic defs. No whole module is purely algebraic, so nothing moves to Core wholesale. What is left for this bean is splitting the algebraic declarations out of 31 mixed modules. Narrowed to that list:

```
hyperbolic-family Transcendental modules: 438
all-algebraic (whole module can move to Core): 0
mixed (algebraic decls to split out): 31
  QOU/Transcendental/BraidKnotOctonion/IdealTetLawOfSines.lean: one_sub_ne_zero, ne_zero_of_im_pos
  QOU/Transcendental/BraidKnotOctonion/IdealTetrahedronVolumeConcave.lean: cc_pos, cc_lt
  QOU/Transcendental/BraidKnotOctonion/IdealTetrahedronVolumeConcavity.lean: pos_combo, combo_lt
  QOU/Transcendental/BraidKnotOctonion/MilnorVassilievGrading.lean: milnorVassilievDegree, qouDeficitLeadingOrder, qou_order_is_double_milnor_degree, doubling_A3, doubling_A6, BarSymmetricDegreeDoubling
  QOU/Transcendental/Core/HyperbolicDistanceLocatedCut.lean: segPath
  QOU/Transcendental/MassTheory/BlochGroupComplex/PentagonSubgroupLeKer.lean: FiveTermSolution
  QOU/Transcendental/MassTheory/BlochWignerMathlibFiller.lean: BlochWigner_unit_circle_zero
  QOU/Transcendental/MassTheory/BlochWignerPositive.lean: tau_root_re_lt_one
  QOU/Transcendental/MassTheory/BlochWignerSymmetry.lean: one_div_im_ne_zero
  QOU/Transcendental/MassTheory/HyperbolicGeodesic/HemisphereFixIsTotallyGeodesic.lean: hemisphereFix
  QOU/Transcendental/MassTheory/HyperbolicGeodesicUniqueness.lean: zAxisPt_eq
  QOU/Transcendental/MassTheory/HyperbolicIsometryAffine.lean: horiz_neg
  QOU/Transcendental/MassTheory/HyperbolicIsometryReflection.lean: verticalReflection_involutive
  QOU/Transcendental/MassTheory/HyperbolicManifoldVolume/FundamentalDomainVolume.lean: instMeasurableSpace, , instMeasurableSMul
  QOU/Transcendental/MassTheory/HyperbolicMetric.lean: upperH, mem_upperH, sprof, sprof_zero, sprof_one, sprof_mem
  QOU/Transcendental/MassTheory/HyperbolicNormalization.lean: zAxis, mem_zAxis, zpt_mem_zAxis
  QOU/Transcendental/MassTheory/HyperbolicQuotient.lean: slab, measurableSet_slab
  QOU/Transcendental/MassTheory/HyperbolicSurfaceLaw.lean: neutralised_kernel_takes_both_signs, unsubtracted_positive_kernel_nonzero_mean
  QOU/Transcendental/MassTheory/HyperbolicVolumeInversion.lean: inversion_image_upperHalfSpace
  QOU/Transcendental/MassTheory/HyperbolicVolumeMeasure.lean: upperHalfSpace, measurableSet_upperHalfSpace
  QOU/Transcendental/MassTheory/HyperbolicVolumeTranscendence.lean: vol_5_2, vol_5_2_pos, vol_5_2_ne_zero
  QOU/Transcendental/MassTheory/IdealPoincareGlobalStep/DevelopedSpace.lean: TilePt, tileRel, devSetoid, Developed
  QOU/Transcendental/MassTheory/IdealPoincareGlobalStep/HypNbhd.lean: hypNbhd
  QOU/Transcendental/MassTheory/IdealPoincareGlobalStep/PlacedLinkData.lean: vtx
  QOU/Transcendental/MassTheory/IdealPoincarePolyhedron.lean: PlacedIdealGluing, angleOf, pairF, edgeAngleSum, edgeHolonomy, pairGroup
  QOU/Transcendental/MassTheory/IdealTetrahedronRegion.lean: baseProj, measurable_baseProj
  QOU/Transcendental/MassTheory/KnotComplementVolume/PlaceAtApplyOne.lean: rileyHolonomy₄₁, rileyGroup₄₁, 
  QOU/Transcendental/MassTheory/ObtuseTiling.lean: verticalHalfSpaceThrough_swap
  QOU/Transcendental/MathlibExt/BlochWignerLobachevsky.lean: tet_im_pos, fiveTwoSaddleCubic, fiveTwoShapeCubic
  QOU/Transcendental/MathlibExt/IdealTetrahedronConcavity.lean: quadratic_neg_of_lead_neg_of_det_pos
  QOU/Transcendental/Nuclear/FloorRemainderFromDerivedShapeFields.lean: fiveTwoShapeCubic_exists_root, fiveTwoShapeCubic_existsUnique_root, fiveTwo_realEmbeddings_derived
```
P5 (#14934) made the family's target volumes unconditional. The shape field and gluing parts are already ring-first in Core (IdealGluingCycles, TetHolonomy, TetTileGroup, RileyPoincareWords).

- 2026-12-20: slice 2 in PR #16108 (head 6369275): `fiveTwoSaddleCubic`/`fiveTwoShapeCubic` to Core/FiveTwoSaddleCubic; MilnorVassilievGrading ℕ bookkeeping + open class to new Core/MilnorVassilievDegree; HyperbolicSurfaceLaw kernel-sign lemmas restated over a strictly ordered ring in new Core/WeightedKernelSign. Old names kept by `export`. Strangler clean, KG PASS. Slice 1 is #16101. Remaining mixed-module items are mostly ℝ/ℂ-typed (upper half space, measurable sets, ℂ Möbius facts) and need an ordered-ring or generic-field restatement before they can move.



## 2026-12-24 06:35Z claimed
Claimed by 'Prove the smearing step for simplicial volume' (06:30Z refill).
