---
# qou-6hun
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.BringsSurface (59 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:29Z
updated_at: 2026-12-25T15:45:00Z
parent: qou-qm2d
---

Library modules in topic `QOU.BringsSurface` with no block in the paper: 59 need a block, 22 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.BringsSurface`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-25 thread "Add Selberg trace and Ruelle zeta to Lean"
Claimed batch: the Selberg cluster (BringSelbergZetaFormal, BringLengthSpectrum). Blocks go on a branch; one owner card before any PR.
