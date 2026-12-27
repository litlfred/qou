---
# qou-geoo
$schema: bean/1.0.0
title: 'Dirac operator through the deformation from Bring cone to SU_q(2)'
status: in-progress
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T06:20:00Z
parent: qou-geoc
---

Dropped after 2026-12-04 (`2026-12-04-bring-su2-weyl-deformation-duality.md`, "Next test" and B1 to B4). The paper's operator has no spinor module there, so it cannot equal the Dąbrowski–Landi–Sitarz–van Suijlekom–Várilly operator as defined; the bridge q⁻¹D + ħ_q∂ is conditional. Later Lean files `PodlesSpinorDirac`, `PodlesSpinorModule` and `Woronowicz3DKostantSpinor` may close part of this; check them first.
On Bring, the S₅-invariant Dirac operator has zero kernel (cited criterion).
Not computed: which Dirac eigenspaces of S³ at q = 1 carry A₅-invariants under the twisted two-sided action.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The operators are compared as defined today, and the twisted A₅-invariants are computed at q = 1.

## Verdict, 2026-12-27

At q = 1 **no Dirac eigenspace of S³ has an A₅-invariant**, because −1 in 2I acts as −1. The eigenvalues +3/2 and −3/2 carry the two 2-dimensional representations, exchanged by odd permutations. §4 of `/mnt/project-files/bring-geometry-2026-12-27/how-cover-and-sphere-meet.md`. Left: whether `PodlesSpinorDirac` is the Dąbrowski–Sitarz operator up to a factor.

## Pull request, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) carries the Lean, the scripts and the note `docs/audits/2026-12-27-bring-cover-meets-sphere.md`.

## Merged, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) is on main. The A₅-invariants at q = 1 are done. Left: whether `PodlesSpinorDirac` is the Dąbrowski–Sitarz operator up to a factor.
