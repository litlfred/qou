---
# qou-q8wh
$schema: bean/1.0.0
title: 'Conjecture q-heat-equation-exists: formalise the formal-series solution exp(-tΔ_q)u0 with u(0) = u0'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - tracking
created_at: 2026-12-08T00:01:17Z
updated_at: 2026-12-15T02:39:12Z
parent: qou-qx5g
---

Tracks conj:q-heat-equation-exists (folio/quantum-observable-universe/quantum-observable-universes/q-heat-equation-exists.ts, restated from prop: on 2026-12-08). Verdict agent:rc-drain-nz-2026-12-07: QHeatEquation.exists_solution exhibits the zero triple of an unconstrained record (dt_u, dq_u free, no Δ_q, no initial datum). The claim is classical (formal exponential of a linear operator). Done when: for a linear Δ on a module over a ring containing 1/n!, Lean proves u(t) = Σ (-t)^n Δ^n u0 / n! in V[[t]] has u(0) = u0 and d/dt u = -Δ u; lean.ref repointed; block back to proposition with a passing agreement verdict.


2026-12-15: proved in ring-first Lean and restored to a proposition in PR #14560 (head ec28e7db, issue #14544); independent agreement verdict pass. Complete after merge.


2026-12-15: done; PR #14560 merged.
