---
# qou-dewl
title: Prove cited result arxiv-2505.00799v2#corollary:1.6 (mcspirit-rolen2025) in Lean
status: todo
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:20Z
updated_at: 2026-12-23T17:29:20Z
parent: qou-5vkl
---

Cited result `arxiv-2505.00799v2#corollary:1.6` (mcspirit-rolen2025) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MassTheory/McSpiritRolenModularResurgence.lean`
Declarations: `QOU.MassTheory.McSpiritRolenModularResurgence.McSpiritRolenCor16`

Statement as extracted (may be garbled by PDF extraction): The asymptotic series of Eichler integrals of half-integral weight cusp forms, periodic functions of Maass waveforms with s = 1/2, and the periodic function of the real- analytic Eisenstein series wit

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-2505.00799v2#corollary:1.6` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.
