---
# qou-9ckr
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic MathlibExt (294 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2026-11-28T20:58:27Z
parent: qou-qm2d
targets:
    - 'def:octonion-algebra'
---

Library modules in topic `MathlibExt` with no block in the paper: 294 need a block, 1 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic MathlibExt`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-27 05:5xZ claimed
Claimed by thread "Drain work items on epics" (Carl 22:07Z Dec 26 "Keep draining"). Plan as for qou-bun3: shard triage, blocks for clean theorems only, independent review, one card before PR.

## 2026-12-27 10:4xZ
Triage of all 1,974 modules: /mnt/project-files/kg-backfill-2026-12-25/mathlibext-shard{1..8}-triage.md (about 70 candidate blocks). Batch 1 = PR 20522 (16 blocks, Carl tap 10:42Z). PR 20483 fixes 5 broken speculative lean.refs. Next batches wait for Carl to see batch 1 (coordinator). Follow-ups: relinks and R? lists in the triages; HochschildSeparableHomology docstring names 2 nonexistent theorems; def:octonion-algebra stale upper-bound note.
