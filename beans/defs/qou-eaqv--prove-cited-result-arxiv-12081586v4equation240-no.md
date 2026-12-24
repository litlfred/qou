---
# qou-eaqv
$schema: bean/1.0.0
title: Prove cited result arxiv-1208.1586v4#equation:2.40 (no reference key) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:20Z
updated_at: 2026-12-23T21:56:31Z
parent: qou-5vkl
---

Cited result `arxiv-1208.1586v4#equation:2.40` (no reference key) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `MathlibExt/Tetrahedron/KunibaOkadoTriad.lean`
Declarations: `MathlibExt.Tetrahedron.KunibaOkado.KOQuantumTetrahedron`

Statement as extracted (may be garbled by PDF extraction): 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-1208.1586v4#equation:2.40` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.


## 2026-12-23 lane 3
Already proved on main; only the doc-comment link was on the statement def. Branch claude/lane3-cited-links-1798047062 moves the link onto the proving theorem (cited-result-audit: proved). Complete when that merges.


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
