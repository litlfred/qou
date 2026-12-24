---
# qou-flwd
$schema: bean/1.0.0
title: 'Prove Freedman-Larsen-Wang 2002 Theorem 0.1 in Lean: the braid group is dense in the product of the SU(W_lambda), with Solovay-Kitaev word lengths'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-23T04:50:00Z
updated_at: 2026-12-23T08:25:00Z
parent: qou-pddf
---

Claimed by thread "Prove cited information and knot results in Lean". Block prop:flw-jones-wenzl-density, items 1 to 3.

Route: (1) the path model of Temperley-Lieb over a commutative ring, one block for each end vertex; (2) a linear space of operators that is closed under brackets and under e X (delta - e), and that contains the off-diagonal units on three strands, contains them on every number of strands; (3) two noncommuting unitaries with two eigenvalues at angle below pi/3 generate an infinite group, so the closed image has a nonzero tangent direction; (4) Solovay-Kitaev, already in the repository.
- 2026-12-23 all four items of the block proved in Lean (`QOU.PathTower.flw_jones_wenzl_density`), standard axioms only; not on main yet, waits for the owner card.

- 2026-12-23: on main, PR litlfred/qou#18092 (merged 08:17Z). Done.
