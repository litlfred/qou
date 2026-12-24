---
# qou-cdhk
$schema: bean/1.0.0
title: Prove the Composition–Diamond lemma in both directions and the Hecke Gröbner–Shirshov basis over any commutative ring
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-24T02:10:00Z
updated_at: 2026-12-24T13:18:09Z
parent: qou-rtxm
---

Issue #18672. Follow-up of qou-5pw4: rem:gs-composition-diamond-converse cited Bokut–Chen–Li Theorem 4.4 for the converse, and the Hecke Gröbner–Shirshov theorem was proved over the reals only.

- 2026-12-24 PROVED in Lean, no sorry, standard axioms: compositionDiamond_tfae and isGrobnerShirshovBasis_of_model (UGB), completed_isGrobnerShirshovBasis and defining_isGrobnerShirshovBasis_iff (QOU/GrobnerShirshov/HeckeCommRing.lean), every commutative ring and every relation σ² = sσ + t.

## Done when
The Lean and the text pull requests are merged.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged Lean PR #18684 (`8fa73b1331`) and merged text PR #18759 (`c80708b265`, merged 2026-12-24T13:06:21Z, closes #18672): both Lean and text PRs landed on `origin/main`.
