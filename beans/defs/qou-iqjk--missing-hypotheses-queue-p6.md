---
# qou-iqjk
$schema: bean/1.0.0
title: Missing-hypotheses queue (P6)
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:16:24Z
updated_at: 2026-12-15T03:45:00Z
parent: qou-5vkl
---

Groups the machine-generated 'Missing-hypotheses queue' beans for P6 (owner decision 4, 2026-10-04: group, do not close). Each child is one queue item.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — completed (milestone drain, batch D reconcile)
This bean only groups the P6 missing-hypotheses queue items. Its one child, `qou-b1iz` (atomic NF witness missing hypotheses), is completed, and no other bean names this one as parent. Nothing is left to group. Sibling queues `qou-uot9` (P3hon) and `qou-jc9f` (P3) are separate beans and stay open.
