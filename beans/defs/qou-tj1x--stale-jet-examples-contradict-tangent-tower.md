---
# qou-tj1x
$schema: bean/1.0.0
title: 'Example blocks still use the old jet tower and contradict prop:jet-prolongation'
status: todo
type: task
priority: normal
tags:
    - content
created_at: 2026-12-22T16:45:00Z
updated_at: 2026-12-22T16:45:00Z
parent: qou-uwyf
targets:
    - 'prop:jet-prolongation'
---

Found by the independent reviews for qou-nfn4 (2026-12-22). Since the owner ruling of 2026-11-22 the tower is A_{n+1} = T(A_n) = Sym(Omega^1), and J^1(A) carries no compatible Hopf structure in characteristic zero. Three blocks still say otherwise:

- `lifting-and-descent/prolongation-categorical.md`, items 2 and 3: "the prolonged object inherits the full Hopf algebra structure" and non-degeneracy passes to J^1(A).
- `lifting-and-descent/recursive-brane-tower-su2.md`: A_1 = A_0 tensor Omega^1(A_0), dimension 3^n dim A_0.
- `lifting-and-descent/descent-lemma-su2.md`: descent from End(J^1 O(SU(2))), "domain has 6 dimensions" for an infinite-dimensional algebra.
- `lifting-and-descent/jet-prolongation-su2.md`: "contains the vector group" should read "contains it as a normal subgroup" (SL_2 contains G_a and has an integral).

Content change: needs the owner's yes before editing.
