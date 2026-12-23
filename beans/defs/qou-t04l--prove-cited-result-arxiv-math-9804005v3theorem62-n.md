---
# qou-t04l
$schema: bean/1.0.0
title: Prove cited result arxiv-math-9804005v3#theorem:6.2 (no reference key) in Lean
status: todo
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:35Z
updated_at: 2026-12-23T17:29:35Z
parent: qou-5vkl
---

Cited result `arxiv-math-9804005v3#theorem:6.2` (no reference key) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Core/YekutieliZhangReesDualizing.lean`
Declarations: `QOU.Core.YekutieliZhangReesDualizing.YekutieliZhangThm62`

Statement as extracted (may be garbled by PDF extraction): 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-9804005v3#theorem:6.2` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.
