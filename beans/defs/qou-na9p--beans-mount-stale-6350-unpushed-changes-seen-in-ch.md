---
# qou-na9p
$schema: bean/1.0.0
title: 'Beans mount stale: ~6,350 unpushed changes seen in child mounts; children fast-forwarded cat/cat-harness/beans directly'
status: todo
type: bug
priority: normal
created_at: 2026-11-30T13:41:37Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-w3yy
---

Reported 2026-11-30 by the ν_q research child (session_01EucfRm6SxmV46zcaaJMjVb) for route B and its KMO child: their local beans mount (state:mount) showed ~6,350 unpushed changes from other sessions, so they wrote beans as fast-forward commits on cat/cat-harness/beans instead of branch-store push --id beans / state:push. Investigate: why fresh mounts carry other sessions' unpushed edits (stale mount base? expect mismatch?), and whether any bean edits were lost or duplicated. Owner: platform mount (cat-harness-tools state-mount / branch-store). Parent: handover qou-bes8.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.
