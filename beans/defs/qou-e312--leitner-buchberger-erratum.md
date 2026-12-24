---
# qou-e312
$schema: bean/1.0.0
title: 'Leitner 2005, Theorem 3.1.3 (Buchberger): erratum E3.12, non-vanishing products'
status: completed
type: task
priority: normal
tags:
    - errata
    - lean-formalisation
created_at: 2026-12-22T13:40:00Z
updated_at: 2026-12-22T13:40:00Z
parent: qou-pcit
---

The "if" direction of thm:buchberger-criterion is false as printed (same gap as Theorem 8, PR #17269). Erratum drafted with a Lean counterexample (`GroebnerShirshov.BuchbergerCounterexample.buchberger_converse_fails`); patch `lane1-buchberger.patch` in project files. Thread "Work the backlog, lane 1 of 3 (evening)".

## Done when

The owner approves on a card and the PR merges.

## 2026-12-22 closed
PR #17309 merged into main.
