---
# qou-hfs0
$schema: bean/1.0.0
title: Lean class GradedMarkovTraceExistence still asserts a trace at every filtration level
status: completed
type: bug
priority: normal
tags:
    - lean
    - exposition-drain
created_at: 2026-12-15T13:09:12Z
updated_at: 2026-12-22T12:10:00Z
parent: qou-uisz
---

Found 2026-12-15 by the independent review of PR #14699 (owner card "Correct all three").

The prose of conj:gs-graded-markov-trace-existence now assumes tr_M(J^{l+1}) = 0, following prop:graded-markov-trace-from-gs-filtration. Its Lean ref still disagrees. The class QOU.IwahoriHecke.MarkovTrace.GradedMarkovTraceExistence (folio/quantum-observable-universe/lean/HeckeTemperleyLieb/IwahoriHecke/MarkovTrace.lean:125) has gradedTrace : Fin levelBound → H → R, a cyclic functional at every level with no descent hypothesis. gradedTrace_zero makes level 0 equal markovTrace on all of H, which does not need tr_M(J^1) = 0.

Done when: the class carries the descent hypothesis per level, or exposes only the levels where it holds, and the conjecture's prose and Lean agree. It is a Lean statement change, so ask the owner first.

## 2026-12-22T10:20Z claimed, card posted (thread "Work the backlog, lane 1 of 3 (evening)")

## 2026-12-22T10:15Z (thread "Work the backlog, lane 1 of 3 (evening)")
Owner tapped "Correct both" 09:52Z. PR #17133 (issue #17111), head a12b3092c7. Close when it merges.

## 2026-12-22: closed
PR #17133 merged 11:21Z (ae726d323e), with the owner's OK on a card; content checked on main.
