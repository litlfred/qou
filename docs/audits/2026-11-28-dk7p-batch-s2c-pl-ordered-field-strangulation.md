# Batch S2c (`Refs: qou-dk7p`): Ordered-Field De-Norming of `PL*` & Boundary Isolation of Topological/Smooth-$C^1$/Haar Bridges

**Date:** 2026-11-28  
**Branch:** `claude/strangle-dk7p-batch-s2c-pl-ordered-field-20261128`  
**Refs:** `qou-dk7p` (Owner ruling 2026-11-27: isolate all analytic/transcendental results inside `QOU/Transcendental/` and keep the algebraic corpus import-clean)

## 1. Root Cause & Architectural Split

Prior to this batch, `BraidKnotOctonion/PLMaps.lean` and `BraidKnotOctonion/PLConeMap.lean` coupled the combinatorial/piecewise-linear polyhedral and simplicial tower to `[NormedAddCommGroup E] [NormedSpace ℝ E]`, `ContinuousLinearMap` (`E →L[ℝ] ℝ`), `ContinuousAffineMap` (`E →ᴬ[ℝ] F`), and topological continuity/closedness (`IsPolyhedron.isClosed`, `IsPL.continuous`, `IsPL.of_leftInverse`, `IsLinearOn.continuousOn`, `continuousOn_coneFun`). Meanwhile, `BraidKnotOctonion/PLSlice.lean` imported `PLLipschitz` and `PLPrismPush` solely for a 6-line `AmbientIsotopy.isPL_edgeTrack` helper, and 18 genuinely topological, smooth-$C^1$, Lipschitz-metric, or Lebesgue/Haar-measure modules lived directly in `BraidKnotOctonion/`, accounting for **20** non-fenced entries in `docs/audits/transcendental-boundary-baseline.json` (plus fenced `BraidKnotOctonion/PLC1Estimates.lean`, untouched per Batch S1 coordination).

### A. 10 Modules De-Normed & Generalized in Place (`BraidKnotOctonion/`)

All 10 modules of the polyhedral, simplicial-triangulation, cone, barycentric-subdivision, regular-neighbourhood, vertex-star/link, PL-ball/sphere, and planar/hyperplane-slicing core are now stated over an **arbitrary strict ordered field** `[Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]` using pure algebraic `LinearMap` (`E →ₗ[𝕜] 𝕜`) and `AffineMap` (`E →ᵃ[𝕜] F`), with **zero** `ℝ`, `NormedSpace`, `TopologicalSpace`, `ContinuousLinearMap`, or `ContinuousAffineMap` imports (instantiable directly at `𝕜 = ℚ` as well as `𝕜 = ℝ`):

1. `BraidKnotOctonion/PLMaps.lean` — `IsPolyhedron 𝕜`, `IsPL 𝕜`, `polySet`, `polyGauge`, `IsPolyhedron.{univ, halfspace, of_iff, inter, iInter, preimage, affine_le, convex}`, `IsPL.{affine, linear, id, comp, const, fst, snd, prodMk, add, neg, sub, smul_const, max, min, fold_max, fold_min}`, `isPolyhedron_polySet`, `convex_polySet`, `isPL_polyGauge`.
2. `BraidKnotOctonion/PLTriangulation.lean` — `Triangulates`, `IsCompactPolyhedron 𝕜`, `IsSubcomplex`, `IsFull`, `Subdivides`, `IsLinearOn`, `simplicialNbhd`, `IsDerived`, `IsRegularNbhd 𝕜`, `Subdivides.{refl, trans}`, `IsSubcomplex.space_subset`, `IsLinearOn.mono`.
3. `BraidKnotOctonion/PLCone.lean` — `RaysMeetOnce 𝕜`, `notMem_affineSpan_of_rays`, `affineIndependent_insert`, `mem_convexHull_insert_iff`, `coneComplex`, `coneComplex_space`.
4. `BraidKnotOctonion/PLConeMap.lean` — `ConeRep`, `pointCone 𝕜`, `coneFun 𝕜`, `exists_affine_extend` (pure dual-space linear algebra over `[Field 𝕜]`, dropping `[FiniteDimensional ℝ E]` and `ContinuousAffineMap`), `isLinearOn_coneComplex`.
5. `BraidKnotOctonion/PLDerived.lean` — `sum_smul_notMem_affineSpan`, `exists_max_of_chain`, `affineIndependent_chain_image`.
6. `BraidKnotOctonion/PLBarycentric.lean` — `bary 𝕜`, `baryComplex`, `exists_chain_of_weights`, `baryComplex_space`, `subdivides_baryComplex`, `isDerived_baryComplex`, `exists_derived`.
7. `BraidKnotOctonion/PLRegularNbhd.lean` — `IsDerived.faces_finite`, `subset_simplicialNbhd`, `simplicialNbhd_subset`, `isSubcomplex_baryComplex`, `exists_isRegularNbhd`, `IsRegularNbhd.{subset, superset}`.
8. `BraidKnotOctonion/PLStar.lean` — `linkComplex`, `vertexStar`, `raysMeetOnce_linkComplex`, `vertexStar_eq`, `simplicialNbhd_eq_vertexStar`, `IsRegularNbhd.eq_cone`.
9. `BraidKnotOctonion/PLBall.lean` — `PLHomeomorphic 𝕜`, `simplexBoundarySet 𝕜`, `IsPLBall 𝕜`, `IsPLSphere 𝕜`, `IsPLSphere.isPLBall_pointCone` (dropping `[FiniteDimensional ℝ E]`).
10. `BraidKnotOctonion/PLSlice.lean` — `sliceLo`, `sliceHi`, `slice_mem_iff`, `isPL_sliceLo`, `isPL_sliceHi`, `crossPt`, `crossSet`, `convexHull_inter_hyperplane`, `sliceComplex`, `sliceComplex_space`, `sliceComplex_vertex`, `sliceComplex_edge`.

Together with the 10 existing pure polygonal/slide modules (`PLPolygonalLink`, `PLAffineEquivariance`, `PLCollinear`, `PLDropVertex`, `PLVertexSlide`, `PLListPolygon`, `PLMoveVertex`, `PLSubdivide`, `PLGenericSlide`, plus fenced `PLC1Estimates`/`PLInscribed`), **20 `BraidKnotOctonion/PL*` modules remain outside `QOU/Transcendental/` with zero boundary hits and zero `BP008` upward imports.**

### B. Topological, Metric, Smooth-$C^1$, and Haar-Measure Modules Isolated in `QOU/Transcendental/BraidKnotOctonion/`

- **New companion `QOU/Transcendental/BraidKnotOctonion/PLMapsTopology.lean`:** isolates `continuous_affineMap`, `IsPolyhedron.isClosed`, `IsPL.continuous`, `IsPL.of_leftInverse`, `Triangulates.isCompact`, `IsCompactPolyhedron.isCompact`, `simplicialNbhd_mem_nhdsWithin`, `IsRegularNbhd.mem_nhdsWithin`, `IsLinearOn.continuousOn`, `continuousOn_coneFun`, and `coneHomeomorph` over finite-dimensional real normed spaces (`LinearMap.continuous_of_finiteDimensional`).
- **29 topological / Lipschitz / Minkowski-gauge / smooth-$C^1$ / Lebesgue-Haar modules relocated via `git mv` into `QOU/Transcendental/BraidKnotOctonion/`** (preserving `namespace QOU.MathlibExt.PL` and all FQNs, including `QOU.MathlibExt.PL.PolygonalLinkType` referenced by `def:polygonal-link-type`):
  - Topological `Homeomorph`, `Continuous`, Minkowski `gauge`, Lipschitz, and Alexander/prism/scaling isotopies: `PLAmbientIsotopy`, `PLPush`, `PLIsotopy`, `PLHomeo`, `PLLipschitz`, `PLLipschitzPiecewise`, `PLPolyPush`, `PLDeltaIsotopy`, `PLDeltaMove`, `PLPrismPush`, `PLDeltaPoly`, `PLAlexander`, `PLScaling`, `PLTies`.
  - Euclidean `nhds` / compactness / preconnectedness perturbation & corner-birth stability: `PLStability`, `PLMoveVertexNear`, `PLMoveVertexGlue`, `PLPerturb`, `PLDeltaEquiv`, `PLReachAll`.
  - Smooth $C^1$ (`fderiv`, `ContDiff`, Heine–Cantor) & bi-Lipschitz sampling bridge + Moise assembly: `PLParamSample`, `PLParamBiLip`, `PLSampleGeom`, `PLSampleBuild`, `PLC1Uniform`, `PLC1Bridge`, `PLMoiseGap`, `PLMoiseAssembly`.
  - Lebesgue/Haar measure (`MeasureTheory.Measure.addHaar_affineSubspace`): `PLRegularProjection`.

## 2. Measured Verification Gates

- **Transcendental Boundary Baseline Reduction:** **`-20` entries removed** from `docs/audits/transcendental-boundary-baseline.json` (`BraidKnotOctonion` direct outside-boundary modules: `54 → 34`; fenced `BraidKnotOctonion/PLC1Estimates.lean` untouched).
- **Lean 4.24.0 Compilation & Axiom Audit (`LEAN_NUM_THREADS=1`, private `/tmp` overlay):** `40/40` de-normed + relocated modules and `CechGenus4Good` / `CechSimplicialComparison` compile with `0` errors, `0` warnings, `0 sorry`, and `#print axioms` restricted to `[propext, Classical.choice, Quot.sound]`; `@IsPolyhedron ℚ`, `@IsPL ℚ`, `@IsPLSphere.isPLBall_pointCone ℚ`, and `@sliceComplex_space ℚ` verified over `ℚ`.
- **Best-Practices & Knowledge-Graph Detangler:** `lean-best-practices-lint.py --diff` (`critical=0, major=0`), `lean-kg-detangler.py --summary-only` (`unassigned_modules=0, unassigned_edges=0, cut_edges=15`), `gen-block-jsonld.sh --check --paper quantum-observable-universe` (`3970/3970` up to date).
- **Coordination Fences:** Zero edits to `BraidKnotOctonion/CechSubdivMesh.lean`, `BraidKnotOctonion/PLC1Estimates.lean`, `folio/pl-knot-topology/**`, `ws4-mathlib-infra/.lake`, or any prose/witness files.
