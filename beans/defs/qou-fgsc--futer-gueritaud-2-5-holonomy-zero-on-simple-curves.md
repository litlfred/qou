---
# qou-fgsc
$schema: bean/1.0.0
title: 'Futer–Guéritaud 2.5: holonomy exactly zero on every simple curve'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T23:20:00Z
updated_at: 2026-12-26T23:20:00Z
parent: qou-pcit
---

Follow-up to qou-fgmt. Cited: `angled-survey#proposition:2.5`. The source chooses simple closed normal curves that generate the first homology of the boundary. In a complete structure their holonomy `H` is zero. In Lean we have only that `H` is a multiple of `2 pi i` on every closed normal curve, and that some spanning family (its curves may cross themselves) has `H = 0`.

## Plan
1. Say when a closed normal curve is simple, with the segments in one triangle disjoint.
2. The triangles at one ideal vertex of the tessellation of `H3` by the developed tetrahedra have disjoint interiors. So the lift of a simple curve with translation `t ≠ 0` to the plane is an injective polygon `c` with `c(s + 1) = c(s) + t`.
3. Turning tangents: the secant `c(u) - c(s)`, `s < u ≤ s + 1`, is never zero and is the constant `t` on `u = s + 1`. So the total turning along one period is zero.
4. The imaginary part of `H` is that total turning. So `H = 0`.
5. `t ≠ 0` for a curve whose class is not zero.

## Progress, 2026-12-26
Compiled: `holonomy_eq_zero_of_simple` (`Angled/SimpleHolonomy.lean`), steps 1 to 5 above. Step 5 is `label_eq` (`Angled/LabelTiling.lean`): the class of a walk around a cusp depends only on the tile where it ends.

Still to do for the exact words of Definition 2.4: there are simple closed normal curves that span the homology. Plan: a straight line in a primitive direction of the translation lattice of a cusp, that misses the vertices, gives a simple closed curve; the classes of these curves span.

## Done when
- [ ] The statement for simple curves compiles without `sorry` or new axioms, and the label of `futer_gueritaud_proposition_2_5` loses "part".
- [ ] An agent other than the author reads the statement against the source and signs here.
