---
# qou-sdx0
title: 'Milestone: saddle locations in exact form — strangle the non-exact forms'
status: todo
type: milestone
priority: high
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
---

Owner, 2026-12-04 18:50Z (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMXikR6ik4sopc4Cf2PwYEk6), verbatim: "do we have exact forms for locaiton of saddle points? if not that's a bean.... need audit/strangulation milestone for non-exact forms"; 18:52Z: "and anything new comes in gets a QA for non-excat forms." "(treat like transcental/divded powers/analyic/etc...)".

Exact = closed form over Q, Q(zeta), rational multiples of pi, radicals, or a named root of an explicit Z-polynomial with a root selector, with the critical equation proved there.

Audit: docs/audits/2026-12-04-saddle-exactness-audit.md. Ratchet: scripts/saddle-exactness-audit.py --check (baseline scripts/saddle-exactness-baseline.json, exclusions scripts/saddle-exactness-exclusions.json; strict lean-qa row `saddle-exactness`, warn row `saddle-exactness-prose` for paper + compute). Count at introduction: lean 42 files / 89 hits, paper 8 / 8, compute 82 / 214. Drains only.

Children: qou-sdx1 (5_2 saddle-offset zero), qou-sdx2 (5_2 saddle-pair collision), qou-sdx3 (nine-strand beta saddle), qou-sdx4 (lepton-bundle Nahm saddles), qou-sdx5 (exposition + compute drain). Sits beside the stability epic qou-5vkl.
