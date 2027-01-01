---
$schema: bean/1.0.0
id: qou-kg5v
title: Post-split KG backfill onto folio/meqou-* (non-nuclear only; nuclear files excluded)
status: todo
type: task
priority: normal
created_at: 2027-01-01T20:00:00Z
updated_at: 2027-01-01T20:03:00Z
---

## Origin & Owner Rulings
1. **2027-01-01 (Option 1 tap):** Bulk-closed the Dec 26-29 pre-5-volume-split KG-backfill PRs zero-loss (remote branches preserved) because they targeted the deleted single-paper directory `folio/quantum-observable-universe/` (8,500-9,200 commits behind `main`) and added `0` novel Lean proofs. (`#20537` was subsequently reopened onto the 5-volume layout and merged `2027-01-01`.)
2. **2027-01-01T20:02Z (Nuclear Exclusion — STRICT):** Per owner instruction, **DROP ALL NUCLEAR FILES from this queued fresh backfill.** The QOU project is writing the paper pages for the **249 nuclear Lean files** that do not yet have pages. Do **NOT** generate or backfill paper pages for any nuclear Lean files under this bean (`QOU/Nuclear/*` and any nuclear-sector modules are strictly out of scope).

## Excluded Nuclear PRs (Owned by QOU Project — Do NOT Backfill Here)
- `#20537` (`MERGED`): Nuclear: mean crossings, mirror traces and colour (3 blocks); the Coulomb exclusion needs all sixteen sectors

## Remaining In-Scope Retired Pre-Split PRs (Non-Nuclear Only; branches preserved on GitHub)
`#19716`, `#19720`, `#19777`, `#19778`, `#19799`, `#19800`, `#19801`, `#19864`, `#19915`, `#19956`, `#19968`, `#19970`, `#19974`, `#19975`, `#19981`, `#20001`, `#20002`, `#20003`, `#20121`, `#19735`, `#20120`, `#20123`, `#20126`, `#20127`, `#20128`, `#20129`, `#20170`, `#20251`, `#20273`, `#20333`, `#20384`, `#20406`, `#20423`, `#20424`, `#20425`, `#20522`, `#21479`, `#21484`
*(Note: `#20170`'s duplicate `KohnoThm128TypeAProof.lean` deletion is tracked/extracted separately; `#20022` and `#20061` were strict ancestors of `#20121`.)*

## Scope When Executed
Run a fresh, clean KG-backfill pass directly against the current 5-volume `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/` layout **for non-nuclear uncovered `lean.ref` theorems ONLY** (strictly excluding all 249 nuclear Lean files owned by the QOU project; respecting Vol 0/1 particle-free rules, `kg-update-check.sh --check`, `paper-preflight.sh`, and `lean-build-coverage.py`).
