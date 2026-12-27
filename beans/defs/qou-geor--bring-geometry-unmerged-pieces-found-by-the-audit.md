---
# qou-geor
$schema: bean/1.0.0
title: 'Bring geometry: unmerged pieces found by the audit, to salvage or close'
status: in-progress
type: task
priority: low
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T11:30:00Z
parent: qou-geoc
---

The audit looked for geometry that was started and dropped. Of 467 branches with geometry names, 430 have a merged PR. The other 37 have none. The ones with geometric titles were compared with main, and most of their files are already there (the A₅ functor probes of PR #1975, the colour-arena files of #2500, the lifting-obstruction probe of #8150, the stabiliser table of #12075, `ChartStep.lean` of #8750).
Not on main under a name I could find:
- PR #2490: Lean for the Hopf moment map ℝ⁴ → ℝ³ and its A₅-equivariance, for the keystone qou-zcjg.
- PR #362: a 3D view of the colour tubes on Bring (may help qou-geos).
- branch `claude/bridge-a-scope-note-2026-11-21`: one commit, a scope note in `BridgeADeligneKZ.lean`.
Not compared file by file: the Bridge A, round-N and keystone branches without a geometric title.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

Each item is merged with litlfred's consent, recorded as superseded, or closed.

## Verdict, 2026-12-27

PR 2490 and 2491: salvaged over any commutative ring in `DirectionSphere`. PR 362: branch points in the wrong place, not salvaged. The Bridge A note is superseded. Branches without a geometric title were not compared. §4 of [the note](https://github.com/litlfred/qou/blob/main/docs/audits/2026-12-27-bring-base-divisor-directions.md), merged with PR 20505.

Stays open only for the branches without a geometric title, which nobody has compared.
