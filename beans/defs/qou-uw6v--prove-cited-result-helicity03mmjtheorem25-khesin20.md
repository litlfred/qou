---
# qou-uw6v
$schema: bean/1.0.0
title: Prove cited result helicity03mmj#theorem:2.5 (khesin2003) in Lean
status: in-progress
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:18Z
updated_at: 2026-12-23T17:29:18Z
parent: qou-5vkl
---

Cited result `helicity03mmj#theorem:2.5` (khesin2003) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MathlibExt/KhesinAsymptoticLinking.lean`
Declarations: `MathlibExt.KhesinAsymptoticLinking.KhesinTheorem25`

Statement as extracted (may be garbled by PDF extraction): Helicity of a divergence-free vector ﬁeld ξ on a simply connected manifold M with a volume element µ is equal to the average pairwise linking of tra- jectories of this ﬁeld, i. e., to the asymptotic l

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: helicity03mmj#theorem:2.5` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23 17:40Z: claimed by the thread "Prove hydrogen spectrum is complete" (branch claude/project-thread-5b6um8).

2026-12-23: Proved on a closed 3-manifold with a given map to S^3 (MathlibExt.ArnoldSphere.arnold_closed_manifold). KhesinTheorem25 as stated leaves the linking number free and is false for some choice (not_forall_setup). Open: manifolds with boundary. Pull request waits on the owner's card. Files: /mnt/project-files/cited-geometry-2026-12-23/.

2026-12-23: statement to correct. A corrected statement with every quantity defined is drafted in /mnt/project-files/cited-geometry-2026-12-23/corrected-statements/ and needs a second reader before a proof starts. The proofs so far are in https://github.com/litlfred/qou/pull/18486 (issue 18485).
