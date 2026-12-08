---
# qou-vn63
$schema: bean/1.0.0
title: Re-run and drain the genuinely-stale B-population producers
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T15:06:29Z
updated_at: 2026-11-29T10:23:22Z
parent: qou-5vkl
---

Drained 5 of 20 PRIMARY candidates (B cleared in all 5). The other 15 are blocked: 6 on absent upstream witnesses (qou-f8rr), 2 on real producer defects (qou-ozts, qou-s7g0), 3 unmeasured timeouts (qou-m8s9), 3 UNCHANGED (nothing to drain), 1 legit-muon.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-28 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
