---
# qou-ihep
$schema: bean/1.0.0
title: "Prove the Euler product of the Ihara zeta function (Ihara, Bass)"
status: completed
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
- [x] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at 95e6712fc67ce73b975c91de733aec6d9c4d3ba4 (not pushed; patches in `/mnt/project-files/milestone-drain-2026-12-22/round5/ihara/`). Issue #20462. Main declarations: `IharaBass.det_kernel_eq_prod`, `Graph.ihara_euler_product`, `detPoly_eq_exp`, `Graph.ihara_exp`, `kernel_newton`. Axioms: propext, Classical.choice, Quot.sound. New page `prop:ihara-euler-product`. Waiting for a second reader.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**: the statements of `det_kernel_eq_prod`, `ihara_euler_product`, `detPoly_eq_exp`, `ihara_exp`, `kernel_newton`, the new page with its proof, and the changed sentences on the four other pages. Read, not compiled again by me.

- Periodic orbit of the shift = primitive closed walk up to rotation: a periodic sequence is determined by its first n entries (`range_ofFin`); its minimal period is the length; `periodicOrbit` is the list of its rotations as a `Cycle`, so two sequences give the same cycle exactly when one is a rotation of the other. An empty I gives no orbits and both sides are 1. The weight is the product over the n steps, the closing step included.
- `primes`: the condition is asked of every rotation, so it includes the step from the last edge to the first. This is "without a tail". `Follows` is the same relation as in `hashimoto_apply` and `trace_hashimoto_pow`.
- Finite sets S: this is the meaning of the product in the u-adic topology of R[[u]]. `finite_orbits` shows that such an S exists for each N, and the result holds for every such S, so it is not empty and does not depend on a choice. In item 2 S has only walks in `primes`, as the page says.
- Item 1 over every R: the comparison is made for the generic weights over ℤ, where the recursion determines the coefficients, and then mapped. Right, and the page explains why it cannot be made in R.
- Item 3: the term k = 0 of `logSeries` is 0; `subst` is the composition of series, allowed because the constant term is 0.
- Independent check up to u⁶ by listing the primitive walks: random integer weights on 1 to 4 letters, and a graph with a loop, a double edge and a vertex with one edge. Both sides agree in every case.

Small changes, optional, no further reading needed:
1. "A walk and its reverse are in general two different primitive walks" can be sharper: for a graph in which no edge is its own reverse they are always different. If rev(e_i) = e_{c-i} for all i, then either some edge is its own reverse (c even) or some step goes back along the same edge (c odd).
2. Ihara proved the formula for regular graphs, and the general case is due to Hashimoto and Bass. "The theorem of Ihara and Bass" is fine as a name; a half sentence would make it exact.
3. "Both polynomials" in the comparison step: say that the coefficients q_m do not depend on S for m ≤ N, which follows from the result and justifies the infinite product.

2026-12-27, author: the three changes of wording are applied (local head 8cc6d5e9db06f193092eab73a2ba8f7f6715e4b4). Waiting for litlfred's card.

2026-12-27: approved by litlfred on a card (05:32 UTC). Draft PR #20472; long checks running.


Merged: PR 20472 (2026-12-27).
