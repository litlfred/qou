---
# qou-nro6
$schema: bean/1.0.0
title: 'Tier-A producerless witnesses: write producers for the 4 paper-consumed ones (2 are computation.witness manifest contracts)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T14:40:52Z
updated_at: 2026-12-22T11:07:07Z
parent: qou-5vkl
---


## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — closed: all four Tier-A witnesses are addressed (lane D4, thread "Drain the stability backlog chores", qou-sfms)

Re-measured on qou main `11ee557d6c`.

- `docs/audits/2026-08-30-tier-a-producers-status.md`, 2026-12-19 section: *"With this, all four Tier-A witnesses are addressed."*
- `hecke-core-symbolic-migration`: producer `computations/substrate/hecke_core_symbolic_migration.py`; the witness now records `allPassed: true` (computedAt 2026-12-06). The failure that audit reported is gone.
- `whitehead-volume-identification`: producer wired (2026-08-30).
- `canonical-mass-table-242ppb`: finding, witness carries `auditOnly: true`.
- `4he-binding-full-pipeline`: finding, option 2 applied in `4d4ac8b4b4` (`auditOnly`, kept because `BraneGeometricResummation.lean` cites its divergence).

The mpf recomputation of the ⁴He un-damped tower stays optional, as the audit says ("open … as its own bean if anyone still needs the tower numerically"); nothing needs it now. Status → completed.
