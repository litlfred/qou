---
# qou-bf19
$schema: bean/1.0.0
title: 'Stale: complex-volume table still calls Q_beta bar-odd (excised 2026-11-15); needs owner OK'
status: completed
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-11-22T10:47:45Z
updated_at: 2026-12-15T13:15:04Z
parent: qou-wxhi
---

FINDING 2026-11-22: sec:complex-volume-intro (mass-endomorphism/complex-volume-intro.md), table "Real shadow correspondence", row "bar-parity", calls Q_beta = Im V "bar-odd (sigma-anti)" and pairs it with sinh lambda. AGENTS.md records that this description was EXCISED by owner ruling 2026-11-15 (D-W2): no Q_beta functional on record has a definite bar parity (audit docs/audits/2026-11-15-one-sided-weak-vertex.md s4; open question bean qou-hlx8). So that row (and possibly the same claim in conj:binding-qbeta-complex-volume) is stale.

ACTION: scope or remove the bar-odd label on the Q_beta row. This edits content blocks and is NOT exempt under the ask-owner rule (not a precision fix; arguably corpus-derived from the 2026-11-15 ruling, but the owner has not been asked). Waiting on owner OK. Not started.

## 2026-12-15
Owner card M tap 13:02Z "Yes, all three". Fixed in PR #14702 (issue #14701). Completed once it merges.
