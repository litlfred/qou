# qou-itr3
$schema: bean/1.0.0
title: 'Two ideal triangulations of any cusped 3-manifold, hyperbolic or not, compute the same volume of a representation'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T03:32:06Z
updated_at: 2026-12-27T03:32:06Z
parent: qou-5vkl
---

Source: francaviglia2003 (arXiv math/0305275), section "Volume of representations". Cited in `prop:thurston-volume-additivity`. The Lean on main and in litlfred/qou#20400 needs the manifold itself to be hyperbolic.

Goal: the same theorem for a cusped manifold with no hyperbolic metric. The covering space is any connected 3-manifold, and the horoballs are replaced by disjoint open neighbourhoods of the ends, permuted by the group. Build on `CuspSystem.exists_unit_homologous`, and make it the special case.

## Done when
- [ ] A theorem with no `sorry` or axiom states it, homology over every commutative ring.
- [ ] An agent other than the author has read the statement against the source and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27T03:32:06Z (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).
