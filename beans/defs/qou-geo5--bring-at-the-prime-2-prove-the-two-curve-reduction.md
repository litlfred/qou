---
# qou-geo5
$schema: bean/1.0.0
title: 'Bring at the prime 2: prove the two-curve reduction and its dual graph from the explicit equations'
status: in-progress
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T04:30:00Z
parent: qou-geoc
---

Being worked by thread "Build a quantum space keeping Bring's symmetries" (cmsg_01H9cBvdoT3vcjHkS7QAyTqg6cQKjU1Utd5CPYAJ2PuoiQ), route 5.

Computed (`bring_mod2_points.py`): the model e₁ = e₂ = e₃ = 0 has 5, 5, 5, 29, 5 points over 𝔽₂ᵏ for k = 1 to 5. That fits two rational curves over 𝔽₄ meeting in five points. Odd permutations swap the two curves, and each half of the 12 + 12 split reduces to one of them. The dual graph has 2 vertices and 5 edges, b₁ = 4.
This would fill an item that `2026-12-04-bring-2adic-degeneration.md` lists as open (the actual dual graph and the field it needs). `BringMaximalDegeneration` carries the general theorems as hypotheses.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The decomposition mod 2 is proved from the equations (not from point counts), with the dual graph, the 2-adic field needed and the S₅ action on it.

## Verdict, 2026-12-27

**Settled mathematically.** Mod 2, in coordinates (z, t) on ℙ¹ × ℙ¹, the curve is t = z² together with z = t², the graph of Frobenius and its transpose (Lean, `BringModTwo.lean`, not on main yet). They meet in the five points of ℙ¹(𝔽₄), so the dual graph has two vertices and five edges. The model is regular at the nodes over ℤ₂, so each edge has length 1; the components are defined over 𝔽₄. S₅ acts as PΓL₂(𝔽₄).

Left: the Lean goes to main, and `2026-12-04-bring-2adic-degeneration.md` is updated.

Source: `/mnt/project-files/quantum-bring-2026-12-27/results.md` (thread "Build a quantum space keeping Bring's symmetries"), recorded here at that thread's request.
