---
# qou-cw7h
$schema: bean/1.0.0
title: 'Prove the cited Hecke trace results of the mass-theory chapter in full (trace identity, weights recipe, Plancherel, three parameters)'
status: completed
type: task
priority: high
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-22T18:03:03Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-pcit
---

Four blocks still carry provedIn although Lean proves most of the statement: prop:wedderburn-trace-identity, prop:y-lambda-recipe-from-partition, prop:plancherel-weight-boundedness, prop:three-parameters-wedderburn. For each: compare the statement with the Lean, prove what is missing, then replace the citation by a proof.

First step: the sum of f^lambda * s_lambda(q, 1/q) / [2]^n is 1 whenever [2] is a unit, with no condition on roots of unity.

## Done when

Each of the four is either proved (Lean reference states the block statement, no provedIn) or its remaining gap is written on the block and here.

## 2026-12-22 — claimed by thread "Work the backlog, lane 1 of 3 (evening)"

## 2026-12-22 18:55Z
Lean and text finished and pushed; owner card posted (cmsg_01H9cBvdoT3vcjHkS7QAyTqgUv4EXvjX9p8xV4VXZkqtaY) for opening the PR.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17611 (thread "Work the backlog, lane 1 of 3 (evening)").
