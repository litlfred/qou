---
# qou-geom
$schema: bean/1.0.0
title: 'Does the Reeb Laplacian commute with S₅, and is the full twist the Reeb holonomy?'
status: completed
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T06:20:00Z
parent: qou-geoc
---

`HeckeReebHolonomyLaplacian` treats the full twist as Reeb holonomy; that is a modelling statement, not a theorem about the geometry. Whether the Reeb Laplacian commutes with S₅ was not checked. On the cone, S₅ moves the Reeb triad under every identification (`BringConeA5Obstruction`, audit D2), so only a twisted statement can hold there. On UT(Σ₄) the action is by isometries.
Related: qou-t3of, qou-y2ko, qou-rydq.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

Commutation is proved on UT(Σ₄), or the exact twist is given for the cone.

## Verdict, 2026-12-27

**S₅ commutes with the Reeb flow on UT(Σ₄)**, and with the geodesic and horocycle flows (Lean, `rightMul_smul`). By hand: the full twist of B₃ and one turn of the fibre are the same central element of the universal cover of SL₂(ℝ). §3 of `/mnt/project-files/bring-geometry-2026-12-27/how-cover-and-sphere-meet.md`. Lean and note are written; the pull request waits for litlfred.

## Pull request, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) carries the Lean, the scripts and the note `docs/audits/2026-12-27-bring-cover-meets-sphere.md`.

## Merged, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) is on main. Commutation on the unit tangent bundle is `rightMul_smul`.
