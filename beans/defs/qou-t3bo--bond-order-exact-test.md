---
# qou-t3bo
$schema: bean/1.0.0
title: Exact test of body order equals jet degree for the deuteron and 4He
status: todo
type: task
priority: normal
tags:
    - braid-pullback-t3
created_at: 2026-12-15T20:30:00Z
updated_at: 2026-12-19T03:40:00Z
parent: qou-v2om
---

conj:bond-order-eq-jet-degree now has a defined left side, the cluster n-body terms V_n of def:cluster-n-body-term (Mobius inversion of the Markov traces of the sub-braids). The right side gr_n needs the jet-prefix filtration fixed by card 13 (Wedderburn block idempotents, conj:jet-prefix-gb-filtration).

Done when: gr_n is defined from that filtration, both sides are computed in exact arithmetic for the deuteron (A = 2) and 4He (A = 4), and the result (match or mismatch) is recorded in the block.

Issue #14939; owner card tap 17:28:14Z 2026-12-15 (card 8).
