---
# qou-pgtc
$schema: bean/1.0.0
title: Prove cited result arxiv-2211.08164v2#theorem:2 (reyescarocca2022) in Lean
status: in-progress
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:18Z
updated_at: 2026-12-23T17:29:18Z
parent: qou-5vkl
---

Cited result `arxiv-2211.08164v2#theorem:2` (reyescarocca2022) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/BringsSurface/ReyesCaroccaWeierstrass.lean`
Declarations: `QOU.BringsSurface.ReyesCaroccaWeierstrass.ReyesCaroccaThm2`

Statement as extracted (may be garbled by PDF extraction): There is a transitive action on the Weierstrass points on a compact Riemann surface X of genus g > 2 and the Weierstrass points are simple if and only if one of the following statements holds. (1) g =

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-2211.08164v2#theorem:2` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23 17:40Z: claimed by the thread "Prove hydrogen spectrum is complete" (branch claude/project-thread-5b6um8).

2026-12-23: ReyesCaroccaThm2 as stated leaves the dimensions l(nP) free and is false for some choice, given a genus 3 surface with an orbit of 24 points (not_reyesCaroccaThm2). The theorem itself is open and needs l(nP) defined by meromorphic functions. Pull request waits on the owner's card. Files: /mnt/project-files/cited-geometry-2026-12-23/.

2026-12-23: statement to correct. A corrected statement with every quantity defined is drafted in /mnt/project-files/cited-geometry-2026-12-23/corrected-statements/ and needs a second reader before a proof starts. The proofs so far are in https://github.com/litlfred/qou/pull/18486 (issue 18485).
