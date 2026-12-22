---
# qou-a56g
title: 'Formalise bring-orbifold-signatures fully: subgroup class distributions, Burnside/orbit-stabiliser to cone points, item (ii) quotient complexes'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:06:17Z
updated_at: 2026-12-22T13:53:54Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/BringOrbifoldSignaturesBlock.lean derives fixed cells of every element of S5 and ties them to the cone formula. Remaining: (a) class distributions of the 19 subgroup classes (table subgroupClasses is from the enumeration probe) and exhaustiveness; (b) Burnside double count and orbit-stabiliser from fixed cells to d*n_d/|H| cone points; (c) item (ii) table sigRefl from the quotient complexes of the barycentric (2,4,5) triangulation (currently probe data). A kernel decide over explicit subgroups ran out of memory (>13 GB); needs a Nat-encoded permutation model or a structural proof. Block: brings-surface/bring-orbifold-signatures.

2026-12-15 (thread "Build Riemann-surface and Bring Lean layer", session_01Qmmkt6KbKDCAexMvPyNHc9): item (b) general part PROVED in MathlibExt/OrbitStabiliserCount.lean (PR #14662, issue #14661, head 27938beaf): d*n_d = |G|*c_d; Burnside double count; prime stabilisers give sum_{g!=1}|Fix g| = (p-1) n_p (edges p=2, faces p=5). Not yet wired to an explicit S5 action on the cells; vertex (C4) case, items (a) and (c) open. Keep open.

2026-12-15 (same thread): item (a) class distributions PROVED for the 19 listed subgroups: MathlibExt/PermFiveCode.lean (certified base-5 S5 model, decide +kernel, ~13 s) and QOU/BringsSurface/BringSubgroupClassDistributions.lean (order_eq, class_distribution). PR #14709 (issue #14708), head 6abfb2729. Still open: exhaustiveness of the 19 classes, Burnside wiring to an explicit cell action, item (c) sigRefl. Keep open.


## 2026-12-22, backlog lane 2 (evening)

Claimed 2026-12-22 (thread Work the backlog, lane 2 of 3 (evening)): the cone-point formula for every subgroup H of S5 at once, by counting.
