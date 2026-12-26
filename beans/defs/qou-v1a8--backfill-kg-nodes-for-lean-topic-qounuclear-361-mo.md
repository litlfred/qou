---
# qou-v1a8
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Nuclear (361 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2026-12-26T13:15:20Z
parent: qou-qm2d
---

Library modules in topic `QOU.Nuclear` with no block in the paper: 361 need a block, 2 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Nuclear`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26T13:15:20Z — claimed
Thread "Write paper blocks for the physics clusters". The topic now has 669 uncovered modules. Working cluster by cluster, one PR and one owner card per cluster. First: alpha preformation and decay (QOU.Nuclear.Alpha*). Other threads may take a later cluster: name it here first.

## 2026-12-26T13:33Z — alpha cluster drafted
Branch claude/nuclear-kg-backfill-alpha-2026-12-26: 8 results, 3 helper labels, and a fix to scripts/lean-decl-modules.py (names with a universe list), which removes 5 modules already in the paper from the backlog. PR waits for the owner card. Next cluster: nucleon and neutron modules.
