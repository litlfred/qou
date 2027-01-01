---
id: qou-kg5v
title: Post-split KG backfill onto folio/meqou-* replacing 39 retired Dec 26-29 pre-split PRs
status: todo
type: task
priority: normal
created_at: 2027-01-01T20:00:00Z
updated_at: 2027-01-01T20:00:00Z
---

## Origin & Owner Ruling
Logged per owner Option 1 tap (2027-01-01): bulk-closed all 39 Dec 26-29 pre-5-volume-split KG-backfill PRs zero-loss (remote branches preserved) because all 39 targeted the deleted single-paper directory `folio/quantum-observable-universe/` (8,500-9,200 commits behind `main`) and added `0` novel Lean proofs.

## Retired Pre-Split KG-Backfill PRs (`39` total; branches preserved on GitHub)
- **Batch 1-2 (`19` PRs):** `#19716`, `#19720`, `#19777`, `#19778`, `#19799`, `#19800`, `#19801`, `#19864`, `#19915`, `#19956`, `#19968`, `#19970`, `#19974`, `#19975`, `#19981`, `#20001`, `#20002`, `#20003`, `#20121` (with strict ancestors `#20022`, `#20061` already closed into `#20121`).
- **Batch 3-5 (`20` PRs):** `#19735`, `#20120`, `#20123`, `#20126`, `#20127`, `#20128`, `#20129`, `#20170` (duplicate `KohnoThm128TypeAProof.lean` deletion tracked/extracted separately), `#20251`, `#20273`, `#20333`, `#20384`, `#20406`, `#20423`, `#20424`, `#20425`, `#20522`, `#20537` *(note: `#20537` was reopened onto 5-volume layout and merged `2027-01-01`)*, `#21479`, `#21484`.

## Scope When Executed
Run a fresh, clean KG-backfill pass directly against the current 5-volume `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/` layout (respecting Vol 0/1 particle-free rules, `kg-update-check.sh --check`, `paper-preflight.sh`, and `lean-build-coverage.py`) for any remaining uncovered `lean.ref` theorems listed in those 39 branches.
