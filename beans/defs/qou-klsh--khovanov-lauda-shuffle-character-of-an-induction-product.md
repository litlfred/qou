---
# qou-klsh
$schema: bean/1.0.0
title: 'Khovanov-Lauda 2009, Prop. 2.16 and Lemma 2.20: the character of an induction product is the quantum shuffle'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:56:00Z
updated_at: 2026-12-23T01:30:00Z
parent: qou-pcit
---
Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
PR 17533 (bean qou-mmes, completed) defines the character of M o N in `CemeteryGroupInduction.lean` as the quantum shuffle of the characters; that the induction product of modules over the KLR algebra has this character is cited. Needs the KLR algebra by generators and relations, and its basis theorem.

Claimed by thread "Prove all temporarily approved results", 2026-12-23.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## Proved, not merged (2026-12-23 01:20Z)
Proved in Lean over any commutative ring: the basis theorem (2.5), freeness of the KLR algebra over the block subalgebra on shuffles (2.16), the grading, graded induced modules, and their character as the quantum shuffle (2.20, `hasCharacter_ind`). Files: /mnt/project-files/milestone-drain-2026-12-22/round5/klr/ (PLACEMENT.md, klr-staging.patch).
Next: when PR 17834 has merged, ask the owner with a card, then open the second PR. This bean closes when that PR merges.

## In the merge queue (2026-12-23)
Owner card answered 07:14:18Z, "Open it, merge when checks pass". Issue #18086, PR #18087, head 56bd5336d9, with the merge steward.

## Merged (2026-12-23)
PR #18087 merged 08:52Z.
