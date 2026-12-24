---
# qou-h7lv
$schema: bean/1.0.0
title: Prove cited result arxiv-1103.3475v3#theorem:3.1 (lam-pylyavskyy2015) in Lean
status: completed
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

## 2026-12-23 claimed
Thread "Complete the mass theory results, I–P", https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p . First reading: the linked declaration is a definition by data (an isomorphism or a homomorphism) with a complete construction, so the audit reads it as unproved. The work is a theorem that states the result, and the weakest condition on 2.

Proved on branch claude/project-thread-e5cdx0-lp, 9b9e856428 (axioms propext, Classical.choice, Quot.sound). Owner card posted 2026-12-23 for the pull request; the audit has not been rerun here.

PR #18544 (issue #18543), handed to the merge steward 2026-12-23. The owner card was withdrawn: the "Only if paper is unchanged" ruling covers it.

2026-12-24: merged in PR #18544 (478894250b, 00:18Z). Done.
