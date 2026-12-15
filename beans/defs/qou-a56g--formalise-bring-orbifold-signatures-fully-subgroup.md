---
# qou-a56g
$schema: bean/1.0.0
title: 'Formalise bring-orbifold-signatures fully: subgroup class distributions, Burnside/orbit-stabiliser to cone points, item (ii) quotient complexes'
status: todo
type: task
priority: normal
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:06:17Z
updated_at: 2026-12-14T23:39:25Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/BringOrbifoldSignaturesBlock.lean derives fixed cells of every element of S5 and ties them to the cone formula. Remaining: (a) class distributions of the 19 subgroup classes (table subgroupClasses is from the enumeration probe) and exhaustiveness; (b) Burnside double count and orbit-stabiliser from fixed cells to d*n_d/|H| cone points; (c) item (ii) table sigRefl from the quotient complexes of the barycentric (2,4,5) triangulation (currently probe data). A kernel decide over explicit subgroups ran out of memory (>13 GB); needs a Nat-encoded permutation model or a structural proof. Block: brings-surface/bring-orbifold-signatures.
