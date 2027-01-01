---
# qou-kle6
$schema: bean/1.0.0
title: 'Identify the zeta_5 pentad coordinate w with the spectral ratio eta (the open part of conj:klein-bring-icosahedral-bridge)'
status: todo
type: task
priority: normal
tags:
    - conjecture
parent: qou-pcg4
created_at: 2026-12-22T18:53:05Z
updated_at: 2027-01-01T05:05:00Z
targets:
    - 'conj:klein-bring-icosahedral-bridge'
    - 'thm:klein-icosahedral-quotient'
    - 'rem:braid-group-action'
---

The part of the conjecture that is Klein's theorem is proved in Lean (qou-kle5, thm:klein-icosahedral-quotient). Open: the pentad acts on the base ratio w = x0/x1, the colour trefoil on the spectral ratio eta (rem:braid-group-action); the conjecture is that one Moebius identification carries both into the same icosahedral action.

## Done when

A precise statement of the identification is written in the block, and proved or refuted in Lean over a field with a primitive 5th root of unity.

## 2027-01-01 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2027-01-01 (PR #22392, owner card relayed by swarm manager #2): conj:klein-bring-icosahedral-bridge split into prop:klein-bring-icosahedral-bridge (cited; parities in Lean) and rem:klein-bring-icosahedral-reading. The open identification w <-> eta now lives in the remark. Stays open.
