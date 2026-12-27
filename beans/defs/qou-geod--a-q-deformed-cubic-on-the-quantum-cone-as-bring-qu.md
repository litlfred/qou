---
# qou-geod
$schema: bean/1.0.0
title: 'A q-deformed cubic on the quantum cone as Bring quantum coordinate ring, and what O_q of Bring becomes at q ≠ 1'
status: in-progress
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T04:30:00Z
parent: qou-geoc
---

Being worked by thread "Build a quantum space keeping Bring's symmetries" (cmsg_01H9cBvdoT3vcjHkS7QAyTqg6cQKjU1Utd5CPYAJ2PuoiQ), routes 1b and 1c. Start from the Lean files `BringCanonicalRing/*` and `ConeSection`, and from `quantum-observable-universes/brings-coordinate-ring.md`, whose ring may collapse at q ≠ 1.
Earlier candidate, with A₅ only on the central coordinates: base change along the Frobenius at q = e^{iπ/5} (`QuantumPlaneFrobenius.frobenius`).

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

A q-cubic exists with a stated symmetry group, or is proved not to; and the paper's coordinate ring is shown flat or collapsed at q ≠ 1.

## Verdict, 2026-12-27

**Both failed.**

- 1b. Every graded deformation of Bring's canonical ring that is flat in each degree is commutative, because H⁰(B, T_B) = 0 (by hand; the space of brackets is 0 modulo 7 and modulo 1000003, computed). No normal cubic in the quantum cone specialises to Bring's cubic when q is not a root of unity (by hand).
- 1c. The page's ring O_q(B) collapses: dimension at most 16 whenever 1 − q is a unit, over any commutative ring (Lean, `QuantumPowerSumCollapse.lean`, not on main yet), and 10 at the generic q tried (computed).

Left: the Lean goes to main, and about eight pages use O_q(B) as if it were a curve (listed in §1c of the source). That thread asks litlfred about them.

Source: `/mnt/project-files/quantum-bring-2026-12-27/results.md` (thread "Build a quantum space keeping Bring's symmetries"), recorded here at that thread's request.
