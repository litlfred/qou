---
# qou-geo8
$schema: bean/1.0.0
title: 'Podleś sphere: write up which icosahedral symmetries are proved impossible at q ≠ 1, with sources read in full'
status: completed
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T06:20:00Z
parent: qou-geoc
---

Refuted routes, to be written down once so nobody repeats them:
1. A₅ or 2I as a quantum subgroup of SU_q(2): impossible for q ≠ ±1 (Podleś 1995, Thm 2.1); returns at q = −1 (Prop. 2.4).
2. A₅ by quantum isometries of S²_q: the universal isometry group is SO_μ(3) (Bhowmick–Goswami, arXiv:0810.0658).
3. A module category with the affine Ẽ₈ graph at q not a root of unity, including q₀ (Etingof–Ostrik, math/0302130). **Read only through a summary; read the paper.**
4. Off-axis rotations as linear maps from q to 1/q (`QuantumPlaneFrobenius.subst_forces`).
What replaces A₅ at a root of unity is the E₈ module category at q = e^{iπ/30} (Kirillov–Ostrik), which has no group, no space and no tiling.
Algebraic (not C*) version still open: `2026-12-14-algebraic-podles.md`.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

Each no-go has its exact statement, hypotheses, range of q and source, and Etingof–Ostrik is read directly.

## Material, 2026-12-27

Which result covers which sphere is tabulated in §2 of [the audit note](https://github.com/litlfred/qou/blob/claude/project-thread-tghqa0/docs/audits/2026-12-27-podles-family-bring-cayley-closed-traces.md). Left for this item: read Podleś 1995 and Etingof–Ostrik in the source, and the c = 0 case of Bhowmick–Goswami.

## Verdict, 2026-12-27

Sources read. The table with sphere and range of q is §5 of `/mnt/project-files/bring-geometry-2026-12-27/how-cover-and-sphere-meet.md`. Bhowmick–Goswami covers every finite c ≥ 0, the standard sphere included. Lean and note are written; the pull request waits for litlfred.

## Pull request, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) carries the Lean, the scripts and the note `docs/audits/2026-12-27-bring-cover-meets-sphere.md`.

## Merged, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) is on main. The table is §5 of `docs/audits/2026-12-27-bring-cover-meets-sphere.md`.
