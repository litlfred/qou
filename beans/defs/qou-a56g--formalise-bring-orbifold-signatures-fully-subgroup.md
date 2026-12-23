---
# qou-a56g
$schema: bean/1.0.0
title: 'Formalise bring-orbifold-signatures fully: subgroup class distributions, Burnside/orbit-stabiliser to cone points, item (ii) quotient complexes'
status: completed
type: task
priority: normal
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:06:17Z
updated_at: 2026-12-23T03:32:42Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/BringOrbifoldSignaturesBlock.lean derives fixed cells of every element of S5 and ties them to the cone formula. Remaining: (a) class distributions of the 19 subgroup classes (table subgroupClasses is from the enumeration probe) and exhaustiveness; (b) Burnside double count and orbit-stabiliser from fixed cells to d*n_d/|H| cone points; (c) item (ii) table sigRefl from the quotient complexes of the barycentric (2,4,5) triangulation (currently probe data). A kernel decide over explicit subgroups ran out of memory (>13 GB); needs a Nat-encoded permutation model or a structural proof. Block: brings-surface/bring-orbifold-signatures.

2026-12-15 (thread "Build Riemann-surface and Bring Lean layer", session_01Qmmkt6KbKDCAexMvPyNHc9): item (b) general part PROVED in MathlibExt/OrbitStabiliserCount.lean (PR #14662, issue #14661, head 27938beaf): d*n_d = |G|*c_d; Burnside double count; prime stabilisers give sum_{g!=1}|Fix g| = (p-1) n_p (edges p=2, faces p=5). Not yet wired to an explicit S5 action on the cells; vertex (C4) case, items (a) and (c) open. Keep open.

2026-12-15 (same thread): item (a) class distributions PROVED for the 19 listed subgroups: MathlibExt/PermFiveCode.lean (certified base-5 S5 model, decide +kernel, ~13 s) and QOU/BringsSurface/BringSubgroupClassDistributions.lean (order_eq, class_distribution). PR #14709 (issue #14708), head 6abfb2729. Still open: exhaustiveness of the 19 classes, Burnside wiring to an explicit cell action, item (c) sigRefl. Keep open.


## 2026-12-22, backlog lane 2 (evening)

Claimed 2026-12-22 (thread Work the backlog, lane 2 of 3 (evening)): the cone-point formula for every subgroup H of S5 at once, by counting.


## 2026-12-22, backlog lane 2 (evening)

Item (b) done on branch lane2-markov-weights, waiting for the owner card: QOU.Brings.ConePoints.cone_points (QOU/BringsSurface/BringConePoints.lean, on MathlibExt/CosetConeCount.lean) gives the cone points of B/H of every order for EVERY subgroup H of S5, including the C4 vertices, by orbit counts on the cosets of <S>, <A>, <AS>; no Burnside citation, no list of subgroups. First conjunct of orbifold_signatures_statement; written proof rewritten to match. Axioms propext, Classical.choice, Quot.sound. Still open: exhaustiveness of the 19 classes in (a), and (c) the sigRefl table of the reflecting quotients.


## 2026-12-22, backlog lane 2 (evening)

Every subgroup of S5 is conjugate to exactly one of 19 (SubgroupsS5.existsUnique_conj_rep), and quotient_signature derives the surface and cone points of B/H for every H; axioms propext, Classical.choice, Quot.sound. Local branch lane2-bring-quotients, waiting for the owner card. Still open: the table of the reflecting quotients (sigRefl).


## 2026-12-22, backlog lane 2 (evening)

PR 17536 merged into main 2026-12-22T22:18Z (b2f27ad6ce). `cone_points` and `quotient_signature` (every subgroup of S5) are on main. Kept open for the table of the reflecting quotients (sigRefl) only.


## 2026-12-22, backlog lane 2 (evening)

Claimed again by backlog lane 2 for the last open part, item (c): the sigRefl table of the reflecting quotients.


## 2026-12-22, backlog lane 2 (evening)

Item (c) proved: QOU.Brings.ReflectingQuotients.reflecting_quotient_signature (QOU/BringsSurface/BringReflectingQuotients.lean, on MathlibExt/MirrorComplex.lean). For every subgroup H of S5 the signature of B/(H x <c>) (Euler characteristic, orientability, boundary curves, cone points, corner reflectors) is the row of its representative in sigRefl. Axioms propext, Classical.choice, Quot.sound. Local branch lane2-wave9, bundle /mnt/project-files/lane2-bundle-2026-12-22/quantum-3d-r-and-reflecting-quotients.bundle; waits for the owner card. This was the last open item: close when the PR merges.


## 2026-12-23, backlog lane 2 (evening)

PR 17877 merged into main 2026-12-23T03:24Z (fc83e4a171). The last open item, (c), is on main: `QOU.Brings.ReflectingQuotients.reflecting_quotient_signature`, for every subgroup of S5. Items (a) and (b) came with PR 17536 (`existsUnique_conj_rep`, `quotient_signature`, `cone_points`). Nothing is left open.
