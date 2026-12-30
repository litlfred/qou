---
# qou-gksp
$schema: bean/1.0.0
title: 'Goncharov-Kenyon Theorem 4.7 (partition function, uniqueness) and Lemma 5.11 (star-triangle as four mutations)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T02:32:00Z
parent: qou-pcit
---
arxiv-1107.5588v2#theorem:4.7, #lemma:5.11. Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Progress (23:56Z)
PROVED over any commutative ring, standard axioms, branch claude/project-thread-u2h2qw at 6ec4aaa0ef; the PR waits for an owner card.
4.7 and Lemma 4.8: `MathlibExt.Cluster.SpiderMove.modified_partition_eq`, `faceMutation_of_modified_partition_eq` (uniqueness), `faceMutation_of_isMutX`. 5.11: `MathlibExt.Cluster.StarTriangle.seqE_eq`, `seqA_star`, `seqX_star`, `cube_recurrence_iff`; the nine faces are assumed distinct, as in the figures.

Claimed by thread "Prove all temporarily approved results".

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## Done (2026-12-23)
Merged to main in PR 17834 at 01:34Z (owner card 2026-12-23 00:23Z, "Open it, merge when checks pass"). Issue 17833.
