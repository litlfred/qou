---
# qou-3ovr
$schema: bean/1.0.0
title: 'Conjecture: q-connection inherits the gauge freedom of its base connection'
status: in-progress
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:28:19Z
updated_at: 2026-12-22T10:20:37Z
parent: qou-u3jb
---

Block conj:categorical-q-connection-gauge-inheritance (chapter quantum-observable-universes). Would prove it: show that for categorical connections nabla_1, nabla_2 on the same QU with difference a derivation delta, the term (iota_xi delta ; theta_A) is again a derivation A -> A (x) Omega^1(A), so nabla_q,2 - nabla_q,1 = q^-1 delta + (1-q^-1)(iota_xi delta ; theta_A) lies in Der(A, A (x) Omega^1(A)); in Lean, add the Leibniz law to the q-connection structure and prove the difference lemma. Would refute it: a QU in which (iota_xi delta ; theta_A) fails the Leibniz rule.

## 2026-12-22T09:52Z thread "Drain the exposition backlog lane"

Claimed with qou-pbgp, qou-1byl, qou-m3ui, qou-fps7 (one Lean batch). Statement changes go to an owner card first.

## 2026-12-22T10:20Z thread "Drain the exposition backlog lane"

Proved in Lean and restated as a result in PR #17149 (issue #17141, owner card 2026-12-22 'Open one PR with all seven', DR-1162). Close when it merges.
