---
# qou-luez
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Confinement (106 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:28Z
updated_at: 2026-11-28T20:58:28Z
parent: qou-qm2d
---

Library modules in topic `QOU.Confinement` with no block in the paper: 106 need a block, 25 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Confinement`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 11:58Z — claimed
Thread "Drain work items on epics". Triage first (helpers vs blocks), then the blocks go on a card for the owner.

## 2026-12-26 12:15Z
Triage: /mnt/project-files/kg-backfill-2026-12-25/confinement-triage.md (134 modules: B31 H23 W20->11 blocks, I60; D16 R22 N14 E5). Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMTKzYbRoTAtxYsfLqsr9rv4 (rec 10 blocks: W2+W3 merged, W9 waits for MassTheory LinearLayoutNoBulk). Later cards: 22 retire candidates, relinks list, interpretive modules. Split with sibling: FluidDynamics (qou-r6wy) taken by another thread; Observations (qou-qzlg) next for this thread.
