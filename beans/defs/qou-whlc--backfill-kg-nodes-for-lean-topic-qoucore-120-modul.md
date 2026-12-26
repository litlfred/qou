---
# qou-whlc
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Core (120 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2026-11-28T20:58:27Z
parent: qou-qm2d
---

Library modules in topic `QOU.Core` with no block in the paper: 120 need a block, 47 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Core`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 16:10Z — claimed
Thread "Drain work items on epics". Triage first (helpers vs blocks), then blocks drafted on a branch, card before PR.
