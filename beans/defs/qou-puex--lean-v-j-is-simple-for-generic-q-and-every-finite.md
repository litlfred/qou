---
# qou-puex
$schema: bean/1.0.0
title: 'Lean: V_j is simple for generic q and every finite-rank type-1 simple U_q(sl2)-module is some V_j (closes prop:q-casimir-exists)'
status: todo
type: task
priority: low
tags:
    - lean
    - formalisation
    - braids-and-knots
created_at: 2026-12-11T20:24:19Z
updated_at: 2026-12-14T23:39:16Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BraidsAndKnots/QCasimirExistsRing.lean proves, over any CommRing with q and q-q^-1 invertible, that C_q (with its constant shift) is central in the presented U_q(sl2) and acts on the constructed module V_j (j=n/2, rank n+1) as [j]_q[j+1]_q (q_casimir_exists). Remaining gap: simplicity of V_j for generic q (all [k]_q, k<=n, units) and the classification of simple modules (Kassel GTM 155, VI.3-VI.4). Related: qou-n2un.
