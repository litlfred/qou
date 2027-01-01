---
# qou-eutb
$schema: bean/1.0.0
title: 'Prove the Euler number of the unit tangent bundle for smooth surfaces (lem:unit-tangent-euler-number)'
status: in-progress
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2027-01-01T19:30:00Z
parent: qou-pcg4
targets:
    - 'lem:unit-tangent-euler-number'
---
qou-n0wz was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
`OrientedTriangulation.euler_number_tangent` proves V - E + F for triangulated surfaces. Existence of triangulations of smooth surfaces and the comparison with the smooth tangent bundle are still cited.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Assigned: Work the backlog, lane 1.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## Scoping, 2026-12-26 (thread "Prove TL normal forms are a basis", session_0151ZZJzzBmrxzJFkLCriZmQ)

Measured against Radó PR #19785 (branch claude/rado-package-2026-12-26). The gap is four pieces, not one:

1. **Toolchain.** Radó is a standalone Lake package on Lean v4.32.2; qou is on v4.24.0, so no qou module can import it before a toolchain bump.
2. **Radó → OrientedTriangulation.** Radó's `FiniteTriangulation` gives triangles plus a homeomorphism `realization faces ≃ₜ X`, nothing more. `OrientedTriangulation` (QOU/Core/Cech/OrientedTriangulation.lean) also needs the combinatorial-surface facts (each edge in exactly two faces, each vertex link a cycle) and a coherent orientation. Getting those from the homeomorphism is a local-homology / invariance-of-domain argument that neither package has.
3. **Smooth comparison.** Radó's triangulation is topological, so its cone charts are not smooth and say nothing about the smooth unit tangent bundle. The comparison needs (a) a definition of the Euler number of a smooth oriented rank-2 bundle (Mathlib has no characteristic classes, so this is a new definition and needs an owner card), and (b) a smooth (Whitehead/Cairns) triangulation or a direct transition-function argument.
4. **Scope of Radó.** It covers compact connected Riemann surfaces. Going from a smooth oriented surface to a complex structure (isothermal coordinates) is a further theorem in neither package.

The block lem:unit-tangent-euler-number is already restated for triangulated surfaces and proved (owner card 2026-12-23), so this bean tracks only the smooth-surface extension.

## Route A progress, 2026-12-26 15:45Z

Owner/coordinator: route A (Radó triangulation → oriented combinatorial surface, inside the v4.32 package, no new definitions). Branch `claude/rado-closed-surface-2026-12-26` (from Radó PR #19785 head).

- Step 1 done (8c8c052cd9): `Rado/FanEdges.lean` — in a coned cell each spoke lies in exactly two faces, each rim edge in one. Sorry-free, standard axioms.
- Step 2, open: each segment of the `CellStructure` is a boundary sector of exactly two cell sides. Measured obstacles: the abstract `CellStructure` axioms do not say open cells are open in X, and Mathlib has no invariance of domain or Brouwer, so the abstract route needs "an embedded closed disc does not separate the plane" (not in Schoenflies-lean either; it has arc non-separation). The construction route (`ChartCells.chart_cells`: cells are insides of cycles, disjoint, union = open disc minus in-segments) gives openness for free, but needs a local crosscut argument at an interior point of each segment, and a cross-chart match for segments on a chart circle (inside side from chart m, outside side from another chart, after the deduplication in `GlobalCells`). Estimate: multi-day Lean, ~1–2k lines.
- Step 3, open: vertex links are single cycles; coherent orientation from the complex charts.
- Step 4, open: port OrientedTriangulation + the V − E + F tangent-degree theorem (qou cone: 135 modules, ~10.6k lines) to v4.32, or wait for the toolchain bump (PR 16027, parked).

## Route A progress, 2026-12-26 (steps 2 and 2b done)

Branch `claude/rado-closed-surface-2026-12-26` (stacked on PR 19785), package `tools/lean-rado`, all sorry-free, axioms propext / Classical.choice / Quot.sound only, full `lake build` green (2937 jobs).

- Step 2 done (commits 8a61a6945b, 8c7cf643c8): `exists_cellStructure_twoSided`, a cell structure in which every segment borders exactly two cell sides (`Rado/TwoSides.lean`, `SphereSides.lean`, `FaceSides.lean`, `GlobalCellsTwoSided.lean`).
- Step 2b done (commit 2c38e6f6fe): `CellStructure.card_edge` in `Rado/TriEdges.lean`: for a two-sided cell structure every edge of the assembled triangulation lies in exactly two triangles.
- Next: step 3 (vertex links are single cycles, orientation), step 4 (port V-E+F Euler theorem to v4.32 or wait for toolchain bump PR 16027). Math PR still needs the owner's card.

## Step 3, link half done (2026-12-26, commit cb37d8b79b)

- `FiniteTriangulation.link_connected` (`Rado/LinkConnected.lean`): in any finite triangulation of a space whose points have small open neighbourhoods with preconnected punctured versions, any two triangles at a vertex are joined by triangles at it sharing edges through it. `link_connected_of_charted` discharges the local hypothesis for any space charted on ℂ (`Rado/PuncturedChart.lean`). With `card_edge` (each edge in two triangles) this makes each vertex link one cycle. Sorry-free, standard axioms.
- Orientation half, measured: still open and the hardest item left. Neither the cell structure nor `chart_cells` tracks the direction of the bounding cycles, so coherence across a segment (the two sides run it in opposite directions) needs either a left/right-side theory for Jordan cycles in a chart plus the fact that holomorphic chart changes keep that side, or a degree/winding argument. Neither is in Mathlib v4.32 or schoenflies-lean. Multi-day.

- 2026-12-26: owner tapped "open the PR now". Issue #20007, PR #20008 (steps 1–3a, stacked on #19785).

## Step 3b (orientation) scoping, 2026-12-27

Measured, no Lean written yet. The coherent orientation needs, at some point, that the side a cell lies on relative to its boundary direction is the same all the way round the cell. Every route found needs a piece that is not in Mathlib v4.32, schoenflies-lean or this package:
- (R1) Per-sector local orientation. Fix the side at each segment's interior in that segment's own chart, using `SphereSides`. Rim coherence then comes free, but spoke coherence needs the local corner picture at each vertex. The generic radii (`Generic.lean`) give only finitely many crossings, not transversal ones or no triple points, so that picture would first need a stronger genericity lemma plus the implicit function theorem on chart changes.
- (R2) Winding numbers. Homotopy lifting through the exp covering exists in Mathlib (`Topology/Homotopy/Lifting.lean`). The step "a Jordan cycle winds ±1 round its inside points" is degree theory and is not there.
- (R3) A degree of the disc embedding `Φ f`: needs homology or degree theory.
Estimate: weeks, not days. Parked behind the next drainable bean unless the owner prioritises it. Steps 1–3a are in PR #20008.
Estimate: weeks, not days. Parked behind the next drainable bean unless the owner prioritises it. Steps 1–3a are in PR #20008.

## 2027-01-01 19:30Z PR #20008 closed unmerged (owner cleanup, "100% superseded")
Checked origin/main: none of FanEdges, TwoSides, SphereSides, FaceSides, GlobalCellsTwoSided, TriEdges, PuncturedChart, LinkConnected exist, and no theorem says each edge lies in exactly two triangles (card_edge) or that vertex links are connected (link_connected_of_charted). Work is preserved on branch claude/rado-closed-surface-2026-12-26 at cb37d8b79b (Lean v4.32; main is now v4.35). Port waits on the owner.
