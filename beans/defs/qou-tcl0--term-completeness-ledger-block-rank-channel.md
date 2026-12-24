---
# qou-tcl0
$schema: bean/1.0.0
title: 'Term completeness: block × rank × channel ledger for mass/binding/decay'
status: todo
type: feature
priority: high
tags:
    - compute-accuracy
    - term-completeness
created_at: 2026-11-27T20:25:00Z
updated_at: 2026-12-22T17:22:39Z
parent: qou-myts
---

Carl 2026-11-27: how do we know we have all the terms in mass/binding/decay; are all reps, characters and partitions covered? Answer (PR #9658): an observable on n = 3A strands is a finite sum over (two-row block k ≤ n/2, i.e. isospin T) × (tensor rank r ≤ min(body count, 2T)) × (channel braid r=0 / flavour r≤1 / em r≤2). Complete iff every entry has a free coefficient; a gap is a named missing summand. Lean QOU/Nuclear/TermCompleteness.lean; audit docs/audits/2026-11-27-term-completeness-ledger.md. Children tcl1..tcl4 are the gaps G1..G4. Done 2026-11-27: braid rank 0 at every n (isEndo_list_prod); flavour ≤1 / EM ≤2 caps derived from the level-2b block set (maxRank_eq_bodyRanks, bodyRank_qdim), citing V* ≅ V and Clebsch–Gordan (not proved). Open: those two citations in Lean.

## Progress Update (2026-11-28)
- Landed `QOU/Nuclear/TermCompletenessClebschGordan.lean` (1,368 lines over `[CommRing R]`) via PR #10212; child tasks `tcl1..tcl3` remain open (`cce1e95fb1c82fd7b53a90bfc879ec6e6360818d`).

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked: PRs #9658 and #10212 are merged (TermCompleteness.lean, TermCompletenessClebschGordan.lean on main). Stays open as the parent of tcl1..tcl4, which are not all closed. Theme T3-binding-decay-residuals.

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.

## 2026-12-19 claimed by SM-36 audit thread; tcl1 own-length and gap arms recorded on PR 13817 (scope a).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: its child tcl1 (the electromagnetic rank-1 term of m_n − m_p). The ledger closes when every child is closed.
