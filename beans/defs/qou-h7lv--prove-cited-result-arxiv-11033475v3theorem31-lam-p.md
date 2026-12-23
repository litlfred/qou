---
# qou-h7lv
title: Prove cited result arxiv-1103.3475v3#theorem:3.1 (lam-pylyavskyy2015) in Lean
status: todo
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:17Z
updated_at: 2026-12-23T17:29:17Z
parent: qou-5vkl
---

Cited result `arxiv-1103.3475v3#theorem:3.1` (lam-pylyavskyy2015) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `MathlibExt/Electrical/ElectricalLieTheorem.lean`
Declarations: `MathlibExt.Electrical.ElectricalLie.equivSymplectic`

Statement as extracted (may be garbled by PDF extraction): The Lie algebra el2n is isomorphic to the real symplectic Lie algebra sp2n.

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-1103.3475v3#theorem:3.1` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.
