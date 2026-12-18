---
# qou-mpxa
$schema: bean/1.0.0
title: 'Conjecture q-heat-equation-unique: formalise initial-value uniqueness on each finite-dimensional V_j'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - tracking
created_at: 2026-12-08T00:01:18Z
updated_at: 2026-12-15T02:39:12Z
parent: qou-qx5g
---

Tracks conj:q-heat-equation-unique (folio/quantum-observable-universe/quantum-observable-universes/q-heat-equation-unique.ts, restated from prop: on 2026-12-08). Verdict agent:rc-drain-nz-2026-12-07: QHeatEquation.unique_solution only shows equal dq_u gives equal dt_u (free fields, no initial data, no exponential). The statement is a classical theorem (linear ODE on a finite-dimensional space; narrative argument in rem:q-heat-equation-unique-argument is complete). Done when: Lean proves, for linear Δ on finite-dimensional V_j, that every differentiable u with u' = -Δu, u 0 = u0 equals exp(-tΔ)u0 (Mathlib NormedSpace.exp, d/dt(exp(tΔ)u) = 0), summed over j; lean.ref repointed; block back to proposition with a passing agreement verdict.


2026-12-15: proved in ring-first Lean and restored to a proposition in PR #14560 (head ec28e7db, issue #14544); independent agreement verdict pass. Complete after merge.


2026-12-15: done; PR #14560 merged.
