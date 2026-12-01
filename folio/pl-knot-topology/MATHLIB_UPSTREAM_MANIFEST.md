# Mathlib4 Upstreaming Manifest — Classical Piecewise-Linear Knot Topology

## Attribution & Scope

This directory (`folio/pl-knot-topology/`) is a **formalization blueprint of classical piecewise-linear (PL) knot theory** after:

- **Kurt Reidemeister (1932)**, *Knotentheorie*, Ergebnisse der Mathematik und ihrer Grenzgebiete, Band 1, Heft 1, Julius Springer, Berlin (`reidemeister1932`);
- **James W. Alexander (1923)**, *"A lemma on systems of knotted curves"*, *Proc. Nat. Acad. Sci. USA* **9**(3), 93–95, DOI `10.1073/pnas.9.3.93` (`alexander1923`);
- **Joan S. Birman (1974)**, *Braids, Links, and Mapping Class Groups*, Annals of Mathematics Studies **82**, Princeton University Press (`birman1974`);
- **W. B. Raymond Lickorish (1997)**, *An Introduction to Knot Theory*, Graduate Texts in Mathematics **175**, Springer (`lickorish1997`).

Every theorem, proposition, corollary, and definition in this blueprint is classical topology formally verified in Lean 4 (`0 sorry`, standard axioms `[propext, Classical.choice, Quot.sound]` only) and carries `authors: []` in `pl-knot-topology.ts` (zero claim of original mathematical authorship). Per the 2026-12-01 owner ruling (`Option 1`), this blueprint is preserved on standalone export branch `claude/mathlib-contrib-pl-knot-topology-export-20261201` for packaging into `mathlib-contrib` / upstream PRs to `leanprover-community/mathlib4`, and is removed from `litlfred's Papers` (`folio/folio.ts`) on `main`.

---

## 1. Blueprint Block-to-Lean Declaration Map (`21` Formalized Statements)

All declarations currently reside in the `BraidKnotOctonion` Lake library (`folio/quantum-observable-universe/lean/BraidKnotOctonion/`) with zero `QOU.*` upward imports (`community_to_qou_cut_edges == 0`).

| Chapter | Blueprint Label | Kind | Lean 4 Declaration (`BraidKnotOctonion.*`) |
|---|---|---|---|
| `polygons` | `def:plk-polygon` | Definition | `PLPolygonalLink.Polygon.IsSimple` |
| `polygons` | `def:plk-polygonal-link` | Definition | `PLPolygonalLink.DeltaEquiv` |
| `polygons` | `def:plk-unknot` | Definition | `PLPolygonalLink.unknot` |
| `polygons` | `def:plk-piece-injective` | Definition | `Topology.PL.PieceInjective.Polygon.PieceInjective` |
| `polygons` | `prop:plk-simple-of-piece-injective` | Proposition | `Topology.PL.PieceInjective.Polygon.isSimple_of_pieceInjective` |
| `polygons` | `prop:plk-link-of-piece-injective` | Proposition | `Topology.PL.PieceInjective.PolygonalLink.ofPieceInjective` |
| `unknots` | `prop:plk-drop-collinear` | Proposition | `Topology.PL.Unknot.PolygonalLink.deltaEquiv_single_dropCollinear` |
| `unknots` | `prop:plk-path-of-simple-polygons` | Proposition | `Topology.PL.Unknot.single_deltaEquiv_of_path` |
| `unknots` | `prop:plk-triangle-unknot` | Proposition | `Topology.PL.Unknot.tri_deltaEquiv_unknot` |
| `unknots` | `prop:plk-rectangle-unknot` | Proposition | `Topology.PL.Unknot.rect_deltaEquiv_unknot` |
| `braid-closures` | `def:plk-geometric-braid-closure` | Definition | `Topology.PL.BraidClosure.GeomBraid.closureLink` |
| `braid-closures` | `prop:plk-closure-components` | Proposition | `Topology.PL.BraidClosure.GeomBraid.closureLink_k` |
| `braid-closures` | `thm:plk-fixed-strand-unknot` | Theorem | `Topology.PL.BraidClosureUnknot.GeomBraid.closureLink_comp_deltaEquiv_unknot` |
| `surfaces` | `def:plk-triangle-complex` | Definition | `Topology.PL.TriangleComplex.TriComplex.Embedded` |
| `surfaces` | `prop:plk-embedded-of-meets-properly` | Proposition | `Topology.PL.TriangleComplex.TriComplex.embedded_of_meetsProperly` |
| `surfaces` | `prop:plk-separating-function` | Proposition | `Topology.PL.TriangleComplex.meetsProperly_of_sep` |
| `surfaces` | `def:plk-standard-annulus` | Definition | `Topology.PL.Annulus.annulus` |
| `surfaces` | `def:plk-cobound-annulus` | Definition | `Topology.PL.TwistedBand.GeomBraid.CoboundAnnulus` |
| `surfaces` | `def:plk-twisted-band` | Definition | `Topology.PL.TwistedBand.GeomBraid.bandMap` |
| `surfaces` | `thm:plk-twisted-band-embedded` | Theorem | `Topology.PL.TwistedBand.GeomBraid.bandMap_embedded` |
| `surfaces` | `cor:plk-closure-cobound` | Corollary | `Topology.PL.TwistedBand.GeomBraid.closure_cobound` |

---

## 2. Underlying Lean 4 Modules Staged for `leanprover-community/mathlib4` (`42` Modules)

### 2.1 Foundational PL Complexes, Simplices, & Polygonal Links (`21` modules in `BraidKnotOctonion/`)
Target `mathlib4` namespace: `Mathlib.Topology.PiecewiseLinear.*` / `Mathlib.Geometry.Euclidean.Polygon.*`

- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLPolygonalLink.lean` — Closed polygons in $\mathbb{R}^3$, simplicity, polygonal links, elementary Reidemeister $\Delta$-moves (`DeltaMove`, `DeltaEquiv`), and standard unknot.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLListPolygon.lean` — List-backed polygon presentations and cyclic vertex indexing.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLCollinear.lean` — Collinear vertex geometry and segment subdivision invariants.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLDropVertex.lean` — Elementary vertex-removal $\Delta$-equivalence when the triangle disk avoids complementary edges.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLMoveVertex.lean` — Continuous single-vertex perturbations realized by finite sequences of $\Delta$-moves.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLVertexSlide.lean` & `PLGenericSlide.lean` — Generic vertex slides avoiding lower-dimensional strata.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLAffineEquivariance.lean` — Equivariance of simplicity and $\Delta$-equivalence under invertible affine transformations of $\mathbb{R}^3$.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLSubdivide.lean`, `PLBarycentric.lean`, `PLDerived.lean`, `PLTriangulation.lean` — Simplicial subdivisions, barycentric coordinates, and derived neighborhoods.
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/PLMaps.lean`, `PLCone.lean`, `PLConeMap.lean`, `PLStar.lean`, `PLSlice.lean`, `PLBall.lean`, `PLInscribed.lean`, `PLRegularNbhd.lean`, `PLC1Estimates.lean` — PL maps, cones, stars, links, regular neighborhoods, and piecewise-$C^1$ approximation bounds.

### 2.2 Geometric Braid Closures, Linking Numbers, & Embedded PL Surfaces (`18` modules in `BraidKnotOctonion/Topology/PL/`)
Target `mathlib4` namespace: `Mathlib.Topology.GeometricTopology.KnotTheory.*`

- `Topology/PL/PieceInjective.lean` — Edge-parametrisation piece-injectivity criterion for simple polygons and disjoint polygonal links.
- `Topology/PL/Unknot.lean`, `VertexMove.lean`, `ThinTriangle.lean`, `GeneralPosition.lean` — Paths of simple polygons, thin-triangle decomposition, and unknottedness of triangles and rectangles.
- `Topology/PL/BraidClosure.lean` & `BraidClosureUnknot.lean` — Explicit 3D polygonal geometric closure of Artin braid words (`GeomBraid.closureLink`), cycle-component correspondence, and Markov-I unknottedness of fixed strands.
- `Topology/PL/TriangleComplex.lean`, `Annulus.lean`, `TwistedBand.lean`, `SeifertSystem.lean` — Embedded PL triangle complexes, separating-function embedding criterion, standard PL annulus, and embedded twisted-band cobordism for pure 2-strand braid closures.
- `Topology/PL/SignedIntersection.lean`, `LinkingCount.lean`, `LinkingNumber.lean`, `LinkingWellDefined.lean`, `LinkingInvariant.lean`, `TetraIdentity.lean`, `HopfLink.lean` — Algebraic signed segment-triangle intersections, tetrahedral boundary identity, $\Delta$-invariance of Gauss/PL linking number, and linking number $\pm 1$ of the Hopf link.

### 2.3 Surface Intersection & Seifert Matrix Layer (`2` modules in `BraidKnotOctonion/Topology/Surface/` + `1` Diagram Module)
- `Topology/Surface/CurveIntersection.lean` & `Topology/Surface/SeifertMatrix.lean` — Homological curve intersection pairings and Seifert forms.
- `folio/quantum-observable-universe/lean/MathlibExt/LinkDiagramCode.lean` — Combinatorial oriented link diagrams and planar Reidemeister moves.
