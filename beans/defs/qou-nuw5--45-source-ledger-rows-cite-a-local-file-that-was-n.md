---
# qou-nuw5
$schema: bean/1.0.0
title: 45 source-ledger rows cite a local file that was never committed (43 'verified-clean') — re-fetch or downgrade
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:00:20Z
updated_at: 2026-12-24T01:36:00Z
parent: qou-5vkl
---


## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22: claimed
Thread "Work the backlog, lane 1 of 3 (evening)". arXiv is reachable from this container, so the arXiv papers among the 40 `uploads/` rows can be re-verified.

36 of 40 rows re-pointed to arXiv (title and first author matched), patch lane1-bib-ledger.patch in project files, PR to follow. Left: gromov1982, klein1888, mostow1968, pham1965, and the 13 qou-private rows.

## 2026-12-22
PR #17310 merged: the 36 arXiv rows are re-pointed. Left: the 4 non-arXiv and 13 qou-private rows.

## 2026-12-24: claimed
Claimed by thread "Drain the exposition backlog lane": the 17 rows left after PR #17310.

All 17 files found, and two more for `fixed` and `partial` rows: five on the unmerged intake branch, fourteen in qou-private. Rows re-pointed on branch `claude/source-ledger-last-rows` (PR closes issue #17308). Close this item when it merges.

PR #18593 merged. No row that claims a check cites a file that cannot be found. Completed.
