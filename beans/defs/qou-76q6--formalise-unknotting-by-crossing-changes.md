---
# qou-76q6
$schema: bean/1.0.0
title: Formalise in Lean that every knot diagram unknots by crossing changes (cited lickorish1997 in thm:generation-completeness)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T18:50:00Z
updated_at: 2026-12-11T22:31:31Z
---

Result-completeness drain vol3, 2026-12-11. thm:generation-completeness now states reachability of every knot from the unknot T_{1,0} by crossing changes (genus <= 4 as a special case), provedIn lickorish1997 Ch. 1 (finite unknotting number), with the reversal argument in prf:generation-completeness. The Lean declaration generation_completeness takes a crossing-descent property as a structure field. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean".

## Done when

A Lean model of knot diagrams (e.g. planar diagram codes or braid closures) with crossing change as an involution, a proof that every diagram reaches an unknot diagram by finitely many crossing changes (e.g. via descending diagrams), and generation_completeness restated on it without context fields, cited from thm:generation-completeness.

Also (prose-only step of prf:generation-completeness):
- *Reversal*: crossing change is an involution on diagrams, so applying the same u(K) crossing changes to the resulting unknot diagram returns the diagram of K, i.e. K is reachable from T_{1,0} by u(K) crossing changes.

Scope widened 2026-12-11 (vol3 fix round 2, after independent review rr-vol3 note 3): this work item covers the cited theorem AND the steps argued only in prose in the proof block, which have no Lean either.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## Fill-lean 2026-12-11 (qou PR #13693, branch claude/fill-lean-E-2026-12-11)

RESEARCH: no knot-isotopy model in the repo. Route: knot type = Markov class of a braid word; show the descending sign choice gives a word Markov-equivalent to the trivial one. Est. 1-2 weeks.
