---
# qou-kle5
$schema: bean/1.0.0
title: 'Prove Klein: A5 acts on P^1 with quotient P^1 and stabilisers 5, 3, 2 (conj:klein-bring-icosahedral-bridge)'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-22T18:30:59Z
updated_at: 2026-12-22T18:30:59Z
---

The block conj:klein-bring-icosahedral-bridge is a known theorem of Klein (1884, cited as klein1888), its Lean class is satisfied by A5 acting on Fin 5 over a one-point base, and its sentence placing z -> 1/z in S5 minus A5 is false on P^1 (docs/audits/2026-11-28-conjecture-audit-P0.md).

## Done when

A Lean theorem, over a field with a primitive 5th root of unity, gives a faithful A5-action on P^1 by Moebius maps and shows that I = H^3/(1728 f^5) separates exactly the orbits, with stabilisers of order 5, 3, 2 over infinity, 0, 1 and trivial elsewhere. The statement change goes on an owner card.

Claimed 2026-12-22T18:30:59Z by thread "Prove cited information and knot results in Lean", session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H
