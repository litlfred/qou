---
# qou-std2
$schema: bean/1.0.0
title: 'Standard form of the rank-two duality pairing, over a commutative ring'
status: completed
type: task
parent: qou-pddf
priority: normal
created_at: 2026-12-23T15:58:29Z
updated_at: 2026-12-24T01:35:00Z
---

Owner 2026-12-23: If a proof is over a field, reprove COMMRING r.

Lane R5-N7. Item 2 of prop:transcription-fibre-rank-two was over an ordered field. Proved in Lean over a commutative ring (MathlibExt/RankTwoPairing.lean, MathlibExt/TranscriptionFibreRankTwo.lean) on branch tmp-stdform: the standard form exists exactly when the kernel of E + q^-1 E^T is free. Waiting for the owner's card.

2026-12-23T22:22Z: PR https://github.com/litlfred/qou/pull/18548 (issue 18547) is open.

2026-12-24: merged in PR 18548.
