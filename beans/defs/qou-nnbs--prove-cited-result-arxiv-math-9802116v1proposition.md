---
# qou-nnbs
$schema: bean/1.0.0
title: Prove cited result arxiv-math-9802116v1#proposition:7.2 (no reference key) in Lean
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:35Z
updated_at: 2026-12-23T19:20:00Z
parent: qou-5vkl
---

Cited result `arxiv-math-9802116v1#proposition:7.2` (no reference key) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `MathlibExt/TwistedGroupAlgebra/InternalEnd.lean`
Declarations: `CategoryTheory.ExactPairing.endMonObj`, `CategoryTheory.ExactPairing.actEquivRep`

Statement as extracted (may be garbled by PDF extraction): 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-9802116v1#proposition:7.2` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

## Claim 2026-12-23T17:41:14Z
Claimed by lane R5-N1, session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ (branch claude/project-thread-ulzdgk, after PR 18457). The linked declaration is a `def` that carries its proof (no sorry), so the audit reads it as stated. Plan: one theorem per proposition that states all its clauses, over a commutative ring, in a new Lean file.

- 2026-12-23: theorem written and proved, audit rung 'proved', PR #18489 (head 555103f6b8). Close when it merges.

## Closed 2026-12-23 (lane R5-N1)
Proved on main: pull request https://github.com/litlfred/qou/pull/18489 merged 2026-12-23T19:05:47Z (merge commit 02dfa60f20, head 555103f6b8). The theorem has no sorry, uses only propext, Classical.choice and Quot.sound, and `cited-result-audit.py` on main reports the claim as proved.
