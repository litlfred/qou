---
# qou-e28h
$schema: bean/1.0.0
title: Replace vacuous Lean for q-Rogers pentagon
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:50Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

prop:q-rogers-pentagon-archimedean is now proved in the narrative (O((q-1)^2) for real q>0 from the classical five-term identity, since 1/[n]_q is even in log q). The Lean ref QOU.BraidKnot.QRogersAnalyticContinuation is a class with an unspecified predicate. Formalise at least the termwise bound |1/[n]_q - 1/n| <= C n (log q)^2, or the full estimate, over R with -- Ref: [rogers1907] for the classical identity.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `QRogersPentagonEstimate.qRogers_pentagon_estimate` (the lean.ref) proves the full estimate: for compact K in (0,1)² one constant C bounds the remainder by C(q-1)² for all q ≥ 1/2.

Read on main at 11ee557d6c; not recompiled here.
