---
# qou-geok
$schema: bean/1.0.0
title: 'Is SU(2)/U(1) the sphere of directions in space? Derive or name the reading'
status: in-progress
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T07:00:00Z
parent: qou-geoc
targets:
    - 'def:exceptional-divisor'
---

The paper nowhere identifies ℙ¹ or the Podleś sphere with directions in space or with the celestial sphere (searched). What holds: rank-one matrices M = λλ̃ᵀ are the complex light cone, Bring lies on it, and the degree-3 map keeps the spinor λ up to scale, so a null direction and not a space-time position. The Podleś sphere as a q-celestial sphere is a reading.
Unstated rule, sent to the implicit-rules thread.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The identification is derived from the postulates, or put to litlfred as a named choice.

## Verdict, 2026-12-27

At q = 1 the sphere S_p of `def:exceptional-divisor` is the sphere of directions at p, and for M = SU(2) it is SU(2)/U(1) with the Reeb axis marked (Lean, `DirectionSphere`). At q ≠ 1 only the Reeb axis stays sharp on the standard Podleś sphere, a circle on the equatorial one. Bring's degree-3 map lands on this sphere only under the reading that its four coordinates are space-time (rows N34 and N64). §2 of [the note](https://github.com/litlfred/qou/blob/claude/project-thread-8y8wzj/docs/audits/2026-12-27-bring-base-divisor-directions.md), on a branch, no pull request yet.
