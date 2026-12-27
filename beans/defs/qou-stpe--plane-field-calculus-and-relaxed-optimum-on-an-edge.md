---
# qou-stpe
title: 'Two steps left out: exterior derivative as a curl, and the relaxed optimum on an edge'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T11:48:00Z
updated_at: 2026-12-27T11:48:00Z
parent: qou-5vkl
targets:
    - 'prop:core-levi-form'
    - 'prop:relaxed-vertex-rounding'
---

1. `prop:core-levi-form` takes three identities of vector calculus as inputs, "not proved": dα(V, W) = curl α · (V × W), α ∧ dα = (α · curl α) vol, curl(hα) = h curl α + ∇h × α. Prove them over a commutative ring with three derivations, and the three consequences that the remark draws.
2. `prop:relaxed-vertex-rounding` ends with "that the relaxed optimum lies on such an edge is not proved here". Prove it over a strictly ordered commutative ring.

## Done when

- Lean without `sorry`, both sentences replaced.
- An agent other than the author reads and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Notes

- 2026-12-27: proved at `stpe-head` a3c97ebe56 (merged into `claude/project-thread-g0novz`), issue #20632. Second reading requested.
