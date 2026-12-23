---
# qou-2ilf
$schema: bean/1.0.0
title: Prove cited result arxiv-math-0612655v1#theorem:1 (butruille2010) in Lean
status: todo
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:21Z
updated_at: 2026-12-23T17:29:21Z
parent: qou-5vkl
---

Cited result `arxiv-math-0612655v1#theorem:1` (butruille2010) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `BraidKnotOctonion/ButruilleHomogeneousNearlyKahler.lean`
Declarations: `QOU.Eightfold.ButruilleNK.ButruilleThm1`

Statement as extracted (may be garbled by PDF extraction): Nearly Kahler, 6-dimensional, Riemannian homogeneous mani-

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-0612655v1#theorem:1` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23 17:40Z: claimed by the thread "Prove hydrogen spectrum is complete" (branch claude/project-thread-5b6um8).
This id is also used by beans/defs/qou-2ilf.md (icosahedral lift), which is a different, completed or running task.

2026-12-23: Released, no Lean written. The statement was read and no free data or counterexample was found; the file has no sorry. A proof needs isometry groups as Lie groups, the classification of the pairs (G, H), and covering spaces. Files: /mnt/project-files/cited-geometry-2026-12-23/.
