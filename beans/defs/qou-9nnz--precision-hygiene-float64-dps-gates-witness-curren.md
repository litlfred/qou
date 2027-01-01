---
# qou-9nnz
$schema: bean/1.0.0
title: 'Precision hygiene: float64, dps, gates, witness currency'
status: todo
type: epic
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-10-04T15:09:59Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-10v9
---

Sub-epic P1.PREC of PROGRAM: L2 at 1 ppQ (mass and binding accuracy) (work-plan reorganisation 2026-10-04).

## Round 85 Progress (PR #8395)
- Branch: `feat/round85-ggmstep-idemtrace-twoterm-eigensq-unitmod-43c1`
- Commit 1 (code + probe): `4103b27750247f45abd9da411449897b55423ff9`
- Commit 2 (witness): `0b78d3fa642f030c9f702df899938c1a0f6021df` (`scriptSha256 = ca001053ab02413fb88b46bac992e2fe195beece1f88e3e47eda2323f11e5732`)



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Precision/witness-hygiene group: card "Drain the mechanical precision beans now as non-math PRs?" posted in the thread (rec. A; ep6t, fiiz, cd2y stay owner-gated).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Retired `qou-cdx1` (Convention-C excision milestone; Convention D canonical across production per 2026-08-15 ruling & `docs/coordination/convention-d-migration-status.md`). Preserved historical rulings/diagnostics (`qou-4bmc`, `qou-5h5x`, `qou-p6sj`, `qou-dchz`, `qou-wgta`), moved `qou-4cu3` ($q$-integer convention axis) here, and grouped all 11 remaining live Convention-D witness/Gram/probe gaps under sub-epic `qou-9nd1`.
- Re-homed `qou-9f1c` (Issues-Cluster-1: Precision Gates / CODATA-2022) from retired `qou-xip2`.
