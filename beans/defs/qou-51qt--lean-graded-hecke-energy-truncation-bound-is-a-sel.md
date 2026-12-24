---
# qou-51qt
$schema: bean/1.0.0
title: 'Lean: graded_hecke_energy_truncation_bound is a self-assuming projection'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:47Z
updated_at: 2026-12-23T03:30:00Z
parent: qou-uisz
---

QOU.BraidsAndKnots.graded_hecke_energy_truncation_bound projects vanishes_above / vanishes_below from the hypothesis class GradedMarkovTraceDescent, i.e. assumes its conclusion. The narrative is now marked conditional on conj:gs-graded-markov-trace-existence. Restructure so the class carries the conjecture's inputs (grade-to-filtration correspondence, termination of J^•) and the bound is derived.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-23, thread "Complete the mass theory results, I–P" (issue #17835)

Proved in Lean on branch claude/project-thread-e5cdx0-klr: H_{n+1}(q) at generic q is the product of the level-one KLR algebras of type A_infinity; every generator of nonzero degree is 0; a graded module has only the degrees of its generators, and one degree if indecomposable; all braids on n strands have the same confinement level. The bound by the confinement level is replaced by a bound by the degrees of generators. Waits for the owner's card on the paper text. Drafts: /mnt/project-files/milestone-drain-2026-12-22/round5/klr-paper-draft/.

Left: after the card, write the blocks, retire the replaced ones, PR. Then state that the generators satisfy the general KLR relations of bean qou-klsh.

## 2026-12-23, merged
PR #17927 is merged: the new blocks are on main and the replaced ones are in the bin. Left: add `MathlibExt/KLR/LevelOneRelations.lean` (the generators satisfy the general KLR relations of qou-klsh; written, in /mnt/project-files/milestone-drain-2026-12-22/round5/klr-level-one-bridge/) once the general KLR files, branch claude/project-thread-u2h2qw, are on main.

## Summary of Changes
PR #18183 merged 2026-12-23 13:49Z (closes #18182, DR-2096): the generators satisfy the general KLR relations at level one. With PR #17927 nothing is left here.
