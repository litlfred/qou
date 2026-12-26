---
# qou-bun3
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.BraidsAndKnots (326 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2026-12-26T22:10:00Z
parent: qou-qm2d
---

Library modules in topic `QOU.BraidsAndKnots` with no block in the paper: 326 need a block, 58 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.BraidsAndKnots`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 22:10Z claimed
Claimed by thread "Drain work items on epics" (Carl 22:07Z "Keep draining"). Plan as for qou-whlc: shard triage, blocks for clean unblocked theorems only, independent review, one card before PR.
