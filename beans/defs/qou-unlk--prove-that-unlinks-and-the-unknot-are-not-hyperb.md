---
# qou-unlk
$schema: bean/1.0.0
title: 'Prove that unlinks and the unknot are not hyperbolic (lem:degree-one-braid-trivial-volume)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T15:47:55Z
parent: qou-pcit
---
qou-xes2 (scrapped) was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
The statement is cited from Martelli 2016.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Assigned: Update the shape-of-a-drum work for the vacuum ring.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

2026-12-23 10:47Z: taken over by thread "Clear stalled milestone items, part 1" (session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE); the previous holder had not started and released it. Plan: (1) two or more components: a sphere separating two components is essential in the complement, while a map from a sphere to a space with contractible universal cover is null-homotopic; (2) the unknot: a complete quotient of H^3 by an infinite cyclic group has infinite volume.

2026-12-23: proved in full on branch claude/unknot-not-hyperbolic-2026-12-23 (6a272eabc6, stacked on #18224), issue #18253. The lemma is stated for all braid words that use each generator at most once. Closes when the branch merges.

2026-12-23: done. PR https://github.com/litlfred/qou/pull/18286 merged (26f1c5796a, 15:06Z).
