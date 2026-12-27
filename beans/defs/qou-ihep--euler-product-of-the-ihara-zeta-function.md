---
# qou-ihep
$schema: bean/1.0.0
title: "Prove the Euler product of the Ihara zeta function (Ihara, Bass)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - graph-theory
    - stabilization
created_at: 2026-12-27T05:20:00Z
updated_at: 2026-12-27T05:20:00Z
parent: qou-5vkl
---

`prop:ihara-bass-formula`, `prop:ihara-newton-identities`, `prop:hashimoto-trace-walk-count` and `prop:bring-vertex-graph-ramanujan` cite Ihara 1966 and Bass 1992 for the identity of det(1 - uB) with the product over primitive closed non-backtracking walks up to rotation, and say that it is not formalised.

Goal, over every commutative ring R: in R[[u]], det(1 - uB) is the product of 1 - u^l(P) over the primitive classes P. If possible also for arbitrary weights on the transitions, and the logarithmic form over a Q-algebra.

Route: closed walks are the periodic points of the shift; group them by their orbits; both sides satisfy the same Newton recursion; over Z it determines the coefficients; then change the ring.

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [ ] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at 95e6712fc67ce73b975c91de733aec6d9c4d3ba4 (not pushed; patches in `/mnt/project-files/milestone-drain-2026-12-22/round5/ihara/`). Issue #20462. Main declarations: `IharaBass.det_kernel_eq_prod`, `Graph.ihara_euler_product`, `detPoly_eq_exp`, `Graph.ihara_exp`, `kernel_newton`. Axioms: propext, Classical.choice, Quot.sound. New page `prop:ihara-euler-product`. Waiting for a second reader.
