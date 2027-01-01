---
# qou-a8bo
$schema: bean/1.0.0
title: Derive the octahedral cell weight b·ρ⁴ or prove a no-go
status: completed
type: task
priority: normal
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:12Z
updated_at: 2026-12-27T12:55:21Z
parent: b9cj
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/12801 (#12801). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.


## 2026-12-22 — re-measured (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Issue #12801: "Delivered by #12802 (merged): no-go for the bare cell pattern; conditional derivation of b·ρ⁴ under ShellingProductWeight. Remaining open: the shelling hypothesis itself and the tetrahedron's ρ²." Still open for those two items.



## 2026-12-27 07:15Z claimed
Claimed by 'Derive shell closures and magic numbers': the shelling hypothesis and the tetrahedron's ρ².



## 2026-12-27 07:20Z both open parts end in a no-go (Lean, commutative ring without zero divisors)
1. Shelling rule. With edge b and face bρ, let w be the weight the rule gives two nucleons that don't touch. Then T·w = b²ρ² for the tetrahedron and W·w³ = b⁴ρ⁴ for the octahedron. If w = 0, the octahedron's weight is 0. With connected orders only, the open chain of three nucleons takes the pair's place, and it cannot have weight 0. With orders that start with a triangle, all have the same back-degrees, so the octahedron is unconstrained.
2. Tetrahedron. It is bρ² exactly when w = b, so a pair that doesn't touch would weigh as much as a bond. Separately, ρ² = [2][3]/[4] is not a square in ℚ(q), so no rule with rational values gives the face bρ.
This assumes the rule also gives the weight of the partial sets it passes through. So bρ⁴ has no derivation now. ACCURACY.md row A6 and the binding_one_density_octahedral rows stay conditional; no status was changed. What is missing is a reason why three or four nucleons gain energy beyond their bonds, and the braid tower does not supply one (tower_cell_cumulants). Commented on issue #12801. Suggest closing as a no-go when the PR merges; one owner card covers nine proofs.



## 2026-12-27 07:30Z addendum
The isospin energy of one braid word excludes bρ and bρ² for every real q > 0. Four nucleons release twice what three do, which forces ρ = −2 (IsospinCellWeight.lean). It assumes nucleons at rest.



## 2026-12-27 10:46Z
Batch 1 is approved and open as litlfred/qou#20527, with the merge manager.



## 2026-12-27 12:55Z
Batch 1 (litlfred/qou#20527) is merged.

Closed as a no-go: bρ⁴ has no derivation under the shelling rule. ACCURACY row A6 stays conditional.
