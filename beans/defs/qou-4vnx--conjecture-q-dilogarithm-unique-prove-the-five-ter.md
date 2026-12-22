---
# qou-4vnx
$schema: bean/1.0.0
title: 'Conjecture q-dilogarithm-unique: prove the five-term solution space is one-dimensional and fix Li2^q-eval by a normalisation'
status: completed
type: task
tags:
    - conjecture
    - tracking
created_at: 2026-12-08T00:01:17Z
updated_at: 2026-12-08T00:01:17Z
parent: qou-qx5g
---

Tracks conj:q-dilogarithm-unique (folio/quantum-observable-universe/quantum-observable-universes/q-dilogarithm-unique.ts, restated from prop: on 2026-12-08). Verdict agent:rc-drain-nz-2026-12-07: pentagon_rigid (only f = 0 solves the five-term relation) is self-assuming, since Li2_eval itself solves it, so the Lean conclusion is degenerate (both maps zero). Done when: Lean proves that the solutions of the five-term relation on the pentagon data form a rank-one module (every solution is c·f0) and that two evaluation maps sharing pentagon data and a normalisation at one point coincide; or a second independent solution is exhibited.

## 2026-12-22: claimed
Thread "Work the backlog, lane 1 of 3 (evening)". It looks false: x wedge (1-x) solves the five-term relation, so pairs of valuations give independent solutions.

Refuted in Lean: `QOU.FiveTermNotRankOne.not_rank_one` (standard axioms), for any torsion-free H over a characteristic-zero domain R with a ring homomorphism H -> Q, e.g. a Hecke algebra over Z[q,1/q] with q and the generators sent to 1. Owner card posted; patch lane1-dilog.patch in project files.

## 2026-12-22 PR open
Refutation replaces the conjecture in PR #17326 (issue #17318), branch claude/q-dilogarithm-refutation. Merging needs an owner card.

## 2026-12-22 closed
PR #17326 merged 2026-12-22T18:32:52Z (9096c6ab1c). The conjecture is replaced by its refutation. Done.
