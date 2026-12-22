---
# qou-76q6
$schema: bean/1.0.0
title: 'Formalise in Lean that every knot diagram unknots by crossing changes (cited lickorish1997 in thm:generation-completeness)'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T18:50:00Z
updated_at: 2026-12-22T21:54:39Z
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

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).


## 2026-12-15 — scrapped (owner card, round 3 slice 01, tapped "B. Scrap 5 cited, keep 8 gaps")
The result block already cites its proof from the literature. Under the three-status rule (proved, conjecture with beans, or citation), the citation is a complete status, so a Lean formalisation is optional. Nothing is deleted, and the block and its citation stay as they are. Reopen this bean if a Lean version is wanted later.

## Reopened 2026-12-22 (thread "Prove cited information and knot results in Lean", lane R5-N7)

Scrapped on 2026-12-15 as optional. The owner asked on 2026-12-22 for "lean proofs of citations, etc.", so the Lean proof is taken up again. Claimed by this thread.
Route, shorter than the descending-diagram one: a knot is a Markov class of braids whose permutation is one cycle. Modulo crossing changes a braid is its permutation, because the kernel of B_n -> S_n is the normal closure of the squares of the generators. Any two n-cycles are conjugate, and the closure of s_1 ... s_(n-1) is the unknot by destabilisation.

2026-12-22: proved. `isKnot_iff_reachable` in lean/QOU/BraidsAndKnots/UnknottingByCrossingChanges.lean, standard axioms only: a link (braids modulo Markov moves) is a knot exactly when finitely many crossing changes lead to it from the unknot. thm:generation-completeness links to it and its proof is the narrative form. Branch claude/project-thread-g0novz, head 2f56ae3f01. The strangler ratchet was clean at 57ce757402 (before this commit). Waits for the owner's card.

2026-12-22 20:35Z: in PR #17613 (owner approved opening and merging on a card), with the merge steward at head fcadd703c7. All gates pass. Close on merge.

Merged in PR 17613 (2026-12-22 21:48Z).
