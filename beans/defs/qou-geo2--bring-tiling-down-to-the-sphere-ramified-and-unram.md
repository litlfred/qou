---
# qou-geo2
$schema: bean/1.0.0
title: 'Bring tiling down to the sphere: ramified and unramified halves of the 24 pentagon centres (Lean and paper)'
status: completed
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T06:20:00Z
parent: qou-geoc
---

By hand (`joint-diagram.md` §6), from Lean facts `DegreeThreeFromQuadric` and `IcosahedralBranchedCoversG2`:
- the 24 pentagon centres are the full fibre over the 12 icosahedron vertices, one ramified and one unramified point each, so they split 12 + 12, and odd permutations swap the halves;
- the 30 vertices of the {5,4} tiling lie over the 30 icosahedral edge midpoints, one in each fibre;
- the 60 edge midpoints lie over generic points;
- the order-4 rotations are odd, so they swap the two rulings and do not descend to ℙ¹;
- Bring/A₅ = S²(2,5,5) → ℙ¹/A₅ = S²(2,3,5) has degree 3 and is not an orbifold cover (Euler characteristics −1/10 and 1/30).

Already in Lean: `BringLiftedTriangulation` (`covers_icosahedron`: a simplicial 3-sheeted cover of the icosahedron, v ↦ v mod 12) and `IcosahedralBringIndexTwo`. The isomorphism of that triangulation with the dart model of the Bring map is **not proved** (audit 2026-11-29-bring-icosahedral-volume-options).
Related pages: `bring-kepler-small-stellated.md`, bean qou-0ig1.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The 12 + 12 split, the 30-over-30 statement and the swap by odd permutations are proved in Lean over the dart model, and the comparison of `BringLiftedTriangulation` with the dart model is proved.

## Verdict, 2026-12-27

**Proved in Lean** (`BringPentagonsFiveCycles`): the pentagons are the 24 five-cycles of S₅, split 12 + 12 by A₅, with the map x ↦ x or x². The comparison with `BringLiftedTriangulation` is included. The 30-over-30 statement is covered by the four-cycles. §2 of `/mnt/project-files/bring-geometry-2026-12-27/how-cover-and-sphere-meet.md`. Lean and note are written; the pull request waits for litlfred.

## Pull request, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) carries the Lean, the scripts and the note `docs/audits/2026-12-27-bring-cover-meets-sphere.md`.

## Merged, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) is on main. The dart model `BringMapChain` is S₅ with right multiplication by S and A, which is what `face` and `vert` are built on, so the comparison is with it.
