---
# qou-khl2
$schema: bean/1.0.0
title: "Gauss's linking integral on R^3: integer, deformation invariant, crossing count (Lean proof)"
status: completed
type: task
priority: normal
created_at: 2026-12-23T03:20:00Z
updated_at: 2026-12-23T03:20:00Z
parent: qou-khl1
---

2026-12-23 03:20Z: proved in Lean (`MathlibExt.GaussLinking.gauss_linking`), for closed curves that are continuous and differentiable outside a countable set with bounded derivative: the integral of two disjoint curves is an integer; it is constant along continuous deformations through disjoint closed curves; it is the signed crossing count of every projection with finitely many, transversal crossings. Axioms propext, Classical.choice, Quot.sound. Corollary for the closed-up orbits of a flow: `exists_int_closedOrbit`. Files: /mnt/project-files/gauss-linking-lean-2026-12-23/. Text for review: https://claude.ai/artifact/9xtyHSjn8nSebzXV7sBGkw.

Not covered: the comparison with the homological linking number (intersection with a surface), and linking numbers in other 3-manifolds.

## Done when

The owner has answered the card, and the pull request it approves, if any, is merged.

2026-12-23 07:25Z: approved by litlfred (DR-2072), https://github.com/litlfred/qou/pull/18068 (issue 18067).

Merged in https://github.com/litlfred/qou/pull/18068 on 2026-12-23.
