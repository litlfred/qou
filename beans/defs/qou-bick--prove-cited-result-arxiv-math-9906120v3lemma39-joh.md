---
# qou-bick
$schema: bean/1.0.0
title: Prove cited result arxiv-math-9906120v3#lemma:3.9 (johansson2001) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:17Z
updated_at: 2026-12-23T21:56:30Z
parent: qou-5vkl
---

Cited result `arxiv-math-9906120v3#lemma:3.9` (johansson2001) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/BraidKnotOctonion/JohanssonBesselEdge.lean`
Declarations: `QOU.BraidsAndKnots.JohanssonBesselEdge.JohanssonLemma39`

Statement as extracted (may be garbled by PDF extraction): Let M0 > 0 be given. Then there exists a constant C = C(M0) such that if we write x = 2√α + ξα1/6, then (3.41) |Jx(2√α)| ≤Cα−1/6 exp  −1 4 min 1 4α1/6, |ξ|1/2  |ξ|  for ξ ∈[−M0, ∞). Furthermore (3

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-9906120v3#lemma:3.9` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.


## 2026-12-23 lane 3
Already proved on main; only the doc-comment link was on the statement def. Branch claude/lane3-cited-links-1798047062 moves the link onto the proving theorem (cited-result-audit: proved). Complete when that merges.


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
